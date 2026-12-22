---
name: Groupable ω-subcovers of ω-Rothberger spaces in the Miller model
kind: implication
hypotheses: [omega-rothberger]
conclusion: omega-choose-groupable
axioms: [miller-principles]
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_omegaRothberger
---
## Statement

Under the [Miller principles](../axioms/miller-principles.md), every
[$\omega$-Rothberger](../properties/omega-rothberger.md) space has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Follow the [two-colour argument for compact targets](miller-k-rothberger-implies-omega-choose-groupable.md)
with finite sets as targets throughout. The selection property applied
to constant sequences gives $\omega$-Lindelöfness directly. The same
offers are $\omega$-covers since each finite set is compact. Now use
[adaptive selection for finite targets](adaptive-target-cover-selection.md).
Each finite set again lies in arbitrarily late choices, giving the
same contradiction to reaping. $\blacksquare$
