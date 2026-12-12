---
name: Countable core-compact dcpos in the Scott topology are sober
kind: implication
hypotheses: [countable, core-compact, scott, d-space]
conclusion: sober
status: lean
lean: TopologyByExample.CountableScott.soberSpace
references:
  - {source: he-dong-wang-2026-scott-countability, locator: "Theorem 3.3, pp. 4–5"}
  - {source: he-2026-locally-compact-dcpo, locator: "Theorem 5.2, pp. 15–16", note: "The dense directed subset argument."}
---
## Statement

Every [countable](../properties/countable.md)
[core-compact](../properties/core-compact.md) [$d$-space](../properties/d-space.md)
with the [Scott topology](../properties/scott.md) is
[sober](../properties/sober.md).

## Proof

Let $A$ be a nonempty irreducible closed subset of $X$. We find a dense
directed subset of $A$ and use its supremum as the generic point. Write
$\uparrow F$ for the upward closure of $F$ in the specialisation order,
and $\uparrow x$ for $\uparrow\{x\}$.

*A maximal upper set.* Consider the upper sets $B\subseteq X$ such that
$A\setminus B$ is dense in $A$. They include the empty set. We show that
the union of any nonempty chain of them has the same property.

Suppose the union contains $A\cap U$ for some open $U$ meeting $A$.
Choose $x\in A\cap U$ and an open $V$ containing $x$ with $V\ll U$.
By [finite approximation](countable-scott-finite-approximation.md)
there is a finite $F\subseteq U$ with $V\subseteq\uparrow F$. Since
$F\cap A$ is finite, one member of the chain contains all of $F\cap A$.
It then contains $V\cap A$, since each $y\in V\cap A$ lies above some
$z\in F$, and $z\in\overline{\{y\}}\subseteq A$. This contradicts
density of the complement in $A$. By Zorn's lemma choose a maximal such
$B$ and put $D=A\setminus B$.

*Directedness.* For each $x\in D$, the larger upper set $B\cup\uparrow x$
must contain $A\cap U_x$ for some open $U_x$ meeting $A$.
Thus every member of $D\cap U_x$ lies above $x$.
For $x,y\in D$, irreducibility gives $A\cap U_x\cap U_y\ne\emptyset$.
By density there is a member of $D$ in this intersection, an upper bound
of $x$ and $y$.

*The generic point.* Since $D$ is nonempty and directed, the $d$-space
property gives a supremum $s\in\overline D=A$. Every member of $D$ lies
in $\overline{\{s\}}$, so $\overline{\{s\}}=A$. The generic point is
unique because a $d$-space is $T_0$. $\blacksquare$

In particular this applies to countable locally compact dcpos in the
Scott topology, since [local compactness implies core-compactness](locally-compact-implies-core-compact.md).
