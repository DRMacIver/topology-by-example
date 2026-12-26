---
name: Sequential compactness
order: 17
status: lean
lean: TopologyByExample.InfiniteChain.seqCompact_iff
---
## Statement

The extension $E$ is sequentially compact if and only if $Z$ is
sequentially compact.

## Proof

*From $Z$ to $E$.* Suppose $Z$ is sequentially compact. Every sequence in $E$ admits a
subsequence whose projection converges to some $z\in Z$. This
subsequence converges to the old point $z$. Indeed each open
neighbourhood of $z$ contains the inverse image of its trace on $Z$,
since containing $o$ forces it to contain the whole chain.

*From $E$ to $Z$.* $Z$ is a [continuous image](kernel.md) of $E$. $\blacksquare$
