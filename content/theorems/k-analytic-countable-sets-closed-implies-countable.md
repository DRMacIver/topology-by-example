---
name: K-analytic spaces with closed countable sets are countable
kind: implication
hypotheses: [k-analytic, countable-sets-closed]
conclusion: countable
status: lean
lean: TopologyByExample.CompactlyAnalytic.countable_of_countableSetsClosed
---
## Statement

Every [K-analytic](../properties/k-analytic.md) space in which [all countable subsets are
closed](../properties/countable-sets-closed.md) is [countable](../properties/countable.md).

## Proof

Let $(K_f)$ be a family of compact sets as in the definition of K-analytic. Each $f$ has a neighbourhood $V_f$ in Baire space
such that $K_g\subseteq K_f$ for all $g\in V_f$. Otherwise there are a sequence $g_n\to f$ and points
$x_n\in K_{g_n}\setminus K_f$. The set $\{x_n:n\in\mathbb N\}$ is countable, so its complement is an open set containing $K_f$.
Hence it contains $K_{g_n}$ for all large $n$, which is impossible since $x_n\in K_{g_n}$.

Baire space is second countable, so countably many of the sets $V_f$ cover it. The corresponding sets $K_f$ cover the space.
Every compact set $K_f$ is finite: a countably infinite subset $S$ would have an accumulation point $x$ in $K_f$, but
$S\setminus\{x\}$ is closed. So the space is a countable union of finite sets. $\blacksquare$
