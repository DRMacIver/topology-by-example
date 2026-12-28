---
name: 'Continuous maps to regular spaces'
order: 8
status: lean
lean: TopologyByExample.ThinDeletion.continuous_original
references:
  - source: njastad-1965-nearly-open
    locator: 'Proposition 8, p. 966'
    note: 'Continuous maps to regular spaces within an α-class.'
---
## Statement

For a [regular](../../../properties/regular.md) target $Y$,
a map $X_\kappa\to Y$ is continuous precisely when it is
continuous on $X$.

## Proof

*From $X$ to the refinement.* Original opens remain open.

*From the refinement to $X$.* Let $K$ be a closed neighbourhood
of $f(x)$. Find $x\in U\setminus N\subseteq f^{-1}(K)$.
The original open $U\setminus\overline N$ is dense in $U$,
and its closure is [unchanged](alpha-class.md). Since
$f^{-1}(K)$ is refined closed, it contains $U$.
The closed neighbourhoods form a neighbourhood base in $Y$,
which proves continuity on $X$. $\blacksquare$
