---
name: Separation axioms in amalgam bouquets
kind: transfer
operator: amalgam-bouquet
conditions: [arg1.nonempty]
clauses:
  - [~arg1.t2, result.t2]
  - [~arg1.urysohn, result.urysohn]
  - [~result.urysohn, arg1.urysohn]
  - [~arg1.functionally-hausdorff, result.functionally-hausdorff]
  - [~result.functionally-hausdorff, arg1.functionally-hausdorff]
  - [~arg1.regular, result.regular]
  - [~result.regular, arg1.regular]
  - [~arg1.completely-regular, result.completely-regular]
  - [~result.completely-regular, arg1.completely-regular]
  - [~result.normal, arg1.normal]
  - [~result.paracompact, arg1.paracompact]
  - [result.semiregular]
status: lean
lean: TopologyByExample.LiphamAmalgam.final_separation_transfers
lean_proof: "TopologyByExample.LiphamAmalgam.final_separation_transfers X"
---
## Statement

Let $X$ be a nonempty space. If $X$ is [Hausdorff](../properties/t2.md), then so is the [amalgam bouquet](../operators/amalgam-bouquet.md) over $X$. The bouquet is a [Urysohn space](../properties/urysohn.md), [functionally Hausdorff](../properties/functionally-hausdorff.md), [regular](../properties/regular.md) or [completely regular](../properties/completely-regular.md) if and only if $X$ has the same property. If the bouquet is [normal](../properties/normal.md) or [paracompact](../properties/paracompact.md), then so is $X$. The bouquet is [semiregular](../properties/semiregular.md) for every $X$.

## Proof

The model of this bouquet is the [Cantor tree metric amalgam](../spaces/cantor-tree-metric-amalgam/index.md). It is [completely metrizable](../spaces/cantor-tree-metric-amalgam/completely-metrizable.md) and [connected](../spaces/cantor-tree-metric-amalgam/biconnected.md), and every subset of its set of ports is closed. The proof for the [countable metric bridge bouquet](countable-metric-bridge-bouquet-separation-axioms.md) uses nothing else about the model, so it applies here with ports in place of apexes. $\blacksquare$
