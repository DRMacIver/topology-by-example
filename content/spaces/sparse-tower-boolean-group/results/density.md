---
name: Density in the compact product
order: 2
status: lean
lean: TopologyByExample.Alpha.TowerGroup.dense
---
## Statement

For any $B\subseteq 2^{\mathbb N}$ let $H(B)$ be the group of restrictions
to $B$ of functions $2^{\mathbb N}\to\mathbb Z/2\mathbb Z$ depending on
finitely many coordinates. Then $H(B)$ is dense in the product
$(\mathbb Z/2\mathbb Z)^B$.

## Proof

A basic neighbourhood prescribes values at only finitely many points
of $B$. For each pair with different prescribed values, choose a bit
distinguishing the two points. Take a common finite prefix length
covering all the chosen bits. Assign value one to the prefixes of the
points prescribed one, and zero to every other prefix. This realizes
the given pattern by a finite-coordinate function. $\blacksquare$
