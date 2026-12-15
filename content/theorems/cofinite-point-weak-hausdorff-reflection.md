---
name: If a cofinite-point extension is weak Hausdorff, the space is discrete
kind: transfer
operator: cofinite-point
clauses:
  - [~result.weak-hausdorff, arg1.discrete]
status: lean
lean: TopologyByExample.SatX3.discrete_of_weakHausdorff
lean_proof: "fun h ↦ @TopologyByExample.SatX3.discrete_of_weakHausdorff X _ h"
---
## Statement

If the [cofinite-point extension](../operators/cofinite-point.md) $E(X)$ is
[weak Hausdorff](../properties/weak-hausdorff.md), then $X$ is [discrete](../properties/discrete.md).

## Proof

Write $E(X) = X \cup \{p\}$ and let $A \subseteq X$. Give $A$ the discrete topology and let $A^*$ be its
one-point compactification, a compact Hausdorff space. Send $a \in A$ to $a$ and the added point $\infty$
to $p$. This map is continuous: preimages of open subsets of $X$ are subsets of $A$, hence open, and a
neighbourhood of $p$ omits only finitely many points, so its preimage is a neighbourhood of $\infty$.
Its image is $A \cup \{p\}$, which is closed since $E(X)$ is weak Hausdorff. Its complement
$X \setminus A$ is then open in $E(X)$ and in particular in $X$. As $A$ was arbitrary, every subset of $X$
has an open complement, so every subset is open and $X$ is discrete. $\blacksquare$
