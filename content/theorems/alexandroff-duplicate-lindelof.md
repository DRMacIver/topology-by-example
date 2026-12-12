---
name: The Lindelöf property and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: lindelof
status: lean
lean: TopologyByExample.AlexandroffDuplicate.lindelofSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[Lindelöf](../properties/lindelof.md) if and only if $X$ is Lindelöf.

## Proof

The projection is a continuous surjection, so the Lindelöf property passes to $X$.

Suppose $X$ is Lindelöf and take an open cover of $D(X)$. For each $x$ choose a basic
neighbourhood $B(U_x,F_x)$ of $i(x)$ inside a cover member. Countably many $U_x$ cover
$X$. The corresponding members can miss only outer points indexed by the union of the
selected finite sets $F_x$. Cover these countably many points individually.
$\blacksquare$
