---
name: Submetacompact T₀ Menger spaces are D-spaces
kind: implication
hypotheses: [t0, submetacompact, menger]
conclusion: van-douwen-d-space
status: lean
lean: TopologyByExample.VanDouwenDSpace.of_menger_submetacompact
---
## Statement

Every [submetacompact](../properties/submetacompact.md)
[T₀](../properties/t0.md) [Menger](../properties/menger.md) space is a
[D-space](../properties/van-douwen-d-space.md) in the sense of van Douwen.

## Proof

Fix $x$ and let $K=\overline{\{x\}}$. Given an open cover of $K$,
extend each member to an open set in the whole space and add the
complement of $K$ to each extension. Take a sequence of refining open
covers as in submetacompactness. Choose a refinement in which only
finitely many sets contain $x$. Every member meeting $K$ contains $x$,
so those finitely many sets cover $K$. This proves compactness of $K$.

As a nonempty compact T₀ space, $K$ has a
[closed point](compact-t0-nonempty-implies-has-closed-point.md),
which remains closed in the ambient space because $K$ is closed.
The [closed specialisation criterion](menger-closed-specializations.md)
now applies. $\blacksquare$
