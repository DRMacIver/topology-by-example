---
name: 'Zero-dimensional spaces have trivial first homology'
kind: implication
hypotheses: [zero-dimensional]
conclusion: trivial-first-homology
status: lean
lean: TopologyByExample.LocalHomotopy.trivialFirst_of_zeroDimensional
---
## Statement

Every [zero-dimensional](../properties/zero-dimensional.md) space has
[trivial first homology](../properties/trivial-first-homology.md).

## Proof

Pass to the [Kolmogorov quotient](kolmogorov-quotient-homotopy-equivalence.md),
which has the same homotopy type and hence the same singular homology.
This quotient is [totally path disconnected](zero-dimensional-pathless-kolmogorov-quotient.md),
so its positive homology vanishes and its degree-zero homology is free
on its points. $\blacksquare$
