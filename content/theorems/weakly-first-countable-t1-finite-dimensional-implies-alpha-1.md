---
name: Weak bases and $\alpha_1$ in finite dimension
kind: implication
hypotheses: [weakly-first-countable, t1, finite-dimensional]
conclusion: alpha-1
status: lean
lean: TopologyByExample.WeakLimits.alpha_of_dimension
lean_proof: "@TopologyByExample.WeakLimits.alpha_of_dimension X t h1 h2 h3"
---
## Statement

Every [weakly first countable](../properties/weakly-first-countable.md)
[finite-dimensional](../properties/finite-dimensional.md)
[$T_1$](../properties/t1.md) space is [$\alpha_1$](../properties/alpha-1.md).

## Proof

Fix a decreasing weak base $B_n(x)$ and let $d$ bound the covering
dimension. If some $B_k(x)$ misses infinitely many points of a set
converging to $x$, the [simultaneous limits lemma](weak-base-many-limits.md)
gives an infinite set converging to $d+2$ distinct points.

For each of these points take the open set obtained by deleting all the
others from $X$. This finite cover has an open shrinking of multiplicity
at most $d+1$. Each shrunken member must still contain its corresponding
point, so contains almost all of the infinite set. Their intersection
is therefore nonempty, a contradiction.

Thus for countably infinite sets $S_n$ converging to $x$, the union
$\bigcup_n(S_n\cap B_n(x))$ contains all but finitely many points of
each $S_n$. This countably infinite union converges to $x$. Indeed,
every neighbourhood of $x$ contains some $B_k(x)$, so misses points
only from the first $k$ pieces and only finitely many from each. $\blacksquare$
