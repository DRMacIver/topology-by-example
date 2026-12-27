---
name: 'Finite selections from a shrinking base'
order: 34
status: lean
lean: TopologyByExample.ThinDeletion.small_choices
when: [crowded, hausdorff, baire]
---
## Statement

Let $X$ be crowded, Hausdorff and Baire. Given a decreasing
neighbourhood base $(U_n)$ at $x$ in $X$, if $B_n\subseteq U_n$
is finite for each $n$, then $B=\bigcup_n B_n$ is an allowed deletion.

## Proof

The closure of $B$ is contained in $B\cup\{x\}$. Indeed, a point
$y\ne x$ outside $B$ has a neighbourhood disjoint from some
neighbourhood of $x$, hence missing all sufficiently late $B_n$.
It can be shrunk to avoid the finitely many earlier points too.
Thus the closure is countable. Since singletons are nowhere dense,
the Baire property precludes any nonempty open subset of that
closure. $\blacksquare$
