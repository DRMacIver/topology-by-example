---
value: true
status: lean
lean: instance
---
Let $f$ be continuous and real-valued. Each neighbourhood of $v_r$
contains $s_{r,n}$, so the constant sequence at $s_{r,n}$ converges
to $v_r$. Hence $f$ is constant on $R_r$.

For any $r,t$ the sequences $(s_{r,n})_n$ and $(s_{t,n})_n$ both
converge to $b_{r,t}$. Their images are constant and converge to
$f(b_{r,t})$. Uniqueness of limits in $\mathbb R$ gives
$f(v_r)=f(b_{r,t})=f(v_t)$. Thus $f$ is constant everywhere.
$\blacksquare$

Consequently the space is
[basically disconnected](../../theorems/strongly-connected-implies-basically-disconnected.md)
and [pseudocompact](../../theorems/strongly-connected-implies-pseudocompact.md).
