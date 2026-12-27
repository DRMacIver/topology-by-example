---
name: 'All binary tests on $\mathbb N$'
family: finite-tests
hypothesis: [few-tips, many-tests, small-columns, small-tips, universal, width-c]
hypothesis_phrase: '$Y$ is countable, $|Y|\le\mathfrak c$, $I$ is uncountable, each test has countable range, each cut is read by a test and $\kappa=\mathfrak c$'
order: 5
witness:
  D: 'TopologyByExample.FiniteTests.binary ℕ'
witness_proofs:
  many-tests: 'TopologyByExample.FiniteTests.binary_tests ℕ'
  small-columns: 'TopologyByExample.FiniteTests.binary_small ℕ'
  small-tips: 'Cardinal.mk_nat.trans_le Cardinal.aleph0_le_continuum'
  universal: 'TopologyByExample.FiniteTests.binary_universal ℕ'
  width-c: 'TopologyByExample.FiniteTests.binary_nat'
example: 'all membership tests on $\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of all binary tests on $\mathbb N$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) in which $Y$ is countable,
$|Y|\le\mathfrak c$ and $I$ is uncountable. Require each test to have
countable range, each cut to be read by one test and $\kappa=\mathfrak c$.

For example, take $Y=\mathbb N$, $I=\mathcal P(Y)$ and
$K=\{0,1\}$. Test $A$ asks whether the tip is in $A$.
Singletons identify individual tips. Here $\kappa=|I|=\mathfrak c$.

## Description

The space is [ultraparacompact](../../families/finite-tests/values/ultraparacompact.md)
and [submetrizable](../../families/finite-tests/values/submetrizable.md).
It fails [countable tightness](../../families/finite-tests/values/not-countable-tightness.md)
and has [cardinality $\mathfrak c$](../../families/finite-tests/values/cardinality-c.md).
