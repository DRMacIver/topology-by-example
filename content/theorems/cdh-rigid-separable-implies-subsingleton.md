---
name: Separable rigid countable dense homogeneous spaces have at most one point
kind: implication
hypotheses: [countable-dense-homogeneous, rigid, separable]
conclusion: subsingleton
status: lean
lean: TopologyByExample.cdh_rigid_separable_subsingleton
---
## Statement

Every [separable](../properties/separable.md), [rigid](../properties/rigid.md), [countable dense homogeneous](../properties/countable-dense-homogeneous.md) space [has at most one point](../properties/subsingleton.md).

## Proof

Let $D$ be a countable dense subset of $X$. For every $x \in X$, the set $D \cup \{x\}$ is countable and dense, so countable dense homogeneity gives an autohomeomorphism mapping $D$ onto $D \cup \{x\}$; by rigidity this autohomeomorphism is the identity, so $x \in D$ and hence $D = X$. If some point $x \in X$ were not isolated, then $X \setminus \{x\}$ would be countable and dense, and countable dense homogeneity would map $X$ onto $X \setminus \{x\}$, impossible for a bijection. Hence $X$ is discrete. Any transposition of two distinct points would then be a non-identity autohomeomorphism, contradicting rigidity, so $X$ has at most one point. $\blacksquare$
