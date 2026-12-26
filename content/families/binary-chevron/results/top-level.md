---
name: The top level as a Cantor cube
status: lean
lean: TopologyByExample.BinaryChevron.isEmbedding_branch
order: 2
references:
  - source: nyikos-1997-tree-topologies
    locator: '§2, Example 3'
    note: 'the Cantor set at the top of the Cantor tree'
---
## Statement

Suppose the tests prescribe single bits or every element of $I$ has only
finitely many predecessors. Sending an element of the product
$\{0,1\}^I$ to the corresponding full branch is a topological embedding.

## Proof

For a full branch $x$ the set $E(x)$ is the entire tree. Each test on the
top level prescribes only finitely many bits, so its preimage is open in
the product. Conversely, the requirement that a branch take a given value
at $i$ is open on the top level, since the test at $i$ enforces it.
These requirements generate the product topology. $\blacksquare$
