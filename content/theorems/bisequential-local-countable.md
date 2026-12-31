---
name: Local compact bounds on countable subsets under PFA
kind: general
concerns:
  properties: [k-menger, countable-fan-tightness, k1-space, pseudoradial]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.local_countable
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be
[$k$-Menger](../properties/k-menger.md) with
[countable fan tightness](../properties/countable-fan-tightness.md).
Suppose $X$ is a [$k_1$-space](../properties/k1-space.md) or is
[pseudoradial](../properties/pseudoradial.md). For each $p\in X$
and each countable $A\subseteq X$ there is a neighbourhood $U$ of
$p$ such that $U\cap A$ lies in a compact subset of $X$.

## Proof

Suppose otherwise. Then $A$, the neighbourhoods of $p$ and the
complements of the compact sets have the finite intersection
property. Extend them to an ultrafilter $q$. The saturation $P$
of $\{p\}$ is the intersection of all open neighbourhoods of $p$.
It is compact, since any open set containing $p$ covers it.

Apply [bisequentiality of compact traces](bisequential-trace.md)
to $A\setminus P\in q$. Take decreasing members $S_n$ of $q$
contained in $A\setminus P$ and eventually missing each compact set.
Since $p\in\overline{S_n}$ for every $n$, countable fan tightness
gives finite sets $T_n\subseteq S_n$ with
$p\in\overline D$ for $D=\bigcup_n T_n$. Each compact set meets
$D$ in only finitely many points.

Such sets are locally finite in $k_1$-spaces, by the first step of the
[relative compactness argument](compact-finite-p-ideal-dichotomy.md), and in
[countably tight pseudoradial spaces](compact-finite-tight-pseudoradial.md),
and [countable tightness follows from the fan condition](countable-fan-tightness-implies-countable-tightness.md).
Take an open neighbourhood of $p$ meeting $D$ in a finite set.
Each of these finitely many points is outside $P$, so we can
shrink the neighbourhood to omit them all. This contradicts
$p\in\overline D$. $\blacksquare$
