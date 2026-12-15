---
name: 'Every locally orderable space is radial'
kind: implication
hypotheses: [locally-orderable]
conclusion: radial
status: lean
lean: TopologyByExample.radial_local_order
---
## Statement

Every locally orderable space is radial.

## Proof

Let $x\in\overline A$ and choose an orderable neighbourhood $U$ of $x$. In $U$, the point $x$
lies in the closure of $A\cap U$. Since [orderable spaces are
radial](linearly-orderable-implies-radial.md), a well-ordered subset of $A\cap U$ converges to
$x$ in $U$. It still converges in the original space. $\blacksquare$
