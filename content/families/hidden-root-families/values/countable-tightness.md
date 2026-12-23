---
property: countable-tightness
value: false
status: lean
lean: TopologyByExample.HiddenValues.Tree.not_countablyTightSpace
---
Let $u=(1,0,0,\dots)$ and $v=\mathbf 1$. These are different elements of $C$ with $\lambda(u)=\lambda(v)=e_0$. Let $z$ be the point with root value $u$ that is regular at all $t\in T$. For a countable set $A\subseteq T$ let $z_A$ be the point with root value $v$ that agrees with $z$ on $A$ and is regular outside $A$. All these points have the same label. Every neighbourhood of $z$ in the layered topology contains some $z_A$ with a finite set $A$. So $z$ is in the closure of the set of all points $z_A$.

Let $\mathcal A$ be a countable set of countable subsets of $T$. There is a sequence $t\in T$ of length one at which all points $z_A$ with $A\in\mathcal A$ are regular. The value of $s_t$ is $s(0,v)$ at these points and $s(0,u)\ne s(0,v)$ at $z$. So $z$ is not in the closure of $\{z_A:A\in\mathcal A\}$. $\blacksquare$
