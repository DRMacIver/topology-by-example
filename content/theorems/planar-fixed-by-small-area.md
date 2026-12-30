---
name: 'An area criterion for fixed points of Lipschitz maps on plane continua'
kind: general
concerns:
  properties: [continuum-space, connected, fixed-point-property]
status: lean
lean: TopologyByExample.PlanarLipschitz.fixed_lipschitz
---
## Statement

Suppose $K\subseteq\mathbb C$ is a nonempty
[continuum](../properties/continuum-space.md) whose complement is
[connected](../properties/connected.md). Write $U_\delta$ for its
open $\delta$-neighbourhood and $|S|$ for planar area. If
$$
 \liminf_{\delta\downarrow0}
 \frac{|U_\delta\setminus K|}{\delta\log(1/\delta)}=0,
$$
then every Lipschitz self-map of $K$ has a fixed point.

## Proof

A fixed-point-free Lipschitz map would give a
[strictly positive lower limit](planar-logarithmic-area.md).
$\blacksquare$
