---
name: Cozero complements from the semiregularization
kind: implication
hypotheses: [feebly-compact, regular-gdelta-diagonal]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.RegularGDeltaDiagonal.cozeroComplemented
---
## Statement

Every [feebly compact](../properties/feebly-compact.md) space with a
[regular $G_\delta$-diagonal](../properties/regular-gdelta-diagonal.md)
is [cozero complemented](../properties/cozero-complemented.md).

## Proof

Let $U$ be a cozero set in $X$. Since $U$ is open, the exterior
$X\setminus\overline U$ is regular open. Hence $\overline U$ is closed
in the [compact metrizable semiregularization](feebly-compact-regular-gdelta-diagonal-imply-submetrizable.md)
of $X$. Every closed set in a metric space is a zero set. The same
function witnessing this for $\overline U$ remains continuous in the
finer topology of $X$. Thus the exterior is a cozero set in $X$. It
misses $U$ and their union is dense. $\blacksquare$
