---
name: Core-compact pseudonormal T₀ submetacompact spaces are locally relatively compact
kind: implication
hypotheses: [t0, submetacompact, pseudonormal, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.locallyRelativelyCompact_of_t0_submetacompact
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [T₀](../properties/t0.md)
[submetacompact](../properties/submetacompact.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point $x$ [specialises to a closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
$y$ by submetacompactness and the T₀ condition.

By core-compactness and pseudonormality, $y$ has an
[open neighbourhood with compact closure](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).
Since $y\in\overline{\{x\}}$, this neighbourhood also contains $x$. $\blacksquare$
