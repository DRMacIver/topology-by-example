---
name: Weights on the long ray
status: lean
lean: TopologyByExample.LongRay.exists_weights
order: 1
---
## Statement

Let $L=\omega_1\times[0,1)$ be the [long ray](../../long-ray/index.md), and for $\alpha<\omega_1$ let $L_\alpha$ be the set of all $(\xi,t)\in L$ with $\xi<\alpha$. There are functions $w_\alpha:L\to(0,\infty)$ for $\alpha<\omega_1$ such that

- for all $\alpha,\beta<\omega_1$ the quotient $w_\beta/w_\alpha$ is continuous on $L_\alpha\cap L_\beta$, and
- for all $\alpha<\omega_1$ and $m\in\mathbb R$ there are only finitely many $\xi<\alpha$ such that $w_\alpha(\xi,t)\le m$ for some $t\in[0,1)$.

## Proof

*Functions on the ordinals.* For $0<\alpha<\omega_1$ choose ordinals $\eta^\alpha_0,\eta^\alpha_1,\dots<\alpha$ such that every $\gamma<\alpha$ satisfies $\gamma\le\eta^\alpha_n$ for some $n$. For $\gamma<\alpha$ let $n_\alpha(\gamma)$ be the least such $n$. By recursion on $\alpha$ we define $e_\alpha:\omega_1\to\mathbb N$: for $\gamma<\alpha$ and $n=n_\alpha(\gamma)$ let
$$e_\alpha(\gamma)=e_{\eta^\alpha_n}(\gamma)+n,$$
and let $e_\alpha(\gamma)=0$ for $\gamma\ge\alpha$.

*Claim 1: for each $m$ there are only finitely many $\gamma<\alpha$ with $e_\alpha(\gamma)\le m$.* We use induction on $\alpha$. If $e_\alpha(\gamma)\le m$ and $n=n_\alpha(\gamma)$, then $n\le m$, and $\gamma=\eta^\alpha_n$ or $\gamma<\eta^\alpha_n$ with $e_{\eta^\alpha_n}(\gamma)\le m$. By the induction hypothesis this leaves finitely many $\gamma$ for each of the finitely many $n\le m$.

*Claim 2: if $0<\delta\le\alpha$, then there is a $\xi<\delta$ with $e_\alpha(\gamma)=e_\delta(\gamma)+e_\alpha(\delta)$ for all $\gamma$ with $\xi<\gamma\le\delta$.* For $\delta=\alpha$ this holds with $\xi=0$, since $e_\alpha(\alpha)=0$. Let $\delta<\alpha$, and use induction on $\alpha$. Let $n=n_\alpha(\delta)$ and $\eta=\eta^\alpha_n$. Then $\delta\le\eta<\alpha$, and the induction hypothesis gives a $\xi<\delta$ for $\eta$ and $\delta$. For $j<n$ we have $\eta^\alpha_j<\delta$, and we can take $\xi\ge\eta^\alpha_j$ for all these $j$. If $\xi<\gamma\le\delta$, then $n_\alpha(\gamma)=n$. Hence $e_\alpha(\gamma)=e_\eta(\gamma)+n=e_\delta(\gamma)+e_\eta(\delta)+n=e_\delta(\gamma)+e_\alpha(\delta)$.

*The weights.* Let $b_\alpha(\xi)=2^{e_\alpha(\xi)}$ and
$$w_\alpha(\xi,t)=(1-t)\,b_\alpha(\xi)+t\,b_\alpha(\xi+1).$$
Then $w_\alpha(\xi,t)\ge\min(b_\alpha(\xi),b_\alpha(\xi+1))\ge1$. So if $w_\alpha(\xi,t)\le m$, then $b_\alpha(\xi)\le m$ or $b_\alpha(\xi+1)\le m$. By Claim 1 this happens only for finitely many $\xi<\alpha$, where we also count the possible $\xi$ with $\xi+1=\alpha$.

*Continuity.* On each closed interval from $(\xi,0)$ to $(\xi+1,0)$ the function $w_\alpha$ is an affine function of the parameter $t\in[0,1]$. So $w_\beta/w_\alpha$ is continuous on these intervals. It remains to show continuity from the left at $(\delta,0)$ for limit ordinals $\delta<\min(\alpha,\beta)$. By Claim 2 there is a $\xi<\delta$ such that $b_\alpha(\gamma)=b_\delta(\gamma)b_\alpha(\delta)$ and $b_\beta(\gamma)=b_\delta(\gamma)b_\beta(\delta)$ for $\xi<\gamma<\delta$. Hence $w_\alpha=b_\alpha(\delta)w_\delta$ and $w_\beta=b_\beta(\delta)w_\delta$ on the interval from $(\xi+1,0)$ to $(\delta,0)$, without the point $(\delta,0)$. So $w_\beta/w_\alpha$ has the constant value $b_\beta(\delta)/b_\alpha(\delta)$ there. This is also its value at $(\delta,0)$. $\blacksquare$
