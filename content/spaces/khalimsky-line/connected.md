---
value: true
status: lean
lean: TopologyByExample.KhalimskyLine.preconnectedSpace
---
Let $C$ be a set that is both open and closed. We show that if $n \in C$, then $n - 1$ and
$n + 1$ lie in $C$. If $n$ is even, this holds because $C$ is open. If $n$ is odd, then $n - 1$ and
$n + 1$ are even, and $n \in U_{n - 1}$ and $n \in U_{n + 1}$; so every open set containing $n - 1$
or $n + 1$ meets $C$, that is, $n - 1$ and $n + 1$ lie in the closure of $C$, which is $C$.

So if $C$ contains a point $n$, then by induction it contains $n + k$ and $n - k$ for every
$k \in \mathbb{N}$, and so $C = \mathbb{Z}$. Hence the only sets that are both open and closed are
$\emptyset$ and $\mathbb{Z}$, and the space is connected. $\blacksquare$

Being also [Alexandrov](alexandrov.md), it is path connected, since
[connected locally path connected spaces are path connected](../../theorems/connected-locally-path-connected-implies-path-connected.md),
and being [countable](countable.md), it is strongly connected, since
[connected countable spaces are strongly connected](../../theorems/connected-countable-implies-strongly-connected.md).
