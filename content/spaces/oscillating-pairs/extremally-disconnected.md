---
value: false
status: lean
lean: TopologyByExample.OscillatingPairs.not_extremallyDisconnected
---
For $x_i=r_{i,0}$ choose $i$ by [freedom in a new column](results/free.md).
Put $x=x_i$ and take distinct columns $\alpha_0,\alpha_1,\ldots$ above $i$.
For $k=1,2$ let $V_k$ consist of rows $y$ whose first disagreement
with $x$ along this list occurs at some $\alpha_n$ and has
$y(\alpha_n)=x(\alpha_n)+k$. These two open sets are disjoint.

Both have $x$ in their closure. Given a basic neighbourhood fixing
finitely many columns at $x$, choose $\alpha_n$ outside that set.
Fix the earlier columns in the list as well. The freedom property
allows either prescribed value at $\alpha_n$.

In an extremally disconnected space the closure of $V_1$ would be
an open neighbourhood of $x$ disjoint from $V_2$, a contradiction. $\blacksquare$
