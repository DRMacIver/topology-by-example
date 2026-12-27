---
name: The inclusion of an ultrafilter fibre preserves positive singular homology
kind: general
concerns:
  properties: [torsion-free-homology, trivial-first-homology]
status: lean
lean: TopologyByExample.UltrafilterFibre.homEquiv_apply
---
## Statement

For every space $X$, free ultrafilter $p$ on $\mathbb N$,
commutative ring $R$ and $n\ge1$, the inclusion of the fibre in the
[ultrafilter extension](ultrafilter-fibre.md) induces an isomorphism
$$ H_n(X;R)\longrightarrow H_n(E_p(X);R). $$

## Proof

Factor the inclusion through the topological sum $X\sqcup\mathbb N$
with discrete second summand. Every singular simplex in the sum
lands in one summand by connectedness, and the boundary respects
this decomposition. Thus the chain complex is a direct sum.
Discrete spaces have no positive homology, so the inclusion of $X$
in the sum induces an isomorphism in positive degrees.

The identity from the sum to $E_p(X)$ preserves
[convergent sequences with their limits](ultrafilter-fibre-sequences.md)
in both directions. It therefore induces an
[isomorphism on singular homology](sequential-equivalence-singular-homology.md).
Composing gives the result. $\blacksquare$
