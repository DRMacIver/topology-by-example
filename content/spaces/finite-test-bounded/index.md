---
name: 'Bounded tests on $\omega_1$'
family: finite-tests
hypothesis: [many-tips, many-tests, small-columns, countable-cuts, stabilising, width-first]
hypothesis_phrase: '$Y$ and $I$ are uncountable, each test has countable range, each countable cut is read by a test, the tests stabilise along a sequence of $\omega_1$ distinct tips and $\kappa=\aleph_1$'
order: 4
witness:
  D: 'TopologyByExample.FiniteTests.bounded'
witness_proofs:
  small-columns: 'TopologyByExample.FiniteTests.bounded_small'
  countable-cuts: 'TopologyByExample.FiniteTests.bounded_countable'
  stabilising: 'TopologyByExample.FiniteTests.bounded_tail'
  width-first: 'TopologyByExample.FiniteTests.bounded_width'
example: 'the tests which retain only ordinals below the test index'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of bounded tests on $\omega_1$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) with $Y,I$ uncountable
and $\kappa=\aleph_1$. Require each test to have countable range,
each countable cut to be read by one test and all tests to
[stabilise](../../families/finite-tests/results/stabilisation.md) along the same
sequence of $\omega_1$ distinct tips.

For example, use the [bounded ordinal tests](../../families/finite-tests/results/bounded.md).
On $\omega_1$ the test indexed by $i$ returns the ordinal below
$i$ and a common extra symbol at and above $i$.

## Description

The space is [pseudonormal](../../families/finite-tests/values/pseudonormal.md).
The stabilisation excludes [normality](../../families/finite-tests/values/not-normal.md),
[countable paracompactness](../../families/finite-tests/values/not-countably-paracompact.md)
and a [regular $G_\delta$-diagonal](../../families/finite-tests/values/not-regular-gdelta-diagonal.md).
