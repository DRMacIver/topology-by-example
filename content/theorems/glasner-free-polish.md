---
name: 'A monothetic Polish group without nontrivial continuous characters acting freely on a compact space'
kind: general
status: lean
lean: TopologyByExample.GlasnerStudy.free_polish
concerns:
  properties: [polish, compact, metrizable, admits-topological-group-structure]
  spaces: [circle]
references:
  - {source: pearl-2007-open-problems-ii, locator: 'Chapter 44, Questions 1 and 3, pp. 439–440', note: 'The motivating question'}
  - {source: monothetic-glasner-2026, locator: 'Main theorem', note: 'The original group and compact action with the generator moving every point'}
---
## Statement

There is a nontrivial abelian [Polish](../properties/polish.md)
group $G$ with no nontrivial continuous character into the
[circle](../spaces/circle/index.md), acting continuously and freely
on a nonempty [compact](../properties/compact.md)
[metrizable](../properties/metrizable.md) space. A dense cyclic
subgroup has all its orbits dense. Every positive power of its
generator still generates $G$ densely.

## Proof

Take the [minimal shift with simultaneous rotation limits](minimal-shift-rotation-tests.md)
on $X$. Close its powers in the homeomorphism group with compact-open
convergence of both maps and inverses. This group embeds by
$h\mapsto(h,h^{-1})$ as the closed set of inverse pairs in $C(X,X)^2$,
since composition is continuous. The uniform metric from a compatible
complete metric on $X$ is complete on $C(X,X)$ and induces the
compact-open topology. The closure $G$ is therefore completely
metrizable, and the countably many powers are dense. Commutativity
extends from them by continuity.

Evaluation gives a jointly continuous action, [free by minimality](minimal-powers-free.md).
The shift moves every point, so $G$ is nontrivial. Its simultaneous
limits hold in $G$ as well, forcing [trivial characters](simultaneous-rotation-characters.md)
and [dense generation by each positive power](simultaneous-rotation-powers.md). $\blacksquare$
