---
name: Finite powers of $k$-cascade countably compact Hausdorff topological groups are countably compact
kind: general
status: lean
lean: TopologyByExample.CascadeCountablyCompact.countablyCompactSpace_fin_pow_of_kCascade
concerns:
  properties: [t2, countably-compact, admits-topological-group-structure]
  operators: [product]
references:
- {source: rodrigues-szeptycki-tomita-2026-cascade, locator: "Theorem 4.1"}
---
## Statement

Let $G$ be a [Hausdorff](../properties/t2.md) topological group and let $k \ge 1$ be a positive integer. If $G$ is *$k$-cascade countably compact*—meaning that every function $h : [\mathbb{N}]^k \to G$ has a $[\mathbb{N}]^k$-cascade $p$-limit point in $G$ for some free ultrafilter $p$ on $\mathbb{N}$—then the finite power $G^k$ is [countably compact](../properties/countably-compact.md).

## Proof

First, we show by induction on $k \ge 1$ that for any infinite $M \subseteq \mathbb{N}$, any free ultrafilter $p$ on $\mathbb{N}$ with $M \in p$, and any functions $f_0, \dots, f_{k-1} : \mathbb{N} \to G$, if $y \in G$ is a $[M]^k$-cascade $p$-limit of
$$h(\{n_0 < \dots < n_{k-1}\}) = f_0(n_0) \cdots f_{k-1}(n_{k-1}),$$
then there exist $w_0, \dots, w_{k-1} \in G$ such that each $w_i$ is the $p$-limit of $f_i$ and $y = w_0 \cdots w_{k-1}$.

For $k = 1$, $h(\{n\}) = f_0(n)$ on a set $A \in p$, so $w_0 = y$ is the $p$-limit of $f_0$. For $k + 1 \ge 2$, the cascade limit supplies $A \in p$ with $A \subseteq M$ and points $z_n \in G$ ($n \in A$) converging to $y$ along $p$ such that each $z_n$ is a $[M \cap (n, \infty)]^k$-cascade $p$-limit of $s \mapsto f_0(n) \cdot h'(s)$, where $h'$ is the ordered product of $f_1, \dots, f_k$. Continuity of left multiplication by $f_0(n)^{-1}$ makes $f_0(n)^{-1} z_n$ a $[M \cap (n, \infty)]^k$-cascade $p$-limit of $h'$. Because $p$ is free, $M \cap (n, \infty) \in p$, so the inductive hypothesis yields $p$-limits $w_1^n, \dots, w_k^n$ of $f_1, \dots, f_k$ with $f_0(n)^{-1} z_n = w_1^n \cdots w_k^n$. Since $G$ is Hausdorff, $p$-limits are unique, so each $w_i = w_i^n$ is independent of $n \in A$. Putting $W = w_1 \cdots w_k$ gives $f_0(n) = z_n W^{-1}$ for all $n \in A$; continuity of right multiplication by $W^{-1}$ then shows that $w_0 = y W^{-1}$ is the $p$-limit of $f_0$, and $y = w_0 w_1 \cdots w_k$.

Now let $s : \mathbb{N} \to G^k$ be any sequence with coordinate functions $f_0, \dots, f_{k-1}$. Applying $k$-cascade countable compactness to the ordered product $h$ of $f_0, \dots, f_{k-1}$ yields a free ultrafilter $p$ on $\mathbb{N}$ and a $[\mathbb{N}]^k$-cascade $p$-limit $y \in G$. By the decomposition above, each $f_i$ has a $p$-limit $w_i \in G$, so $(w_0, \dots, w_{k-1})$ is the $p$-limit (and hence a cluster point) of $s$ in $G^k$. Therefore $G^k$ is countably compact. $\blacksquare$
