---
name: 'All binary tests on $\mathbb R$'
family: finite-tests
hypothesis: [many-tips, many-tests, small-columns, small-tips, universal, width-double]
hypothesis_phrase: '$Y$ is uncountable, $|Y|\le\mathfrak c$, $I$ is uncountable, each test has countable range, each cut is read by a test and $\kappa=2^{\mathfrak c}$'
order: 7
witness:
  D: 'TopologyByExample.FiniteTests.binary ℝ'
witness_proofs:
  many-tests: 'TopologyByExample.FiniteTests.binary_tests ℝ'
  small-columns: 'TopologyByExample.FiniteTests.binary_small ℝ'
  small-tips: 'Cardinal.mk_real.le'
  universal: 'TopologyByExample.FiniteTests.binary_universal ℝ'
  width-double: 'TopologyByExample.FiniteTests.binary_real'
example: 'all membership tests on $\mathbb R$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of all binary tests on $\mathbb R$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) in which $Y$ is uncountable,
$|Y|\le\mathfrak c$ and $I$ is uncountable. Require each test to have
countable range, each cut to be read by one test and $\kappa=2^{\mathfrak c}$.

For example, take $Y=\mathbb R$, $I=\mathcal P(Y)$ and
$K=\{0,1\}$. Test $A$ asks whether the tip is in $A$.
Singletons identify individual tips. Here $\kappa=|I|=2^{\mathfrak c}$.

## Description

The space is [submetrizable](../../families/finite-tests/values/submetrizable.md)
and [completely normal](../../families/finite-tests/values/completely-normal.md).
Its [cardinality](../../families/finite-tests/values/cardinality-2-to-c.md) is
$2^{\mathfrak c}$ and its [weight](../../families/finite-tests/values/not-weight-at-most-c.md)
exceeds $\mathfrak c$.
