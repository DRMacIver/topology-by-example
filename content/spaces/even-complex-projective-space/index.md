---
name: Positive even-dimensional complex projective space
family: complex-projective-spaces
hypothesis: [positive, even]
hypothesis_phrase: '$n$ is a positive even integer'
witness: {n: '4'}
witness_proofs:
  positive: by decide
  even: '⟨2, rfl⟩'
order: 2
example: 'complex projective four-space $\mathbb{CP}^4$'
example_name: 'complex projective four-space'
construction: base
forms:
  subject: a positive even-dimensional complex projective space
---
## Definition

Take [complex projective space](../../families/complex-projective-spaces/index.md)
of complex dimension $2m$, where $m\ge 1$. For example,
$\mathbb{CP}^4$ is the space of lines in $\mathbb C^5$.

## Description

The [Euler characteristic](../../families/complex-projective-spaces/results/euler.md)
is $2m+1$. Every continuous self-map
[has a fixed point](../../families/complex-projective-spaces/values/fixed.md).
