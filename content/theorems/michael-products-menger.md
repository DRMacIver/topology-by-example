---
name: 'Testing products against Menger spaces'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.LindelofWithMenger.preserves_menger
concerns:
  properties: [menger, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: 'Proposition 3.12 and Theorem 3.13'
---
## Statement

Assume $\mathfrak d=\aleph_1$. If $X\times Y$ is Lindelöf whenever
$Y$ is Menger, it is Menger whenever $Y$ is Menger.

## Proof

Fix such a $Y$. Choose a dominating [Michael scale space](../families/michael-scale-powers/results/menger.md)
$M_s$. Then $M_s\times Y$ is Menger. The hypothesis makes
$(X\times Y)\times M_s$ Lindelöf. Apply the
[single-product test](michael-menger-test.md) to $X\times Y$. $\blacksquare$
