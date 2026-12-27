---
name: 'Centres of every period near the left endpoint'
status: lean
lean: TopologyByExample.exists_real_quadratic_centre
order: 3
---
## Statement

For every $k\ge0$ there is a real centre $c\in(-2,-1]$ of exact period $k+2$
with $c+2\le2^{-k}$.

## Proof

For $1\le a\le2$ put $b_0(a)=0$ and $b_{j+1}(a)=\sqrt{a+b_j(a)}$.
All these functions are continuous and take values in $[0,2)$. Only $b_0$ can vanish.
The continuous function $a^2-a-b_k(a)$ is nonpositive at $1$ and positive at $2$.
Choose a zero $a<2$. At $c=-a$ the orbit runs from $0$ to $-a$, then to $b_k(a)$,
then back down the chain to $b_0(a)$. Thus the first return is at $k+2$.

Writing $b_j=b_j(a)$, the inequality $b_{j+1}^2\le2b_{j+1}$ gives
$2(a-b_{j+1})\le a-b_j$. Hence $2^k(a-b_k)\le a$.
Substitution gives $2^ka(2-a)\le a$ and $a>0$. $\blacksquare$
