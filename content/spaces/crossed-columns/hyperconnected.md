---
value: true
status: lean
lean: instance
---
Let $U,V$ be nonempty open sets. Choose $(p,a)\in U$ and $(q,b)\in V$,
using the [description of neighbourhoods of tops](scott.md) if needed.

For each $i<\Omega$, let $r_i=B(p,a,\operatorname{const}_i)$ where
$\operatorname{const}_i$ takes the constant value $i$. Then $M_{r_i}\in U$,
so choose $f(i)<\Omega$ with $(r_i,f(i))\in U$. Now put $s=B(q,b,f)$.
Since $M_s\in V$, there is an $i<\Omega$ with $(s,i)\in V$.

By construction, $c(J(r_i,s))=\max\{i,f(i)\}$. Thus $M_{J(r_i,s)}$
is above both $(r_i,f(i))$ and $(s,i)$ and belongs to $U\cap V$.
$\blacksquare$
