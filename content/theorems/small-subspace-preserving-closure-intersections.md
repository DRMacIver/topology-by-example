---
name: Small sets in countably compact spaces of countable tightness lie in small countably compact subspaces that witness intersections of closures
kind: general
concerns: {properties: [countably-compact, countable-tightness, cardinality-at-most-c]}
status: lean
lean: TopologyByExample.Independence.exists_closure_hull
---
## Statement

Let $D$ be a nonempty subset of size at most $\mathfrak c$ in a
[countably compact](../properties/countably-compact.md) space $X$ of
[countable tightness](../properties/countable-tightness.md). There is a
countably compact subspace $H$ of $X$ with $D\subseteq H\subseteq\overline D$ and
$|H|\leq\mathfrak c$ such that whenever $A,B\subseteq H$ and
$\overline A\cap\overline B\ne\varnothing$, this intersection meets $H$.
All closures here are taken in $X$.

## Proof

For each sequence choose a cluster point. For each pair of sequences
whose ranges have intersecting closures, also choose a point of that
intersection. Starting with $D$, close under these choices in
$\omega_1$ steps, taking unions at limits. Every stage and the final union
have size at most $\mathfrak c$ since $\mathfrak c^{\aleph_0}=\mathfrak c$.
All choices remain in $\overline D$ and every countable family of points
in the union occurs in some stage.

The first choice ensures countable compactness. For a point in the
intersection of two closures, countable tightness gives nonempty
countable subsets on the two sides with the same point in both
closures. Enumerate these subsets and apply the second choice. $\blacksquare$
