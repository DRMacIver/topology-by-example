---
name: 'Lindelöfness of one scale'
order: 2
status: lean
lean: TopologyByExample.MichaelScale.Scale.lindelof
---
## Statement

The Michael scale space $M_s$ is Lindelöf exactly when
$\mathfrak b=\aleph_1$.

## Proof

*Necessity.* Under the [pointwise test](bounds.md), even an eventual bound captures
only countably many ranges. Indeed, finitely many exceptional values
are absorbed by taking the maximum of the bound with a constant. An
uncountable Lindelöf family thus contains $\aleph_1$ enumerations with
no eventual bound.

*Sufficiency.* Given a pointwise bound $g$, choose $s_\alpha$ exceeding
it infinitely often. Every later term does so too, and for
$\mathfrak b=\aleph_1$ only countably many earlier terms remain. $\blacksquare$
