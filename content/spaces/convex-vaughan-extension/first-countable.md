---
value: true
status: lean
lean: instance
---
We show that the points of $E$ are $G_\delta$ sets. The space $E$ is regular, and it is countably compact because it is [ω-bounded](omega-bounded.md). So it is first countable by the theorem that [countably compact regular spaces whose points are $G_\delta$ sets are first countable](../../theorems/countably-compact-regular-gdelta-points-implies-first-countable.md).

Let $p\in E_\alpha$. The space $V_\alpha$ is countable, compact and first countable, so it has a countable base. Every open and closed subset of $V_\alpha$ is a finite union of members of this base. So the set $\mathcal B_\alpha$ of all $A\in\mathcal B$ with $A\subseteq V_\alpha$ is countable. Let $q\in E$ satisfy $q(A)=p(A)$ for all $A\in\mathcal B_\alpha$. Then $q(V_\alpha)=p(V_\alpha)=1$. For every $A\in\mathcal B$ the second condition, for $q$ and for $p$, gives
$$q(A)=q(A\cap V_\alpha)=p(A\cap V_\alpha)=p(A).$$
So $q=p$. Hence $\{p\}$ is the intersection of the countably many $G_\delta$ sets $\{q\in E:q(A)=p(A)\}$ with $A\in\mathcal B_\alpha$. $\blacksquare$
