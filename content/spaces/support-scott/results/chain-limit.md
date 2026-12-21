---
name: Finite observations along a chain
status: lean
lean: TopologyByExample.SupportScott.batch_limit
order: 1
---
## Statement

Suppose that for each $m$ one has $A_m(z_j)\subseteq A_m(p)$ for all
sufficiently large $j$. Then for each $m$ one has
$c_m(g_j(p,z))=c_m(p)$ for all sufficiently large $j$.

## Proof

At depth zero all observations agree. Suppose the assertion holds
at depth $m$ and write $g_j=g_j(p,z)$. Choose $i>m$ so large that
for all $j\ge i$ both $c_m(g_j)=c_m(p)$ and
$A_m(z_j)\subseteq A_m(p)$. Since $p\in S(p)$, every part of
$S(g_i)$ contributes only observations in $A_m(p)$. Conversely
$S(p)\subseteq S(g_i)$. Hence $A_m(g_i)=A_m(p)$. The digit at $m$
also agrees with that of $p$, giving the assertion at depth $m+1$.
$\blacksquare$
