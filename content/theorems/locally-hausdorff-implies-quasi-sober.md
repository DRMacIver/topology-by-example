---
name: Locally Hausdorff spaces are quasi-sober
kind: implication
hypotheses: [locally-hausdorff]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.LocallyHausdorffSpace.quasiSober
---
## Statement

Every [locally Hausdorff](../properties/locally-hausdorff.md) space is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $F$ be a nonempty irreducible closed set. Any two nonempty relatively
open subsets of $F$ meet, since otherwise their complements in $F$ would
cover $F$ by two proper closed subsets.

Take a Hausdorff open neighbourhood $U$ of a point $x\in F$. If $U$
contained another point of $F$, separating the two points in $U$ would
give disjoint nonempty relatively open subsets of $F$. Thus
$F\cap U=\{x\}$. This relatively open singleton meets every nonempty
relatively open subset of $F$, so it is dense in $F$. As $F$ is closed,
$F=\overline{\{x\}}$. $\blacksquare$
