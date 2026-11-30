---
name: The deleted integer topology
status: lean
lean: TopologyByExample.nonempty_homeomorph_deletedIntegerTopology
order: 2
---
## Statement

Give $\mathbb{R} \setminus \mathbb{Z}$ the topology whose open sets are the unions of intervals
$(n, n + 1)$ with $n \in \mathbb{Z}$: the sets $V$ such that, whenever $x \in V$ and $y$ lies in
the same interval $(n, n + 1)$ as $x$, also $y \in V$. Then $\mathbb{R} \setminus \mathbb{Z}$ with
this topology is homeomorphic to $\mathbb{Z} \times Y$, where $\mathbb{Z}$ is discrete and $Y$ is
the interval $(0, 1)$ with the indiscrete topology.

## Proof

These sets form a topology: they are the sets $q^{-1}(W)$ with $W \subseteq \mathbb{Z}$, where
$q(x) = \lfloor x \rfloor$, and preimages commute with unions and intersections.

Write $f(x) = x - \lfloor x \rfloor$ for the fractional part. For $x \notin \mathbb{Z}$ we have
$0 < f(x) < 1$, so $h(x) = (\lfloor x \rfloor, f(x))$ maps $\mathbb{R} \setminus \mathbb{Z}$ to
$\mathbb{Z} \times Y$. It is a bijection, with inverse $(n, t) \mapsto n + t$: the number $n + t$
with $0 < t < 1$ is not an integer, its integer part is $n$ and its fractional part is $t$.

The open sets of $\mathbb{Z} \times Y$ are the sets $W \times Y$ with $W \subseteq \mathbb{Z}$,
since $Y$ has only the open sets $\emptyset$ and $Y$, and $h^{-1}(W \times Y) = q^{-1}(W)$. So $h$
carries the open sets of $\mathbb{R} \setminus \mathbb{Z}$ exactly onto those of
$\mathbb{Z} \times Y$, and it is a homeomorphism. $\blacksquare$
