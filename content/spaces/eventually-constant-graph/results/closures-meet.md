---
name: Open sets that contain points with different tails
status: lean
lean: TopologyByExample.EventuallyConstantGraph.closure_inter_closure_nonempty
order: 20
---
## Statement

For $x\colon\omega_1\to\Gamma$, $\gamma<\omega_1$ and $u\in\Gamma$ let $x_{\gamma,u}$ be the function that agrees with $x$ on $[0,\gamma]$ and has the value $u$ afterwards. Let $P,O\subseteq Y$, let $O$ be open, and let $x\colon\omega_1\to\Gamma$. Suppose that for every $\alpha<\omega_1$ there are $\gamma\ge\alpha$ and $u,v\in\Gamma$ with
$$f(u)=f(v),\qquad (x_{\gamma,u},f(u))\in P,\qquad (x_{\gamma,v},f(v))\in O.$$
Then $\overline P\cap\overline O\ne\emptyset$.

## Proof

If $O$ contains a point $(y,s)$ of $Y$, then there is $\beta<\omega_1$ such that $O$ contains every point $(z,s)$ of $Y$ for which $z$ agrees with $y$ on $[0,\beta]$. This holds because a basic neighbourhood restricts the values of the function at only finitely many ordinals.

*Construction.* We choose countable ordinals $\alpha_0<\alpha_1<\cdots$. Let $\alpha_0=0$. Given $\alpha_n$, choose $\gamma_n\ge\alpha_n$ and $u_n,v_n\in\Gamma$ as in the hypothesis, and choose $\beta_n$ as above for the point $(x_{\gamma_n,v_n},f(v_n))$ of $O$. Let $\alpha_{n+1}>\max(\gamma_n,\beta_n)$. Let $p_n=(x_{\gamma_n,u_n},f(u_n))\in P$. Let $y_n$ be the function that agrees with $x_{\gamma_n,v_n}$ on $[0,\alpha_{n+1}]$ and has the value $u_n$ afterwards. Then $q_n=(y_n,f(u_n))$ is a point of $Y$. Since $f(u_n)=f(v_n)$ and $\beta_n<\alpha_{n+1}$, it lies in $O$.

*Limit.* Passing to a subsequence, we may assume that $u_n$ converges to some $u\in\Gamma$. Let $\mu$ be the least upper bound of the $\alpha_n$, a countable ordinal. Let $z(\xi)=x(\xi)$ for $\xi<\mu$ and $z(\xi)=u$ for $\xi\ge\mu$. Then $(z,f(u))\in Y$. We show that $p_n$ and $q_n$ converge to $(z,f(u))$. The second coordinates $f(u_n)$ converge to $f(u)$. If $\xi<\mu$, then $\xi<\alpha_n\le\gamma_n$ for all large $n$, so $x_{\gamma_n,u_n}(\xi)=y_n(\xi)=x(\xi)$. If $\xi\ge\mu$, then $\xi>\alpha_{n+1}>\gamma_n$ for all $n$, so $x_{\gamma_n,u_n}(\xi)=y_n(\xi)=u_n$, which converges to $u$. Hence $(z,f(u))\in\overline P\cap\overline O$. $\blacksquare$
