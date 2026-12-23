---
property: countable-tightness
when: [fixed-limit]
value: false
status: lean
lean: TopologyByExample.LayeredPairing.value_not_tight
---
Let $A$ and $x$ be as in the condition. The points of $A\cup\{x\}$ are orbits with one point. As $x$ has the least label, a neighbourhood of the orbit $\{x\}$ contains $U^*$ for some open set $U\subseteq X$ with $x\in U$. So it contains an orbit $\{y\}$ with $y\in A$. Hence $\{x\}$ lies in the closure of $\{\{y\}:y\in A\}$. Let $C\subseteq A$ be countable. Then $X\setminus\overline C$ is an open set that contains $x$, and $(X\setminus\overline C)^*$ is a neighbourhood of $\{x\}$ that contains no orbit $\{y\}$ with $y\in C$. $\blacksquare$
