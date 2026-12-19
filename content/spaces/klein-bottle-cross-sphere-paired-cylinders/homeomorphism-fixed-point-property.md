---
value: false
status: lean
lean: TopologyByExample.CWGadgetVariants.KleinSpherePaired.hfpp
---
Let $v$ be the sphere coordinate of $a$. Choose a unit vector perpendicular to $v$ as axis and let $R_s$ be rotation through $(1-s)\pi$ about this axis. Let $g_s$ act by $-R_s$ on the sphere and by the identity on the other factors. Then $g_0$ fixes $a$ and $g_1$ is fixed-point-free.

On the prism take $(x,t)\mapsto(g_{1-|2t-1|}(x),1-t)$. This is a homeomorphism since its inverse uses $g_s^{-1}$, acting by $-R_s^{-1}$ on the sphere, and the same height reversal. It swaps the marked points, so extends by exchanging the two cylinders. A fixed point would have height $1/2$, where $g_1$ acts. $\blacksquare$
