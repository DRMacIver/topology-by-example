---
value: true
status: lean
lean: instance
---
We show that $U^*$ is connected for every open $U\subseteq Z$. Suppose that $U^*\subseteq A\cup B$, where $A$ and $B$ are open and both meet $U^*$. There are open sets $V,W\subseteq U$ with $\emptyset\ne V^*\subseteq A$ and $\emptyset\ne W^*\subseteq B$. Choose $z\in V$ with $\sigma(z)\in W$. The point $x=\{z,\sigma(z)\}$ is in $U^*$. It meets $V$ and $W$, so by the claim in the proof that [closures of nonempty open sets meet](results/closures-meet.md) it is in the closures of both $V^*$ and $W^*$. If $x\in A$, then $A$ meets $W^*\subseteq B\cap U^*$. If $x\in B$, then $B$ meets $V^*\subseteq A\cap U^*$. So $A\cap B\cap U^*\ne\emptyset$ in both cases. Since the sets $U^*$ form a base of $X$, the space is locally connected. $\blacksquare$
