---
value: false
status: lean
lean: TopologyByExample.TaggedLevels.Space.not_alpha_two
---
For each finite binary word $s$ consider the column
$$
D_s=\{(2,s,k)\mid k\in\mathbb N\}.
$$
These form a countably infinite family of countably infinite sets.
Every $D_s$ [converges to $0$](results/convergence.md), since it meets
each $C_f$ only at the level given by the length of $s$.

If a set $A$ converging to $0$ met every column, choose
$(2,s,k_s)\in A$ for each $s$. Put
$g(n)=\max\{k_s\mid |s|=n\}$. Fix $f\in S$. Whenever
$k_{w_f(n)}\le f(n)$, the selected point belongs to $A\cap C_f$.
Different lengths give distinct points, and this intersection is finite.
Hence $f(n)<k_{w_f(n)}\le g(n)$ eventually, contradicting the
[unboundedness](../../theorems/bounding-dominating-splitting-numbers.md)
of $S$. In particular no such $A$ meets every column infinitely often.
$\blacksquare$
