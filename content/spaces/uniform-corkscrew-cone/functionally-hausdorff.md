---
value: false
status: lean
lean: TopologyByExample.UniformConeCorkscrew.not_functionallyHausdorffSpace
---
The map $x \mapsto (x, 1)$ is a topological embedding of $X$ into $C(X)$, since $X \times (0, 1]$ is an open product subspace. For any continuous function $f : C(X) \to \mathbb{R}$, the composition $x \mapsto f(x, 1)$ is continuous on $X$ and therefore [takes the same value at the two ends $a^-$ and $a^+$](../tychonoff-corkscrew/results/ideal-values.md). Hence no continuous real-valued function separates the distinct points $(a^-, 1)$ and $(a^+, 1)$ in $C(X)$, so $C(X)$ is not functionally Hausdorff. $\blacksquare$
