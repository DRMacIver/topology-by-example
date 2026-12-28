---
value: false
status: lean
lean: TopologyByExample.WeakHausdorffCopies.not_kTwo
---
## Proof

The first summand $\mathbb N$ is [dense](separable.md) and proper.
For any continuous map $f:K\to X$ from a compact Hausdorff space,
the set $A=f(K)\cap\mathbb N$ is [finite](results/finite-naturals.md).
It is closed in $X$ since $\mathbb N\setminus A$ belongs to every
free ultrafilter. Hence $f^{-1}(\mathbb N)=f^{-1}(A)$ is closed in
$K$, although $\mathbb N$ is not closed in $X$. $\blacksquare$
