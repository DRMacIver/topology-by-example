---
name: Punctiformity in totally path disconnected Polish CDH spaces with a countable dispersion set
kind: implication
hypotheses:
- completely-metrizable
- separable
- countable-dense-homogeneous
- has-countable-dispersion-set
- totally-path-disconnected
conclusion: punctiform
status: lean
lean: TopologyByExample.PolishSpaces.punctiform_of_polish_cdh_cds_tpd
---
## Statement

Let $X$ be a [separable](../properties/separable.md),
[completely metrizable](../properties/completely-metrizable.md),
[countable dense homogeneous](../properties/countable-dense-homogeneous.md)
space with a [countable dispersion set](../properties/has-countable-dispersion-set.md).
If $X$ is [totally path disconnected](../properties/totally-path-disconnected.md),
then it is [punctiform](../properties/punctiform.md).

## Proof

Suppose $K$ is a compact connected subset of $X$ with at least two points.
Since $X$ is second-countable, its [homeomorphism orbits](cdh-orbit-decomposition.md)
are clopen and homogeneous. Connectedness places $K$ in a single orbit $O$.

As a closed subspace, $O$ is completely metrizable and hence Baire. If $D$ is a
countable dispersion set for $X$, then $D \cap O$ is one for $O$, since
$O \setminus D$ is a subspace of the totally disconnected space $X \setminus D$.
Thus the presence of $K$ makes $O$
[locally connected](homogeneous-baire-cds-not-punctiform-implies-locally-connected.md).
Every path in $O$ is constant, so $O$ is
[discrete](locally-connected-completely-metrizable-totally-path-disconnected-implies-discrete.md).
This contradicts the connectedness of $K$. $\blacksquare$
