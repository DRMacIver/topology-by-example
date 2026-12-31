---
name: Infinite compact-finite subsets of $k$-Menger spaces under PFA
kind: general
concerns:
  properties: [k-menger]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.escape
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $A$ be a
countable subset of a [$k$-Menger](../properties/k-menger.md) space.
If no compact set contains $A$, then some infinite subset of $A$
meets each compact set in only finitely many points.

## Proof

The set $A$ and all complements of compact sets have the finite
intersection property since finite unions of compact sets are
compact. Extend this family to an ultrafilter. By
[bisequentiality of compact traces](bisequential-trace.md) take
decreasing members $S_n$ of the ultrafilter contained in $A$ and
eventually disjoint from each compact set. Choose $x_n\in S_n$.
Any compact set contains only finitely many terms. The range is
infinite since otherwise it would itself be compact. $\blacksquare$
