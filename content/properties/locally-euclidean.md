---
name: Locally Euclidean
role: secondary
cross_ids:
  pi-base: P000122
lean: TopologyByExample.LocalModels.Variable false X
lean_invariant: TopologyByExample.LocalModels.variable_iff
forms:
  adjective: locally Euclidean
  predicate: is locally Euclidean
  negation: is not locally Euclidean
  plural: are locally Euclidean
  plural_negation: are not locally Euclidean
---
## Definition

A space is **locally Euclidean** if each point has an open
neighbourhood homeomorphic to an open subset of $\mathbb R^n$ for some
integer $n\ge 0$. The dimension may depend on the point.

## Motivation

Local Euclideanness is the defining local chart condition of a topological manifold without boundary, capturing spaces that look like Euclidean space near every point while allowing different components to have different dimensions. It implies strong local regularity—including [local compactness](locally-compact.md), [local contractibility](locally-contractible.md), and [local Hausdorffness](locally-hausdorff.md)—without enforcing global separation or countability axioms. Non-Hausdorff examples such as the line with two origins and non-second-countable examples such as the long line show why manifolds usually require additional global hypotheses.
