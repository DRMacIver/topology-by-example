---
name: Perfectly normal spaces are cozero complemented
kind: implication
hypotheses: [perfectly-normal]
conclusion: cozero-complemented
status: lean
lean: TopologyByExample.perfectlyNormal_cozeroComplemented
---
## Statement

Every [perfectly normal](../properties/perfectly-normal.md) space is
[cozero complemented](../properties/cozero-complemented.md).

## Proof

For a cozero set $U$, its closure is a zero set by
[perfect normality](../properties/perfectly-normal.md). Hence the exterior
$X \setminus \overline{U}$ is a cozero set. It misses $U$, and the two sets
have dense union. $\blacksquare$
