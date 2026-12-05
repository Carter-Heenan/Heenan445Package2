fizzbuzz <- function(n) {
  output <- character(n)

  for (i in 1:n) {
    if (i %% 15 == 0) {
      output[i] <- "Fizz-Buzz"
    } else if (i %% 3 == 0) {
      output[i] <- "Fizz"
    } else if (i %% 5 == 0) {
      output[i] <- "Buzz"
    } else {
      output[i] <- as.character(i)
    }
  }

  return(output)
}
fizzbuzz(15)

# Description
#The function takes a number you place into the parenthesis, makes it a string
#of numbers and the figures out if that number is divisible by 3, 5, or 15. if
#divisible by 3 its Fizz, if 5 its Buzz, if 15 its FizzBuzz

usethis::use_testthat()
test_that('Output Length Matches Input Length',{
  expect_equal(length(fizzbuzz(1,20)), 20)
  expect_equal(length(fizzbuzz(1,10)), 10)
  expect_equal(length(fizzbuzz(1,35)), 35)})

test_that('Checking Error Messages', {
  expect_error(fizzbuzz(-9,3))
  expect_error(fizzbuzz(-10,-2))
  expect_error(fizzbuzz(0,Inf))})
