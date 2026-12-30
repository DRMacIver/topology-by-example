---
name: 'A family of connected punctiform spaces whose only self-maps clamp to intervals'
kind: general
axioms: [ch]
concerns:
  properties: [connected, punctiform, rigid, fixed-point-property, strongly-choquet, submetrizable]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.incomparable
---
## Statement

Assume the [continuum hypothesis](../axioms/ch.md). There are
$2^{\mathfrak c}$ connected punctiform, strongly Choquet,
submetrizable spaces $A_i$ such that every continuous map between
different members is constant.

Each $A_i$ is a [midpoint axis](resolved-prism-axis-fixed.md)
with positions in $[-1,1]$. Its continuous self-maps are exactly
the maps
$$
p_t\longmapsto p_{\max(a,\min(b,t))},\qquad -1\le a\le b\le 1.
$$
Thus every continuous self-map is a retraction onto a closed interval of
positions, allowing a singleton. In particular each space is
[rigid](../properties/rigid.md). Each also has the
[fixed-point property](../properties/fixed-point-property.md).

## Proof

Use the [family of sites](luzin-midpoint-axis-family.md) and put
$A_i=A_{E_i}$. The [fixed-point theorem for these axes](resolved-prism-axis-fixed.md)
and the [punctiform criterion](resolved-prism-axis-punctiform.md)
give the stated topological properties.

Given a continuous $f:A_i\to A_j$, precompose with the
[position-preserving map](resolved-prism-axis-hits.md) $A_L\to A_i$
and take the position of the output. Denote the resulting continuous
real function by $g$. In each nonempty open $U\subseteq(-1,1)$ the
choice of sites gives uncountably many candidate values $y\in E_j\cap U$.
Discard those hit by $f$ at ordinary source positions. Only
[countably many](resolved-prism-axis-hits.md) are discarded.

For any remaining $y$, the second condition on the family says that
$f(p_t)=p_y$ is impossible for $t\ne y$. Indeed, such a hit would
also occur at some position outside $E_i$. If $i\ne j$, then $y$ itself
is outside $E_i$, ruling out a hit even at $t=y$.

When $i\ne j$ the image therefore misses a position in each open
subinterval. Connectedness forces it to be a singleton.

For a self-map, write $f(p_t)=p_{u(t)}$. Suppose $s<t$ and
$u(s)\ne u(t)$. The [interval over $[s,t]$ is connected](resolved-prism-midpoint-line.md),
so every value between $u(s)$ and $u(t)$ is attained there.
If either endpoint value lay outside $[s,t]$, a whole open
subinterval of values would have preimages at different positions.
This contradicts the preceding argument. Thus both values lie in
$[s,t]$.

Put $a=u(-1)$ and $b=u(1)$. Comparing $t$ with the endpoints gives
$$
u(t)=a\ \text{or}\ \max(a,u(t))\le t,\qquad
u(t)=b\ \text{or}\ t\le\min(b,u(t)).
$$
If $b<a$, a point strictly between them would have to map to both.
Hence $a\le b$. The two alternatives now force the stated formula
below $a$, above $b$, and throughout $[a,b]$.

Conversely, each such map is continuous by pasting constants and
the identity on three closed subsets defined by position.
These maps fix their images, so only the identity is surjective.
$\blacksquare$
