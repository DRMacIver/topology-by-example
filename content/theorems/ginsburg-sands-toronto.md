---
name: The Ginsburg–Sands theorem
kind: general
concerns:
  properties: [finite, countable, toronto, discrete, indiscrete, has-cofinite-topology]
status: lean
lean: TopologyByExample.TorontoStudy.exists_countable_toronto
references:
  - {source: ginsburg-sands-1979, locator: "pp. 574–576", note: "Selection theorem"}
  - {source: benham-et-al-ginsburg-sands-2024, locator: "Theorem 1.1 and §2", note: "Account of the selection argument"}
---
## Statement

Every infinite topological space has a countably infinite
[Toronto](../properties/toronto.md) subspace. Equivalently it contains
a copy of one of the [five countably infinite Toronto spaces](countably-infinite-toronto-classification.md).

## Proof

Write $x\preceq y$ if $x\in\overline{\{y\}}$. This says that every
open set containing $x$ contains $y$. The relation is transitive and
restricts to subspaces.

For a sequence of distinct points and a transitive relation $R$,
mark the terms $x_i$ with no $j>i$ satisfying $x_i R x_j$.
If there are infinitely many marked terms, they give a subsequence
on which the relation fails for every increasing pair of indices.
Otherwise start after all marked terms and repeatedly choose a
related later term. By transitivity the relation holds for every
increasing pair in that subsequence.

Apply this first to $\preceq$ and then to its reverse. Label the
resulting subsequence by the natural numbers. If both relations
hold on every increasing pair, the topology is indiscrete. If only
$\preceq$ holds in the forward direction, every open set is upper
and each tail starting at $n+1$ is the complement of
$\overline{\{n\}}$. In the reverse case all open sets are lower and
$[0,n]$ is the complement of $\overline{\{n+1\}}$.

If neither relation holds on increasing pairs the subspace is T₁.
It then contains an [infinite discrete or cofinite subspace](infinite-t1-discrete-or-cofinite-subspace.md).
Each possibility is one of the five. $\blacksquare$
