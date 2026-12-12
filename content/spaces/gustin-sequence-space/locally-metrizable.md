---
value: true
status: lean
lean: TopologyByExample.LocalMore.gustin
---
## Proof

Each basic set is relatively closed among word points in the following
sense. If a word $s$ is in its closure, take a neighbourhood of $s$ requiring
all new letters to exceed every letter of the finitely many prefixes
defining the basic set. A word in the intersection extends one of those
prefixes. That prefix must already be a prefix of $s$, since otherwise
its next letter would be too small. The remaining letters of $s$ therefore
satisfy the threshold for the basic set, so $s$ itself belongs.

A basic neighbourhood contains at most one pair point. At any point in
this neighbourhood one can shrink a basic set so its relative closure
lies in the original set. The word points cause no problem by the argument
above. If the pair point has to be excluded, use Hausdorffness to shrink
away from it. This proves regularity. The neighbourhood is countable and
first countable, hence second countable and
[metrizable](../../theorems/regular-t2-second-countable-implies-metrizable.md). $\blacksquare$
