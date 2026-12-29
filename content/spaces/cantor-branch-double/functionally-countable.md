---
value: true
status: lean
lean: TopologyByExample.CantorBranchDouble.functionallyCountable
---
Let $f$ be a continuous real function. Since $(s_k)$
[converges to every lower point](unique-sequential-limits.md),
the sequence $(f(s_k))$ converges to $f(\ell_b)$ for every $b$.
Limits in the real line are unique, so all the lower points have
the same value $a$.

For each $n\ge 1$, the inverse image of $(a-1/n,a+1/n)$ contains
every lower point, so its [complement is countable](results/complements.md).
Every point where $f$ differs from $a$ lies in one of these countably
many complements. Thus the range of $f$ is countable. $\blacksquare$
