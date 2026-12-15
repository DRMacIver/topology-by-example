---
name: Two-pole extension of the antipodal sign quotient
construction:
  operator: two-pole-extension
  args: [antipodal-sign-triples]
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.TwoPoleExtension TopologyByExample.SignTriples.Space
  module: TopologyByExample.Spaces.TwoPoleExtension
forms:
  subject: the two-pole extension of the antipodal sign quotient
---
## Definition

Adjoin two poles to the [antipodal quotient of the nonzero sign triples](../antipodal-sign-triples/index.md).
Each pole has a least open neighbourhood consisting of itself and the
whole quotient, as in the [two-pole extension](../../operators/two-pole-extension.md).

## Description

This space has [covering dimension at most one](../../theorems/two-pole-extension-dim-at-most-one.md).
The [torsion in the first homology of the quotient](../antipodal-sign-triples/torsion-free-homology.md)
[appears in the second homology](../../theorems/two-pole-extension-homology.md)
of the extension.
