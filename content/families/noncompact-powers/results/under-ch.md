---
name: 'The D-property under the continuum hypothesis'
order: 4
status: lean
lean: TopologyByExample.WideDiscrete.ch_no_kernel
axioms: [ch]
references:
  - {source: qagt-v35n1-p1-tkachuk, locator: 'Problem 44, p. 24', note: 'The question whether the first uncountable power of the real line is a D-space.'}
---
## Statement

Assume the [continuum hypothesis](../../../axioms/ch.md).
Then no uncountable power of a noncompact separable metrizable
space is a [D-space](../../../properties/van-douwen-d-space.md).

## Proof

The exponent is at least $\aleph_1=\mathfrak c$. Apply the
[criterion for large powers](../../../theorems/large-power-d-property.md).
$\blacksquare$
