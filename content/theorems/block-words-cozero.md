---
name: The isolated sequence in the word space has no cozero complement
kind: general
concerns: {properties: [cozero-complemented, functionally-hausdorff]}
status: lean
lean: TopologyByExample.BlockWords.Block.not_cozero
---
## Statement

When there is at least one letter, the
[space of words](block-words.md) is not
[cozero complemented](../properties/cozero-complemented.md).

## Proof

The points $d_i$ form a cozero set, being a countable union of clopen
singletons. Any disjoint cozero set $V$ misses the empty word $o$,
since $V$ is open and the $d_i$ converge to $o$.
By [constancy on words](block-words-real-maps.md), $V$ then misses
every word. Thus the union of the two cozero sets misses a nonempty
open neighbourhood of any word of length one, chosen to contain
only words. $\blacksquare$
