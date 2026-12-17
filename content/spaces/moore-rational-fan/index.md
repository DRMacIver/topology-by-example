---
name: Knaster–Kuratowski quotient fan over Moore’s L-space times the rationals
construction:
  operator: knaster-quotient
  args: [moore-rationals]
lean:
  type: TopologyByExample.MooreRationalFan.Space
  module: TopologyByExample.Spaces.MooreRationalFan
forms:
  subject: the quotient fan over Moore’s L-space times the rationals
---
## Definition

Form the [Knaster–Kuratowski quotient fan](../../operators/knaster-quotient.md)
over [Moore’s L-space times the rationals](../moore-rationals/index.md).
Thus in the product of these labels with the fan, all points at the
apex of the fan are identified.

## Description

The space is [Fréchet–Urysohn](frechet-urysohn.md). The rational
factor makes the quotient [meagre](../../theorems/knaster-quotient-meagre.md),
and the open subspace off the apex projects openly onto the
[nonseparable](../moore-zfc-l-space/separable.md) L-space. Hence
the quotient is [nonseparable](../../theorems/knaster-quotient-density.md).
