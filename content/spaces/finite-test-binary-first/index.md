---
name: 'All binary tests on $\omega_1$'
family: finite-tests
hypothesis: [many-tips, many-tests, small-columns, small-tips, universal, width-power]
hypothesis_phrase: '$Y$ is uncountable, $|Y|\le\mathfrak c$, $I$ is uncountable, each test has countable range, each cut is read by a test and $\kappa=2^{\aleph_1}$'
order: 6
witness:
  D: 'TopologyByExample.FiniteTests.binary TopologyByExample.OmegaOne'
witness_proofs:
  many-tests: 'TopologyByExample.FiniteTests.binary_tests TopologyByExample.OmegaOne'
  small-columns: 'TopologyByExample.FiniteTests.binary_small TopologyByExample.OmegaOne'
  small-tips: 'TopologyByExample.FiniteTests.omega_size.trans_le Cardinal.aleph_one_le_continuum'
  universal: 'TopologyByExample.FiniteTests.binary_universal TopologyByExample.OmegaOne'
  width-power: 'TopologyByExample.FiniteTests.binary_first'
example: 'all membership tests on $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a space of all binary tests on $\omega_1$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) in which $Y$ is uncountable,
$|Y|\le\mathfrak c$ and $I$ is uncountable. Require each test to have
countable range, each cut to be read by one test and $\kappa=2^{\aleph_1}$.

For example, take $Y=\omega_1$, $I=\mathcal P(Y)$ and
$K=\{0,1\}$. Test $A$ asks whether the tip is in $A$.
Singletons identify individual tips. Here $\kappa=|I|=2^{\aleph_1}$.

## Description

The space is [perfectly normal](../../families/finite-tests/values/perfectly-normal.md)
and [submetrizable](../../families/finite-tests/values/submetrizable.md).
The [uncountable set of tips](../../families/finite-tests/results/tips.md) witnesses failure of
[collectionwise Hausdorffness](../../families/finite-tests/values/not-collectionwise-hausdorff.md).
