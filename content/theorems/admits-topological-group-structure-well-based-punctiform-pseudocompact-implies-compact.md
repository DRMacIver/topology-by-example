---
name: Well-based punctiform pseudocompact topological groups are compact
kind: implication
hypotheses:
  - admits-topological-group-structure
  - well-based
  - punctiform
  - pseudocompact
conclusion: compact
status: lean
lean: TopologyByExample.compact_of_topGroup_wellBased_punctiform_pseudocompact
---
## Statement

Every [well-based](../properties/well-based.md), [punctiform](../properties/punctiform.md), [pseudocompact](../properties/pseudocompact.md) space that [admits a topological group structure](../properties/admits-topological-group-structure.md) is [compact](../properties/compact.md).

## Proof

Equip $X$ with a compatible topological group structure with identity $1$. Since $X$ is punctiform, it is [totally path disconnected](punctiform-implies-totally-path-disconnected.md) and hence [T₁](totally-path-disconnected-implies-t1.md) (directly, if $y \in \overline{\{x\}}$ then $\{x, y\}$ is compact and connected, forcing $y = x$). Because $X$ admits a topological group structure, it is [completely regular](admits-group-implies-completely-regular.md), hence [regular](completely-regular-implies-regular.md), and with the T₁ axiom it is Hausdorff.

We split into two cases according to whether the neighbourhood filter at $1$ has a countable base.

*Case 1: the neighbourhood filter at $1$ is countably generated.* By left translation, every point of $X$ has a countable neighbourhood base, so $X$ is first countable. Hence $X$ is [pseudometrizable](first-countable-admits-group-structure-implies-pseudometrizable.md), and therefore [paracompact](pseudometrizable-implies-paracompact.md) and [perfectly normal](pseudometrizable-implies-perfectly-normal.md) (in particular normal), hence [fully T₄](normal-paracompact-implies-fully-t4.md). Because every [fully T₄ pseudocompact space is compact](fully-t4-pseudocompact-implies-compact.md), $X$ is compact.

*Case 2: the neighbourhood filter at $1$ is not countably generated.* Since $X$ is well-based, fix a neighbourhood base $(B_i)_{i \in I}$ at $1$ indexed by a well-ordered set $I$ with $B_j \subseteq B_i$ for $i \le j$. Given any sequence $(W_n)_{n \in \mathbb{N}}$ of neighbourhoods of $1$, choose $i_n \in I$ with $B_{i_n} \subseteq W_n$. If $\{i_n : n \in \mathbb{N}\}$ were cofinal in $I$, then $\{B_{i_n} : n \in \mathbb{N}\}$ would form a countable neighbourhood base at $1$, contradicting the case assumption. Thus there is $j \in I$ with $i_n \le j$ for all $n$, so $B_j \subseteq \bigcap_{n \in \mathbb{N}} W_n$ is a neighbourhood of $1$. By left translation, every countable intersection of open sets in $X$ is open, so $X$ is a [P-space](../properties/p-space.md). Since every [regular Hausdorff pseudocompact P-space is finite](p-space-regular-hausdorff-pseudocompact-implies-finite.md), $X$ is finite and therefore compact. $\blacksquare$
