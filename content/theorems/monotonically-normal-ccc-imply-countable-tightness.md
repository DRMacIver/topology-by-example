---
name: Monotonically normal spaces with the countable chain condition have countable tightness
kind: implication
hypotheses: [monotonically-normal, countable-chain-condition]
conclusion: countable-tightness
status: lean
lean: TopologyByExample.MonotoneContraction.countablyTight
---
## Statement

Every [monotonically normal](../properties/monotonically-normal.md) space with the
[countable chain condition](../properties/countable-chain-condition.md)
has [countable tightness](../properties/countable-tightness.md).

## Proof

Such a space is [hereditarily Lindelöf](monotonically-normal-countable-chain-condition-imply-hereditarily-lindelof.md).
Thus each subspace has [countable spread](hereditarily-lindelof-implies-countable-spread.md)
and satisfies the [countable chain condition](countable-spread-implies-countable-chain-condition.md).
Apply the [closure lemma](monotonically-normal-ccc-subspace-closure.md) to each subspace. $\blacksquare$
