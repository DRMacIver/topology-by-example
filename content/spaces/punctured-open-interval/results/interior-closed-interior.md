---
name: The interior of the closed interior gives two real lines
status: lean
lean: TopologyByExample.FiniteRealIntervalSums.interiorClosureInteriorHomeomorph
references:
  - {source: steen-seebach-2e, locator: 'Example 32, item 9, pp. 61–62, Figure 12'}
---
## Statement

For the real subset $A$ giving
[fourteen distinct closure–complement sets](../../../theorems/fourteen-closure-complement-sets.md),
the subspace
$$
\operatorname{int}\bigl(\overline{\operatorname{int}(A)}\bigr) = (2, 4) \cup (5, 6)
$$
is homeomorphic to the disjoint sum $\mathbb{R} \sqcup \mathbb{R}$.

## Proof

The open intervals $(2, 4)$ and $(5, 6)$ are disjoint nonempty open subsets
covering their union, so $(2, 4) \cup (5, 6)$ is homeomorphic to their
disjoint sum. Each bounded nonempty open interval in $\mathbb{R}$ is
homeomorphic to $\mathbb{R}$ (as in the proof that
[the punctured open interval is the sum of two real lines](two-real-lines.md)),
giving a homeomorphism onto $\mathbb{R} \sqcup \mathbb{R}$. $\blacksquare$
