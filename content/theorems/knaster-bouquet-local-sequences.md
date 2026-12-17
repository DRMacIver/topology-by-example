---
name: Sequences in Knaster–Kuratowski bouquets over locally compact spaces
kind: transfer
operator: knaster-bouquet
clauses:
  - [~arg1.weakly-locally-compact, ~arg1.t2, ~arg1.frechet-urysohn, result.frechet-urysohn]
  - [~arg1.weakly-locally-compact, ~arg1.t2, ~arg1.sequential, result.sequential]
status: lean
lean: TopologyByExample.KnasterDowkerBouquet.frechet_local
lean_proof: "⟨fun _ _ _ ↦ TopologyByExample.KnasterDowkerBouquet.frechet_local, fun _ _ _ ↦ TopologyByExample.KnasterDowkerBouquet.sequential_local⟩"
---
## Statement

Over a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space, the
[Knaster–Kuratowski bouquet](../operators/knaster-bouquet.md) inherits
[sequentiality](../properties/sequential.md) and the
[Fréchet–Urysohn property](../properties/frechet-urysohn.md).

## Proof

For a base point $x$ choose a compact neighbourhood $K$ in the index space.
The bouquet over $K$ sits inside the full bouquet with the subspace topology,
as is seen by restricting the collars to $K$. It contains a neighbourhood of
$x$, since we can take a collar over the interior of $K$.

Each of the two properties passes to $K$ because $K$ is closed. In either
case $K$ is compact Hausdorff and sequential, hence
[sequentially compact](sequential-countably-compact-implies-sequentially-compact.md).
The bouquet over $K$ thus inherits
[sequentiality](knaster-bouquet-sequential.md) or the
[Fréchet–Urysohn property](knaster-bouquet-frechet-urysohn.md), respectively.

Every closure point at $x$ can be tested in this smaller bouquet.
In the Fréchet–Urysohn case this gives a convergent sequence.
In the sequential case a sequentially closed set has closed trace on
the smaller bouquet, so it contains $x$ if $x$ lies in its closure.
Away from the base, first countability suffices in both cases. $\blacksquare$
