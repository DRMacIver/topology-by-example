---
name: 'Dense sets in the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.dense_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
of $X$ has the same dense sets as $X$.

## Proof

Original open sets remain open. Conversely, every nonempty refined
open set $U\setminus E$ contains the original open set
$U\setminus\overline E$, which is nonempty since $E$ is nowhere
dense. Thus a set meeting all nonempty original open sets also meets
all nonempty refined open sets. $\blacksquare$
