---
name: The square is not pseudocompact
status: lean
lean: TopologyByExample.NovakSpace.not_pseudocompactSpace_square
references:
  - {source: gillman-jerison, locator: 'Example 9.15, pp. 135–136'}
---
## Statement

The square $X \times X$ is not pseudocompact.

## Proof

Because $f : \beta\mathbb{N} \to \beta\mathbb{N}$ is continuous and $\beta\mathbb{N}$ is Hausdorff, the graph $\Gamma = \{(u, f(u)) : u \in \beta\mathbb{N}\}$ is closed in $\beta\mathbb{N} \times \beta\mathbb{N}$. Its intersection with $X \times X$ is therefore closed in $X \times X$, and we claim it equals
$$
D_f = \{(\hat{n}, f(\hat{n})) : n \in \mathbb{N}\}.
$$
Indeed, $f$ maps $D$ onto $D$ and $\beta\mathbb{N} \setminus D$ onto $\beta\mathbb{N} \setminus D$; thus if $u \in P \subseteq \beta\mathbb{N} \setminus D$ then $f(u) \notin D$, so $(u, f(u)) \in X \times X$ would force $f(u) \in P$, contradicting $P \cap f(P) = \emptyset$.

Each principal ultrafilter $\hat{n}$ is isolated in $X$, so every point of $D_f$ is isolated in $X \times X$. The set $D_f$ is infinite and closed in $X \times X$. Since a space with [an infinite closed set of isolated points is not pseudocompact](../../../theorems/closed-discrete-isolated-not-pseudocompact.md), $X \times X$ is not pseudocompact. $\blacksquare$
