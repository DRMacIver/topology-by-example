---
name: 'Dense sets and open pieces'
order: 2
status: lean
lean: TopologyByExample.ThinDeletion.dense_and_inside
---
## Statement

A subset is dense in $X_\kappa$ if and only if it is dense in
$X$. Every nonempty refined open set contains a nonempty open set
of $X$.

## Proof

*From $X$ to the refinement.* Given a nonempty basic open set
$U\setminus N$, its subset $U\setminus\overline N$ is open and
nonempty in $X$, as $\overline N$ has empty interior. Any dense
subset of $X$ therefore meets $U\setminus N$.

*From the refinement to $X$.* Each open set of $X$ remains open. $\blacksquare$
