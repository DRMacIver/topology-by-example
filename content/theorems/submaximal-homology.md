---
name: "Integral homology of submaximal spaces"
kind: general
concerns: {properties: [submaximal, torsion-free-homology]}
status: lean
lean: TopologyByExample.SubmaximalSpace.homology
---
## Statement

For a [submaximal](../properties/submaximal.md) space $X$, the groups
$H_i(X;\mathbb Z)$ are torsion-free in all degrees and vanish for $i\ge2$.

## Proof

In degree zero the path components give a free basis. For $i>0$
take $v\in H_i(X;\mathbb Z)$ and an integer $m$ with $mv=0$. Lift
[this class and relation](finite-homology-support.md) to a class
$w$ on a compact metrizable locally path connected space $A$ with a
map $f:A\to X$ satisfying $f_*w=v$ and $mw=0$.

[Deform $f$](submaximal-finite-image.md) to a map with finite
image $Y$. By homotopy invariance, $v$ comes from the image of
$w$ in $H_i(Y;\mathbb Z)$, still killed by $m$.
The subspace $Y$ is [submaximal](subspace-submaximal.md). Its
[integral homology](finite-submaximal-homology.md) is free and
vanishes above degree one. Thus $v=0$ for every $m\ne0$, and
for $i\ge2$ we can take $m=0$ and conclude that every $v$ vanishes. $\blacksquare$
