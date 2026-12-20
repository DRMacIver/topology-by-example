---
name: Open, closed and perfect maps
aliases: [open map, closed map, perfect map, proper map, embedding, local homeomorphism]
topics: [basics, compactness]
summary: Distinguished classes of continuous functions defined by how they act on open sets, closed sets, and fibres.
---
## Definition

Let $f : X \to Y$ be a continuous map between topological spaces.

- $f$ is an **open map** if $f(U)$ is open in $Y$ for every open set $U \subseteq X$.
- $f$ is a **closed map** if $f(F)$ is closed in $Y$ for every closed set $F \subseteq X$.
- $f$ is an **embedding** if $f$ is a homeomorphism from $X$ onto the subspace $f(X) \subseteq Y$.
- $f$ is a **local homeomorphism** if every point $x \in X$ has an open neighbourhood $U$ such that $f(U)$ is open in $Y$ and $f|_U : U \to f(U)$ is a homeomorphism. Every local homeomorphism is an open map.
- $f$ is a **perfect map** if $f$ is a continuous closed surjection whose fibres $f^{-1}(y)$ are compact for all $y \in Y$.
- $f$ is a **proper map** if $f$ is continuous and $f \times \mathrm{id}_Z : X \times Z \to Y \times Z$ is closed for every space $Z$; for maps into Hausdorff (or locally compact Hausdorff) spaces this coincides with being closed with compact fibres (or having compact preimages of compact sets).

## Preservation properties

Perfect maps preserve many topological properties in both directions (forward and inverse): compactness, local compactness, countable compactness, Lindelöfness, paracompactness, and Čech-completeness all pass back and forth along perfect maps (under standard separation hypotheses where required). Every continuous map from a compact space to a [Hausdorff](../properties/t2.md) space is closed and has compact fibres, so if it is surjective it is a perfect map.
