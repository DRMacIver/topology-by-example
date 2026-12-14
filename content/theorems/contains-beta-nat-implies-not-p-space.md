---
name: No P-space contains a copy of βℕ
kind: implication
hypotheses: [contains-beta-nat]
conclusion: ~p-space
status: lean
lean: TopologyByExample.containsBetaNat_not_pSpace
---
## Statement

No space that [contains a copy of $\beta\mathbb{N}$](../properties/contains-beta-nat.md) is a [P-space](../properties/p-space.md).

## Proof

The P-space property is hereditary: if $X$ is a P-space and $Y \subseteq X$ is a subspace, then any countable intersection of open subsets of $Y$ is the trace on $Y$ of a countable intersection of open subsets of $X$, hence open in $Y$. If $X$ contains an embedded copy of $\beta\mathbb{N}$, then $\beta\mathbb{N}$ itself would be a P-space. In $\beta\mathbb{N}$, every principal ultrafilter $n \in \mathbb{N}$ is closed, so the remainder $\beta\mathbb{N} \setminus \mathbb{N} = \bigcap_{n \in \mathbb{N}} (\beta\mathbb{N} \setminus \{n\})$ is a nonempty $G_\delta$ set; if $\beta\mathbb{N}$ were a P-space, this remainder would be open, contradicting the density of $\mathbb{N}$ in $\beta\mathbb{N}$. $\blacksquare$
