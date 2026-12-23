---
name: Countable dispersion sets in locally connected pseudocompact R₀ spaces
kind: implication
hypotheses: [r0, locally-connected, pseudocompact, has-countable-dispersion-set]
conclusion: separable
status: lean
lean: TopologyByExample.separableSpace_of_pseudocompactSpace_of_hasCountableDispersionSet
---
## Statement

Every [locally connected](../properties/locally-connected.md),
[pseudocompact](../properties/pseudocompact.md) [R₀](../properties/r0.md) space with a
[countable dispersion set](../properties/has-countable-dispersion-set.md) is
[separable](../properties/separable.md).

## Proof

Let $X$ be such a space. The components of a locally connected space [are open](locally-connected-implies-open-components.md),
so $X$ has [only finitely many clopen subsets](pseudocompact-open-components-finite-clopens.md).

Let $x$ be an isolated point. If $y \in \overline{\{x\}}$, then $x \in \overline{\{y\}}$ by the R₀
axiom, so the open set $\{x\}$ contains $y$. Hence $\{x\}$ is clopen. So $X$ has only finitely many
isolated points. Adjoining them to a countable dispersion set gives a
[countable dense set](locally-connected-dispersion-isolated-dense-union.md). $\blacksquare$
