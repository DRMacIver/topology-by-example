---
value: true
status: lean
lean: TopologyByExample.BridgeProfiles.DeletedCorkscrewBalogh.regularSpace
---
## Proof

For a point $x$ in an open set $O$, separate its trace on the starting space from
the complement of $O$ by an open neighbourhood inside a closed neighbourhood. On the starting
space assign values $0$ on the open neighbourhood, $1/2$ on the rest of its closed enlargement,
and $1$ outside. If $x$ lies outside the starting space, use the constant value $1$ there.
At each stage extend the prescribed values continuously on each bridge by Tietze extension,
requiring value $0$ at $x$ and value $1$ off $O$. The inverse image of $(-\infty,1/4)$ is open
and contains $x$. Its closure lies in the closed inverse image of $(-\infty,3/4]$, inside $O$.
These assertions follow on the starting space and on every bridge by the final topology. $\blacksquare$
