
# EasyBroker Challenge

This test uses the EasyBroker Properties API.

To clone the project to a local environment, I used Ruby version 3.4.3, Gem 4 and Bundler version 4.0.1. You must have at least these packages installed for the script to run.

## Installation

In the Terminal, navigate to the project folder and run:

```
$ bundler install
$ cp .env.example .env

```

Set the desired environment and API key into .env file. I used the test API key: 
```
l7u502p8v46ba3ppgvj5y2aad50lb9
```

At this point, you should be able to run the project like this:

```
$ ruby main.rb {#page}
```

Where **page** is the page number you want to query. If no page is specified, it will default to the first page.

## Unit Test

To run the created unit test, run:
```
$ ruby test/property_test.rb 
```