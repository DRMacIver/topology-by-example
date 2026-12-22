---
name: Polish spaces are K-analytic
kind: implication
hypotheses: [polish]
conclusion: k-analytic
status: lean
lean: TopologyByExample.CompactlyAnalytic.of_polish
---
## Statement

Every [Polish](../properties/polish.md) space is [K-analytic](../properties/k-analytic.md).

## Proof

For the empty space take every $K_f$ to be empty. A nonempty Polish space $X$ is the image of a continuous map
$s:\mathbb N^{\mathbb N}\to X$. Put $K_f=\{s(f)\}$. If $s(f)$ lies in an open set $U$, then $s(g)\in U$ for all $g$ in the open
set $s^{-1}(U)$, which contains $f$. $\blacksquare$
