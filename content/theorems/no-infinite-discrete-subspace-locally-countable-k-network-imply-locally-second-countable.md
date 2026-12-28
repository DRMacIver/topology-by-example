---
name: Local countable bases when discrete subspaces are finite
kind: implication
hypotheses: [no-infinite-discrete-subspace, locally-countable-k-network]
conclusion: locally-second-countable
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.locallySecondCountable
---
## Statement

A space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
that [locally has a countable $k$-network](../properties/locally-countable-k-network.md)
is [locally second countable](../properties/locally-second-countable.md).

## Proof

It suffices to show that a space $X$ with only finite discrete
subspaces and a countable $k$-network $\mathcal N$ has a countable
base, since we can apply this to each of the given neighbourhoods.
The [countable network](countable-k-network-implies-countable-network.md)
gives [hereditary separability](countable-network-implies-hereditarily-separable.md),
hence [countable tightness](hereditarily-separable-implies-countable-tightness.md)
and therefore [countable strong fan tightness](no-infinite-discrete-subspace-countable-tightness-imply-countable-strong-fan-tightness.md).

Fix $x\in U$ with $U$ open. Let $A_n$ be the union of the first $n$
members of $\mathcal N$ contained in $U$, taking all of them if
there are fewer. Every compact subset of $U$ lies in some $A_n$.
In particular the intersection $S$ of all open neighbourhoods of
$x$ lies in some $A_k$, since any open cover of $S$ has a
member containing $x$ and hence all of $S$.

Suppose none of the $A_n$ is a neighbourhood of $x$. Then
$x\in\overline{U\setminus A_{k+n}}$ for every $n$. By strong fan
tightness choose $y_n\in U\setminus A_{k+n}$ with $x$ in the closure
of $D=\{y_n:n\in\mathbb N\}$. The subspace $D$ also has only finite
discrete subspaces, so has a [dense compact subset](no-infinite-discrete-subspace-dense-compact.md)
$C$. Take $m$ with $C\subseteq A_m$. Since $y_n\notin A_m$ whenever
$n\ge m$, the set $C$ is finite. Thus $x\in\overline C$ lies in the
closure of some singleton $\{y_i\}$, which means $y_i\in S$. This
contradicts the choice of $y_i$ outside $A_k$.

Consequently some $A_n$ is a neighbourhood of $x$. The interiors of
the finite unions of members of $\mathcal N$ form the required
countable base. $\blacksquare$
