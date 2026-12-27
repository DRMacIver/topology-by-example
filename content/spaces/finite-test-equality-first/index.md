---
name: 'Equality tests on $\omega_1$'
family: finite-tests
hypothesis: [many-tips, many-tests, small-columns, finite-cuts, stabilising, width-first]
hypothesis_phrase: '$Y$ and $I$ are uncountable, each test has countable range, each separated cut has a finite side, the tests stabilise along a sequence of $\omega_1$ distinct tips and $\kappa=\aleph_1$'
order: 3
witness:
  D: 'TopologyByExample.FiniteTests.equalities TopologyByExample.OmegaOne'
witness_proofs:
  small-columns: 'TopologyByExample.FiniteTests.equality_small TopologyByExample.OmegaOne'
  finite-cuts: 'TopologyByExample.FiniteTests.equality_finite TopologyByExample.OmegaOne'
  stabilising: 'TopologyByExample.FiniteTests.equality_tail'
  width-first: 'TopologyByExample.FiniteTests.equality_first'
example: 'the equality tests on $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of equality tests on $\omega_1$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) with $Y,I$ uncountable
and $\kappa=\aleph_1$. Each test has countable range. Require each
cut separated by finite test sets to have a finite side and all
tests to [stabilise](../../families/finite-tests/results/stabilisation.md) along the same
sequence of $\omega_1$ distinct tips.

For example, take the [equality tests](../../families/finite-tests/results/equality.md)
on $\omega_1$. Each test answers negatively after its index.

## Description

The space fails [pseudonormality](../../families/finite-tests/values/not-pseudonormal.md)
and [countable paracompactness](../../families/finite-tests/values/not-countably-paracompact.md).
Its [$G_\delta$-diagonal](../../families/finite-tests/values/gdelta-diagonal.md)
is [not a regular $G_\delta$](../../families/finite-tests/values/not-regular-gdelta-diagonal.md).
