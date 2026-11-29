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

Let $d$ be a metric inducing the topology of $X$, and let $x \in X$. We show that
the balls $B(x, 1/n)$, $n \ge 1$, form a neighbourhood base at $x$. Every
neighbourhood of $x$ contains a ball $B(x, r)$ with $r > 0$, and hence contains
$B(x, 1/n)$ for any $n > 1/r$. These balls are countably many, so $X$ is first
countable. $\blacksquare$
