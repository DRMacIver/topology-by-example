---
name: Subsequence limits near a cluster point in a pseudoradial space
kind: general
concerns:
  properties: [pseudoradial, sequentially-compact]
status: lean
lean: TopologyByExample.RadialMore.Pseudo.subsequence_in_open
---
## Statement

In a [pseudoradial](../properties/pseudoradial.md) space, suppose an
open set $U$ contains a cluster point $p$ of a sequence $(x_n)$.
Then some subsequence converges to a point of $U$, possibly different
from $p$.

## Proof

Put $D_m=\bigcup_{n\ge m}\overline{\{x_n\}}$. If $p$ belongs to
every $D_m$, choose a subsequence with $p$ in the closure of each
singleton term. Every neighbourhood of $p$ contains that entire
subsequence.

Otherwise choose $m$ with $p\notin D_m$. The set $D_m\cup(X\setminus U)$
is not closed, since its closure contains $p$. A transfinite sequence
in this set converges to some $y$ outside it. Eventually the terms lie
in $U$, hence in $D_m$. Replace each such term by a point $x_n$ with
$n\ge m$ whose singleton closure contains the term. The new tail still
converges to $y$, since every open set containing a term contains its
replacement.

For each $N$, the limit $y$ lies outside the closed set
$\bigcup_{m\le n<N}\overline{\{x_n\}}$. Thus the chosen indices are
eventually at least $N$. These countably many thresholds in the
well-order are cofinal, as an upper bound would have an index at
least every $N$. Recursively pass the successive thresholds, taking
strictly increasing indices $n$. The resulting subsequence converges
to $y\in U$. $\blacksquare$
