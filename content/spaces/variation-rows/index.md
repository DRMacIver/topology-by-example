---
name: Row space with finite variations under CH
family: wide-matrix-powers
requires: [ch]
hypothesis: [ch, variations, nonempty, single]
hypothesis_phrase: 'CH holds, $M$ admits finite variations and $A$ is a singleton'
witness:
  m: 'TopologyByExample.PowerRows.variationMatrix required_pos_ch'
  A: 'Unit'
witness_proofs:
  ch: required_pos_ch
  variations: TopologyByExample.PowerRows.variations_ch required_pos_ch
example: 'the rows chosen in finite groups of variations under CH'
example_name: 'the row space with finite variations'
order: 2
construction: base
lean:
  module: TopologyByExample.Spaces.PowerRowsProfiles
forms:
  subject: 'a row space with finite variations under CH'
---
## Definition

Assume [CH](../../axioms/ch.md). Take the single factor $X_M$ of a
[matrix admitting finite variations](../../families/wide-matrix-powers/index.md).
One example comes from the
[recursion in finite groups of rows](../../families/wide-matrix-powers/results/variations.md)
in the Cantor cube on $\mathcal P(\omega_1)$.

## Description

The row space is [Menger](../../families/wide-matrix-powers/values/menger.md)
and [hereditarily Lindelöf](../../families/wide-matrix-powers/values/single-hereditarily-lindelof.md).
The ability to vary one bit while preserving countably many others
[prevents a $G_\delta$ diagonal](../../families/wide-matrix-powers/values/not-gdelta-diagonal.md)
and [gives an $\omega$-cover with no countable $\omega$-subcover](../../families/wide-matrix-powers/values/not-omega-lindelof.md).
In particular [some finite power fails Lindelöfness](../../theorems/omega-lindelof-finite-powers.md).
