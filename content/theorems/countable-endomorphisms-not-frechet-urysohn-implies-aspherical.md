---
name: Spaces with countably many continuous self-maps that are not Fréchet–Urysohn are aspherical
kind: implication
hypotheses:
  - countable-endomorphisms
  - ~frechet-urysohn
conclusion: aspherical
status: lean
lean: TopologyByExample.asphericalSpace_of_countableEndomorphisms_of_not_frechetUrysohn
---
## Statement

Every space with [countably many continuous self-maps](../properties/countable-endomorphisms.md) that is not [Fréchet–Urysohn](../properties/frechet-urysohn.md) is [aspherical](../properties/aspherical.md).

## Proof

Because $X$ has countably many continuous self-maps, $X$ is [countable](countable-endomorphisms-implies-countable.md).

*Claim: $X$ is T₁.* Suppose $X$ is not T₁, so there exist distinct points $a, b \in X$ with $b \in \overline{\{a\}}$. Then every open set containing $b$ also contains $a$. Consequently, for every open set $U \subseteq X$, the map $f_U : X \to X$ sending points of $U$ to $a$ and points outside $U$ to $b$ is continuous: for any open $V \subseteq X$, the preimage $f_U^{-1}(V)$ is $X$ if $b \in V$ (since then $a \in V$), $U$ if $a \in V$ and $b \notin V$, and $\emptyset$ otherwise. Because $a \neq b$, distinct open sets give distinct maps $f_U$, so the topology of $X$ is countable. Hence $X$ is second countable, therefore [first countable](second-countable-implies-first-countable.md), and thus [Fréchet–Urysohn](first-countable-implies-frechet-urysohn.md), contradicting the hypothesis.

Since $X$ is countable and T₁, it is [totally path disconnected](countable-t1-implies-totally-path-disconnected.md), and every totally path disconnected space is [aspherical](totally-path-disconnected-implies-aspherical.md). $\blacksquare$
