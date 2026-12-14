"
Program: SetConnection.R
Purpose: Establish connection to WRDS database and load libraries needed

brds@hbs.edu
"


# ---- Libraries ----
library(dplyr)
library(janitor)
library(writexl)
library(readxl)
library(RPostgres)
library(glue)
library(readr)
library(openxlsx)
library(getPass)
library(rstudioapi)

# ---- Log into WRDS ----
# Prompt User for username/pass
username <- showPrompt(title = "Login", message = "Username:", default = "")
password <- askForPassword("Password:")
showDialog(title = "Notice", message = "Click OK then check DUO for 2-factor authentication.")


# Log On
wrds <- dbConnect(Postgres(),
                  host='wrds-pgdata.wharton.upenn.edu',
                  port=9737,
                  dbname='wrds',
                  sslmode='require',
                  user= username,  
                  password=password) 

rm(password) #Removes password from Global environment

