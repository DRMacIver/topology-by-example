---
property: strongly-locally-homogeneous
value: true
status: lean
lean: TopologyByExample.AlmostDisjointMotion.MotionSpace.stronglyLocallyHomogeneousSpace
---
Let $W$ be open and $x\in W$. There are a small set $C$ and a thin set $A\subseteq E$ with $X\setminus W\subseteq C\cup A$ and $x\notin C\cup A$. The set $V=X\setminus(C\cup A)$ is open, and $x\in V\subseteq W$.

Let $a,b\in V$. By property 3 of [the system and the reserved set](../results/system.md) there is $g\in G$ with $ga=b$ that fixes all points of $C$ and of $E\setminus\{a,b\}$. Since $a,b\notin A$, it fixes all points of $C\cup A=X\setminus V$. It is a
[homeomorphism](../results/compact-sets-and-homeomorphisms.md). $\blacksquare$
