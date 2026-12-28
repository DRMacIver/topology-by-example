---
name: 'Density of subspaces of the lower power'
order: 12
status: lean
lean: TopologyByExample.TodorcevicPairs.Threshold.density_subspace
---
## Statement

For $n\geq0$ the density of every subspace $S$ of $X_n^n$ is strictly less than $\mathfrak b$. The density is the least infinite cardinal bounding the size of some dense subset.

## Proof

Otherwise choose by recursion $x(a)\in S$ outside the relative closure of $\{x(b):b<a\}$ for each $a<\Gamma$. Each set of earlier points has size less than $\mathfrak b$, so its closure cannot be all of $S$. The relative open complement of that closure contains $x(a)$. Choose an open set $U_a$ in $X_n^n$ with precisely this trace. The [mutual pair theorem](mutual-pair.md) gives $a<b$ with $x(a)\in U_b$, which is impossible. $\blacksquare$
