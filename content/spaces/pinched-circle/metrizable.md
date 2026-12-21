---
value: true
status: lean
lean: TopologyByExample.EarringTorus.PinchedCircle.metrizable
---
Put $u(t)=(t(1-t),t^2(1-t))$ and take $o=0$ in the planar earring.
Map the three summands continuously into $S^1\times\mathbb R^5$ by
$$
y\mapsto(y,0,0,0),\quad
(r,t)\mapsto(a(t),r,ru(t),0),\quad
(t,z)\mapsto(a(t),1,u(t),(1-t)z).
$$
The first coordinate determines $t$ up to the two ends, which
coincide on the collar. The second coordinate gives the height.
For $t<1$ the last vector recovers $z$ on the earring, while at
$t=1$ it vanishes, giving the same point as $d(0,o)$. Thus the
induced map is injective. It is an embedding by
[compactness](compact.md) and the target is metrizable. $\blacksquare$
