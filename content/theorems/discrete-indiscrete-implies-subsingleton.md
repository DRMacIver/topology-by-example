---
name: Spaces that are both discrete and indiscrete have at most one point
kind: implication
hypotheses: [discrete, indiscrete]
conclusion: subsingleton
status: lean
lean: subsingleton_iff_discrete_and_indiscrete
lean_proof: subsingleton_iff_discrete_and_indiscrete.2 ⟨inferInstance, inferInstance⟩
---
## Statement

Every space that is both [discrete](../properties/discrete.md) and
[indiscrete](../properties/indiscrete.md)
[has at most one point](../properties/subsingleton.md).

## Proof

Let $X$ be discrete and indiscrete, and let $x \in X$. The set $\{x\}$ is open,
since $X$ is discrete, and nonempty, so it is $X$, since $X$ is indiscrete.
$\blacksquare$
