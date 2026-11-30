---
name: A clopen set containing $\infty$ contains all but countably many points of the base line
status: lean
lean: TopologyByExample.Mysior.countable_setOf_mk_notMem_of_isClopen
order: 3
---
## Statement

Let $U \subseteq X$ be open and closed, with $\infty \in U$. Then $(x, 0) \in U$
for all but countably many $x \in \mathbb{R}$.

## Proof

The function equal to $1$ on $U$ and $0$ off $U$ is continuous, since $U$ and its
complement are open. It takes the value $1$ at $\infty$, so it takes the value $1$
at all but countably many points $(x, 0)$, since
[continuous real functions are constant on the base line off a countable set](functions-constant-on-base-line.md).
$\blacksquare$
