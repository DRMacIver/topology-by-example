---
value: true
status: lean
lean: TopologyByExample.BetaReflectionTree.zeroDimensionalSpace
---
By [homogeneity](homogeneous.md) it is enough to find small clopen neighbourhoods of the empty
word. Let $W$ be an open set containing $\varnothing$. For a nonempty word $zt$ with $t\in W$, the set
$\{x:x\cdot zt\in W\}$ is open and contains $z$, because $z\cdot zt=t$. Choose a clopen subset
$V(zt)$ of it containing $z$. For the other nonempty words put $V(zt)=K$.

Define $U$ recursively. It contains $\varnothing$ and no word of length one, and $xzt\in U$ if
$t\in U$ and $x\in V(zt)$. By induction on length $U\subseteq W$: if $t\in W$ and $x\in V(zt)$
with $x\ne z$, then $xzt=x\cdot zt\in W$. For a word $w$ the set $\{x:x\cdot w\in U\}$ is empty
unless $w=zt$ with $t\in U$, and then it is $V(zt)$. So it is always clopen, and $U$ is clopen. $\blacksquare$
