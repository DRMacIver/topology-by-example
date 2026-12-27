---
name: 'A lower bound for approximation by a square on the circle'
kind: general
concerns: {properties: [connected]}
status: lean
lean: TopologyByExample.exists_norm_sq_sub_ge_circle
---
## Statement

For any continuous $f:S^1\to\mathbb C$ and $R\in\mathbb R$,
there is $z\in S^1$ such that $|f(z)^2-Rz|\ge R$.

## Proof

The function $u\mapsto\operatorname{Re}(f(u^2)/u)$ is odd.
By connectedness it vanishes at some $u\in S^1$. Write
$f(u^2)/u=it$ with $t$ real. For $z=u^2$ the required distance
is $|{-t^2-R}|\ge R$. $\blacksquare$
