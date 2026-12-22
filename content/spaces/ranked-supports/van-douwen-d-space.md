---
value: false
status: lean
lean: TopologyByExample.RankedSupports.not_vanDouwenDSpace
---
Choose for each point $x$ an admitted label $a(x)$ representing it.
Since the labels in $S(a(x))$ have strictly smaller rank, the clopen set
$$
N(x)=\{y\in X:y(a(x))=0\}
$$
contains $x$.

Let $D$ be closed and discrete in $X$. It is countable by
[Lindelöfness](lindelof.md). Attach the labels $a(d)$ for $d\in D$
to a new root $b$ of countable rank higher than all their ranks.
Every point of $X$ has a neighbourhood meeting $D$ in at most one
point. As we took just one label per point, this proves the local
finiteness required for admission of $b$. Now $x_b(a(d))=1$ for
each $d\in D$, so $x_b$ lies outside every $N(d)$. $\blacksquare$
