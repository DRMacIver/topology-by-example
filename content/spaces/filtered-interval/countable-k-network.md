---
value: true
status: lean
lean: TopologyByExample.FilteredInterval.countableKNetwork
---
A compact set $K$ meets only finitely many pieces. To see this,
let $T$ be any set of indices with large complement. The sets
$$
q^{-1}(T^c\cup\{p\}),\qquad p\in\mathbb N^2,
$$
form an open cover. A finite subcover of $K$ shows that
$q[K]\cap T$ is finite. If $K$ met infinitely many rows, choosing
one index of $q[K]$ in each such row would give an infinite $T$
with large complement, a contradiction. The finitely many rows met
by $K$ together also have large complement, so $q[K]$ is finite.

Take the intersections of all pieces with members of an ordinary
countable base of $I$. This is a countable family. Each piece is
closed and carries the ordinary subspace topology, so its intersection
with $K$ is compact. Given any open set containing $K$, cover each
of these finitely many compact parts inside that open set by finitely
many members of the family. $\blacksquare$
