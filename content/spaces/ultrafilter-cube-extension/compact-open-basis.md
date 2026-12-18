---
value: true
status: lean
lean: TopologyByExample.UltrafilterCubeExtension.prespectralSpace
---
## Proof

We find, at each point of $X$, a base of neighbourhoods that are compact and open.

*Points of $Y$.* The cube $Y$ is open in $X$, and it is a compact zero-dimensional Hausdorff space,
so each point of $Y$ has a base of neighbourhoods that are open and closed in $Y$. Such a set is
compact, being closed in $Y$, and open in $X$, because $Y$ is open in $X$.

*The added points.* Fix $p \in P$. The face $K_p$ is nonempty: its defining equations fix distinct
coordinates, each to a single value. It is closed in $Y$, hence compact. Let
$\{a_p\} \cup (V' \setminus K_p)$ be a basic neighbourhood of $a_p$, with $V'$ open in $Y$ and
$K_p \subseteq V'$. Each point of $K_p$ has a neighbourhood that is open and closed in $Y$ and
contained in $V'$; finitely many of these cover $K_p$, and their union $V$ is open and closed in
$Y$, with $K_p \subseteq V \subseteq V'$.

Let $\varphi \colon Y \to X$ send every point of $K_p$ to $a_p$ and fix every other point. It is
continuous. Let $U$ be open in $X$. If $a_p \in U$, there is an open $V_0 \supseteq K_p$ of $Y$ with
$V_0 \setminus K_p \subseteq U$, and $\varphi^{-1}(U) = (U \cap Y) \cup K_p = (U \cap Y) \cup V_0$,
which is open in $Y$. If $a_p \notin U$, then $\varphi^{-1}(U) = (U \cap Y) \setminus K_p$, which is
open because $K_p$ is closed.

The set $V$ is compact, being closed in $Y$, so $\varphi(V) = \{a_p\} \cup (V \setminus K_p)$ is
compact; here $a_p$ is in the image because $K_p$ is nonempty. This set is a basic neighbourhood of
$a_p$, and its other points lie in the open set $V \setminus K_p$ of $Y$, which is open in $X$; so
it is open in $X$. It lies inside $\{a_p\} \cup (V' \setminus K_p)$. $\blacksquare$
