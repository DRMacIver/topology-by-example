---
name: 'Nonempty zero-dimensional spaces cannot have vanishing Euler characteristic'
kind: implication
hypotheses: [zero-dimensional]
conclusion: ~euler-characteristic-zero
conditions: [nonempty]
status: lean
lean: TopologyByExample.LocalHomotopy.noEulerZero_of_zeroDimensional
---
## Statement

No nonempty [zero-dimensional](../properties/zero-dimensional.md) space has
[vanishing Euler characteristic](../properties/euler-characteristic-zero.md).

## Proof

Pass to the [Kolmogorov quotient](kolmogorov-quotient-homotopy-equivalence.md),
which has the same homotopy type and hence the same singular homology.
This quotient is [totally path disconnected](zero-dimensional-pathless-kolmogorov-quotient.md),
so its positive homology vanishes and its degree-zero homology is free
on its points. Thus either its degree-zero rational homology is infinite-dimensional
or its Euler characteristic is the positive number of points. $\blacksquare$
