---
value: false
status: lean
lean: TopologyByExample.MarkedSupports.fails
---
Let $F_n$ be the set of vectors vanishing on $(-\infty,n]$.
These sets are closed and decreasing, with empty intersection since
the zero vector is missing. Suppose $G_n$ is open and contains $F_n$
for each $n$.

For $t>n$, the vector $e_t$ equal to one at $t$ and zero elsewhere
belongs to $G_0\cap\cdots\cap G_n$. Choose a finite set $B(n,t)$ of
coordinates such that any vector agreeing with $e_t$ there lies in
this intersection. For $t\le n$ take $B(n,t)=\varnothing$.

Choose [compatible tests](../../theorems/compatible-spike-tests.md)
$(n_k,t_k)$ with $k\le n_k<t_k$ and $t_j\notin B(n_k,t_k)$ for $j\ne k$.
The indicator of $\{t_k:k\in\mathbb N\}$ has nonempty countable
support. For each $k$ it agrees with $e_{t_k}$ on $B(n_k,t_k)$,
so it belongs to $G_k$. This contradicts the
[decreasing closed-set criterion](../../theorems/countably-metacompact-decreasing-closed-sets.md). $\blacksquare$
