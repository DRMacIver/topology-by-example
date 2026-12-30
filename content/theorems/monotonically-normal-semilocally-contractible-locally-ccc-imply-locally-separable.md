---
name: 'Locally ccc semilocally contractible monotonically normal spaces are locally separable'
kind: implication
hypotheses: [monotonically-normal, semilocally-contractible, locally-ccc]
conclusion: locally-separable
status: lean
lean: TopologyByExample.MonotoneContraction.locallySeparable
---
## Statement

Every [locally ccc](../properties/locally-ccc.md)
[semilocally contractible](../properties/semilocally-contractible.md)
[monotonically normal](../properties/monotonically-normal.md) space is
[locally separable](../properties/locally-separable.md).

## Proof

Each point has an open neighbourhood $U$ satisfying the countable chain
condition and with nullhomotopic inclusion into the whole space.
Indeed, intersect the interiors of neighbourhoods witnessing the two
local conditions. The countable chain condition passes to open
subspaces, and the homotopy restricts to $U$.

By [countable approximation of the contraction](monotone-contraction-separable-images.md),
$U$ lies in the closure of a countable set $D$ of ambient points.
Since $U$ is open, $D\cap U$ is dense in $U$. $\blacksquare$

## Remarks

If the whole space satisfies the countable chain condition, it is
[weakly Lindelöf](countable-chain-condition-implies-weakly-lindelof.md) and hence [separable](locally-separable-weakly-lindelof-implies-separable.md).
