---
name: "The asymmetric suspension of a nonempty separable space is not countable dense homogeneous"
kind: transfer
operator: asymmetric-suspension
conditions:
- arg1.nonempty
clauses:
- - ~arg1.separable
  - ~result.countable-dense-homogeneous
status: lean
lean: TopologyByExample.DecoratedSuspension.asymmetricSuspension_cdh
---
## Statement

Let $X$ be a nonempty [separable](../properties/separable.md) space. Then its [asymmetric suspension](../operators/asymmetric-suspension.md) $S_{\mathrm{asym}}(X)$ is [not countable dense homogeneous](../properties/countable-dense-homogeneous.md).

## Proof

Let $D$ be a countable dense subset of $X$. Every open set meeting the added points contains all of $X$, so meets $D$ since $X$ is nonempty. Thus $D$ and $D\cup\{p\}$ are both countable and dense, where $p$ is one of the added points.

The closed points are precisely $p$ and $q_0$. Each has open complement, every other added point has $q_0$ in its closure, and the closure of each point of $X$ contains both $p$ and $q_0$. Thus $D$ contains no closed point and $D\cup\{p\}$ contains one. No homeomorphism carries the first set onto the second. $\blacksquare$
