---
value: true
status: lean
lean: TopologyByExample.RoyLattice.hasDispersionPoint
---
Let $A$ be a nonempty clopen subset not containing $\omega$. Since $A$ is closed
and $\omega \notin A$, some basic tail $T_n$ misses $A$, so $A$ meets only
lines numbered below $2n$; let $i$ be the largest line number met by $A$.
Choose a point $(r, i) \in A$ and a basic neighbourhood
$B(r, i; a, b) \subseteq A$ with $a < r < b$. Because $C_{i+1}$ is dense in
$\mathbb{Q}$, pick a point $q = (s, i + 1)$ on line $i + 1$ with
$s \in (a, b)$.

One of $i$ and $i + 1$ is even and the other is odd: if $i$ is even, then both
$B(r, i; a, b)$ and every basic neighbourhood of $q$ (on odd line $i + 1$)
include points of line $i$ around $s$; if $i$ is odd, then both $B(r, i; a, b)$
and every basic neighbourhood of $q$ (on even line $i + 1$) include points of
line $i + 1$ around $s$. Since the horizontal coordinates on that shared even
line are dense in $\mathbb{Q}$, every neighbourhood of $q$ meets
$B(r, i; a, b) \subseteq A$. Closedness of $A$ gives $q \in A$, contradicting
the maximality of $i$. Thus no nonempty clopen subset misses $\omega$, and
taking complements shows that no proper nonempty clopen subset contains
$\omega$ either. Hence the space is connected.

The space has more than one point, and deleting $\omega$ leaves
[Roy's lattice subspace](../roy-lattice-subspace/index.md), which is
[totally separated](../roy-lattice-subspace/totally-separated.md) and hence
[totally disconnected](../../theorems/totally-separated-implies-totally-disconnected.md).
Therefore $\omega$ is a dispersion point. $\blacksquare$
