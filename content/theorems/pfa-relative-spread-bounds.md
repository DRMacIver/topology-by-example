---
name: Compact bounds for finite-dimensional $k$-Menger spaces under PFA
kind: general
concerns:
  properties: [finite-dimensional, k-menger, countable-spread, countable-tightness, compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.RelativeSpread.compact_bounds
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[finite-dimensional](../properties/finite-dimensional.md) and
[$k$-Menger](../properties/k-menger.md), with compact point closures.
Suppose either that $X$ has [countable spread](../properties/countable-spread.md),
or that $X$ has [countable tightness](../properties/countable-tightness.md)
and [$\mathfrak c=\aleph_2$](../axioms/continuum-aleph-two.md).

If every open cover of $X$ has a finite subfamily covering $B\subseteq X$,
then some compact subset of $X$ contains $B$.

## Proof

Suppose no compact set contains $B$. Then all open sets missing some
point of $B$ form a $k$-cover. Indeed the intersection of all open sets
containing a given compact set is itself compact, since any finite open
cover of the compact set covers the intersection as well. From a
[countable $k$-subcover](k-menger-implies-k-lindelof.md) choose a point
of $B$ missed by each member. No compact set contains all chosen points.

The [escape theorem](bisequential-escape.md) now gives a sequence of
distinct chosen points meeting each compact set only finitely often.
Since $X$ is [Menger](k-menger-implies-menger.md) and thus
[Lindelöf](menger-implies-lindelof.md), this sequence has a
[convergent subsequence](pfa-relative-spread-subsequence.md). Its
terms and limit form a compact set, a contradiction. $\blacksquare$
