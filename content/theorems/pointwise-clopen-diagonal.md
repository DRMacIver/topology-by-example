---
name: A single diagonal from clopen neighbourhoods of finite sets
kind: general
status: lean
lean: TopologyByExample.PointwiseFunctionSpace.clopen_diagonal
concerns:
  properties: [zero-dimensional, sequential]
  operators: [pointwise-function-space]
---
## Statement

Let $X$ be [zero-dimensional](../properties/zero-dimensional.md) with
[sequential](../properties/sequential.md) Boolean function space $C_p(X,2)$.
Suppose some decreasing sequence of clopen sets has nonopen intersection.

Let $W_{i,m}\subseteq X$ for $i,m\in\mathbb N$. Suppose that for every
infinite increasing list $M$ of column indices and every finite $F\subseteq X$
there are a clopen $H\supseteq F$ and an infinite subsequence $L$ of $M$
such that for each $x\in H$,
$$
 x\notin\bigcup_{i\le k} W_{i,L(k)}
 \qquad\text{for all sufficiently large }k.
$$
Then one can choose a column $b(k)$ for every row $k$ so that for each
$x\in X$ one has $x\notin W_{k,b(k)}$ for all sufficiently large $k$.

## Proof

Build a tree starting with the list of all columns. At a node with list
$M$, take the clopen sets $H$ and subsequences $L$ given by the hypothesis
as $F$ varies. The space $X$ is
[$\omega$-Lindelöf](pointwise-function-space-omega-zero-dimensional.md),
so one can retain countably many pairs with every finite set still
contained in some $H$. If one of the sets equals $X$, that pair alone
suffices. Use the lists $L$ of these pairs as children.

Number all nodes by natural numbers. Apply
[simultaneous selection from clopen families](sequential-boolean-clopen-schedules.md)
to the families of children. This gives countably many rules. At stage
$k$ each rule chooses one child at every node numbered at most $k$.
For each $x$ there is a rule such that, for all sufficiently large $k$,
every child chosen by this rule at stage $k$ has $x$ in its clopen set.

Follow a branch using every rule infinitely often. At depth $t$, if the
current node has number $j$, use the designated rule at stage
$\max(t,j)$. The chosen clopen sets cover $X$, since the rule for
each point is used arbitrarily late.

Take $b(k)$ to be the entry at position $k$ in the list reached after
$k+1$ steps, counting positions from zero. Fix $x$ and an earlier step
whose selected clopen set contains $x$. In the list reached at that
step, $b(k)$ has position $\ell\ge k$ for every later $k$, since each
successive list is a subsequence. Eventually the estimate for $x$ at
position $\ell$ excludes every row up to $\ell$, in particular row $k$.
$\blacksquare$
