---
name: Every T₀ space with a dispersion point is sober
kind: implication
hypotheses: [t0, has-dispersion-point]
conclusion: sober
status: lean
lean: TopologyByExample.t0_hasDispersionPoint_soberSpace
---
## Statement

Every [$T_0$](../properties/t0.md) topological space that [has a dispersion point](../properties/has-dispersion-point.md) is [sober](../properties/sober.md).

## Proof

Let $X$ be a $T_0$ space with dispersion point $p$, so $X \setminus \{p\}$ is totally disconnected, and let $F \subseteq X$ be an irreducible closed subset.

If $p \notin F$, then $F$ is a connected subset of $X \setminus \{p\}$, hence a singleton $\{y\}$, so $F = \overline{\{y\}}$.

If $p \in F$ and $F = \overline{\{p\}}$, then $p$ is a generic point of $F$. Otherwise, $F \cap (X \setminus \overline{\{p\}})$ is a nonempty open subset of $F$, hence irreducible and therefore connected. Because $X \setminus \overline{\{p\}} \subseteq X \setminus \{p\}$ is totally disconnected, $F \cap (X \setminus \overline{\{p\}}) = \{y\}$ for some $y \in F \setminus \overline{\{p\}}$. Then $F \subseteq \overline{\{y\}} \cup \overline{\{p\}}$, and since $F$ is irreducible and $y \notin \overline{\{p\}}$, we conclude $F = \overline{\{y\}}$. Because $X$ is $T_0$, generic points are unique. $\blacksquare$
