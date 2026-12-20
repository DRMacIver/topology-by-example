---
name: 'Every positive power is a topological generator'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.Simultaneous.dense_pow
concerns:
  properties: [first-countable]
  spaces: [circle]
---
## Statement

Suppose $t$ generates a [first countable](../properties/first-countable.md)
topological group $G$ densely. For each sequence $(\alpha_j)$ in the
[circle](../spaces/circle/index.md) $\mathbb T=\mathbb R/\mathbb Z$,
suppose there are integers $u_k$ with $t^{u_k}\to t$ and
$u_k\alpha_j\to0$ for every $j$. Then $t^q$ generates densely
for each positive integer $q$.

## Proof

Fix $g\in G$. By [simultaneous approximation](simultaneous-rotation-limits.md)
with $m=0$ and all angles equal to $1/q$, some integers $v_k$ satisfy
$t^{v_k}\to g$ and $v_k/q\to0$ modulo one. Since $1/q$ has finite
order $q$, the second convergence forces $q\mid v_k$ eventually.
Thus $g$ is a limit of powers of $t^q$. $\blacksquare$
