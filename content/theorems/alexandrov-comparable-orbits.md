---
name: The compact-open topology on homeomorphisms of an Alexandrov space
kind: general
concerns:
  properties: [alexandrov, compact-open-homeo-group]
status: lean
lean: TopologyByExample.compactOpen_of_comparable_orbits
---
## Statement

Let $X$ be [Alexandrov](../properties/alexandrov.md). Suppose that for each
homeomorphism $h$ of $X$, whenever $h(x)$ belongs to the least open
neighbourhood $V_x$ of $x$, one has $x\in V_{h(x)}$. Then $X$ has a
[compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).

## Proof

The least open neighbourhood of any point is compact, since one member
of any open cover contains the point and thus covers the neighbourhood.
These compact neighbourhoods give continuity of composition. Indeed,
suppose $g(f(K))\subseteq U$ with $K$ compact and $U$ open.
Cover $f(K)$ by finitely many least open neighbourhoods inside
$g^{-1}(U)$. Their union $V$ is compact and open, so the conditions
$f'(K)\subseteq V$ and $g'(V)\subseteq U$ give the required neighbourhoods.

For inversion, suppose $f^{-1}(x)\in U$. The condition
$g(f^{-1}(x))\in V_x$ gives an open neighbourhood of $f$.
Applying the hypothesis to $g\circ f^{-1}$ shows that $x$ belongs to
every open set containing $g(f^{-1}(x))$, in particular to $g(U)$.
Consequently $g^{-1}(V_x)\subseteq U$. For a compact set $K$ with
$f^{-1}(K)\subseteq U$, finitely many such $V_x$ with $x\in K$ cover
$K$. Intersecting the corresponding neighbourhoods of $f$ proves
continuity of inversion. $\blacksquare$
