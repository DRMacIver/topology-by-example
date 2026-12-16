---
name: 'Locally orderable spaces are radial'
kind: implication
hypotheses: [locally-orderable]
conclusion: radial
status: lean
lean: TopologyByExample.LocallyOrderableSpace.radial
cross_ids:
  pi-base: [T000839]
---
## Statement

Every locally orderable space is radial.

## Proof

Given $x\in\overline A$, choose an orderable neighbourhood $U$ of
$x$. Then $x$ lies in the closure of $A\cap U$ in $U$. Generalized
ordered spaces are radial, so a transfinite sequence in $A\cap U$
converges to $x$ in $U$ and therefore also in the whole space.
$\blacksquare$
