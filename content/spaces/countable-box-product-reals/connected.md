---
value: false
status: lean
lean: TopologyByExample.BoxRealPower.not_preconnected
---
## Proof

The set $B$ of bounded sequences in $X$ and its complement $X \setminus B$ of unbounded sequences
are both nonempty (the zero sequence lies in $B$ and $(n)_{n \in \mathbb{N}}$ lies in
$X \setminus B$) and open. Indeed, for any $x \in X$, the open box
$\prod_{n \in \mathbb{N}} (x(n) - 1, x(n) + 1)$ consists of sequences differing from $x$ by less
than $1$ in every coordinate, so it lies in $B$ if $x \in B$ and in $X \setminus B$ if
$x \notin B$. Thus $X$ is the union of two disjoint nonempty open sets and is not connected.
$\blacksquare$
