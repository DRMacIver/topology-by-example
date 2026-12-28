---
name: "Ultranormality across a discrete complement"
kind: general
concerns: {properties: [normal, ultranormal, discrete]}
status: lean
lean: TopologyByExample.UltranormalSpace.of_closed_discrete_compl
---
## Statement

A [normal](../properties/normal.md) space with a closed [ultranormal](../properties/ultranormal.md)
subspace $F$ and [discrete](../properties/discrete.md)
complement is ultranormal.

## Proof

For disjoint closed $A,B$ choose
[open neighbourhoods](normal-ultranormal-closed-separation.md)
$U,V$ with disjoint closures and $F\subseteq U\cup V$.
Each point outside $F$ is isolated, since $X\setminus F$
is open and discrete. No such point can lie in $\overline U\setminus U$.
Nor can a point of $F$, since $F\setminus U$ lies in $V$.
Thus $U$ is clopen and separates $A$ from $B$. $\blacksquare$
