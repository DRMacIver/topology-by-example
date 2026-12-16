---
name: Cofinite spaces are strongly 2-homogeneous
kind: implication
hypotheses: [has-cofinite-topology]
conclusion: strongly-2-homogeneous
status: lean
lean: TopologyByExample.HasCofiniteTopology.stronglyTwo
---
## Statement

Every space with the [cofinite topology](../properties/has-cofinite-topology.md)
is [strongly 2-homogeneous](../properties/strongly-2-homogeneous.md).

## Proof

Let $(a,b)$ and $(c,d)$ be ordered pairs of distinct points.
First transpose $a$ and $c$, and write $z$ for the image of $b$.
Since $z\ne c$ and $d\ne c$, transposing $z$ and $d$ keeps $c$ fixed.
The composite sends $(a,b)$ to $(c,d)$. Both permutations are homeomorphisms
because they preserve finiteness of complements. $\blacksquare$
