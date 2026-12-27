---
name: 'An identity test on $\omega_1$'
family: finite-tests
hypothesis: [many-tips, finite-tests, universal, width-first]
hypothesis_phrase: '$Y$ is uncountable, $I$ is finite, every cut is read by a test and $\kappa=\aleph_1$'
order: 2
witness:
  D: 'TopologyByExample.FiniteTests.identityTest TopologyByExample.OmegaOne'
witness_proofs:
  universal: 'TopologyByExample.FiniteTests.identity_universal TopologyByExample.OmegaOne'
  width-first: 'TopologyByExample.FiniteTests.identity_first'
example: 'one test returning the tip itself on $\omega_1$'
construction: base
lean:
  module: TopologyByExample.Spaces.FiniteTestResults
forms:
  subject: 'an identity test space on $\omega_1$'
---
## Definition

Take a [finite test space](../../families/finite-tests/index.md) with uncountably many
tips and finitely many tests. Require every cut to be read by
one test and $\kappa=\aleph_1$.

For example, let $Y=K=\omega_1$ and take a single test
$p(y)=y$. It identifies every tip and reads every cut.

## Description

This [locally compact](../../families/finite-tests/values/locally-compact.md)
[metrizable space](../../families/finite-tests/values/metrizable.md) has
[cardinality $\aleph_1$](../../families/finite-tests/values/cardinality-aleph-one.md).
