---
name: Compact subsets of σ-discrete spaces with a small diagonal
kind: implication
hypotheses: [sigma-discrete, small-diagonal]
conclusion: compact-sets-countable
status: lean
lean: TopologyByExample.SigmaDiscreteSpace.compactSetsCountable_of_smallDiagonal
---
## Statement

A [σ-discrete](../properties/sigma-discrete.md) space with a
[small diagonal](../properties/small-diagonal.md) has
[only countable compact subsets](../properties/compact-sets-countable.md).

## Proof

Both [σ-discreteness](continuous-injection-sigma-discrete.md) and
[the small diagonal](small-diagonal-injections.md) pass to subspaces.
Suppose therefore that $X$ is compact and uncountable and write
$X=\bigcup_n D_n$ with each $D_n$ discrete.

Construct a [binary tree of uncountable closed sets](compact-small-diagonal-cardinality.md),
starting with $X$. Before splitting a node $F$ at level $n$,
make the following adjustment. If $F\cap D_n$ is countable, keep $F$.
Otherwise replace $F$ by the
[uncountable set of condensation points](compact-small-diagonal-condensation.md)
of $F\cap D_n$. This set is closed, lies in $F$ and misses $D_n$
since each point of $D_n$ has a neighbourhood meeting $D_n$ in
just one point.

The two children of $F$ now meet $D_n$ in countable sets. Choose
one point in the intersection along each infinite branch.
These points are all distinct, but only countably many can lie in
$D_n$ since the next level has only finitely many nodes. The $D_n$
therefore cannot cover all the branch points. $\blacksquare$
