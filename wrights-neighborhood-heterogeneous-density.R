############## functions ##############

dmvn_polar_point <- function(r,sigma){
  return((1/(2*pi*(sigma^2)))*exp(-1*((r^2)/(2*(sigma^2)))))   
}

pIBD_ncd <- function(sigma,x_pos,y_pos,local_density,NCELLS,x=0,y=0){
  # find the distance from the focal point (given by arguments x and y) 
  # (r in the demographic model) for each cell
  r_vec <- sqrt(((x_pos-x)^2) + ((y_pos-y)^2))
  # calculate P(IBD) as a Riemann sum over all the cells
  return(sum((dmvn_polar_point(r_vec,sigma)^2)*(1/(2*local_density))*((1/NCELLS)^2)))
}

all_4_landscapes <- read.csv("all_4_landscapes.csv")

phi_vec <- c(0.05,0.1,0.15,0)
names(phi_vec) <- c("weak","moderate","strong","random")
x_pos <- all_4_landscapes$x_pos
y_pos <- all_4_landscapes$y_pos
NCELLS <- 50

nbhd_plot <- function(sigma, landscape_type){
  local_density <- all_4_landscapes[,landscape_type]
  phi <- phi_vec[landscape_type]
  
  # check that sigma is small enough that there are points with no edge effects
  if (sigma >= (1/7)) {stop("sigma > 1/7 (1.14), so all the points are sensitive to edge effects")}
  local_nbhd_size <- rep(NA, length(local_density))
  ## loop over the vector and calculate neighborhood size for every point, using the offsets x and y
  for(i in 1:length(local_density)){
    local_nbhd_size[i] <- 1/pIBD_ncd(sigma,x_pos,y_pos,local_density,NCELLS,x_pos[i],y_pos[i])
  }
  
  # cutting off the edges since the neighborhood size can't be estimated there
  local_nbhd_size_plot <- local_nbhd_size
  local_density_plot <- local_density
  
  local_nbhd_size_plot[(abs(x_pos) > 0.5 - 3.5*sigma) | (abs(y_pos) > 0.5 - 3.5*sigma)] <- NA
  local_density_plot[(abs(x_pos) > 0.5 - 3.5*sigma) | (abs(y_pos) > 0.5 - 3.5*sigma)] <- NA
  
  # make color pallete
  pal <- hcl.colors(100, "Viridis") 
  col_idx_density <- as.numeric(cut(local_density_plot, breaks = 100))
  col_idx_nbhd <- as.numeric(cut(local_nbhd_size_plot, breaks = 100))
  
  par(mfrow = c(1,2), oma = c(0, 0, 1, 0), mar = c(0,0,0,0))
  # plot
  plot(y_pos ~ x_pos, 
       col = ifelse(is.na(col_idx_density), "gray", pal[col_idx_density]), 
       pch = 15,          # Square symbol
       cex = 2.0,         # Size of squares (adjust based on window size)
       asp = 1,           # Keep it square
       axes = FALSE, frame.plot = FALSE, xlab = "", ylab = "", main = "")
  mtext("Density",line = 0)
  
  plot(y_pos ~ x_pos, 
       col = ifelse(is.na(col_idx_nbhd), "gray", pal[col_idx_nbhd]), 
       pch = 15,          # Square symbol
       cex = 2.0,         # Size of squares (adjust based on window size)
       asp = 1,           # Keep it square
       axes = FALSE, frame.plot = FALSE, xlab = "", ylab = "", main = "")
  mtext("Neighborhood Size",line = 0)
  
  mtext(bquote(paste(phi == .(phi), ", ", sigma == .(sigma))), outer = TRUE, line = 0)
}