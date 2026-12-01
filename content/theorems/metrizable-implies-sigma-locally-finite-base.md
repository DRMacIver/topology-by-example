---
name: Metrizable spaces have sigma-locally finite bases
kind: implication
hypotheses: [metrizable]
conclusion: sigma-locally-finite-base
status: lean
lean: TopologyByExample.sigmaLocallyFiniteBase_of_metrizableSpace
---
## Statement

Every metrizable space has a [σ-locally finite base](../properties/sigma-locally-finite-base.md).

## Proof

Choose a compatible metric. For each natural number $n$, cover the space by balls
of radius $1/(n+1)$. [Paracompactness](metrizable-implies-paracompact.md) supplies a locally finite open refinement
$\mathcal B_n$ of this cover. Every member of $\mathcal B_n$ has diameter at most
$2/(n+1)$.

The union of these families is a base. Given a point $x$ in an open set $U$,
choose $\varepsilon>0$ with $B(x,\varepsilon)\subseteq U$, and then choose $n$
with $2/(n+1)<\varepsilon$. A member of $\mathcal B_n$ containing $x$ is contained
in $B(x,\varepsilon)$, and hence in $U$. $\blacksquare$
