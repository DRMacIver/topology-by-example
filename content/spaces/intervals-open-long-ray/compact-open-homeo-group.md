---
value: true
status: lean
lean: TopologyByExample.IntervalLongRay.compactOpenHomeoGroup
---
We show that the compact-open topology on the group $G$ of homeomorphisms is the topology of pointwise
convergence for the discrete topology on $X$, and that this makes $G$ a topological group.

*For all $F\in G$ and $A\in X$ the set $\{F'\in G:F'(A)=F(A)\}$ is a neighbourhood of $F$.* For
$C\in X$ the set $\{F'\in G:F'(C)\le F(C)\}$ consists of the homeomorphisms that map the compact set $\{C\}$
into the open set ${\downarrow}F(C)$, so it is open. Let $A=[a,b]$, choose $d<a$ and $c>b$, and consider the
$F'\in G$ with
$$
F'(C)\le F(C)\quad\text{for}\quad C=[a,b],\ [d,a],\ [b,c].
$$
For such $F'$ the homeomorphism $F^{-1}F'$ is [induced by an order automorphism $e$ of
$M$](results/automorphisms.md), and it maps each of the three intervals into itself. The first inclusion gives
$e(a)\ge a$ and $e(b)\le b$, the second gives $e(a)\le a$, and the third gives $e(b)\ge b$. So $e$ fixes $a$ and
$b$, and $F'(A)=F(A)$.

*These sets generate the topology.* Let $K\subseteq X$ be compact, $U\subseteq X$ open and $F(K)\subseteq U$.
Finitely many of the sets ${\downarrow}A$ with $A\in K$ cover $K$, say those for $A_1,\dots,A_n$. Suppose that
$F'(A_i)=F(A_i)$ for all $i$. Every $C\in K$ satisfies $C\le A_i$ for some $i$, so $F'(C)\le F'(A_i)=F(A_i)\in U$ and
$F'(C)\in U$. So $F'(K)\subseteq U$.

*Composition and inversion are continuous.* If $F'(A)=F(A)$ and $H'(F(A))=H(F(A))$, then
$H'F'(A)=HF(A)$. If $F'(F^{-1}(A))=A$, then $F'^{-1}(A)=F^{-1}(A)$. $\blacksquare$
