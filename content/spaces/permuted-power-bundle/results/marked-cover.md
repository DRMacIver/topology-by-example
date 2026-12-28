---
name: The seventeen sheets obtained by marking one letter
order: 4
status: lean
lean: TopologyByExample.TriangleGroups.PermutedPower.seventeen
---
## Statement

Let $K=\{g\in\Gamma:\rho(g)1=1\}$ be the stabilizer of letter
one and $B=U/K$ with the quotient topology. The map
$B\to M$ given by $[u]_K\mapsto q(u)$ is a seventeen-sheeted
covering.

## Proof

Take a neighbourhood in $M$ evenly covered by $q$, with sheets
the translates of one open set. In $B$ these sheets descend in
groups indexed by the cosets $Kg$. Sheets in the same group
have the same image, and different groups give disjoint open
images. The map from each image to the neighbourhood is a
homeomorphism since the projection to $B$ is open and a sheet
maps bijectively onto its image.

Over $q(u)$ two lifts $gu,hu$ give the same point of $B$ precisely
when $gh^{-1}\in K$, or equivalently
$\rho(g)^{-1}1=\rho(h)^{-1}1$. These letters run through $L$ by
[surjectivity of the common label](../../../theorems/triangle-fibre-product-perfect.md). $\blacksquare$
