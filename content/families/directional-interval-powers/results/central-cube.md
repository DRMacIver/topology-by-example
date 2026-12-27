---
name: 'The central cube'
status: lean
lean: TopologyByExample.DirectionalInterval.centralCube
order: 14
---
## Statement

For $0<t<1$ set $c(t)=O(t)$ and put $c(0)=R(0)$, $c(1)=L(1)$.
Write $C=c^I$ and $\Pi=\pi^I$ for the coordinatewise maps between
$[0,1]^I$ and $D^I$. Then $C$ is an embedding with dense image and
$\Pi$ is a continuous left inverse.

## Proof

The level map is continuous by the neighbourhood definition and
$\pi c$ is the identity. The inverse image under $c$ of the sector
of $c(t)$ is the whole interval for every $t$, including the endpoints.
Thus $c$ is continuous. Taking products gives the continuous left
inverse and the embedding.

Every basic neighbourhood in $D$ contains ordinary labels, so the
image of $c$ is dense. A basic product neighbourhood restricts only
finitely many coordinates and therefore meets the image of $C$. $\blacksquare$
