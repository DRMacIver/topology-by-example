---
name: Relative compactness in Lindelöf spaces with only finite discrete subspaces
kind: implication
hypotheses: [lindelof, no-infinite-discrete-subspace]
conclusion: sigma-relatively-compact
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.sigmaRelative
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space with
[no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
is [σ-relatively compact](../properties/sigma-relatively-compact.md).

## Proof

Let $X$ be such a space. Call $A\subseteq X$ relatively compact if
every open cover of $X$ has a finite subfamily covering $A$. Call a
set small if it can be covered by countably many relatively compact
sets. Countable unions of small sets are small. For any $y$ the set
$$
K_y=\{z:y\in\overline{\{z\}}\}
$$
is relatively compact, since any open set containing $y$ contains
all of $K_y$.

We use the following observation twice. Starting from $T_0\subseteq X$,
one cannot keep choosing $y_i\in T_i$, open sets $U_i,V_i$ with
$y_i\in V_i\setminus U_i$, and
$$
T_{i+1}\subseteq (T_i\cap U_i)\setminus V_i.
$$
Otherwise $V_i\cap\bigcap_{j<i}U_j$ would isolate $y_i$ among all the
chosen points, giving an infinite discrete subspace.

First suppose that $S\cap\overline{\{x\}}$ is small for each $x\in S$.
We show that $S$ is small. Well-order $S$ and label each $y\in S$
by the first $x$ with $y\in\overline{\{x\}}$. For each $x$ take a
sequence of relatively compact sets $A(x,n)$ covering
$S\cap\overline{\{x\}}$. Let $D_n$ consist of the points $y\in S$
belonging to $A(x,n)$ for their own label $x$. The $D_n$ cover $S$.

Fix $n$. If an open cover of $X$ has no finite subfamily covering
$D_n$, start with $T_0=D_n$. At step $i$, take a point $y_i\in T_i$
of least label $x$. Cover $A(x,n)$ by finitely many members of the
cover and let $V_i$ be their union. The remaining set
$T_{i+1}=T_i\setminus V_i$ still has no finite subcover. It misses
$\overline{\{y_i\}}$, since every point of $S$ in this closure has
label at most $x$. Thus $U_i=X\setminus\overline{\{y_i\}}$ gives
the forbidden choices. This proves that each $D_n$ is relatively compact.

Now suppose $S$ is not small. Each point has an open neighbourhood
missing some point of $S$, since otherwise $S$ would lie in some
$K_y$. By Lindelöfness countably many such neighbourhoods cover $X$.
For one of them, say $U$, the intersection $S\cap U$ is not small.
Pick $y\in S\setminus U$. Then
$T=(S\cap U)\setminus K_y$ is not small either. By the preceding
argument there is $z\in T$ for which $T\cap\overline{\{z\}}$ is
not small. The open set $V=X\setminus\overline{\{z\}}$ contains
$y$. Thus we can make the same forbidden choices starting from $S$,
each time continuing with $T\cap\overline{\{z\}}$. This contradiction
shows that every subset of $X$, in particular $X$ itself, is small.
$\blacksquare$
