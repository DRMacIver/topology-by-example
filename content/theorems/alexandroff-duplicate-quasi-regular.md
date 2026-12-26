---
name: Quasi-regularity passes to the Alexandroff duplicate
kind: transfer
operator: alexandroff-duplicate
rule: all-implies
property: quasi-regular
status: lean
lean: TopologyByExample.AlexandroffDuplicate.quasiRegular
lean_proof: TopologyByExample.AlexandroffDuplicate.quasiRegular h1
---
## Statement

If $X$ is [quasi-regular](../properties/quasi-regular.md), then so is its
[Alexandroff duplicate](../operators/alexandroff-duplicate.md).

## Proof

Consider a nonempty open set $U$ of the duplicate.
If it contains an outer point, the clopen singleton at that point suffices.
Otherwise $U$ lies in the closed inner copy of $X$.
Shrink $U$ there to a nonempty relatively open set whose relative closure lies in $U$.
This set is open in the duplicate since it is relatively open inside the open set $U$.
Its closure in the duplicate agrees with its relative closure because the inner copy is closed. $\blacksquare$
