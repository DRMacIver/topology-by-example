---
name: 'Covers of multiplicity two on compact tests in a closed Lindelöf subspace'
kind: general
concerns:
  properties: [dim-at-most-one, compact-point-closures, lindelof, compact]
status: lean
lean: TopologyByExample.TailDimension.lindelof_refinement
---
## Statement

Suppose $X$ has [dimension at most one](../properties/dim-at-most-one.md)
and [compact point closures](../properties/compact-point-closures.md).
Let $Y$ be a closed [Lindelöf](../properties/lindelof.md) subspace.
Let $\varnothing=K_0\subseteq K_1\subseteq\cdots$ be
[compact](../properties/compact.md) subsets of $Y$.
For every decreasing sequence of closed sets $D_n$ in $X$ with
empty intersection put
$$
C=\bigcap_n\bigcap_{T\text{ open},\,D_n\subseteq T}\overline T.
$$
Assume that for each $m$ some $D_n$ misses $\overline{K_m\cap C}$.

Every countable cover of $Y$ by open sets of $X$ has a countable
refinement covering $\bigcup_m K_m$, with multiplicity at most two
throughout $X$ and with relatively open traces on every $K_m$.

## Proof

We adapt the [finite-stage shrinking argument](order-two-compact-tests.md).
For a countable open cover $(W_i)$ of $Y$, put
$D_n=Y\setminus\bigcup_{i<n}W_i$. Fix one test set $K$.
Choose $k$ sufficiently large for the [binary shrinking lemma](order-two-binary-shrinking.md)
with this $K$ and write $B=D_k$.

For each $x\in B$ there is a nonempty closed
$A\subseteq\overline{\{x\}}$ contained in a single $W_i$.
Indeed $\overline{\{x\}}$ is compact and contained in $B$.
Take the shortest initial segment covering it and remove from it
all but the last member of that segment. The closed remainder is as
required.

Apply the binary lemma over $B$ to $W_i$ and $X\setminus A$,
since $A$ misses $D_{i+1}$. This gives open sets $P_x\subseteq W_i$
and $Q_x\subseteq X\setminus A$ covering $B$ and disjoint near $K$.
As $P_x$ contains $A$, it contains $x$. Since $B$ is closed in $Y$,
choose countably many pairs $(P_j,Q_j)$ whose first members cover $B$.
If $B$ is empty, take all the later sets empty. Otherwise the sets
$$
P_j\cap\bigcap_{\ell<j}Q_\ell\cap\bigcup_{i\ge k}W_i
$$
still cover $B$, by considering the least $j$ at each point.
Each is disjoint from the union of its successors on a neighbourhood
of $K$. Each new index inherits the original cover label of the chart
containing its $P_j$. This gives a fresh tail refining the cover.

At stage $m$, keep a finite initial segment and the union of the
later sets as a single last member, of multiplicity at most two.
The later members are successively disjoint near $K_m$ in the sense
just proved. Start with the empty initial segment and $K_0$.
Enlarge the segment far enough to cover $K_m$ and to make the
construction above work for $K_{m+1}$. Replace the remaining members
by the fresh tail for $K_{m+1}$. The enlarged segment and the new tail
union have multiplicity at most two near $K_m$, since at most one of
the newly included members and the tail union occurs there.

Shrink this finite cover of $Y$ to multiplicity at most two throughout
$X$. To do so add $X\setminus Y$ to each set, shrink, then intersect
with the corresponding original sets. Restore all memberships on the
chosen open neighbourhood of $K_m$ and intersect the fresh tail
members with the resulting last set. Thus the enlarged segment
continues to cover $K_m$.

Increase the length strictly at each step. Once an index has entered
the finite segment its sets can only shrink, and on each $K_m$ they
eventually stop changing. For each index intersect its sets from the
stage when it enters the finite segment onwards. The intersection lies
in the original cover member assigned at that stage.
These intersections cover every $K_m$ and have
relatively open traces there. Any three indices eventually lie in
the finite segment, so no point belongs to all three. $\blacksquare$
