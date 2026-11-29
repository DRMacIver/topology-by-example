---
name: Metrizable spaces are first countable
kind: implication
hypotheses: [metrizable]
conclusion: first-countable
axioms: []
status: lean
lean: instance
cross_ids:
  pi-base: [T000020, T000130, T000264]
  mathlib: TopologicalSpace.PseudoMetrizableSpace.firstCountableTopology
---
## Statement

Every metrizable space is first countable.

## Proof

Let $d$ be a metric inducing the topology and $x \in X$. Every neighbourhood of
$x$ contains a ball $B(x, r)$ with $r > 0$, hence the ball $B(x, 1/n)$ for any
$n > 1/r$. So the balls $B(x, 1/n)$, $n \ge 1$, form a countable neighbourhood
base at $x$. $\blacksquare$
