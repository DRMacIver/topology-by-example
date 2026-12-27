---
name: Odd-dimensional complex projective space
family: complex-projective-spaces
hypothesis: [positive, odd]
hypothesis_phrase: '$n$ is a positive odd integer'
witness: {n: '3'}
witness_proofs:
  positive: by decide
  odd: '⟨1, rfl⟩'
order: 1
example: 'complex projective three-space $\mathbb{CP}^3$'
example_name: 'complex projective three-space'
construction: base
forms:
  subject: an odd-dimensional complex projective space
---
## Definition

Take [complex projective space](../../families/complex-projective-spaces/index.md)
of complex dimension $2m+1$, where $m\ge 0$. For example,
$\mathbb{CP}^3$ is the space of lines in $\mathbb C^4$.

## Description

Pairing the $2m+2$ coordinates gives a
[fixed-point-free involution](../../families/complex-projective-spaces/results/involution.md).
The space has [Euler characteristic](../../families/complex-projective-spaces/results/euler.md)
$2m+2$.
