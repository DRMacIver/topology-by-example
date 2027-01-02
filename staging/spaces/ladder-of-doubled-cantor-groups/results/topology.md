---
name: Neighbourhoods of the added points
order: 1
status: lean
lean: TopologyByExample.RigidLadder.topology
---
## Statement

For a countable limit ordinal $\delta$ and $m\in\mathbb N$ let $E_{\delta,m}$ consist of $z_\delta$ and the copies of $A_n$ in $S_{a_\delta(n)}$ for $n\ge m$.

1. Each $S_\alpha$ is open and compact and has its original topology. Two different sets $S_\alpha$ are disjoint.
2. The sets $E_{\delta,m}$ with $m\in\mathbb N$ are open and closed and form a neighbourhood base at $z_\delta$.
3. Let $e\colon A_0^*\to E_{\delta,0}$ map $b$ to $z_\delta$ and each point of $A_n$ to its copy in $S_{a_\delta(n)}$. This is a homeomorphism.
4. Every compact subset of $Z$ contains only finitely many of the points $z_\delta$ and meets only countably many of the sets $S_\alpha$. So the indices of its points are bounded by a countable ordinal.

## Proof

*Ladders.* Let $\beta$ be a countable ordinal. Then $a_\delta(n)\neq\beta$ for all large $n$. Let $\delta\neq\varepsilon$ be countable limit ordinals. Then there is an $m$ with $a_\delta(n)\neq a_\varepsilon(k)$ for all $n\ge m$ and all $k$. Indeed, for $\varepsilon<\delta$ choose $m$ with $a_\delta(m)>\varepsilon$. For $\delta<\varepsilon$ only finitely many $a_\varepsilon(k)$ are less than $\delta$, and the sequence $a_\delta$ avoids
each of them from some index on.

*The sets $S_\alpha$ and $E_{\delta,m}$ are open and closed.* They are open by the definition. An open subset of $S_\alpha$ in its original topology is open in $Z$, because it contains no $z_\delta$, and $O\cap S_\alpha$ is open in $S_\alpha$ for every open set $O\subseteq Z$. So $S_\alpha$ has its original topology, and it is [compact](../../cantor-group-with-rigid-subgroup-doubled/compact.md). The complement of $S_\alpha$ is open, because for each $\delta$ we have $a_\delta(n)\neq\alpha$ for all large $n$. The set $E_{\delta,m}$ meets each $S_\alpha$ in an open and closed subset, which is a copy of some $A_n$ or empty. For $\varepsilon\ne\delta$ we have $a_\varepsilon(n)\ne a_\delta(k)$ for all large $n$ and all $k$. So the
complement of $E_{\delta,m}$ is open. By definition every open set that contains $z_\delta$ contains some $E_{\delta,m}$.

*The map $e$.* It is bijective. It is a homeomorphism from the open set $A_n$ onto an open set for each $n$, and it maps the basic neighbourhood $A_m^*$ of $b$ onto $E_{\delta,m}$ for all $m$. So it is a homeomorphism.

*Compact sets.* The open sets $S_\alpha$ and $E_{\delta,0}$ cover $Z$. Each of them contains at most one of the points $z_\delta$ and meets only countably many $S_\alpha$. $\blacksquare$
