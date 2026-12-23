---
value: true
status: lean
lean: TopologyByExample.SmallDenseCube.countablyTightSpace
---
Give $C$ the product topology, in which it is compact. Each point of $D$ depends on finitely many values of its argument, so it is a continuous function on $C$.

Let $f$ lie in the closure of $A\subseteq D$, and let $n\in\mathbb N$. For $g\in A$ the set $O_g$ of all $(s_1,\ldots,s_n)\in C^n$ with $g(s_i)=f(s_i)$ for all $i$ is open. These sets cover $C^n$, since every neighbourhood of $f$ meets $A$. As $C^n$ is compact, there is a finite set $B_n\subseteq A$ such that the sets $O_g$ with $g\in B_n$ cover $C^n$. So for any $n$ elements of $C$ some member of $B_n$ agrees with $f$ at all of them. Hence $f$ lies in the closure of the countable set $\bigcup_nB_n$. $\blacksquare$
