---
name: 'Witnesses to accumulation from the first sequential closure'
kind: general
concerns:
  properties: [weakly-first-countable]
status: lean
lean: TopologyByExample.RadialMore.Weak.witnesses
---
## Statement

Let $X$ be [weakly first countable](../properties/weakly-first-countable.md),
let $C\subseteq X$ and let $V_n\subseteq X$ for $n\in\mathbb N$.
Write $s(C)$ for the set of limits of sequences from $C$ and
$\uparrow A$ for the intersection of all open sets containing $A$.
Suppose $s(C)\cap\bigcap_n\overline{V_n}$ contains only countably many
nonisolated points of $X$.

There is a countable family $\mathcal L$ with the following property.
Let $x\in U$ with $U$ open. If $S\subseteq C$ satisfies
$$x\in\overline S,\qquad S\cap{\uparrow\{x\}}=\varnothing,\qquad
S\setminus V_n\text{ finite for all }n,$$
then some $L\in\mathcal L$ lies in $U$ and meets $S$ infinitely often.

## Proof

Choose decreasing weak bases $B_n(y)$. Use for $\mathcal L$ all sets
$\uparrow B_n(y)$ at the indicated countably many nonisolated points.
Put $Z=\bigcup_{z\in S}\overline{\{z\}}$. Then $x\notin Z$,
since $y\in\overline{\{z\}}$ means exactly that $z\in{\uparrow\{y\}}$.
Thus $U\setminus Z$ contains $x$ but misses $S$, so it is not open.
Some $y\in U\setminus Z$ has no weak basic set inside $U\setminus Z$.

All sufficiently late $B_n(y)$ lie in $U$, hence meet $Z$.
By nesting every $B_n(y)$ meets $Z$. Choose
$z_n\in S\cap{\uparrow B_n(y)}$. These points converge to $y$,
since every open neighbourhood of $y$ contains some $B_k(y)$ and
therefore every $\uparrow B_n(y)$ for $n\ge k$. The range is infinite,
as a finite range would place $y$ in a finite union of singleton
closures contained in $Z$.

Consequently $y$ is nonisolated and belongs to $s(C)$. Every
neighbourhood of $y$ meets $S$ infinitely often and therefore meets
each $V_n$. This puts $y$ among the chosen centres. Any $B_k(y)$
contained in $U$ now gives the required $\uparrow B_k(y)$, since it
contains the tail of $(z_n)$. $\blacksquare$
