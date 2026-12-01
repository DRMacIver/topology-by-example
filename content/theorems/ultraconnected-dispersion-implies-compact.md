---
name: Ultraconnected spaces with dispersion points are compact
kind: implication
hypotheses: [ultraconnected, has-dispersion-point]
conclusion: compact
status: lean
lean: TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasDispersionPoint
---
## Statement

Every [ultraconnected](../properties/ultraconnected.md) space with a
[dispersion point](../properties/has-dispersion-point.md) is
[compact](../properties/compact.md).

## Proof

Let $p$ be a dispersion point. For $q\ne p$, the closure of $\{q\}$ is contained
in $\{p,q\}$. Indeed, if $z$ belonged to that closure and differed from both,
then $\{q,z\}$ would be a nondegenerate [connected](preconnected-between-closure.md) subset of $X\setminus\{p\}$.

If $X\setminus\{p\}$ has at most one point, $X$ is [finite and therefore compact](finite-implies-compact.md).
Otherwise, for each $q\ne p$ choose $r\notin\{p,q\}$. Ultraconnectedness makes
the closures of $\{q\}$ and $\{r\}$ intersect. The preceding containment shows
that their intersection can contain only $p$, so $p\in\overline{\{q\}}$.
Every open neighbourhood of $p$ consequently contains every point of $X$.
An open cover has a member containing $p$; that member is already the whole space.
$\blacksquare$
