---
value: true
status: lean
lean: TopologyByExample.LinedStar.contractible
---
## Proof

We use two facts.

*Claim 1. Let $f:X\to X$ preserve $\le$, and suppose that for each $a$ either $f(s_a)=f(\ell_{a,n})$ for some $n$, or $f(s_a)=s_a$ and $f(\ell_{a,n})=\ell_{a,n}$ for all $n$. Then $f$ is continuous.* Let $W$ be an open neighbourhood of $f(x)$. If $x$ has a least neighbourhood $N$, then $f(N)\subseteq W$, because every point of $f(N)$ lies above $f(x)$. If $x=s_a$, there is an $n$ with $f(\ell_{a,n})\in W$. Every point of $U_{a,n}$ lies above $\ell_{a,n}$, so $f(U_{a,n})\subseteq W$.

*Claim 2. If $f,g:X\to X$ are continuous and $f(x)\le g(x)$ for all $x$, then $f$ and $g$ are homotopic relative to the set where they agree.* Define $H(x,t)=g(x)$ for $t<1$ and $H(x,1)=f(x)$. If $W$ is an open neighbourhood of $f(x)$, then every $z\in f^{-1}(W)$ satisfies $g(z)\in W$, since $W$ is a neighbourhood of $f(z)$. So $H$ maps $f^{-1}(W)\times[0,1]$ into $W$. This gives continuity at $(x,1)$, and continuity at the other points follows from that of $g$.

Consider the following maps $X\to X$:

* $f_1$ sends $t_{a,n}$ to $\ell_{a,n}$ and fixes all other points;
* $f_2$ sends $\ell_{a,n}$ and $t_{a,n}$ to $s_a$ and fixes all other points;
* $f_3$ sends $\ell_{r,n}$, $t_{r,n}$ and $s_r$ to $p_r$ for $r\in \mathbb R$, sends $\ell_{*,n}$ and $t_{*,n}$ to $s_*$, and fixes $s_*$ and the points $p_r$;
* $f_4$ is constant with value $s_*$.

These maps preserve $\le$. For each $x$ we have
$$f_1(x)\le x,\quad f_1(x)\le f_2(x)\le f_3(x),\quad f_4(x)\le f_3(x).$$

They are continuous by Claim 1, and they all fix $s_*$. By Claim 2 the identity is homotopic to the constant map $f_4$, relative to $\{s_*\}$. $\blacksquare$
