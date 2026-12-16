---
name: Finite words in the incidence chain
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
  - {condition: nontrivial, status: lean, lean: instance}
lean:
  type: TopologyByExample.AlephWords.Words
  module: TopologyByExample.Spaces.General.Bundle29
forms:
  subject: the space of words in the incidence chain
---
## Definition

Apply the [word construction](../../theorems/block-words.md) to the
[incidence chain](../incidence-chain/index.md) with $p=+\infty$,
$q=-\infty$. The letters are the vertices and leaves. In addition
to their finite words, include the isolated sequence converging
to the empty word.

For $P_n$ take $+\infty$, the vertices of height at least $2n+2$
and the leaves of height at least $2n+1$. Reverse heights for $N_n$.
These open neighbourhood bases are disjoint across ends. The
[closed neighbourhood](../incidence-chain/regular.md) with vertex
threshold $2n+2$ and leaf threshold $2n+3$ lies between consecutive
tails at the positive end, and likewise at the negative end with
heights reversed. The letters have clopen neighbourhood bases missing
both ends. Continuous real functions
[agree at the ends](../incidence-chain/results/common-end-values.md).

## Description

This [regular Hausdorff](regular-hausdorff.md) space has a
[$\sigma$-locally finite $k$-network](sigma-locally-finite-k-network.md)
but is [not cozero complemented](cozero-complemented.md).
