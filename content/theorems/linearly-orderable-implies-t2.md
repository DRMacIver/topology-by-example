---
name: Linearly orderable spaces are Hausdorff
kind: implication
hypotheses: [linearly-orderable]
conclusion: t2
axioms: []
status: lean
lean: TopologyByExample.t2Space_of_exists_linearOrder
---
## Statement

Every [linearly orderable](../properties/linearly-orderable.md) space is
Hausdorff.

## Proof

Let $<$ be a linear order whose order topology is the topology of $X$, and let
$p$ and $q$ be distinct points of $X$. Since $<$ is linear we may name them so
that $p < q$. We separate them by disjoint open sets, in two cases.

- *Some $r$ satisfies $p < r < q$.* The open rays $\{s : s < r\}$ and
  $\{s : s > r\}$ are disjoint, and contain $p$ and $q$ respectively.
- *No point lies strictly between $p$ and $q$.* The open rays
  $\{s : s < q\}$ and $\{s : s > p\}$ contain $p$ and $q$ respectively. They are
  disjoint, since a common point would lie strictly between $p$ and $q$.

$\blacksquare$
