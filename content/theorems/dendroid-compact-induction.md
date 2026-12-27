---
name: Induction over compact subsets of a dendroid
kind: general
concerns:
  properties: [compact, connected, arc-connected]
status: lean
lean: TopologyByExample.DendroidTrees.compact_induction
---
## Statement

Let $D$ be closed in a [dendroid](dendroid-endpoints-exist.md) $X$.
Suppose a property of subsets of $D$ satisfies the following conditions.

* It holds for the empty set and singletons.
* It passes from two closed sets with connected or empty intersection
  to their union.
* Whenever it holds for $K$, it holds for every subset of some
  relative neighbourhood of $K$ in $D$.

Then it holds for $D$.

## Proof

If the conclusion fails, take a minimal closed counterexample $K$.
Indeed, the intersection of a decreasing chain of closed counterexamples
is still a counterexample, since any neighbourhood of the intersection
contains some member by compactness.

A separation would split $K$ into two smaller closed sets with empty
intersection. Thus $K$ is a nondegenerate continuum. It contains the
arc between any two of its points by hereditary unicoherence. It is therefore
[decomposable](indecomposable-not-path-connected.md). The two proper subcontinua covering $K$
have connected intersection by hereditary unicoherence. This again
contradicts minimality. $\blacksquare$
