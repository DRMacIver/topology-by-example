---
name: 'The prefix order'
order: 1
status: lean
lean: TopologyByExample.InitialRows.specializes_iff
---
## Statement

For $p,q\in X(L,D)$, the point $q$ belongs to $\overline{\{p\}}$
if and only if $q$ is a prefix of $p$.

## Proof

*A prefix lies in the closure.* If $q$ is a prefix of $p$, every
window containing $q$ also contains $p$.

*Closure implies agreement.* Suppose $q\in\overline{\{p\}}$. For
each $i<\ell(q)$ the window testing the bit $q(i)$ at $i$ contains
$q$ and hence $p$. Thus $p$ is defined and agrees with $q$ on the
whole domain of $q$. $\blacksquare$
