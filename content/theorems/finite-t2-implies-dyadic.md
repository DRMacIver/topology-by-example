---
name: Finite Hausdorff spaces are dyadic
kind: implication
hypotheses:
- finite
- t2
conclusion: dyadic
status: lean
lean: TopologyByExample.CompactHausdorff.finite_t2_dyadic
---
## Statement

Every [finite](../properties/finite.md) [Hausdorff](../properties/t2.md) space is [dyadic](../properties/dyadic.md).

## Proof

If $X$ is empty it is dyadic by definition; if $X$ is finite, nonempty, and Hausdorff, it is discrete and the map sending $g \in \{0,1\}^X$ to a point with $g(x) = 1$ (or a fixed basepoint if none exists) is a continuous surjection from $\{0,1\}^X$ onto $X$. $\blacksquare$
