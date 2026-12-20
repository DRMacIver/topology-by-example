---
name: A cluster point among the terms
order: 10
status: lean
lean: TopologyByExample.LiftHull.cluster_term
---
## Statement

Every sequence in a compact subset of the ultrafilter lift space
has a cluster point among its own terms.

## Proof

Suppose a sequence in a compact set $K$ has no term as a cluster
point. We shall use its range after thinning to enlarge the chosen
family of generators.

*Preparing the sequence.* No term can occur infinitely often.
The space $K$ is [countable](compact-countable.md).
[Thin the sequence](../../../theorems/countable-space-cluster-limits.md)
to converge at every cluster point in $K$, and take one such limit
$z$ by compactness. Thin further to obtain distinct points $x_n$
whose heights converge to some $t\in[0,1]$. Only finitely many heights
can be at most $t$, since infinitely many such terms would form a
first-kind generator [inside $K$](no-generator.md). Discard them.

*Active generators.* Call a member $A$ of the chosen family active if $H(A)$ contains infinitely
many terms. Then $t_A\le t$, since all [descendants](height.md) have
height greater than $t_A$ and only finitely many primitive heights
lie below any fixed $c<t_A$. Also $z\in D(A)$. Indeed removing $z$
from $A$ leaves a closed hull missing at most $z$ from $H(A)$ by
the [union rule](common-descendants.md). It still contains infinitely
many terms and thus contains $z$, necessarily as a descendant.

Every term $x_i$ misses some active hull. Otherwise every basic
neighbourhood of $x_i$ would contain a tail of the sequence. Its
height cutoff exceeds $h(x_i)>t$, and each excluded hull is inactive.
This argument applies to every further infinite subsequence.

*Priorities.* For each active $A$, arbitrarily late terms belong
simultaneously to every active hull of priority no greater than
that of $A$. Indeed, for any such $B$,
$$
 z\in D(A)\cap D(B)\subseteq D(A\cap H(B))
$$
by the [priority condition](common-descendants.md). By
[agreement on all splits of $A$](agreement.md), every sufficiently
late term in $H(A)$ belongs to $H(A\cap H(B))\subseteq H(B)$,
simultaneously for all these $B$.

There is therefore no greatest active priority. Otherwise pass to a
subsequence lying in every active hull. Each term still misses some
hull active on this subsequence, which was active before thinning.
Consequently $t_A<t$ for each active $A$, since priorities at level
$t$ have just two possible kinds.

*Adding a generator.* Choose a nondecreasing sequence of cofinal
active priorities. This is possible by approaching the supremum of
their real levels, or using a maximum when present. Choose the $n$th
term of a subsequence far enough along to belong to every active
hull of priority at most the $n$th chosen one. Its range $R$ lies
almost entirely in $D(A)$ for every active $A$. Indeed it lies
eventually in $H(A)$, and $A$ has just finitely many points above
$t>t_A$. Inactive hulls meet $R$ only finitely.

Give $R$ level $t$ and the second kind. For each $x\in R$ the active
hull missing $x$ gives a lower witness $B$ with
$R\setminus D(B)$ finite. The same witnesses work for infinite
subsets of $R$. Since $D(R)\subseteq D(B)$ for each such witness
by the [hull rules](common-descendants.md), $R$ misses $D(R)$.

It remains to check the two mixed priority conditions. For an old
generator $A$ of priority at least that of $R$, inactivity gives
$R\cap D(A)$ finite. If $t_A<t$, the height bound gives
$A\cap D(R)$ finite. At equal level this intersection is empty for
a first-kind $A$. For a second-kind $A$ suppose $x\in A\cap D(R)$
and take its lower witness $B$. If $B$ is active then
$D(R)\subseteq D(B)$, contrary to $x\notin D(B)$. If $B$ is inactive,
$R\cap H(B)$ is finite. Also $B\cap D(R)$ is finite since $t_B<t$.
The [common descendant bound](common-descendants.md) gives
$D(R)\cap D(B)=\varnothing$, so $A\cap D(R)$ lies in the finite
set $A\setminus D(B)$.

All these conditions persist for infinite subsets of $R$ by
monotonicity. Maximality therefore puts $R$ in the family, contradicting
[the absence of generators in $K$](no-generator.md). $\blacksquare$
