---
name: 'Countable space of equality tests'
family: finite-tests
hypothesis: [few-tips, few-tests, infinite-tests, small-columns, width-omega]
hypothesis_phrase: '$Y$ and $K$ are countable, $I$ is countably infinite and each test has countable range'
order: 1
witness:
  D: 'TopologyByExample.FiniteTests.equalities ℕ'
witness_proofs:
  small-columns: 'TopologyByExample.FiniteTests.equality_small ℕ'
  width-omega: 'TopologyByExample.FiniteTests.equality_nat'
example: 'the equality tests on $\mathbb N$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'a countable space of equality tests'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) with $Y,K$ countable
and $I$ countably infinite. Then each test has countable range
and $\kappa=\aleph_0$.

For example, let $Y=I=\mathbb N$ and $K=\{0,1\}$. Test $i$
asks whether the tip equals $i$. Its positive answer identifies
that tip.

## Description

The space is [countable](../../families/finite-tests/values/countable.md),
[metrizable](../../families/finite-tests/values/metrizable.md) and
[ultraparacompact](../../families/finite-tests/values/ultraparacompact.md).
No tip has a [compact neighbourhood](../../families/finite-tests/values/not-weakly-locally-compact.md).
