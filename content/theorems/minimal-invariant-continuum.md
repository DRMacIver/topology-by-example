---
name: 'A continuous self-map is onto a minimal invariant subcontinuum'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.minimal_continuum
---
## Statement

Let $f:K\to K$ be continuous on a nonempty
[continuum](../properties/continuum-space.md) $K$.

There is a nonempty subcontinuum $M\subseteq K$ with $f(M)=M$ such
that whenever $S\subseteq M$ is a nonempty subcontinuum satisfying
$f(S)\subseteq S$, one has $S=M$.

## Proof

Order the nonempty subcontinua $S$ with $f(S)\subseteq S$ by
reverse inclusion. The whole continuum belongs to the family.
Every nonempty chain has a nonempty
[connected intersection](directed-intersection-subcontinua.md).
The intersection is closed and preserved by $f$, so it gives an
upper bound in this order. Zorn's lemma gives a minimal such
subcontinuum $M$ under inclusion.

The image $f(M)$ is a nonempty subcontinuum of $M$ and satisfies
$f(f(M))\subseteq f(M)$. Minimality gives $f(M)=M$.
$\blacksquare$
