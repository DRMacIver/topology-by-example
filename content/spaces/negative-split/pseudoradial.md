---
value: false
status: lean
lean: TopologyByExample.NegativeSplit.not_pseudo
---
## Proof

The [dense](countable-pi-weight.md) subset $N$ omits every point
represented by a free ultrafilter. To prove that $N$ is radially
closed, first fix an infinite $B\subseteq\mathbb N$. Let $i$ be the
first index for which $C_i$ splits $B$. Choose $j$ such that $C_j$
splits $B\setminus C_i$. Both choices exist by the
[construction of the splitting family](../split-compactum/index.md).
Since $C_j$ also splits $B$, the index $j$ follows $i$.
The [nesting property](../split-compactum/results/second-countable-closure.md)
says that $C_j$ is almost contained in $C_i$ or almost disjoint from it.
The infinite intersection of $C_j$ with $B\setminus C_i$ rules out
the first possibility.

A free ultrafilter cannot contain both $C_i$ and $C_j$, since their
intersection is finite. Thus every $x\in R$ has a neighbourhood
$V_i$ or $V_j$ missing infinitely many of the points $p_n$ for
$n\in B$. No ordinary sequence in $N$ of infinite range can therefore
converge to $x$. A finite range is excluded by a single negative
test, since $C_F=F$ for finite $F$.

If a transfinite sequence in $N$ converged to $x$, each $p_n$
would be absent beyond some index, by the test $V_{\{n\}}$.
The countably many indices so obtained must be cofinal, since
a common upper bound would leave no possible term there. Taking
successive finite maxima gives an ordinary sequence converging to
$x$, a contradiction. $\blacksquare$
