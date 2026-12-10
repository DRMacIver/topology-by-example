---
name: The Smyth powerdomain of a regular Hausdorff space is sober
kind: transfer
operator: smyth-powerdomain
clauses:
  - ['~arg1.t2', '~arg1.regular', result.sober]
status: lean
lean: TopologyByExample.SmythPowerdomain.soberSpace
---
## Statement

If $X$ is [Hausdorff](../properties/t2.md) and [regular](../properties/regular.md), then its [Smyth powerdomain](../operators/smyth-powerdomain.md) $\mathcal{P}_S(X)$ is [sober](../properties/sober.md).

## Proof

Let $F \subseteq \mathcal{P}_S(X)$ be a nonempty irreducible closed set, and let $\mathcal{U}$ be the collection of open sets $U \subseteq X$ such that $\square U$ meets $F$. Irreducibility of $F$ implies that $\mathcal{U}$ is closed under finite intersections, and regularity of $X$ shows that $K = \bigcap \mathcal{U}$ is nonempty, compact, and saturated with $K \in F$ and $F = \overline{\{K\}}$. Since $\mathcal{P}_S(X)$ is $T_0$, $K$ is the unique generic point of $F$. $\blacksquare$
