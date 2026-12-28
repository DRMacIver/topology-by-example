---
name: A point-countable base suffices for k-Lindelöfness when every discrete subspace is finite
kind: implication
hypotheses: [no-infinite-discrete-subspace, point-countable-base]
conclusion: k-lindelof
status: lean
lean: TopologyByExample.NoInfiniteDiscreteSubspace.kLindelof
---
## Statement

Every space with [no infinite discrete subspace](../properties/no-infinite-discrete-subspace.md)
and a [point-countable base](../properties/point-countable-base.md)
is [$k$-Lindelöf](../properties/k-lindelof.md).

## Proof

Let $X$ be such a space. Write $x\preceq y$ if $y\in\overline{\{x\}}$,
so every open set containing $y$ contains $x$.

Each subspace $Y$ contains a countable set $Q(Y)$ cofinal for $\preceq$.
Indeed, $Y$ is [hereditarily Lindelöf](countable-spread-point-countable-base-imply-hereditarily-lindelof.md)
and so has [countably many antichains with cofinal union](hereditarily-lindelof-no-infinite-discrete-subspace-imply-sigma-compact.md).
Each antichain is $T_1$, hence [Noetherian](t1-no-infinite-discrete-subspace-imply-noetherian.md).
It is therefore compact and, as it inherits a point-countable base,
[second countable](compact-t1-point-countable-base-imply-second-countable.md).
Thus it is [countable](noetherian-second-countable-t0-implies-countable.md).

For a finite $F\subseteq X$ put
$$
Y_F=X\setminus\bigcup_{y\in F}\overline{\{y\}}.
$$
Starting with the empty set, at each step adjoin $Q(Y_F)$ for all finite
subsets $F$ of the current set. The union $P$ after countably many steps
is countable, and $Q(Y_F)\subseteq P$ whenever $F$ is a finite subset of $P$.

We claim that for every compact $K\subseteq X$ there is a compact
$T\subseteq P$ such that each $x\in K$ satisfies $x\preceq z$ for some
$z\in T$. First replace each $x\in Q(K)$ by a maximal point $a$ of $K$
above $x$. Indeed, by compactness the closure of $x$ in $K$ contains a
minimal nonempty relatively closed set. Any point $a$ in it is maximal
in the sense that $a\preceq b$ with $b\in K$ implies $b\preceq a$.
The resulting countable set $A$ is still cofinal in $K$.

Process $A$ in sequence, building a finite antichain $F\subseteq P$,
initially empty. At $a\in A$ do nothing if $a\preceq y$ for some $y\in F$.
Otherwise $a\in Y_F$. Indeed each $y\in F$ lies above a previously treated
$b\in A$, so $y\preceq a$ would give $b\preceq a$, hence $a\preceq b\preceq y$.
Choose $z\in Q(Y_F)$ with $a\preceq z$. No $y\in F$ satisfies $y\preceq z$
by the choice of $Y_F$, and $z\preceq y$ would imply $a\preceq y$.
Thus we can adjoin $z$ to $F$. The union $T$ of these antichains
is itself an antichain, hence compact as above, proving the claim.

Fix a $k$-cover $\mathcal U$ of $X$. Only countably many members of
the given base meet $P$. For every finite union of such basic sets
choose one member of $\mathcal U$ containing it whenever possible.
For compact $K$ take $T$ as above and $U\in\mathcal U$ containing $T$.
Compactness gives a finite union of basic sets meeting $T$ that
contains $T$ and lies in $U$. The member chosen for this union
contains $T$ and hence $K$. Thus the countably many chosen members
form a $k$-cover. $\blacksquare$
