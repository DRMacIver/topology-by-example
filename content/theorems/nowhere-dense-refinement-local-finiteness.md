---
name: 'Local finiteness and original interiors'
kind: general
concerns:
  operators: [nowhere-dense-refinement]
  properties: [feebly-compact, sigma-locally-finite-pi-base]
status: lean
lean: TopologyByExample.NowhereDenseRefinement.locallyFinite
---
## Statement

If $(A_i)_{i\in I}$ is a locally finite family of subsets of
the [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$, then $(\operatorname{int}_X A_i)_{i\in I}$ is locally finite
in $X$.

## Proof

For $x\in X$ take a basic refined neighbourhood $U\setminus E$
meeting only finitely many $A_i$. If $U$ meets $\operatorname{int}_X A_i$,
their intersection is nonempty and open in $X$, so contains a point
outside $E$. Then $U\setminus E$ meets $A_i$. Thus $U$ meets only finitely
many of the indicated interiors. $\blacksquare$
