---
name: Weak contractibility is determined by convergent sequences
kind: general
concerns:
  properties: [weakly-contractible, first-countable]
status: lean
lean: TopologyByExample.SeqEquiv.weakContractible_iff
---
## Statement

If a bijection $e\colon X\to Y$ preserves convergent sequences
and their limits in both directions, $X$ is
[weakly contractible](../properties/weakly-contractible.md)
if and only if $Y$ is.

## Proof

The spaces are simultaneously nonempty or empty. For every $n\ge 0$
the sphere $S^n$ is first countable, so the bijection induces
a [bijection on homotopy classes](sequential-equivalence-homotopy.md)
of maps out of $S^n$. It carries constant maps to constant maps
in both directions. In particular this argument tests paths between
pairs of points by taking $n=0$. $\blacksquare$
