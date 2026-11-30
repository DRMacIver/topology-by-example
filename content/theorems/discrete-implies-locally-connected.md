---
name: Discrete spaces are locally connected
kind: implication
hypotheses: [discrete]
conclusion: locally-connected
cross_ids:
  pi-base: [T000064, T000857, T000868, T000871, T000884, T000889]
status: lean
lean: instance
---
## Statement

Every [discrete](../properties/discrete.md) space is
[locally connected](../properties/locally-connected.md).

## Proof

Let $x$ be a point of a discrete space and $N$ a neighbourhood of $x$. The set
$\{x\}$ is open, it is connected (a one-point set is not the union of two disjoint
nonempty sets), and $x \in \{x\} \subseteq N$. $\blacksquare$
