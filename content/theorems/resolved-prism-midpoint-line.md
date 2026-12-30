---
name: 'Intervals on the midpoint axis are connected'
kind: general
concerns:
  properties: [connected, locally-connected]
status: lean
lean: TopologyByExample.LuzinResolution.Midpoint.connected
---
## Statement

Let $E\subseteq[-1,1]$ satisfy the
[Luzin condition](luzin-resolution-sites.md).
Write $p_t$ for the unique point in the
[midpoint section](resolved-prism-midpoint-section.md)
above $(t,0,0)$. For every interval $J\subseteq[-1,1]$
the set $A(J)=\{p_t:t\in J\}$ is connected whenever it is nonempty.
The set $A([-1,1])$ is called the **midpoint axis**.

## Proof

It suffices to treat closed intervals, since any two points
of $A(J)$ lie on the part over the closed interval between
their positions.

Suppose a closed interval gave a separation of $A(J)$.
Projection to the $t$ coordinate is a continuous bijection,
so the two relatively clopen pieces give a partition $P,Q$ of
$J$. At each $x\notin E$ the lift $t\mapsto p_t$ is continuous.
Thus the common boundary $\overline P\cap\overline Q$ is
contained in $E$.

At every ordinary position the same continuity shows that
either piece approaches each of its points from both available
directions. At $x\in E$ the extra coordinate to control is
$z_x$. Its value at $p_x$ is zero, and
$$
z_x(p_t)=\sin(1/(t-x)) \qquad (t\ne x).
$$
This has zeros arbitrarily close to $x$ on either side.
Thus every relative neighbourhood of $p_x$ also contains points
on both available sides. The
[interval partition lemma](luzin-interval-partitions.md)
now contradicts containment of the common boundary in $E$.
$\blacksquare$
