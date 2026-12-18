---
name: Coherence of private stars
kind: transfer
operator: private-star
clauses:
  - [~result.coherent, arg1.anticompact]
  - [~arg1.anticompact, result.coherent]
status: lean
lean: TopologyByExample.PrivateStar.coherent_iff
lean_proof: >-
  ⟨TopologyByExample.PrivateStar.coherent_iff.mp,
  TopologyByExample.PrivateStar.coherent_iff.mpr⟩
---
## Statement

The [private star](../operators/private-star.md) is coherent if and
only if $X$ is anticompact.

## Proof

*Suppose the star is coherent.* The open set $R$ is compact, since
any open set containing $r$ contains $R$. For compact $K\subseteq X$,
its saturation in the star is compact too, since any open set covering
$K$ covers its saturation. This saturation misses $r$ because $P(X)$
is open. Its intersection with $R$ is therefore discrete and contains
$x_1$ for every $x\in K$. Coherence makes this intersection compact
and hence finite, so $K$ is finite.

*Suppose $X$ is anticompact.* Every compact set missing $r$ is
finite by [anticompactness of the private extension](private-extension-anticompact.md).
A compact saturated set containing $r$ contains $R$, and its part
outside $R$ is closed in it and hence finite. The intersection of two
compact saturated sets is therefore finite or the union of $R$ and
a finite set. In either case it is compact. $\blacksquare$
