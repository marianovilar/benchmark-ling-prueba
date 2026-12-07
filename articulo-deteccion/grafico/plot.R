load("gal/galbraith.rda")
m <- unclass(galbraith); m <- as.matrix(m)
w <- colnames(m); keep <- w[!grepl("^[A-Z]", w) | w == "I"]
mfw <- keep[1:100]
x <- m[, mfw]
z <- scale(x)
d <- dist(z, method = "manhattan") / length(mfw)   # Classic Delta (Burrows)
h <- hclust(d, method = "ward.D2")
autor <- sub("_.*", "", rownames(m))
titulo <- sub("^[^_]*_", "", rownames(m))
nom <- c(coben="Coben", galbraith="GALBRAITH", lewis="Lewis", rowling="Rowling", tolkien="Tolkien")
tit <- c(coben_breaker="Deal Breaker", coben_dropshot="Drop Shot", coben_fadeaway="Fade Away", coben_falsemove="One False Move", coben_goneforgood="Gone for Good", coben_nosecondchance="No Second Chance", coben_tellnoone="Tell No One",
 galbraith_cuckoos="El canto del cuco", lewis_battle="La última batalla", lewis_caspian="El príncipe Caspian", lewis_chair="La silla de plata", lewis_horse="El caballo y el muchacho", lewis_lion="El león, la bruja y el ropero", lewis_nephew="El sobrino del mago", lewis_voyage="La travesía del Viajero del Alba",
 rowling_casual="Una vacante imprevista", rowling_chamber="HP: La cámara secreta", rowling_goblet="HP: El cáliz de fuego", rowling_hallows="HP: Las reliquias de la Muerte", rowling_order="HP: La Orden del Fénix", rowling_prince="HP: El misterio del príncipe", rowling_prisoner="HP: El prisionero de Azkaban", rowling_stone="HP: La piedra filosofal",
 tolkien_lord1="El Señor de los Anillos I", tolkien_lord2="El Señor de los Anillos II", tolkien_lord3="El Señor de los Anillos III")
lab <- paste0(nom[autor], ", ", tit[rownames(m)])
lab[autor=="galbraith"] <- "Robert Galbraith (¿?), El canto del cuco"
cols <- c(coben="#1b7f79", galbraith="#d7263d", lewis="#7b5ea7", rowling="#e08e0b", tolkien="#3a6ea5")
dd <- as.dendrogram(h)
lc <- cols[autor]; names(lc) <- rownames(m)
labs <- lab; names(labs) <- rownames(m)
dd <- dendrapply(dd, function(n){ if(is.leaf(n)){ k <- attr(n,"label"); attr(n,"label") <- labs[[k]]; attr(n,"nodePar") <- list(pch=NA, lab.col=lc[[k]], lab.cex=0.95, lab.font=ifelse(grepl("galbraith",k),2,1)) }; n })
png("gal/dendrograma_galbraith.png", width=2200, height=1500, res=200, type="cairo")
par(mar=c(4,1,4,22), family="sans")
plot(dd, horiz=TRUE, edgePar=list(col="grey35", lwd=1.4), xlab="Distancia estilística (Delta de Burrows, 100 palabras más frecuentes)", main="¿Quién escribió El canto del cuco?")
mtext("26 novelas en inglés, agrupadas por similitud estilística", side=3, line=0.4, cex=0.85, col="grey30")
dev.off()
cat(paste(labels(dd), collapse="\n"))
