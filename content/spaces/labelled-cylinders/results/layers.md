---
name: Open supersets of the colour classes must meet
order: 8
status: lean
lean: TopologyByExample.LabelledCylinders.layers_inter
---
## Statement

Let $P$ consist of the points $p_r$ for which $r$ splits at $0$.
Fix a bijection $(i,j)\mapsto\langle i,j\rangle$ from $\mathbb N^2$
to $\mathbb N$. Give $p_r\in P$ colour $i$ if the first length of $r$
is $1+\langle i,j\rangle$ for some $j$. Write $P_i$ for the set of
points of colour $i$.

If $U_i$ is open and contains $P_i$ for each $i$, then
$\bigcap_i U_i$ contains a word.

## Proof

*Exceptional letters.* Fix $i,m$. Call a letter exceptional if it
starts some word $d$ with $[d]_m\cap U_i=\emptyset$. There are only
countably many such letters. Otherwise we could choose a
[sparse sequence](sparse-sequence.md) of such words. Take these
as the centres of a row $r$ splitting at $0$, with constant lengths
$1+\langle i,j\rangle$ for $j$ large enough that this length exceeds
$m$. The row is [prescribed](prescribed.md). Its cells all miss $U_i$,
yet $p_r\in P_i\subseteq U_i$ forces a tail of $r$ into $U_i$.

*Finding a common word.* Choose $a\in A$ outside all the exceptional
sets for the countably many pairs $i,m$. Each $U_i$ cuts out a dense
open subset of $D_a$, since it meets each cylinder there and the
[product has its usual topology](dense-product.md).

The cylinder $D_a$ is completely metrizable. Give distinct words distance
$2^{-k}$ where $k$ is their first differing coordinate, and equal words
distance zero. This symmetric distance satisfies the ultrametric
inequality since agreement through a coordinate is transitive.
Its balls give the cylinders, and a Cauchy sequence stabilises on each
finite prefix, giving a limit in $D_a$. The Baire category theorem
therefore gives a word in every $U_i$. $\blacksquare$
