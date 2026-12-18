# Let beta (real size p) and let x, y be random variables such that the entries
# of x are i.i.d. Rademacher random variables (i.e., +1 with
# probability 0.5 and -1 with probability 0.5) and y = betaTx + e where e ~ N (0,1).

# Simulate a dataset (×1, y1), ... (xn, Yn) as n i.i.d. copies of the random 
# variables x, y {defined above}, with n = 1000, p = 10000 and beta = (1, 1,..., 1).

simulate_dataset <- function() {
  
  n <- 1000
  p <- 10000
  beta <- rep(1, p)

  # x: n x p matrix of i.i.d. Rademacher entries (+1/-1 with prob 0.5 each)
  x <- matrix(sample(c(-1, 1), size = n * p, replace = TRUE), nrow = n, ncol = p)
  colnames(x) <- paste0("x", 1:p)

  # y = beta^T x + e, with e ~ N(0, 1)
  e <- rnorm(n, mean = 0, sd = 1)
  y <- as.vector(x %*% beta + e)

  df <- data.frame(x, y = y)

  return(df)

}