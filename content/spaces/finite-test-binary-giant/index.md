---
name: 'All binary tests on $\mathcal P(\mathbb R)$'
family: finite-tests
hypothesis: [many-tips, many-tests, small-columns, large-tips, universal, giant]
hypothesis_phrase: '$Y$ is uncountable, $|Y|>\mathfrak c$, $I$ is uncountable, each test has countable range, each cut is read by a test and $\kappa>2^{\mathfrak c}$'
order: 8
witness:
  D: 'TopologyByExample.FiniteTests.binary (Set ℝ)'
witness_proofs:
  many-tips: 'TopologyByExample.FiniteTests.binary_tests ℝ'
  many-tests: 'TopologyByExample.FiniteTests.binary_tests (Set ℝ)'
  small-columns: 'TopologyByExample.FiniteTests.binary_small (Set ℝ)'
  large-tips: 'TopologyByExample.FiniteTests.many_real_sets'
  universal: 'TopologyByExample.FiniteTests.binary_universal (Set ℝ)'
  giant: 'TopologyByExample.FiniteTests.binary_giant'
example: 'all membership tests on $\mathcal P(\mathbb R)$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of all binary tests on $\mathcal P(\mathbb R)$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) in which $Y$ is uncountable,
$|Y|>\mathfrak c$ and $I$ is uncountable. Require each test to have
countable range, each cut to be read by one test and $\kappa>2^{\mathfrak c}$.

For example, take $Y=\mathcal P(\mathbb R)$, $I=\mathcal P(Y)$ and
$K=\{0,1\}$. Test $A$ asks whether the tip is in $A$.
Singletons identify individual tips. Here $\kappa=|I|=2^{2^{\mathfrak c}}$.

## Description

The space is [completely normal](../../families/finite-tests/values/completely-normal.md)
and has a [$G_\delta$-diagonal](../../families/finite-tests/values/gdelta-diagonal.md).
The diagonal is [not a regular $G_\delta$](../../families/finite-tests/values/not-large-diagonal.md).
The [cardinality](../../families/finite-tests/values/not-cardinality-at-most-2-to-c.md)
exceeds $2^{\mathfrak c}$.
