---
name: 'Normal $T_1$ $\Delta$-spaces below every measurable cardinal are realcompact'
kind: implication
hypotheses: [t1, normal, below-measurable, delta-set-space]
conclusion: realcompact
status: lean
lean: TopologyByExample.DeltaSetSpace.realcompact
lean_proof: "@TopologyByExample.DeltaSetSpace.realcompact X t h1 h2 h3 h4"
---
## Statement

Every [normal](../properties/normal.md) [$T_1$](../properties/t1.md)
[$\Delta$-space](../properties/delta-set-space.md) of cardinality
[below every measurable cardinal](../properties/below-measurable.md)
is [realcompact](../properties/realcompact.md).

## Proof

The space is [completely regular](normal-r0-implies-completely-regular.md).
By the [ultrafilter criterion](real-ultrafilter-criterion.md)
take an ultrafilter $p$ along which every continuous real-valued
function has a finite limit. The space is
[countably metacompact](delta-set-space-implies-countably-metacompact.md),
so every countable open cover [has a member in $p$](real-convergent-countably-metacompact-open-cover.md).

The first two paragraphs of the
[open cover argument for normal $\Delta$-spaces](normal-delta-set-space-countable-ultrafilter-cover.md)
therefore give a countably complete ultrafilter $q$ containing every
closed member of $p$. That part of the argument works for arbitrary
$p$ and needs no countable support. By the cardinality hypothesis
$q$ contains a singleton $\{x\}$. Then $p$ converges to $x$, since
the complement of any open neighbourhood of $x$ is closed and
cannot belong to $q$. $\blacksquare$
