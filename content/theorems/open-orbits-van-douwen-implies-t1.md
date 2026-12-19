---
name: D-spaces with open orbits are T₁
kind: implication
hypotheses: [open-orbits, van-douwen-d-space]
conclusion: t1
status: lean
lean: TopologyByExample.OpenOrbitsSpace.t1_of_vanDouwen
---
## Statement

Every [D-space in the sense of van Douwen](../properties/van-douwen-d-space.md)
with [open homeomorphism orbits](../properties/open-orbits.md) is [$T_1$](../properties/t1.md).

## Proof

Fix a point $x$ and let $O$ be its orbit. Assign $X$ to the points of $O$
and the open set $X\setminus O$ to all other points. A closed discrete set
whose assigned neighbourhoods cover $X$ must contain some $y\in O$ to
cover $x$. The singleton $\{y\}$ is closed in that discrete set and hence
in $X$. An autohomeomorphism taking $y$ to $x$ carries it to $\{x\}$. $\blacksquare$
