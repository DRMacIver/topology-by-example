---
name: 'A Luzin set yields a crowded nodec space with no σ-locally finite network'
kind: general
concerns:
  properties: [nodec, countable-pi-weight, completely-normal, t2, extremally-disconnected, pytkeev, hereditarily-separable, hereditarily-lindelof, strongly-paracompact, van-douwen-d-space, rothberger, sigma-locally-finite-network, locally-countable-network]
axioms: [exists-luzin-set]
status: lean
lean: TopologyByExample.NodecOrbit.exists_core
---
## Statement

Assume that [a Luzin set exists](../axioms/exists-luzin-set.md). There is a
dense Luzin set $S$ in [Baire space](../spaces/baire-space/index.md) such that
for every free ultrafilter $r$ on $\mathbb N$ the
[translated refinement](translated-nodec-traces.md) $X_r(S)$ has all of the
following properties.

* It is [Hausdorff](../properties/t2.md),
  [completely normal](../properties/completely-normal.md) and hence normal,
  and has no [isolated point](../properties/has-isolated-point.md).
* It has [countable π-weight](../properties/countable-pi-weight.md), so it is
  [separable](../properties/separable.md) and satisfies the
  [countable chain condition](../properties/countable-chain-condition.md).
* It is [nodec](../properties/nodec.md),
  [extremally disconnected](../properties/extremally-disconnected.md) and
  [Pytkeev](../properties/pytkeev.md).
* It is [hereditarily separable](../properties/hereditarily-separable.md) and
  [hereditarily Lindelöf](../properties/hereditarily-lindelof.md), and all its
  subspaces are [Rothberger](../properties/rothberger.md).
* It is [strongly paracompact](../properties/strongly-paracompact.md) and a
  [van Douwen D-space](../properties/van-douwen-d-space.md).
* It has neither a
  [σ-locally finite network](../properties/sigma-locally-finite-network.md) nor a
  [locally countable network](../properties/locally-countable-network.md). In
  particular it has no [countable network](../properties/countable-network.md)
  and no [countable $k$-network](../properties/countable-k-network.md).

## Proof

Adjoin all eventually zero sequences to a Luzin set in Baire space.
The result $S$ is dense and remains a Luzin set since we have added
only countably many points. Let $r$ be any free ultrafilter on $\mathbb N$.

Each nonempty basic trace $U^*$ contains $S\cap U$. Thus there are
no isolated points and the intersections of $S$ with nonempty
ordinary cylinders form a countable π-base. Ordinary open sets
restrict to open sets of the refinement by regularity of Baire space
and the inclusions $S\cap U\subseteq U^*\subseteq S\cap\overline U$.
Hence the space is Hausdorff. It has a clopen base and is
[extremally disconnected](clopen-traces-open-sets.md).
The crowded nodec space therefore has the
[Pytkeev property](nodec-countable-pi-weight-crowded-t1-imply-pytkeev.md).

As in the proof of the [nodec property](translated-nodec-traces.md),
every nowhere dense set stays nowhere dense among the ordinary labels.
The Luzin condition makes it countable. The
[subspace theorem](nodec-subspace-selections.md) gives hereditary
separability, hereditary Lindelöfness and hereditary Rothberger selection.
Now regularity gives
[hereditary paracompactness](hereditarily-lindelof-regular-implies-hereditarily-paracompact.md),
hence [complete normality](hereditarily-paracompact-t2-implies-completely-normal.md),
and [strong paracompactness](regular-lindelof-implies-strongly-paracompact.md).
The [van Douwen D-property](t1-menger-implies-van-douwen-d-space.md)
follows from Menger selection.

Finally extremal disconnectedness gives
[sequential discreteness](extremally-disconnected-t2-implies-sequentially-discrete.md).
In this Lindelöf space a σ-locally finite network would then
[force countability](lindelof-network-no-sequence-countable.md),
contrary to the choice of $S$. A locally countable network would give
[a countable network](locally-countable-network-lindelof-implies-countable-network.md),
which is already σ-locally finite. $\blacksquare$
