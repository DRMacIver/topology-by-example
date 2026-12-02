---
name: Hereditary separability of every finite power
status: lean
lean: TopologyByExample.TodorcevicStrongSSpace.separableSpace_finite_power_subtype
order: 8
references:
- source: todorcevic-1989-partition
  locator: Chapter 2, pp. 23–26
---
## Statement

For every finite $r\geq0$, every subspace of $X^r$ is separable, where $X$ is the strong S-space.

## Proof

Induct on $r$, the zero-coordinate space being a singleton. Given $S\subseteq X^r$, choose a countable $D_0\subseteq S$ whose coded image is dense in the ambient coded image of $S$. The [closure comparison](closure-strips.md) places $S\setminus\operatorname{cl}D_0$ in finitely many strips $x_i\leq a$ for a countable ordinal $a$. For each $i$ and $\alpha\leq a$, the fibre $S\cap\{x:x_i=\alpha\}$ is homeomorphic to a subspace of $X^{r-1}$. By induction it has a countable dense subset contained in that fibre. Adjoin all these subsets to $D_0$. Their union is countable, lies in $S$, and is dense at every point of $S$: points in $\operatorname{cl}D_0$ are already handled, and every other point belongs to one of the fibres. $\blacksquare$
