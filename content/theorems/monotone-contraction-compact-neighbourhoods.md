---
name: 'Compact second countable neighbourhoods from local contractions'
kind: general
concerns:
  properties: [monotonically-normal, semilocally-contractible, regular, locally-ccc, countably-compact, weakly-locally-compact, locally-second-countable]
status: lean
lean: TopologyByExample.MonotoneContraction.compact_neighbourhood
---
## Statement

Suppose $Y$ is [regular](../properties/regular.md),
[locally ccc](../properties/locally-ccc.md), and every point of $Y$
has a [countably compact](../properties/countably-compact.md)
neighbourhood. If $Y$ admits a continuous injection into a
[semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space,
then each point of $Y$ has a [compact](../properties/compact.md)
[second countable](../properties/second-countable.md) neighbourhood.

## Proof

Write $e:Y\to X$ for the injection. Fix $p\in Y$, a countably compact
neighbourhood $K$ of $p$, and a neighbourhood $V$ of $p$ satisfying
the countable chain condition. Take an open neighbourhood $O$ of
$e(p)$ whose inclusion into $X$ is nullhomotopic. By regularity, there
is an open neighbourhood $W$ of $p$ with
$$
A=\overline W\subseteq K\cap V\cap e^{-1}(O).
$$
The space $A$ is countably compact as a closed subspace of $K$.
It satisfies the countable chain condition, since $W$ does as an
open subspace of $V$, and disjoint nonempty open sets in $A$ give
disjoint nonempty open sets in $W$ by intersection.

The restriction $e|_A$ is nullhomotopic in $X$, by composition with
the homotopy on $O$. Thus $A$ is compact and second countable by the
[theorem on nullhomotopic injections](monotone-contraction-nullhomotopic-injection.md).
$\blacksquare$
