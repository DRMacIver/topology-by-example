---
name: Second coordinates in open and closed sets
status: lean
lean: TopologyByExample.EventuallyConstantGraph.exists_pt_mem
order: 30
---
## Statement

Let $u,v\in\Gamma$ and $\beta<\omega_1$. Let $G\subseteq Y$ be an open and closed set that contains the point $(x,f(u))$, where $x$ is constant with value $u$. Then there is $\gamma\ge\beta$ such that $G$ contains the point $(x_{\gamma,v},f(v))$, where $x_{\gamma,v}$ has the value $u$ on $[0,\gamma]$ and the value $v$ afterwards.

## Proof

For $\gamma<\omega_1$ and $w\in\Gamma$ let $x_{\gamma,w}$ be the function with the value $u$ on $[0,\gamma]$ and the value $w$ afterwards, and let $A_\gamma$ be the set of all $w\in\Gamma$ with $(x_{\gamma,w},f(w))\in G$. The map $w\mapsto(x_{\gamma,w},f(w))$ is continuous, so $A_\gamma$ is open and closed in $\Gamma$.

*Claim: there is $\alpha<\omega_1$ such that for all $\gamma\ge\alpha$ and all $w,w'\in\Gamma$ with $f(w)=f(w')$ and $w\in A_\gamma$ we have $w'\in A_\gamma$.* Otherwise the result on [open sets that contain points with different tails](closures-meet.md) applies to the open sets $G$ and $Y\setminus G$, and it shows that their closures meet. But these sets are closed and disjoint.

Let $\gamma\ge\max(\alpha,\beta)$. By the claim, $f(A_\gamma)$ and $f(\Gamma\setminus A_\gamma)$ are disjoint. Their union is $[0,1]$. Both sets are compact, hence closed. The point $u$ lies in $A_\gamma$, because $x_{\gamma,u}=x$. Since $[0,1]$ is connected, $f(A_\gamma)=[0,1]$. So there is $w\in A_\gamma$ with $f(w)=f(v)$, and $v\in A_\gamma$ by the claim. $\blacksquare$
