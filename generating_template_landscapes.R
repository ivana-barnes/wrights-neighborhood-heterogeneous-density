############## functions ##############

generate_density_map <- function(rho = 100,NCELLS=50,phi){
  ### generating the density map
  
  # 1 x 1 landscape centered at (0,0), divided into a grid of NCELLS x NCELLS
  # generate the positions at the center of each cell
  positions <- (seq(1,((2*NCELLS) - 1), by = 2)/(2*NCELLS)) - 0.5
  # generate vectors storing x and y positions of each cell
  # the vector indexes starting at the top left and moves down each column
  x_pos <- rep(positions, each = NCELLS)
  y_pos <- rep(rev(positions), times = NCELLS)
  # make a pairwise distance matrix between each cell
  D <- sqrt(outer(x_pos,x_pos,FUN = function(X,Y){return(abs(X-Y))})^2 + 
              outer(y_pos,y_pos,FUN = function(X,Y){return(abs(X-Y))})^2)
  # make a covariance matrix as a gaussian function of distance
  Sigma <- exp(-(1/2)*(D/phi)^2)
  # draw an environmental value for each cell from a MVN with covariance = Sigma
  local_density_unscaled <- MASS::mvrnorm(n=1, mu = rep(0,nrow(D)), Sigma = Sigma)
  # normalize these values so that they are all positive (and with a little boost from 0)
  # and the mean density is = rho
  local_density_unscaled <- local_density_unscaled - min(local_density_unscaled) + 1
  local_density <- (local_density_unscaled/mean(local_density_unscaled))*rho
  return(list(x_pos = x_pos, y_pos = y_pos, local_density = local_density, rho = rho, NCELLS=NCELLS, phi=phi))
}

### plotting the density map
plot_density_landscape <- function(density_map){
  plot(density_map$y_pos ~ density_map$x_pos, 
       col = hcl.colors(100, "Viridis")[as.numeric(cut(density_map$local_density, breaks = 100))], 
       pch = 15,          # Square symbol
       cex = 1.0,         # Size of squares (adjust based on window size)
       asp = 1,           # Keep it square
       axes = FALSE, frame.plot = FALSE, xlab = "", ylab = "")
  
}  


############## generating and saving landscapes ##############

# simulate three landscapes with various autocorrelation widths
set.seed(2)
DL1 <- generate_density_map(phi = 0.05)
plot_density_landscape(DL1)

set.seed(2)
DL2 <- generate_density_map(phi = 0.1)
plot_density_landscape(DL2)

set.seed(2)
DL3 <- generate_density_map(phi = 0.15)
plot_density_landscape(DL3)

# make one that is random density
set.seed(2)
DL4_local_density <- rnorm(length(DL1$x_pos),mean = 0, sd = 20)
DL4_local_density <- DL4_local_density - min(DL4_local_density) + 1
DL4_local_density <- (DL4_local_density/mean(DL4_local_density))*100

# check that x_pos and y_pos are the same
all((DL1$x_pos == DL2$x_pos) & (DL2$x_pos == DL3$x_pos))
all((DL1$y_pos == DL2$y_pos) & (DL2$y_pos == DL3$y_pos))

# bind all the landscapes together in a matrix
all_4_landscapes <- cbind(DL1$x_pos,DL1$y_pos,DL1$local_density,DL2$local_density,DL3$local_density,DL4_local_density)

# check that the means are all the same
mean(all_4_landscapes[,3])
mean(all_4_landscapes[,4])
mean(all_4_landscapes[,5])
mean(all_4_landscapes[,6])

# write column names for the matrix and make it a dataframe so it's easier to index
all_4_landscapes <- as.data.frame(all_4_landscapes)
colnames(all_4_landscapes) <- c("x_pos","y_pos","weak","moderate","strong","random")

# write the matrix as a csv
write.csv(all_4_landscapes, file = "all_4_landscapes.csv", row.names = F)
