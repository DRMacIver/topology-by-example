---
name: 'Joint implications between tail rules, infinite intersections and the $\alpha$-properties'
kind: general
concerns:
  properties: [alpha-1, alpha-1-5, alpha-2, alpha-3, alpha-4]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.Triple.implication_iff
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
Consider the following local conditions and their tests on triples
$B\subseteq H\subseteq T$ of ideals containing all finite sets.
Full ideals are allowed.

* Each of the five $\alpha$-properties has its
  [test in the table](alpha-triple-tests.md).
* A [tail rule](alpha-triple-tails.md) for a family $P$ requires
  either a finite member of $P$, or fullness of $H$ and the
  disjoint subunion condition on $B$ for $P$.
* An [infinite-intersection rule](alpha-triple-infinite.md) for
  $P$ requires the mixed test on $H,T$ for $P$.

For an arbitrary collection of these conditions and a further one,
the following are equivalent.

1. At every point of every space, the given conditions together
   imply the further condition.
2. On every nested triple, the given tests together imply the
   further test.

## Proof

*Tests give the implication.* At any point satisfying the hypotheses
every displayed triple passes their tests. Thus every displayed
triple passes the further test. For an $\alpha$-property or an
infinite-intersection rule the corresponding equivalence gives
the desired conclusion. For a tail rule admitting a finite set,
take finitely many whole rows. Otherwise the further test gives
the disjoint subunion condition on every cofinite ideal, which
suffices for the tail rule. This direction uses no additional
set-theoretic hypothesis.

*An implication forces the tests.* Take a triple passing all the
given tests and use its [optimal realisation](alpha-triple-realization.md).
Its nonisolated point satisfies all the hypotheses, hence the
further condition. Thus this triple passes the further test. $\blacksquare$

## Tail rules alone

For implications between tail rules alone one can simply check the
corresponding implication between disjoint subunion conditions on
every ideal $B$ containing all finite sets.

Every ideal $B$ occurs as the first coordinate
of $(B,\mathcal P(\mathbb N),\mathcal P(\mathbb N))$. In an optimal
realisation of this triple each tail rule holds exactly when $B$
admits the corresponding disjoint subunions. If $P$ contains a
finite set, a finite union suffices. In general necessity follows
by applying the [subunion criterion](alpha-triple-tails.md) to the
displayed array, and sufficiency uses fullness of the second ideal.
This proves necessity of the simplified implication. Its sufficiency
follows by applying it to the cofinite ideal of each disjoint array.
$\blacksquare$
