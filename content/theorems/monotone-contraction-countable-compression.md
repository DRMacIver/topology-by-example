---
name: 'Separable metrizable compressions of ccc spaces admitting an injection into a semilocally contractible monotonically normal space'
kind: general
concerns:
  properties: [monotonically-normal, semilocally-contractible, countable-chain-condition, separable-compression]
status: lean
lean: TopologyByExample.MonotoneContraction.compression_of_injection
---
## Statement

Let $Y$ satisfy the
[countable chain condition](../properties/countable-chain-condition.md).
If $Y$ admits a continuous injection into a
[semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space $X$,
then $Y$ has a
[separable metrizable compression](../properties/separable-compression.md).

## Proof

Let $Z\subseteq X$ be the image of the injection. It satisfies the
countable chain condition by continuity and is monotonically normal.
Hence it is
[hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md)
and [perfectly normal](regular-hereditarily-lindelof-implies-perfectly-normal.md).

Each point of $Z$ has a closed neighbourhood $K$ in $Z$ satisfying
the countable chain condition and with nullhomotopic inclusion into
$X$. Indeed, choose an open neighbourhood in $X$ with nullhomotopic
inclusion, and take for $K$ the closure in $Z$ of an open neighbourhood
in $Z$ small enough that its closure stays inside the chosen set.
This is possible by regularity. The open set in $Z$ satisfies the
countable chain condition, and so does its closure by density.

Since $K$ is hereditarily Lindelöf, the [triangle argument](monotone-contraction-triangles.md)
applied to its nullhomotopy gives countably many continuous real-valued
functions separating its points. Extend them to $Z$ by the Tietze
extension theorem. Adjoin a continuous real-valued function on $Z$
whose zero set is exactly $K$, using perfect normality. This family
separates each point of $K$ from every other point of $Z$.

Take a countable subcover by the interiors of such $K$. Combining
the resulting functions gives a continuous injection of $Z$ into a
countable power of $\mathbb R$. Compose with the original injection
from $Y$ and pull back the subspace topology of the image. It is
separable and metrizable, and is coarser than the topology of $Y$.
$\blacksquare$
