---
name: 'Closures of α-open sets'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.closure_diff
---
## Statement

If $U$ is open and $E$ nowhere dense in $X$, then the closure of
$U\setminus E$ in the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is precisely the closure of $U$ in $X$.

## Proof

The original closure of $U$ is closed in the refinement and contains
$U\setminus E$. Conversely, take $x\in\overline U$ and a basic refined
neighbourhood $V\setminus D$ of $x$. Then $U\cap V$ is a nonempty
original open set, so it contains a point outside the nowhere dense
set $D\cup E$. This gives the required point in both differences. $\blacksquare$
