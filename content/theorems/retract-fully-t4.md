---
name: Continuous retracts of fully T₄ spaces are fully T₄
kind: general
status: lean
lean: TopologyByExample.fullyT4Space_of_retract
concerns:
  properties: [fully-t4]
---
## Statement

Let $e : X \to Y$ and $r : Y \to X$ be continuous maps with
$r \circ e = \mathrm{id}_X$. If $Y$ is [fully T₄](../properties/fully-t4.md),
then $X$ is fully T₄.

## Proof

Let $\mathcal{U}$ be an open cover of $X$. Then
$\{r^{-1}(U) : U \in \mathcal{U}\}$ is an open cover of $Y$, so because $Y$ is
fully T₄ it admits an open point-star refinement $\mathcal{V}$. The family
$\mathcal{W} = \{e^{-1}(V) : V \in \mathcal{V}\}$ is an open cover of $X$.

Given $x \in X$, the point-star condition for $\mathcal{V}$ at $e(x)$ supplies
some $U \in \mathcal{U}$ such that every $V \in \mathcal{V}$ containing $e(x)$
satisfies $V \subseteq r^{-1}(U)$. If $W = e^{-1}(V) \in \mathcal{W}$ contains
$x$, then $e(x) \in V$, so $V \subseteq r^{-1}(U)$; for every $z \in W$ we
therefore have $e(z) \in r^{-1}(U)$, hence $z = r(e(z)) \in U$. Thus the union
of all members of $\mathcal{W}$ containing $x$ is contained in $U$, so
$\mathcal{W}$ is an open point-star refinement of $\mathcal{U}$. Hence $X$ is
fully T₄. $\blacksquare$
