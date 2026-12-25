---
name: Weakly locally contractible spaces with countably many continuous self-maps are radial
kind: implication
hypotheses:
  - countable-endomorphisms
  - weakly-locally-contractible
conclusion: radial
status: lean
lean: TopologyByExample.radial_of_countableEndomorphisms_of_weaklyLocallyContractible
---
## Statement

Every [weakly locally contractible](../properties/weakly-locally-contractible.md) space with [countably many continuous self-maps](../properties/countable-endomorphisms.md) is [radial](../properties/radial.md).

## Proof

Because $X$ has countably many continuous self-maps, $X$ is [countable](countable-endomorphisms-implies-countable.md).

*Case 1: $X$ is not T₁.* Then there exist distinct points $a, b \in X$ with $b \in \overline{\{a\}}$, so every open set containing $b$ also contains $a$. For each open set $U \subseteq X$, define $f_U : X \to X$ to send points of $U$ to $a$ and points outside $U$ to $b$. For any open $V \subseteq X$, the preimage $f_U^{-1}(V)$ is $X$ if $b \in V$, $U$ if $a \in V$ and $b \notin V$, and $\emptyset$ otherwise, so $f_U$ is continuous. Because $a \neq b$, distinct open sets give distinct maps $f_U$, so the topology of $X$ is countable. Thus $X$ is second countable, hence [first countable](second-countable-implies-first-countable.md), hence [Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), and therefore [radial](frechet-urysohn-implies-radial.md).

*Case 2: $X$ is T₁.* Being countable and T₁, the space $X$ is [totally path disconnected](countable-t1-implies-totally-path-disconnected.md). For any $x \in X$, weak local contractibility provides a contractible (hence [path connected](contractible-implies-path-connected.md)) neighbourhood $S$ of $x$. Because every path in $X$ is constant, every point of $S$ must equal $x$. Thus $\{x\}$ contains an open neighbourhood of $x$ and is therefore open. Hence $X$ is discrete, so it is Fréchet–Urysohn and therefore [radial](frechet-urysohn-implies-radial.md). $\blacksquare$
