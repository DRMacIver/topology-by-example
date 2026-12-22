---
name: Compact-open inversion under local Hausdorffness
kind: implication
hypotheses: [locally-compact, locally-connected, locally-hausdorff]
conclusion: compact-open-homeo-group
status: lean
lean: TopologyByExample.compactOpen_of_locallyHausdorff
---
## Statement

Every [locally compact](../properties/locally-compact.md),
[locally connected](../properties/locally-connected.md),
[locally Hausdorff](../properties/locally-hausdorff.md) space $X$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

Composition is continuous by local compactness. Indeed, suppose
$g(f(K))\subseteq U$ for $K$ compact and $U$ open. Cover $f(K)$
by the interiors of finitely many compact neighbourhoods contained
in $g^{-1}(U)$ and let $C$ be their union. Then the conditions
$f'(K)\subseteq\operatorname{int} C$ and $g'(C)\subseteq U$ give the
required neighbourhoods of $f$ and $g$.

For inversion, fix $f,x$ with $p=f^{-1}(x)$ in an open set $U$.
Choose an open Hausdorff neighbourhood $H$ of $x$, then a compact
neighbourhood $K$ of $p$ inside $U\cap f^{-1}(H)$. Choose a compact
neighbourhood $J$ of $x$ inside $f(\operatorname{int} K)$ and
a connected open neighbourhood $V$ of $x$ inside $J$.

Impose the following conditions on a homeomorphism $g$.
$$
g(K)\subseteq H,\qquad
g(K\setminus\operatorname{int} K)\subseteq H\setminus J,\qquad
g(p)\in V.
$$
These conditions hold for $f$ and define an open neighbourhood
of it. Indeed $K\setminus\operatorname{int} K$ is compact and $J$
is closed in $H$ by Hausdorffness.

Now $V\cap g(K)=V\cap g(\operatorname{int} K)$ is open in $V$.
It is also closed in $V$, since $g(K)$ is compact in $H$.
It contains $g(p)$, so connectedness gives $V\subseteq g(K)$.
Thus $g^{-1}(V)\subseteq K\subseteq U$.
For a compact set of points $x$ with $f^{-1}(x)\in U$, take a
finite subcover by these $V$ and intersect the corresponding
neighbourhoods of $f$. This proves continuity of inversion.
$\blacksquare$
