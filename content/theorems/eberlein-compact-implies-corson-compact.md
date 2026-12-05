---
name: Eberlein compact spaces are Corson compact
kind: implication
hypotheses:
- eberlein-compact
conclusion: corson-compact
status: lean
lean: TopologyByExample.CompactHausdorff.eberleinCompact_corsonCompact
---
## Statement

Every [Eberlein compact](../properties/eberlein-compact.md) space is [Corson compact](../properties/corson-compact.md).

## Proof

For every function $f \in c_0(\Gamma)$, its support $\{\gamma : f(\gamma) \ne 0\} = \bigcup_{n=1}^\infty \{\gamma : |f(\gamma)| \ge 1/n\}$ is a countable union of finite sets, hence countable. $\blacksquare$
