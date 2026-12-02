---
name: Bounds for the bounding number
kind: general
status: lean
lean: TopologyByExample.TodorcevicStrongS.boundingNumber_bounds
---
## Statement

The [bounding number](../axioms/bounding-number-aleph-one.md) satisfies $\aleph_1\leq\mathfrak b\leq\mathfrak c$.

## Proof

If $F=\{f_0,f_1,\ldots\}$ is countable, then $g(n)=\max_{i\leq n}f_i(n)$ eventually dominates every $f_i$. Thus every unbounded family is uncountable.
The whole of $\mathbb N^{\mathbb N}$ is unbounded, since $g+1$ is not eventually dominated by $g$, and has cardinality $\mathfrak c$. $\blacksquare$
