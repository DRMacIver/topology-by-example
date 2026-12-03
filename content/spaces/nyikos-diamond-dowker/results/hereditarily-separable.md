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

Let $S \subseteq X$. For each $k \in \mathbb{N}$, set
$S_k = S \cap (\omega_1 \times \{k\})$ and define a countable subset
$D_k \subseteq S_k$ as follows. If $S_k$ is countable, put $D_k = S_k$. If $S_k$
is uncountable, the guessing property of the ladder system $(L_\lambda)$ yields
a nonzero countable limit ordinal $\lambda$ whose ladder range satisfies
$L_\lambda(\mathbb{N}) \times \{k\} \subseteq S_k$; put
$$
D_k = \bigl(L_\lambda(\mathbb{N}) \times \{k\}\bigr)
\cup \bigl(S_k \cap (\lambda \times \{k\})\bigr).
$$
In either case $D_k$ is a countable subset of $S_k$, and $S_k \subseteq \overline{D_k}$:
in the uncountable case, the [upper-right rectangle closure property](ladder-closure.md)
gives $[\lambda, \omega_1) \times \{k\} \subseteq R(\lambda, k) \subseteq \overline{L_\lambda(\mathbb{N}) \times \{k\}} \subseteq \overline{D_k}$,
while $S_k \cap (\lambda \times \{k\}) \subseteq D_k$.

The union $D = \bigcup_{k \in \mathbb{N}} D_k$ is a countable subset of $S$
whose closure in $X$ contains $\bigcup_{k \in \mathbb{N}} S_k = S$. Therefore
$D$ is dense in the subspace $S$. $\blacksquare$
