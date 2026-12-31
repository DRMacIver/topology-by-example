---
name: 'Simultaneous compact witnesses for countably many closures'
kind: general
concerns:
  properties: [pointwise-countable-type, k1-space, compact, locally-compact, countable-fan-tightness]
status: lean
lean: TopologyByExample.CompactFan.Together.of_type
---
## Statement

Let $X$ be a [$k_1$-space](../properties/k1-space.md) of
[pointwise countable type](../properties/pointwise-countable-type.md).
Suppose every [compact](../properties/compact.md) subspace is
[locally compact](../properties/locally-compact.md) and has
[countable fan tightness](../properties/countable-fan-tightness.md).

Whenever $x\in\bigcap_n\overline{A_n}$ for a sequence of subsets of
$X$, there is a single compact subspace $C$ containing $x$ with
$x\in\overline{C\cap A_n}$ for every $n$.

## Proof

Fix $A\subseteq X$. Call a point $y$ *witnessed* if
$y\in K\cap\overline{K\cap A}$ for some compact $K$. Given any open
neighbourhood $U$ of such a point, we can take $K$ inside $U$.
Indeed, replace $K$ by a compact neighbourhood of $y$ in $K$ contained
in $K\cap U$. This preserves the closure condition.

Write $D$ for the set of witnessed points. We show that $D$ is
closed by testing on a compact subspace $T$. Suppose $x\in T$ lies in
the closure in $T$ of $D\cap T$. Choose a compact set $H$ containing
$x$ with a decreasing countable outer base of open sets $V_n$.
Each $D\cap T\cap V_n$ still has $x$ in its closure in $T$.
By countable fan tightness choose finite sets
$E_n\subseteq D\cap T\cap V_n$ such that
$x\in\overline{\bigcup_n E_n}$.

For each $n$ take the union $L_n$ of compact witnesses inside $V_n$
for the finitely many points of $E_n$. Then
$$
C=H\cup\bigcup_n L_n
$$
is compact. In any open cover, finitely many members covering $H$
cover some $V_m$, hence all $L_n$ with $n\ge m$. Finitely many
compact pieces remain. Each $E_n$ lies in $\overline{C\cap A}$, so
$x$ lies there too. Thus $x\in D$, proving closedness. As singletons
witness all points of $A$, every point of $\overline A$ is witnessed.

Now take the given $x$ and sets $A_n$. Choose $H$ and $V_n$ at $x$
as before. For each $n$ take a compact witness $L_n\subseteq V_n$ for
$x\in\overline{A_n}$. The same compact union $C$ works for every $n$.
$\blacksquare$
