---
name: 'Increasing cutoffs to refine a cover'
order: 9
status: lean
lean: TopologyByExample.TransversalFans.Data.trim_refinement
---
## Statement

Given a cutoff $f$ and an open cover, there is a cutoff
$g$ such that the sets $U(x,g(x))$ together with all node
singletons refine the cover and $R_g(n,A)\subseteq R_f(n,A)$
for every node.

## Proof

Choose a cover member containing each $p_x$, and a basic
neighbourhood $U(x,k_x)$ inside it. Take $g(x)=\max(f(x),k_x)$.
Increasing a cutoff can only remove incidences. Each singleton
is contained in a cover member. $\blacksquare$
