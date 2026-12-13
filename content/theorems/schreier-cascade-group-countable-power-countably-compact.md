---
name: Countable powers of Schreier-cascade countably compact Hausdorff topological groups are countably compact
kind: general
status: lean
lean: TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_nat_pow_of_schreierCascade
concerns:
  properties: [t2, countably-compact, admits-topological-group-structure]
  operators: [product]
references:
- {source: rodrigues-szeptycki-tomita-2026-cascade, locator: "Corollary 4.2"}
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md) topological group. If $G$ is *Schreier-cascade countably compact*—meaning that every function on the Schreier barrier $\mathcal{S} = \{\{m\} \cup s : m \in \mathbb{N},\; s \subseteq (m, \infty),\; |s| = m\}$ into $G$ has an $\mathcal{S}$-cascade $p$-limit point for some free ultrafilter $p$ on $\mathbb{N}$—then the countable power $G^{\mathbb{N}}$ is [countably compact](../properties/countably-compact.md).

## Proof

Let $s : \mathbb{N} \to G^{\mathbb{N}}$ be a sequence with coordinate functions $f_i(n) = s(n)(i)$. Define $h : \mathcal{S} \to G$ by setting $h(\{0\}) = 1_G$ and, for $m \ge 1$ and $m < n_0 < \dots < n_{m-1}$,
$$h(\{m, n_0, \dots, n_{m-1}\}) = f_0(n_0) f_1(n_1) \cdots f_{m-1}(n_{m-1}).$$
By Schreier-cascade countable compactness, there exist a free ultrafilter $p$ on $\mathbb{N}$, a set $A \in p$, and points $z_m \in G$ ($m \in A$) such that each $z_m$ is a $[(m, \infty)]^m$-cascade $p$-limit of $t \mapsto h(\{m\} \cup t)$.

For each $i \in \mathbb{N}$, since $p$ is free we have $(i, \infty) \in p$, so we may choose $m \in A$ with $m > i$ (in particular $m \ge 1$). Applying the [finite-power cascade decomposition](k-cascade-group-finite-powers-countably-compact.md) at $m$ yields a $p$-limit $w_i \in G$ of $f_i$. Because product convergence is coordinatewise, $(w_i)_{i \in \mathbb{N}}$ is the $p$-limit—and hence a cluster point—of $s$ in $G^{\mathbb{N}}$. Thus $G^{\mathbb{N}}$ is countably compact. $\blacksquare$
