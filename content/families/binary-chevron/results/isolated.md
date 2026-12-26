---
name: The isolated nodes
status: lean
lean: TopologyByExample.BinaryChevron.isolated_iff
order: 1
references:
  - source: nyikos-1997-tree-topologies
    locator: '§2, Example 3'
    note: 'isolated points for the chevron topology'
---
## Statement

A node $x$ is isolated if and only if $D_x$ is finite or the tests
prescribe prefixes and $D_x$ has a greatest element.

## Proof

*Isolating a node.* For finite $D_x$ use $F=D_x$. With prefix tests a
greatest element of $D_x$ alone suffices. Either choice forces the whole
of $x$, and $E(x)$ excludes all its strict extensions.

*An isolated node.* Take $F$ with $N(x,F)=\{x\}$. Every bit of $x$ must
be tested, since changing an untested bit would give another member of
$N(x,F)$. With single-bit tests this gives $D_x=F$. With prefix tests
either $F$ and $D_x$ are both empty or the greatest element of $F$ is the
greatest element of $D_x$. $\blacksquare$
