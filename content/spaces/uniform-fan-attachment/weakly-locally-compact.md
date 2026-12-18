---
value: false
status: lean
lean: TopologyByExample.UltrafilterAttachment.uniform_not_weaklyLocallyCompactSpace
---
Fix $a_0\in A$ and let $\pi\colon X\to A$ be the identity on $A$ and the constant map with value $a_0$ on $D$.
The open subsets of the subspace $A$ are the empty set and the members of $\mathcal F$. The map $\pi$ is continuous:
if $V\subseteq A$ is open and nonempty then $\pi^{-1}(V)$ is $V$ or $V\cup D$, whose trace on $D$ is open in $D$ and
whose trace on $A$ is $V\in\mathcal F$. So $\pi$ is a continuous surjection of $X$ onto $A$.

Every compact subset $C$ of $A$ is finite. Otherwise choose distinct $c_0,c_1,\dots\in C$. The sets
$W_k=A\setminus\{c_j:j\ne k\}$ are cocountable and so open in $A$; they cover $C$, but a finite subfamily
$W_{k_1},\dots,W_{k_m}$ omits every $c_j$ with $j\notin\{k_1,\dots,k_m\}$. Consequently, if $C\subseteq X$ is
compact then $\pi(C)$ is a compact subset of $A$, hence finite, and so $C\cap A\subseteq\pi(C)$ is finite.

Let $a\in A$ and suppose $C$ is a compact neighbourhood of $a$. It contains an open set $U\ni a$, and
$U\cap A\in\mathcal F$ by the definition of the topology. Every member of $\mathcal F$ is uncountable, since the
complement in $A$ of a countable set is cocountable and so lies in $\mathcal F$. But $C\cap A$ is finite. This
contradiction shows that no point of $A$ has a compact neighbourhood. $\blacksquare$
