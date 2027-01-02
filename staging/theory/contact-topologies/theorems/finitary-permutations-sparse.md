---
name: 'Finitary permutations act sparsely on words'
kind: general
concerns:
  properties: [countable]
status: lean
lean: TopologyByExample.FinitaryWords.sparse
---
## Statement

The group $H$ of finitary permutations of $\mathbb N\times\mathbb N$ and its
set $W$ of [words](finitary-permutations-words.md) are countable, and $H$
acts transitively on $W$. There is an infinite set $D\subseteq W$ in which
each element of $H$ other than the identity has only finitely many fixed
points.

## Proof

A finitary permutation is determined by its restriction to the finite set of
positions it moves, so $H$ is countable. The set $W$ is an orbit of $H$, so
it is countable and the action on it is transitive. There is an
[infinite set $D\subseteq W$](finitary-permutations-words.md) such that, for
each $g\ne1$ in $H$, only finitely many $w\in D$ agree with $gw$ after the
letters $0$ and $1$ are identified. A word fixed by $g$ agrees with its image,
so $D$ has the last property.
$\blacksquare$
