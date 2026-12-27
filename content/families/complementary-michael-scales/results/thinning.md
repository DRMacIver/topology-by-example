---
name: 'Thinning a family unbounded modulo an ultrafilter'
order: 16
status: lean
lean: TopologyByExample.MichaelScale.thin_along
axioms: [dominating-number-aleph-one]
---
## Statement

Assume $\mathfrak d=\aleph_1$ and let $U$ be a free ultrafilter. An unbounded family of strictly
increasing functions for $\leq_U$ contains an uncountable subfamily
such that for each $g$ all but countably many members $a$ satisfy
$\{n:g(n)<a(n)\}\in U$.

## Proof

At stage $\alpha<\omega_1$, eventually bound the initial segment
through $d_\alpha$ of a dominating family as in the
[existence proof](existence.md). Choose an enumeration not bounded
modulo $U$ by this function. Since $U$ is an ultrafilter, strict
inequality in the other direction holds on a member of $U$.
Given $g$, the desired inequality therefore holds at every stage
from the first $d_\beta$ eventually dominating $g$. Countably
many enumerations would admit a common eventual bound. $\blacksquare$
