---
name: Meta-Lindelöf countably metacompact spaces with open homeomorphism orbits are R₀
kind: implication
hypotheses: [open-orbits, meta-lindelof, countably-metacompact]
conclusion: r0
status: lean
lean: TopologyByExample.OrbitCompactClosures.r0_of_meta
---
## Statement

Every [meta-Lindelöf](../properties/meta-lindelof.md)
[countably metacompact](../properties/countably-metacompact.md)
space with [open homeomorphism orbits](../properties/open-orbits.md)
is [R₀](../properties/r0.md).

## Proof

Fix $x\in X$ and write $K=\overline{\{x\}}$. Every open set meeting
$K$ contains $x$. Given a cover of $K$ by ambient open sets, add
$X\setminus K$ and take a point-countable open refinement.
Only countably many members meet $K$, so the original cover has a
countable subcover of $K$.

Add $X\setminus K$ to this subcover and take a point-finite open
refinement. Now only finitely many members meet $K$, giving a finite
subcover. Hence $K$ is compact, and the
[compact point closure criterion](open-orbits-compact-point-closures.md)
applies. $\blacksquare$
