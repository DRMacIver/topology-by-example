---
name: Core-compact pseudonormal countably metacompact meta-Lindelöf T₀ spaces are locally relatively compact
kind: implication
hypotheses: [t0, meta-lindelof, countably-metacompact, pseudonormal, core-compact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.CoreCompactSpace.locallyRelativelyCompact_of_t0_meta_countablyMetacompact
---
## Statement

Every [core-compact](../properties/core-compact.md)
[pseudonormal](../properties/pseudonormal.md) [countably metacompact](../properties/countably-metacompact.md)
[meta-Lindelöf](../properties/meta-lindelof.md) [T₀](../properties/t0.md) space
is [locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

Every point $x$ [specialises to a closed point](t0-meta-lindelof-countably-metacompact-nonempty-implies-has-closed-point.md)
$y$. Indeed, countable metacompactness makes $\overline{\{x\}}$ countably
compact, the meta-Lindelöf property makes it compact, and the T₀ condition
then gives a closed point in it.

By core-compactness and pseudonormality, $y$ has an
[open neighbourhood with compact closure](core-compact-pseudonormal-closed-point-implies-not-nowhere-locally-compact.md).
Since $y\in\overline{\{x\}}$, this neighbourhood also contains $x$. $\blacksquare$
