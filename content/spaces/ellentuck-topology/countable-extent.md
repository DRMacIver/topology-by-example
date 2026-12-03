---
value: false
status: lean
lean: TopologyByExample.Ellentuck.not_countableExtent
---
Let $D$ consist of the infinite subsets of $\mathbb{N}$ that contain every odd number and, for each $n \in \mathbb{N}$, contain exactly one of $4n$ and $4n+2$. The set $D$ is closed: if $B \notin D$, then either $B$ omits an odd number or omits both $4n$ and $4n+2$ for some $n$, in which case $[\emptyset, B]$ misses $D$; or $B$ contains both $4n$ and $4n+2$ for some $n$, in which case $[\{4n, 4n+2\}, B]$ misses $D$. Distinct members of $D$ are incomparable under inclusion, so for each $A \in D$ the basic neighbourhood $[\emptyset, A]$ meets $D$ only at $A$; thus $D$ is discrete. Independent binary choices in the pairs $\{4n, 4n+2\}$ give $|D| = \mathfrak{c}$.

Thus the space has an uncountable closed discrete subspace, which
[excludes countable extent](../../theorems/uncountable-closed-discrete-obstructs-countable-extent.md).
$\blacksquare$
