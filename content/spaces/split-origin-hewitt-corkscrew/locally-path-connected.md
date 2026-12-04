---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittCorkscrew.locallyPathConnectedSpace
---
We show that every point of $Y$ has a neighbourhood base of path-connected sets.

*Points of $H'$.* Because $H$ is [Hausdorff](../hewitt-condensed-bernstein-niemytzki/t2.md) and [locally path connected](../hewitt-condensed-bernstein-niemytzki/locally-path-connected.md), its open subspace $H' = H \setminus \{p_0\}$ is locally path connected. Since $H'$ is open in $Y$, every point of $H'$ has a neighbourhood base of path-connected sets in $Y$.

*At $p^+$.* Let $O$ be an open neighbourhood of $p^+$ in $Y$, and set $O' = O \setminus \{p^-\}$. Since $Y$ is [Hausdorff](t2.md), $O'$ is open in $Y$ and contains $p^+$, so there is $\varepsilon \in (0, 1/2]$ with $Q^+(\varepsilon) \subseteq O' \cap H'$. Let $C = \{w \in Y : w \text{ is joined to } p^+ \text{ by a path in } O'\}$. Truncating paths shows that $C$ is path connected, and $p^+ \in C \subseteq O' \subseteq O$.

We verify that $C$ is open in $Y$. First, $C \cap H'$ is open in $H'$: for any $z \in C \cap H'$, pick a path-connected neighbourhood $V \subseteq O' \cap H'$ of $z$ in $H'$; every point of $V$ joins to $z$ in $O'$ and therefore lies in $C$. Second, $p^- \notin C$ because $p^- \notin O'$. Third, $Q^+(\varepsilon) \subseteq C \cap H'$: given $z = \varphi(x, 2 + y) \in Q^+(\varepsilon)$ with $0 < x, y < \varepsilon$, define $\gamma : I \to O'$ by $\gamma(0) = p^+$ and $\gamma(t) = \varphi(tx, 2 + ty)$ for $t \in (0, 1]$. On $(0, 1]$, $\gamma$ is continuous because $\varphi$ is continuous into $H'$; at $t = 0$, every open neighbourhood $W$ of $p^+$ contains $Q^+(\delta)$ for some $\delta \in (0, 1/2]$, and $0 < t < \min(\delta/x, \delta/y)$ implies $\gamma(t) \in Q^+(\delta) \subseteq W$. Thus $\gamma$ is a path in $O'$ from $p^+$ to $z$, so $z \in C$. Hence $C$ is an open path-connected neighbourhood of $p^+$ contained in $O$.

*At $p^-$.* Replacing $O'$ by $O \setminus \{p^+\}$, $Q^+(\varepsilon)$ by $Q^-(\varepsilon)$, and $\gamma(t)$ by $\varphi(tx, 2 - ty)$ gives an open path-connected neighbourhood of $p^-$ contained in $O$. $\blacksquare$
