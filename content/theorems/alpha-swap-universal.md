---
name: 'Every $\alpha$-profile occurs by almost disjoint swaps on the same countable compactum'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4, countable, compact, metrizable]
status: lean
lean: TopologyByExample.Alpha.Swaps.universal
---
## Statement

For every nonempty space $X$ there is an almost disjoint family $\mathcal A$
of infinite subsets of $\mathbb N$ such that the
[common refinement by swaps](alpha-swapped-sequences.md)
$C(\mathcal A)$ agrees with $X$ on all five $\alpha$-properties.

## Proof

Choose $x\in X$. If some property fails, take $x$ to be a
point of failure of the weakest such property. Since the five
properties form a chain this point has precisely the global
profile. If all five hold, any point works and the empty family
of swaps suffices.

For a prescribed point $x$ with some failure, keep the union of
the rows of a witness to the weakest failure and $x$. This gives
a countably infinite subspace on which the failure persists. The
positive properties pass to this subspace by
[heredity](alpha-properties-hereditary.md). Identify it with
$\mathbb N$.

As in the [compactified Ψ-space test](alpha-compact-psi-test.md),
choose a maximal almost disjoint family among the infinite sets
missing some neighbourhood of $x$. A set converges to $x$ if and
only if it meets each member of this family finitely. Indeed an
infinite part missed by a neighbourhood could otherwise be added
to the family.

The [swap computation](alpha-swapped-sequences.md) now identifies
this point's profile with that of both limits of the refinement.
$\blacksquare$

The proof also represents all five local properties at any
specified point. If $X$ is empty all five global properties
hold vacuously, so the empty family again works.

Thus a single collection of compact metrizable topologies on the
same countable set, each homeomorphic to the disjoint union of
two convergent sequences, suffices to test every implication
between the properties by taking common refinements.
The [least numbers of swaps](alpha-swap-cardinal-bounds.md) depend
on the property one wants to destroy.
