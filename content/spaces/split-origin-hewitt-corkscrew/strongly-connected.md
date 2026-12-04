---
value: true
status: lean
lean: TopologyByExample.SplitOriginHewittCorkscrew.stronglyConnectedSpace
---
We show first that $H'$ is strongly connected and then that $H'$ is dense in $Y$.

*Strong connectedness of $H'$.* Let $g : H' \to \mathbb{R}$ be continuous and let $u, v \in H'$. For any $a, b \in H'$ with $i = \Gamma^{-1}(a, b) \ne 0$, the image of $c_i : T \to H$ avoids $p_0$: its ends map to $a, b \ne p_0$, and its ordinary points have first coordinate $i \ne 0$. Hence $g \circ c_i : T \to \mathbb{R}$ is continuous, so $g(a) = g(b)$ because every continuous real-valued function on the Bernstein–Niemytzki corkscrew [takes the same value at both ends](../bernstein-niemytzki-corkscrew/results/ideal-values.md). If $\Gamma^{-1}(u, v) = 0$, choose $r \in \mathbb{R}$ different from $0$ and from the first coordinates of $u$ and $v$, and set $w = (r, 0, (0, 0)) \in H'$. Then $\Gamma^{-1}(u, w) \ne 0$ and $\Gamma^{-1}(w, v) \ne 0$, giving $g(u) = g(w) = g(v)$. Thus $H'$ is strongly connected.

*Density of $H'$ in $Y$.* Every open neighbourhood $U$ of $p^+$ contains $Q^+(\varepsilon)$ for some $\varepsilon \in (0, 1/2]$, which contains $\varphi(\varepsilon/2, 2 + \varepsilon/2) \in H'$. Similarly, every open neighbourhood of $p^-$ contains $\varphi(\varepsilon/2, 2 - \varepsilon/2) \in H'$. Hence $H'$ is dense in $Y$.

Now let $f : Y \to \mathbb{R}$ be continuous. Its restriction to $H'$ is constant, equal to some $c \in \mathbb{R}$. Because $H'$ is dense in $Y$ and $\mathbb{R}$ is Hausdorff, $f$ equals the constant function $c$ on all of $Y$. $\blacksquare$
