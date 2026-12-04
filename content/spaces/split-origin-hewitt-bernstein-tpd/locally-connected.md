---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittBernsteinTPD.locallyConnectedSpace
---
Every point of $H'$ has a neighbourhood base of connected open sets in $Y$: $H'$ is open in the [locally connected](../hewitt-bernstein-tpd/locally-connected.md) space $H$, hence locally connected, and embeds as an open subspace of $Y$.

Now let $O \subseteq Y$ be an open neighbourhood of $p^+$. Because $Y$ is [Hausdorff](t2.md), $O' = O \setminus \{p^-\}$ is an open neighbourhood of $p^+$ contained in $O$. Choose $\varepsilon \in (0, 1/2]$ such that $Q^+(\varepsilon) \subseteq O' \cap H'$, and let $C$ be the connected component of $p^+$ in $O'$.

The open rectangle $R^+(\varepsilon) = (x_0, x_0 + \varepsilon) \times (y_0, y_0 + \varepsilon)$ is open, convex, and contained in the open upper half-plane, so its intersection with $B$ is connected. Hence $Q^+(\varepsilon) = \varphi(B \cap R^+(\varepsilon))$ is a connected subset of $O'$. Every open neighbourhood of $p^+$ in $Y$ contains $Q^+(\delta)$ for some $\delta \in (0, 1/2]$, which meets $Q^+(\varepsilon)$ inside $Q^+(\min(\delta, \varepsilon)) \ne \emptyset$; thus $p^+ \in \overline{Q^+(\varepsilon)}$. Consequently $\{p^+\} \cup Q^+(\varepsilon)$ is a connected subset of $O'$ containing $p^+$, so $Q^+(\varepsilon) \subseteq C$.

We check that $C$ is open in $Y$:
1. $C \cap H'$ is open in $H'$: for any $z \in C \cap H'$, local connectedness of $H'$ gives an open connected neighbourhood $V \subseteq O' \cap H'$ of $z$; since $V$ is connected in $O'$ and meets $C$ at $z$, we have $V \subseteq C \cap H'$.
2. $p^+ \in C$ and $Q^+(\varepsilon) \subseteq C \cap H'$.
3. $p^- \notin C$ because $C \subseteq O' = O \setminus \{p^-\}$.

Thus $C$ is a connected open neighbourhood of $p^+$ contained in $O$. The exact same argument using $O \setminus \{p^+\}$ and $Q^-(\varepsilon)$ (using $y_0 - \varepsilon > 1/2 > 0$ since $\varepsilon \le 1/2$ and $y_0 > 1$) produces a connected open neighbourhood of $p^-$ inside any open neighbourhood of $p^-$. Hence $Y$ is locally connected. $\blacksquare$
