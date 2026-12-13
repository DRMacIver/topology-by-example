---
name: Functional Hausdorffness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: functionally-hausdorff
status: lean
lean: TopologyByExample.AlexandroffDuplicate.functionallyHausdorffSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[functionally Hausdorff](../properties/functionally-hausdorff.md) if and only if $X$ is
functionally Hausdorff.

## Proof

*If $X$ is functionally Hausdorff.* Let $a, b \in D(X)$ be distinct. If $a = o(x)$ is an
outer point, then $\{o(x)\}$ is clopen in $D(X)$, so the characteristic function taking
value $0$ on $\{o(x)\}$ and $1$ on its complement is continuous and separates $a$ and $b$.
The case $b = o(y)$ is symmetric. If $a = i(x)$ and $b = i(y)$ with $x \ne y$, choose a
continuous function $f : X \to [0, 1]$ with $f(x) = 0$ and $f(y) = 1$; then
$f \circ p : D(X) \to [0, 1]$ is continuous and separates $a$ and $b$.

*If $D(X)$ is functionally Hausdorff.* For distinct $x, y \in X$, restrict a continuous
function $f : D(X) \to [0, 1]$ separating $i(x)$ and $i(y)$ along the continuous inclusion
$i : X \to D(X)$. $\blacksquare$
