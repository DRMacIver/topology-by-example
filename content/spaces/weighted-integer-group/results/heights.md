---
name: Clopen sets determine clopen sets of heights
order: 1
status: lean
lean: TopologyByExample.WeightedIntegerGroup.large_clopen
---
## Statement

In the [group of integer vectors with real weights](../index.md),
write $p(a,i)=(0,\delta_{(a,i)})$, where $\delta_{(a,i)}$ has a
single nonzero coefficient, equal to one at $(a,i)$. For each clopen
$U\subseteq G$ put
$$
L(U)=\{a\in\mathbb R:p(a,i)\in U\text{ for uncountably many }i\}.
$$
Then $L(U)$ is clopen in $\mathbb R$.

## Proof

Take $a\in L(U)$. Around each $p(a,i)\in U$ choose a basic
neighbourhood contained in $U$. We may take its height interval
from a fixed countable base, so there are infinitely many distinct
$i$ with the same interval $J$ around $a$. Keep a countably infinite
family of these neighbourhoods.

For each $b\in J$ we claim that $p(b,j)\in U$ for all but countably
many $j$. Exclude the second coordinates of all indices tested by
the chosen family. If for some remaining $j$ the point $p(b,j)$
lay outside $U$, take a basic neighbourhood there disjoint from $U$.
Choose a retained $i$ avoiding the second coordinates tested by
this last neighbourhood. Choose a fresh $k$ avoiding those tested
by either neighbourhood, at $p(a,i)$ or at $p(b,j)$.

The point
$$
p(b,j)+p(a,i)+p(-a,k)
$$
has height $b$. On the indices tested at $p(a,i)$ only its middle
summand can contribute, and on those tested at $p(b,j)$ only its
first summand can contribute. Thus it belongs to both neighbourhoods,
a contradiction.

It follows that $J\subseteq L(U)$ and $J$ misses $L(G\setminus U)$.
These two sets cover $\mathbb R$ since the possible second indices are
uncountable. Applying the same argument to $G\setminus U$ shows that
the sets are complementary open sets. $\blacksquare$
