---
name: "Recognizing weak σ-discreteness by a rank"
kind: general
concerns: {properties: [alexandrov, weakly-sigma-discrete]}
status: lean
lean: TopologyByExample.WeaklySigmaDiscreteSpace.of_rank
---
## Statement

An [Alexandrov](../properties/alexandrov.md) space $X$ is
[weakly σ-discrete](../properties/weakly-sigma-discrete.md) if there is a map $r:X\to\mathbb N$ such that
$r(x)<r(y)$ whenever $x\ne y$ and $x\in\overline{\{y\}}$.

## Proof

Use the level sets of $r$ as layers. The smallest open
neighbourhood of $x$ consists of those $y$ with
$x\in\overline{\{y\}}$. Thus it meets the level of $x$
only at $x$. The set $\{x:r(x)\ge n\}$ contains the
smallest neighbourhood of each of its points, hence is
open. Its complement is the required closed initial union. $\blacksquare$
