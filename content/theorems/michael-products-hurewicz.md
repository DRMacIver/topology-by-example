---
name: 'A Lindelöf test for Hurewicz products'
kind: general
status: lean
lean: TopologyByExample.MichaelScale.LindelofWithMenger.preserves_hurewicz
concerns:
  properties: [hurewicz, menger, lindelof]
axioms: [dominating-number-aleph-one]
references:
  - source: szewczak-tsaban-2017-general-menger
    locator: 'Proposition 3.12 and Theorem 3.13'
---
## Statement

Assume $\mathfrak d=\aleph_1$. If $X\times Y$ is Lindelöf whenever
$Y$ is Menger, then $X\times Y$ is Hurewicz whenever $Y$ is Hurewicz.

## Proof

Take a Hurewicz $Y$. For every Lindelöf $M(A)$ the product
$M(A)\times Y$ is [Menger](../families/michael-scale-powers/results/partner.md).
Hence $(X\times Y)\times M(A)$ is Lindelöf. Apply the
[Hurewicz test](michael-hurewicz-test.md) to $X\times Y$, which is
Lindelöf by the hypothesis since $Y$ is Menger. $\blacksquare$
