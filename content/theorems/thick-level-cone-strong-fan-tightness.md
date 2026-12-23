---
name: Countable strong fan tightness of thick level cones
kind: transfer
operator: thick-level-cone
clauses:
  - [~arg1.countable-strong-fan-tightness, result.countable-strong-fan-tightness]
  - [~result.countable-strong-fan-tightness, arg1.countable-strong-fan-tightness]
status: lean
lean: TopologyByExample.LevelCone.fanTightness_iff
lean_proof: "⟨(TopologyByExample.LevelCone.fanTightness_iff (L := TopologyByExample.ThickLevels) (X := X)).2, (TopologyByExample.LevelCone.fanTightness_iff (L := TopologyByExample.ThickLevels) (X := X)).1⟩"
---
## Statement

The [thick level cone](../operators/thick-level-cone.md) over $X$ has [countable strong fan tightness](../properties/countable-strong-fan-tightness.md) if and only if $X$ has.

## Proof

The cone contains copies $X\times\{y\}$ of $X$, and the property is [hereditary](fan-tightness-hereditary.md). So $X$ has it if $\Lambda^+(X)$ has.

Now let $X$ have countable strong fan tightness. Let $z$ be a point of $\Lambda^+(X)$ and let $A_0,A_1,\dots$ be sets with $z$ in the closure of each. We need points $a_n\in A_n$ such that $z$ is in the closure of $\{a_n:n\in\mathbb N\}$. If $z$ is the apex, let $a_n$ be a point of $A_n$ that is the apex or has level at least $2n$. Then $a_n\to z$.

Let $z=(x,y)$, and let $V_0\supseteq V_1\supseteq\cdots$ be a neighbourhood base at $y$. We can assume that $A_n\subseteq X\times S^+$, since this subspace is open. Divide $\mathbb N$ into infinitely many infinite sets $N_0,N_1,\dots$. For $n\in N_m$ let $B_n$ be the set of all $x'\in X$ for which there is a $y'\in V_m$ with $(x',y')\in A_n$. Then $x\in\overline{B_n}$. So for each $m$ we can choose points $x_n\in B_n$ for $n\in N_m$ such that $x$ is in the closure of $\{x_n:n\in N_m\}$. For each $n\in N_m$ choose $y_n\in V_m$ with $a_n=(x_n,y_n)\in A_n$. If $U$ is a neighbourhood of $x$, then for every $m$ there is an $n\in N_m$ with $a_n\in U\times V_m$. So $z$ is in the closure of the set of all $a_n$. $\blacksquare$
