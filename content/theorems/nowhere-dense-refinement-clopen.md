---
name: 'Clopen sets in the α-topology'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.clopen_iff
---
## Statement

A subset of $X$ is clopen in the
[nowhere dense refinement](../operators/nowhere-dense-refinement.md)
exactly when it is clopen in $X$.

## Proof

Original clopen sets remain clopen. Conversely, every refined open set
is a [difference](nowhere-dense-refinement-difference.md) $U\setminus E$
whose [refined closure](nowhere-dense-refinement-closure.md) is
$\overline U$ in the original topology. If the difference is clopen,
then $U\setminus E=\overline U$. These inclusions force equality with
$U$ too, so the set is clopen in the original topology. $\blacksquare$
