---
property: compact-open-homeo-group
value: false
status: lean
lean: TopologyByExample.RadialTopology.BooleanSum.not_compactOpenHomeoGroup
---
We show that inversion is not continuous at the identity in the [compact-open topology](../../../glossary/compact-open-topology.md). Let $x\in X$. Let $A$ be a closed set as in the claim in the proof that the space is [not compact](not-compact.md), for $s=\varnothing$. Since $x\notin A$, the
homeomorphisms $f$ with $f^{-1}(x)\notin A$ would form a neighbourhood of the identity if inversion were continuous. We show that every neighbourhood of the identity contains some $e$ with $e^{-1}(x)\in A$.

Such a neighbourhood contains all homeomorphisms $f$ with $f(K_i)\subseteq U_i$ for $i=1,\dots,l$, where the $K_i$ are compact, the $U_i$ are open and $K_i\subseteq U_i$. The set $C=\{x\}\cup K_1\cup\dots\cup K_l$ is compact. Open sets are open in the product topology, and
[compact sets are closed in it](../results/compact-sets.md). So there is a finite set $s\subseteq I$ with the following property for every $i$.

- If $x\in U_i$, then all points of $X$ that agree with $x$ on $s$ belong to $U_i$.
- If $x\notin U_i$, then no point of $K_i$ agrees with $x$ on $s$.

*The homeomorphism.* By the choice of $A$ there is $y\in A\setminus C$. By the same claim there is $z\in X\setminus(C\cup\{y\})$ that agrees with $x$ on $s$. Let $r\subseteq I$ be a finite set that contains $s$ and the supports of $x,y,z$ and is so large that no point of $C$ agrees with $y$ or with $z$ on $r$. Let
$f$ be the homeomorphism from the proof of the result on [moving a point inside an open set](../results/local-moves.md) for the points $x,y$ and the set $r$. It exchanges $x$ and $y$, maps points that agree with $x$ on $r$ to points that agree with $y$ on $r$, and fixes all points that agree with neither. Let
$g$ be the corresponding homeomorphism for $y,z$ and $r$, and let $e=g\circ f$.

We have $e(y)=g(x)=x$, since $x\in C$ agrees with neither $y$ nor $z$ on $r$. So $e^{-1}(x)=y\in A$.

*$e(K_i)\subseteq U_i$.* Let $u\in K_i$. If $u$ agrees with $x$ on $r$, then $e(u)$ agrees with $z$ on $r$, and so with $x$ on $s$. By the choice of $s$ we have $x\in U_i$ and $e(u)\in U_i$. If $u$ does not agree with $x$ on $r$, then $f(u)=u$ and $g(u)=u$, since $u\in C$ agrees with neither $y$ nor $z$ on $r$. So $e(u)=u\in U_i$.
$\blacksquare$
