---
name: Closed images of first countable compacta by fan tightness
kind: general
concerns: {properties: [pseudoradial, unique-sequential-limits, countable-fan-tightness, first-countable, compact]}
status: lean
lean: TopologyByExample.FanSequenceImages.closed_image
---
## Statement

Let $X$ be a [pseudoradial](../properties/pseudoradial.md) space with
[unique sequential limits](../properties/unique-sequential-limits.md) and
[countable fan tightness](../properties/countable-fan-tightness.md).
If $f:A\to X$ is continuous and $A$ is [first countable](../properties/first-countable.md),
then $f[K]$ is closed in $X$ for every [compact](../properties/compact.md) subset $K$ of $A$.

## Proof

First, every countable compact subset $L$ of $X$ is
[sequentially compact](pseudoradial-us-countably-compact-subsets.md).
A sequence in $L$ converging in $X$ therefore has a subsequence converging in $L$,
so its limit belongs to $L$. This makes $L$ closed by pseudoradiality, since
a well-order on a countable subset of $L$ has a countable cofinal sequence.

Suppose $z\in\overline{f[K]}$. The sets $K\cap f^{-1}[U]$, for neighbourhoods $U$
of $z$, have the finite intersection property. By compactness there is a point
$a\in K$ in all their relative closures. Take a decreasing neighbourhood base
$(B_n)$ at $a$. Then $z\in\overline{f[K\cap B_n]}$ for every $n$.
Choose finite sets $F_n\subseteq f[K\cap B_n]$ whose union has $z$ in its closure.

Every neighbourhood of $f(a)$ contains all but finitely many of the blocks $F_n$.
Consequently $\{f(a)\}\cup\bigcup_n F_n$ is countable and compact. It is closed by
the first paragraph, hence contains $z$. All its points belong to $f[K]$.
$\blacksquare$
