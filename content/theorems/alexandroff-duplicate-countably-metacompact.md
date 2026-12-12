---
name: Countable metacompactness and Alexandroff duplicates
kind: transfer
operator: alexandroff-duplicate
rule: iff-all
property: countably-metacompact
status: lean
lean: TopologyByExample.AlexandroffDuplicate.countablyMetacompactSpace_iff
---
## Statement

The [Alexandroff duplicate](../operators/alexandroff-duplicate.md) $D(X)$ is
[countably metacompact](../properties/countably-metacompact.md) if and only if $X$ is
countably metacompact.

## Proof

The property passes to the closed inner copy of $X$.

Conversely, suppose $X$ is countably metacompact. Trace a countable open cover of
$D(X)$ on the inner copy and take a point-finite open refinement in $X$. For each
refining set $V$ choose an original cover member $W_V$ containing $i[V]$. The sets
$p^{-1}(V)\cap W_V$ cover the inner copy and form a point-finite open family by
continuity of $p$.

The remaining points form a closed set of isolated outer points. Their singletons form
a locally finite family, since the complement is open and each remaining point has its
own singleton as a neighbourhood. Adding these singletons completes the refinement.
$\blacksquare$
