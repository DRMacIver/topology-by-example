---
value: true
status: lean
lean: TopologyByExample.Spaces.RealLayeredSpace.refined_unique
---
For points $x,y$, write $x\preceq y$ when every open neighbourhood
of $x$ contains all but finitely many points of some open neighbourhood
of $y$. If $x\le y$ in the original order, every neighbourhood of $x$
contains all but finitely many points of $\uparrow y$, so $x\preceq y$.

Conversely, suppose $x\not\le y$. The intersection of $\uparrow x$
with the level of $y$ is empty or a ray $[a,\infty)$ starting strictly above
$y$. Thus $\uparrow y\setminus\uparrow x$ contains a real interval
of positive length on this level. Every neighbourhood of $y$ contains
infinitely many points of this interval, so $x\not\preceq y$.

Hence every homeomorphism preserves the original order in both
directions. Conversely, an order automorphism preserves basic neighbourhoods
with finite deletions. The [original action](../real-layered-space/uniquely-homogeneous.md)
is sharply transitive and consists of translations. $\blacksquare$
