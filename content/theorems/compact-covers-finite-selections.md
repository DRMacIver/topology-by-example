---
name: 'Finite selections outside sets covering compacta'
kind: general
concerns: {properties: [k2-space, k1-space, kc-space, countable-fan-tightness, countable-pi-character]}
status: lean
lean: TopologyByExample.CompactTests.OnOpens.avoids_finite_choices
---
## Statement

Suppose every open subspace of $X$ is
[compactly coherent](../properties/k1-space.md). Let $x\in U$ with
$U$ open, and let $(D_n)$ be a sequence of subsets of $X$ such that
every compact subset of $U$ lies in all sufficiently late $D_n$.
There is an $m$ such that for every choice of finite sets
$A_n\subseteq X\setminus D_{n+m}$,
$$
x\notin\overline{\bigcup_n A_n}.
$$

## Proof

Write $\uparrow K$ for the intersection of all open sets containing
$K$. A point $y$ belongs to $\uparrow K$ exactly when
$\overline{\{y\}}$ meets $K$. Indeed, an open set containing $K$
and missing $y$ exists exactly when $K$ misses this closure.
If $K$ is compact then so is $\uparrow K$, since the union of
any finite open cover of $K$ contains $\uparrow K$.

Choose $m$ such that $\uparrow\{x\}\subseteq D_j$ for all $j\ge m$.
For a selection as above put
$$
C_n=\bigcup_{y\in A_n}\overline{\{y\}}.
$$
Each $C_n$ is closed and misses $x$. If $K\subseteq U$ is compact,
then $\uparrow K$ is compact and contained in $U$, so it misses
all sufficiently late $A_n$. Thus $K$ meets only finitely many
$C_n$. Consequently $\bigcup_n C_n$ has closed trace on every
compact subset of $U$. Its trace on $U$ is closed there and misses
$x$. Since $U$ is open, $x$ is outside the closure of $\bigcup_n A_n$.
$\blacksquare$
