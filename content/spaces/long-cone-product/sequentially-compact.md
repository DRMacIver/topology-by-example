---
value: true
status: lean
lean: TopologyByExample.OpenProblems.Solutions.Deep1OtherPropsSpaces.LongConeOnePoint.seqCompactSpace_prod
---
The long ray is [sequentially compact](../long-ray/sequentially-compact.md), and the product of two sequentially compact spaces is sequentially compact. We show that $M$ is sequentially compact.

Let $(p_n)$ be a sequence in $M$. We may assume that $p_n=(x_n,t_n)$ with $x_n\in L$ and $t_n\in(0,1]$ for all $n$. Since $L$ and $[0,1]$ are sequentially compact, we may assume that $x_n\to x$ in $L$ and $t_n\to t$ in $[0,1]$. If $t>0$, then $p_n\to(x,t)$. If $t=0$, then $p_n\to\infty$, because each set $W(\alpha,\varepsilon)$ contains all points $(y,s)$ with $s<\varepsilon$. $\blacksquare$
