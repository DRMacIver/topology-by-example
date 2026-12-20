---
name: A countable clopen ω-cover without a groupable ω-subcover
kind: general
concerns:
  properties: [omega-choose-groupable]
status: lean
lean: TopologyByExample.ReznichenkoUltrafilter.not_omegaChooseGroupable
---
## Statement

View a free ultrafilter $p$ on $\mathbb N$ as a
[subspace $X$ of Cantor space](../spaces/free-ultrafilter-in-cantor-space/index.md)
by identifying sets with their characteristic functions. Then
$X$ fails the [groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Let $U_i=\{a\in X:i\in a\}$. These sets are clopen coordinate tests.
Each misses $\mathbb N\setminus\{i\}\in X$. Every finite intersection
of members of $p$ belongs to $p$ and so is nonempty. Choosing an index
in that intersection shows that the corresponding finite subset of
$X$ is contained in one $U_i$.

Suppose a subfamily were grouped into disjoint finite blocks. Let
$D$ consist of those $i$ for which $U_i$ is in an even block.
If $D\in p$, then the point $D$ belongs to none of the sets in odd
blocks. Otherwise $\mathbb N\setminus D\in p$, and that point belongs
to none of the sets in even blocks. Either way a singleton in $X$
witnesses failure of the grouping. $\blacksquare$
