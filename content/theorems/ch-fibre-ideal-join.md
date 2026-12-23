---
name: 'Representing a sum of ideals on fibres as a join under CH'
kind: general
axioms: [ch]
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.IdealForcing.Representation.sum_eq_join
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). Let
$\pi\colon Z\to X$ be continuous, with both spaces
[second countable](../properties/second-countable.md) and $X$ a
[$T_1$ space](../properties/t1.md). A *$\sigma$-ideal* here contains
the empty set, is closed under subsets and countable unions, and omits
the whole space. It is *Borel-generated* if every member is contained
in a Borel member. Sets outside the ideal are *positive*.

Let $I$ be a Borel-generated $\sigma$-ideal on $X$ containing every
singleton. For each $x\in X$ let $V_x$ be a $\sigma$-ideal on $Z$
containing every set disjoint from the fibre over $x$. For $B\subseteq Z$
and $S\subseteq X$ put
$$
\begin{aligned}
H(B)&=\{x:B\notin V_x\},\\
J_S&=\{A\subseteq Z:\exists B\supseteq A\text{ Borel},\ H(B)\cap S=\varnothing\},\\
L&=\{A\subseteq Z:\exists B\supseteq A\text{ Borel},\ H(B)\in I\}.
\end{aligned}
$$
There are disjoint nonempty sets $S,T\subseteq X$ such that $J_S,J_T$
are Borel-generated $\sigma$-ideals and $L=J_S\vee J_T$. Their *join*
consists of all sets covered by a member of each ideal taken together.

## Proof

There are at most $\mathfrak c$ Borel sets in either space.
Open sets are unions of members of a countable base, and at each
countable stage of the Borel hierarchy at most $\mathfrak c$ sets
are obtained by complements and countable unions. There are only
$\aleph_1$ such stages.

List the positive supports $H(B)$ of Borel subsets of $Z$ and the
Borel members of $I$ in two lists of length $\omega_1$, allowing
repetitions. Both lists are nonempty since $H(Z)=X$ and
$\varnothing\in I$. At stage $\alpha$ choose two distinct fresh
points of the current positive support outside all small Borel sets
listed through $\alpha$. The exclusions, including earlier choices,
form a countable union of members of $I$. Let $S$ collect the first
points and $T$ the second. Both sets meet every listed positive support,
and $S$ meets each member of $I$ countably, since each has a Borel
hull on the second list.

Supports are monotone and $H(\bigcup_n B_n)=\bigcup_n H(B_n)$.
Thus $J_S$ and $J_T$ are Borel-generated $\sigma$-ideals, proper since
$S,T$ are nonempty. Each Borel witness for membership in either has
small support, so $J_S\vee J_T\subseteq L$.

Conversely, if $B$ is Borel with $H(B)\in I$, then
$E=S\cap H(B)$ is countable and hence Borel since $X$ is $T_1$.
The Borel piece $B\cap\pi^{-1}(E)$ misses the fibres over $T$ and
lies in $J_T$. Its complement in $B$ lies in $J_S$. Indeed it
misses the fibres over $E$, and $B\in V_x$ for $x\in S\setminus E$.
This gives $L\subseteq J_S\vee J_T$. $\blacksquare$
