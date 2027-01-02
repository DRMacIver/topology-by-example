---
name: 'A compactified Ψ-space with every Cantor label and $\alpha_1$'
kind: general
concerns:
  properties: [alpha-1, compact, t2, separable, hereditarily-realcompact, finite-cantor-bendixson-rank]
  operators: [one-point-compactification]
axioms: [pseudo-intersection-number-continuum]
status: lean
lean: TopologyByExample.Alpha.BranchPromises.Heights.exists_family
---
## Statement

Assume [$\mathfrak p=\mathfrak c$](../axioms/pseudo-intersection-number-continuum.md).
There is a [compactified Ψ-space with Cantor labels](labelled-psi-compactification.md)
having [$\alpha_1$](../properties/alpha-1.md). In particular the
family still has a trace for **every** Cantor label.

## Proof

Use the [first-gap construction](alpha-1-5-labelled-psi.md) with a
weaker requirement on the promises. The ground set is now $\mathbb N$,
labelled by $\ell$ visiting every nonempty open set of Cantor space
infinitely often. For every finite union $F$ of promises and nonempty
open set $U$ require
$$
\ell^{-1}(U)\setminus F\quad\text{to be infinite}.
$$
Again a set is safe if it may be added as a promise while keeping
this condition. With fewer than $\mathfrak c$ promises a
pseudo-intersection gives an infinite trace converging in labels to
any fresh $x$, meeting each promise finitely. When $H$ is unsafe,
some $U$ and $F$ make $\ell^{-1}(U)\setminus(F\cup H)$ finite.
So one may take a fresh label in $U$ and a trace inside $H$.

Enumerate all sequences $(S_n)$ of subsets of $\mathbb N$. We can
ignore tasks with a finite row or a row meeting an earlier trace
infinitely. For these take the empty promise and a new trace, using
the tasks with finite rows to schedule every Cantor label. When a
finite union of the $S_n$ is unsafe, choose the new trace inside that
union. This prevents the sequence from qualifying for selection.

It remains to arrange a single promise almost containing **every**
$S_n$ when all finite unions are safe. First treat the $S_n$ themselves
as additional promises. The condition still holds. For each nonempty
basic open set $U$ choose an infinite set in $\ell^{-1}(U)$ meeting
every promise finitely. This is possible by the pseudo-intersection
argument. These countably many sets have a common almost union $D$
still meeting every promise finitely. Indeed use the finite trimming
argument from the first-gap construction, with the promises as the
family to avoid. Their number is below
[$\mathfrak p\le\mathfrak b$](pseudo-intersection-number-le-bounding-number.md).

By the same trimming argument choose a common almost union of the $S_n$
meeting each earlier trace finitely, contained in $\bigcup_n S_n$.
Remove $D$ from it to form $C$. Only finitely many points are lost
from each $S_n$. The promise $C$ is safe because $D$ is disjoint from
it, meets every old promise finitely, and has infinitely many points
over every nonempty open set. Now choose the trace at this stage,
including $C$ among the promises it must meet finitely.

In the resulting family, every sequence of infinite sets meeting each
trace finitely has a promise almost containing all its rows. This is
exactly [$\alpha_1$ at infinity](compact-psi-alpha-correspondence.md).
$\blacksquare$
