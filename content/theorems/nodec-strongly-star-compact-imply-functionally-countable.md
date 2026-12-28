---
name: Strongly star-compact nodec spaces are functionally countable
kind: implication
hypotheses: [nodec, strongly-star-compact]
conclusion: functionally-countable
status: lean
lean: TopologyByExample.NodecSpace.functionallyCountable_of_stronglyStarCompact
---
## Statement

Every [strongly star-compact](../properties/strongly-star-compact.md)
[nodec](../properties/nodec.md) space is
[functionally countable](../properties/functionally-countable.md).

## Proof

Let $f:X\to\mathbb R$ be continuous. It takes
[only finitely many values](nodec-strongly-star-compact-hausdorff-images.md)
on the closed nonisolated points. Write $E$ for this finite set.

Every fibre over a point outside $E$ is open. Indeed, any closed
point of such a fibre is isolated. At a nonclosed point $x$ the
singleton cannot be nowhere dense. Its closure thus has nonempty
interior, which contains $x$ since it meets $\{x\}$. This gives a
neighbourhood of $x$ in the fibre, since the fibre is closed.

For any closed $F\subseteq\mathbb R$ missing $E$, cover $X$ by the
fibres over $F$ together with $X\setminus f^{-1}(F)$. These are
pairwise disjoint open sets. A finite set with full star must meet
each nonempty one, so $F$ contains only finitely many values of $f$.
Since $\mathbb R\setminus E$ is a countable union of closed sets,
the range of $f$ is countable. $\blacksquare$
