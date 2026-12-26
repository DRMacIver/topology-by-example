---
name: Stone–Čech compactification
aliases: [Stone-Cech compactification, '$\beta X$', '$\beta\mathbb{N}$', Cech-Stone compactification]
topics: [compactness, set-theory-and-cardinals]
summary: The largest Hausdorff compactification $\beta X$ of a Tychonoff space $X$, characterised by extending every continuous map into a compact Hausdorff space.
---
## Definition

For a [Tychonoff](../properties/tychonoff-space.md) space $X$, the **Stone–Čech compactification** $\beta X$ is the [compactification](compactification.md) of $X$ characterised up to equivalence fixing $X$ by the following universal property:

> Every continuous map $f : X \to K$ into a [compact](../properties/compact.md) [Hausdorff](../properties/t2.md) space $K$ extends uniquely to a continuous map $\tilde{f} : \beta X \to K$.

Equivalently, every bounded continuous real-valued function $f : X \to \mathbb{R}$ extends continuously to $\beta X$, or equivalently any two disjoint [zero sets](zero-and-cozero-sets.md) of $X$ have disjoint closures in $\beta X$.

For an arbitrary space $X$, $\beta X$ denotes the compact Hausdorff space with a continuous map $X\to\beta X$ having the same universal property. This map need not be injective.

## Constructions

There are two standard constructions of $\beta X$:

- **Evaluation embedding:** Let $C^*(X, [0, 1])$ be the set of all continuous functions $X \to [0, 1]$. The evaluation map $e : X \to [0, 1]^{C^*(X, [0, 1])}$, $e(x)(f) = f(x)$, is an embedding because $X$ is Tychonoff, and the closure $\overline{e(X)}$ in the compact Hausdorff product $[0, 1]^{C^*(X, [0, 1])}$ is $\beta X$.
- **Ultrafilter construction (for discrete $X$):** When $X$ is [discrete](../properties/discrete.md), $\beta X$ is homeomorphic to the space of all [ultrafilters](filter-and-ultrafilter.md) on $X$ with basic clopen sets $\widehat{A} = \{\mathcal{U} : A \in \mathcal{U}\}$ for $A \subseteq X$, where each $x \in X$ corresponds to its principal ultrafilter. For a general Tychonoff space, the same construction uses maximal filters of zero sets ($z$-ultrafilters).

Key examples include the [Stone–Čech compactification of $\mathbb{N}$](../spaces/stone-cech-naturals/index.md) ($\beta\mathbb{N}$) and its remainder [$\beta\mathbb{N} \setminus \mathbb{N}$](../spaces/stone-cech-remainder/index.md), which is a compact Hausdorff [$F$-space](../properties/f-space.md) of weight $\mathfrak{c}$ and cardinality $2^{\mathfrak{c}}$.
