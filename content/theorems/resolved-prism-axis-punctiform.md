---
name: 'Uncountably many sites in every subinterval force a punctiform axis'
kind: general
concerns:
  properties: [punctiform, connected, submetrizable]
status: lean
lean: TopologyByExample.LuzinResolution.Axis.punctiform
---
## Statement

Suppose $E\subseteq(-1,1)$ satisfies the
[Luzin condition](luzin-resolution-sites.md) and every nonempty open
subinterval meets $E$ uncountably. The
[midpoint axis](resolved-prism-axis-fixed.md) $A_E$ is
[punctiform](../properties/punctiform.md).

## Proof

Position $\tau$ restricts on every compact $K\subseteq A_E$ to a
continuous injection into the real line. This is an embedding, so $K$
is metrizable. By the [subspace criterion](resolved-prism-subspaces.md)
it meets only countably many of the exceptional fibres.

On the other hand, if $K$ is connected and contains $p_s,p_t$ with
$s<t$, then $\tau[K]$ contains $(s,t)$. In particular $K$ meets the
exceptional fibre above each point of $E\cap(s,t)$, an uncountable
set. Thus no compact connected $K$ contains two points.
$\blacksquare$
