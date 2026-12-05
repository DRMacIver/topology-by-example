---
value: true
status: lean
lean: TopologyByExample.CHBouquet.BaloghOnly.biconnectedSpace
lean_proof: TopologyByExample.CHBouquet.BaloghOnly.biconnectedSpace required_pos_ch
---
## Proof

The copies cover the space and have common ports, so their union is connected. Project to $M$ by sending each copy identically to $M$ and each point of $D$ to $p$. The fibres are totally disconnected. Over $p$ the fibre is $D$, over any other port it is a singleton, and over a nonport it is discrete. Two nondegenerate connected sets therefore have nondegenerate connected images. These images meet at a port other than $p$. To see this, use the continuous projection from $M$ to its planar carrier. Its fibres are totally disconnected, so the images there are still nondegenerate. The image of $P$ is dense in the planar carrier and stays dense after one port is deleted. Colour the surviving core by membership in the first connected image. One colour is locally dense in a strip. The construction supplies a separating curve whose trace on the carrier lies in that colour. Each nondegenerate connected image in the planar carrier is dense and meets the curve. The colour must therefore lie in the first image, and the second image meets it. The carrier projection has totally disconnected fibres and a unique point over each core point, giving the common port upstairs. Its fibre in the bouquet is also a singleton, so the two connected sets meet. $\blacksquare$
