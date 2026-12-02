---
name: Hereditary separability
status: lean
lean: TopologyByExample.NyikosDowker.physical_separableSpace_subspace
references:
- {source: nyikos-1999-dowker, locator: "pp. 264, 269–270"}
---
## Statement

Every subspace of $X$ is separable.

## Proof

Let $S\subseteq X$. For each $k$, consider $S_k=S\cap(\omega_1\times\{k\})$.
If $S_k$ is countable, retain all of it. Otherwise choose a ladder
$L_\lambda\times\{k\}\subseteq S_k$ and retain this ladder together with
$S_k\cap(\lambda\times\{k\})$. The retained set is countable and lies in $S_k$.
Its closure contains $S_k$, since the [ladder closure](ladder-closure.md)
contains the entire final part of that horizontal line.
Taking the union of the retained sets over $k$ gives a countable subset of $S$
whose closure in $X$ contains $S$. It is dense in the subspace $S$.
$\blacksquare$
