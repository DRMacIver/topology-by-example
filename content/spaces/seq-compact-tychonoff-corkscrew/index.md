---
name: Sequentially compact Tychonoff corkscrew
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "by nonempty_of_literal (TopologyByExample.OpenProblemFrontierSpaces.seqCompactTychonoffCorkscrew_not_completelyRegular)"}
lean:
  type: TopologyByExample.OpenProblemFrontierSpaces.SeqCompactTychonoffCorkscrew
  module: TopologyByExample.Spaces.OpenProblemFrontierSpaces
forms:
  subject: the sequentially compact Tychonoff corkscrew
---
## Definition

Take integer-indexed copies of the deleted ordinal square $[0, \omega_1]^2 \setminus \{(\omega_1, \omega_1)\}$, glued alternately along their top and right edges as in the Tychonoff corkscrew, and adjoin two ideal ends $a^+$ and $a^-$ whose basic neighbourhoods consist of all copies above $N$ or below $-N$, respectively.

## Description

This space is regular and $T_1$ (hence Hausdorff) and sequentially compact (hence countably compact), yet it is not completely regular because every continuous real-valued function takes the same value at both ideal ends.
