---
name: Hereditarily Lindelöf spaces with only finite discrete subspaces are σ-compact
kind: implication
hypotheses: [hereditarily-lindelof, no-infinite-discrete-subspace]
conclusion: sigma-compact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.sigmaCompact_of_hereditarilyLindelof
---
## Statement

Every [hereditarily Lindelöf](../properties/hereditarily-lindelof.md)
space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [σ-compact](../properties/sigma-compact.md).

## Proof

Write $x\preceq y$ when $y\in\overline{\{x\}}$. Thus every open set
containing $y$ also contains $x$. A set of pairwise incomparable points
is called an antichain. Call a subset $S$ of the space generated if
there are antichains $A_n\subseteq S$, for $n\in\mathbb N$, such
that every $x\in S$ satisfies $x\preceq y$ for some $y\in\bigcup_n A_n$.

Well-order $S$, and give each $x\in S$ the label given by the first $z\in S$
with $z\preceq x$. We claim that $S$ is generated if each set of
points with a common label is generated. For each label take a sequence
of antichains witnessing this, and let $D_n$ be the union of the $n$th
antichains over all labels.

If distinct $u,v\in D_n$ satisfy $u\preceq v$, the label of $v$ must be
strictly earlier than that of $u$. Indeed, transitivity gives the weak
inequality and equality would put them in the same antichain.
Consequently every $u\in D_n$ satisfies $u\preceq v$ for some $v\in D_n$
with no distinct $w\in D_n$ satisfying $v\preceq w$. Just choose $v$
with earliest possible label among those with $u\preceq v$. These
maximal elements form an antichain, so taking them for each $n$
proves the claim.

Suppose now that $S$ is not generated. Every point of $S$ has an open
neighbourhood $U$ missing some $y\in S$, since otherwise a singleton
would generate $S$. Choose countably many such neighbourhoods covering
$S$, using hereditary Lindelöfness. For at least one of them
$$
T=\{z\in S\cap U:z\not\preceq y\}
$$
is not generated. Otherwise we could combine countably many sequences
of antichains and include the corresponding singletons $\{y\}$.

Label $T$ as above. Some set $S'$ of points with a common label
$z\in T$ is not generated. The open set $V=X\setminus\overline{\{z\}}$
contains $y$ and misses $S'$. We can therefore pass from $S$ to $S'$
and repeat, at every step choosing a point $y_i\in V_i\setminus U_i$
of the current set with all subsequent points in $U_i\setminus V_i$.
This gives an infinite discrete subspace, since
$V_i\cap\bigcap_{j<i}U_j$ isolates $y_i$.

Thus the whole space is generated. Each antichain is a $T_1$ subspace,
so it is [Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md)
and hence compact. Its saturation, the set of points $x$ with
$x\preceq y$ for some point $y$ in the antichain, is compact too.
Indeed, any open cover of the saturation has a finite subfamily
covering the antichain, which then covers the saturation. These
countably many compact sets cover the space. $\blacksquare$
