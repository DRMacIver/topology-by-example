---
name: Compact open bases
order: 12
when: [closed]
status: lean
lean: TopologyByExample.InfiniteChain.prespectral_iff
---
## Statement

Suppose compact residuals are closed. Then $E$ has a basis of compact
open sets if and only if $Z$ has one.

## Proof

*From $Z$ to $E$.* If $Z$ has such a basis, the
[neighbourhoods](neighbourhoods.md) $W_y\cap\pi^{-1}V$ with $V$
compact open suffice for $E$. They are open and project onto $V$
because $W_y$ meets every fibre, so they are
[compact](compact-subsets.md).

*From $E$ to $Z$.* The
[continuous](kernel.md) [open](open-projection.md) surjection $\pi$
sends a compact open basis of $E$ to one of $Z$. $\blacksquare$
