---
name: Networks reflected by the Katětov extension
kind: transfer
operator: katetov-extension
clauses:
  - [~result.countable-network, arg1.countable-network]
  - [~result.countable-k-network, arg1.countable-k-network]
  - [~result.sigma-locally-finite-network, arg1.sigma-locally-finite-network]
  - [~result.sigma-locally-finite-k-network, arg1.sigma-locally-finite-k-network]
  - [~result.locally-countable-network, arg1.locally-countable-network]
  - [~result.locally-countable-k-network, arg1.locally-countable-k-network]
status: lean
lean: TopologyByExample.KatetovExtension.reflect_sigmaLocallyFiniteKNetwork
lean_proof: >-
  ⟨TopologyByExample.KatetovExtension.reflect_countableNetwork,
   TopologyByExample.KatetovExtension.reflect_countableKNetwork,
   TopologyByExample.KatetovExtension.reflect_sigmaLocallyFiniteNetwork,
   TopologyByExample.KatetovExtension.reflect_sigmaLocallyFiniteKNetwork,
   TopologyByExample.KatetovExtension.reflect_locallyCountableNetwork,
   TopologyByExample.KatetovExtension.reflect_locallyCountableKNetwork⟩
---
## Statement

If the [Katětov extension](../operators/katetov-extension.md) of $X$ has a
[countable network](../properties/countable-network.md) or
[countable $k$-network](../properties/countable-k-network.md),
then $X$ has one of the same kind. This holds also for
[σ-locally finite networks](../properties/sigma-locally-finite-network.md),
[σ-locally finite $k$-networks](../properties/sigma-locally-finite-k-network.md),
and the local versions of the
[countable network](../properties/locally-countable-network.md) and
[countable $k$-network](../properties/locally-countable-k-network.md)
conditions.

## Proof

Intersect network members with the [original copy](katetov-extension-embedding.md)
of $X$. The traces of a countable family are countable and the
traces of a locally finite family are locally finite.

Each open set of $X$ remains open in the extension. A network
therefore supplies a member around any given point inside the
open set. For a $k$-network, a compact set inside that open set
is compact in the extension, so it is covered by finitely many
network members contained in the open set. In both cases the
traces suffice. For the local conditions, apply the same argument
within the chosen neighbourhoods, using that each relatively open
set in the smaller neighbourhood is a trace of one in the larger
neighbourhood. $\blacksquare$
