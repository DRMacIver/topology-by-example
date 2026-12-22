---
value: false
status: lean
lean: TopologyByExample.CorkscrewMillerMainClosures.uct_not_countablyParacompactSpace
---
Every set of apexes is closed, so the sets $U_n=X\setminus\{a_m:m\ne n\}$ are open. They cover $X$. Suppose that this cover has a locally finite open refinement, and choose a member $V_n$ of it that contains $a_n$. As $a_n\in V_n\subseteq U_n$, the sets $V_n$ are distinct.

Let $f\colon P_{\mathcal U}\to X$ be the restriction of $c_{a_0}$ to level $0$, so $f(\omega_1,n)=a_n$. For every $n$ there is $\alpha_n<\omega_1$ with $f(\gamma,n)\in V_n$ for all $\gamma>\alpha_n$. Choose $\beta<\omega_1$ larger than all $\alpha_n$. Every neighbourhood of $f(\beta,\infty)$ contains $f(\beta,n)$ for all $n$ in some member of $\mathcal U$, which is an infinite set. As $f(\beta,n)\in V_n$ for all $n$, every neighbourhood of $f(\beta,\infty)$ meets infinitely many of the sets $V_n$, a contradiction. $\blacksquare$
