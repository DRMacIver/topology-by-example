---
name: Weight and local character on a tree with marker coordinates
kind: general
concerns: {properties: [weight-at-most-c, countable-pi-character, first-countable]}
status: lean
lean: TopologyByExample.ProjectiveTree.Data.characters
---
## Statement

Let $T$ be a [normal binary Souslin tree](../axioms/binary-souslin-tree.md),
let $h(x)<\omega_1$ be the length of the sequence $x\in T$, and let $Y$ be
a topological space. Take maps $m:\omega_1\to T$ and $c:\omega_1\to Y$ all
of whose fibres are unbounded. Extend each $x\in T$ to
$b_x\in 2^{\omega_1}$ by setting, for $\xi\ge h(x)$, $b_x(\xi)=1$ exactly
when $m(\xi)=x$. Let $X$ be the set $T$ with the topology induced by
$x\mapsto(b_x,c(h(x)))\in 2^{\omega_1}\times Y$, as in the [realization
theorem](souslin-colours-realization.md), and call $q(x)=c(h(x))$ the
*colour* of $x$.

Suppose $Y$ is [second countable](../properties/second-countable.md).
Then the weight of $X$, the least size of a base, is $\aleph_1$. At
every point the character, the least size of a local base there, and
the $\pi$-character, the least size of a [local
$\pi$-base](../properties/countable-pi-character.md) there, are also
$\aleph_1$.

## Proof

There are $\aleph_1$ finite assignments of bits. The corresponding
conditions, combined with a countable base of $Y$, give a base of
size at most $\aleph_1$. The $\pi$-character at a point is at most the
character there, which is at most the weight. It therefore suffices
to rule out a countable local $\pi$-base at any point $x$.

Every nonempty open set contains a point distinct from $x$,
since there are [two disjoint dense sets](souslin-marker-disjoint-dense-gdelta.md).
Choose such a point from each member of a proposed countable
local $\pi$-base. The chosen set is countable, hence
[closed](souslin-colours-realization.md), so its complement
is a neighbourhood of $x$ containing no member of the family. $\blacksquare$
