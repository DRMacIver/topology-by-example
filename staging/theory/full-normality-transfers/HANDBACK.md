# Completion of fully T₄ on current spaces

`Wip/FullNormalityTransfers.lean` proves closed-embedding inheritance and
continuous-retract inheritance of fully T₄ directly from point-star refinements.
It also proves product-to-factor transfers (other factor nonempty),
sum-to-summand transfers (no nonempty hypotheses), and direct failures for the
divisor topology, open long ray, and Franklin–Rajagopalan initial space.

The divisor obstruction: in any refinement of the finite-divisor cover, the
point-star at two contains all even integers and cannot fit in a finite divisor
set. The open-long-ray obstruction uses its closed countably compact but
noncompact tail. The Franklin–Rajagopalan initial space contains a closed copy
of OmegaOne, giving the same obstruction.

Three direct values and five theorem records are staged under spaces/ and
theorems/. The transfers derive the remaining failures for the
Franklin–Rajagopalan initial space plus naturals and the product of right-order
reals with discrete reals. No derived values are stored.

Verification: module build warning-free. Real content_lean.render generator run
on a scratch copy of all content overlaid with the three values and five
records, adding this Wip module to the generator import inventory. The complete
generated ContentCheck.lean compiled exit zero with no warnings. Scratch and
payoff scripts are under work/full-normality-transfers; compiler log is
/tmp/fulltrans-generator.log. Measured exactly five gains and no remaining
unknown fully-T4 rows in this snapshot.

The module imports canonical Theorems.CountablyCompactFullNormality and existing
space modules. Integrate as a theorem module and add root import; direct space
records need that module imported by their generated checks. No canonical files
were edited. Independent mathematical/prose review remains required.

This note was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
