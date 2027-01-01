---
name: Every quasi-Polish space is K-analytic
kind: implication
hypotheses: [quasi-polish]
conclusion: k-analytic
status: lean
lean: TopologyByExample.QuasiPolishSpace.compactlyAnalytic
---
## Statement

Every [quasi-Polish](../properties/quasi-polish.md) space is
[K-analytic](../properties/k-analytic.md).

## Proof

If $X$ is empty, take every $K_f$ to be empty. Otherwise $X$ is a
nonempty [$T_0$ space](quasi-metrizable-implies-t0.md), so there is a
[continuous open surjection](quasi-polish-baire-open-image.md)
$g:\mathbb N^{\mathbb N}\to X$. The compact sets $K_f=\{g(f)\}$ cover $X$.
For each open $U\subseteq X$ the set of $f$ with $K_f\subseteq U$ is
$g^{-1}(U)$, which is open. $\blacksquare$
