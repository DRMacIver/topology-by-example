---
name: A subset of a Lindelöf Σ-space meeting every compact set in a finite set is countable
kind: general
concerns: {properties: [lindelof-sigma, anticompact, countable]}
status: lean
lean: TopologyByExample.LindelofSigma.countable_of_finite_compact_traces
---
## Statement

Let $X$ be a [Lindelöf Σ-space](../properties/lindelof-sigma.md).
If a subset $D\subseteq X$ meets every compact subset of $X$ in
only finitely many points, then $D$ is countable.

## Proof

Adapt the [anticompact case](lindelof-sigma-anticompact-implies-countable.md)
to intersections with $D$. Fix a compact cover with a countable
approximating family $\mathcal N$. For each member $K$ of the cover,
list the members of $\mathcal N$ containing $K$ as $N_1,N_2,\ldots$,
allowing repetitions. Every neighbourhood of $K$ contains some
$N_i$, so this list is nonempty.

Suppose $D\cap N_1\cap\cdots\cap N_n$ is infinite for every $n$.
Choose $n$ points $F_n$ in that intersection. Then
$K\cup\bigcup_n F_n$ is compact. Indeed, finitely many members
of any open cover cover $K$. Their union contains some $N_i$ and
thus covers $F_n$ for all $n\ge i$. Only finitely many points
remain. Yet this compact set meets $D$ in infinitely many points,
a contradiction.

Thus for each $K$ some finite intersection of members of
$\mathcal N$ contains $K$ and meets $D$ in a finite set. There are only countably many
such finite intersections, and their intersections with $D$ cover $D$.
$\blacksquare$

Taking $D=X$ shows again that an [anticompact](../properties/anticompact.md)
Lindelöf Σ-space is countable.
