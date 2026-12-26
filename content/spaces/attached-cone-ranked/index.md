---
name: "Cone with attached lines over a Lindelöf non-D space with a non-Gδ singleton"
family: attached-cones
hypothesis: [nonempty, small, lindelof, non-d, not-locally-connected, no-gdelta, sequential]
order: 4
witness: {X: "TopologyByExample.RankedSupports.Space"}
witness_proofs:
  nonempty: "TopologyByExample.RankedSupports.nonempty"
  small: "TopologyByExample.RankedSupports.cardinality.le"
  lindelof: "TopologyByExample.RankedSupports.lindelof"
  non-d: "TopologyByExample.RankedSupports.not_vanDouwenDSpace"
  not-locally-connected: "TopologyByExample.AttachedCone.ranked_not_locallyConnected"
  no-gdelta: "TopologyByExample.RankedSupports.not_gdeltaPoints"
  sequential: "by have := TopologyByExample.RankedSupports.frechet; infer_instance"
example: "the space of ranked supports"
example_name: "the cone with attached lines over the space of ranked supports"
construction: base
lean:
  module: TopologyByExample.Spaces.AttachedConeExamples
forms:
  subject: "a cone with attached lines over a Lindelöf non-D space with a non-Gδ singleton"
---
## Definition

Take a [cone with attached lines](../../families/attached-cones/index.md)
over a nonempty sequential regular Hausdorff Lindelöf space $X$ of cardinality
at most $\mathfrak c$ with a singleton which is not a $G_\delta$.
Assume that $X$ is neither locally connected nor a D-space.

For example, the [space of ranked supports](../ranked-supports/index.md)
has [cardinality continuum](../ranked-supports/cardinality-c.md) and
the [empty support is not a $G_\delta$ point](../ranked-supports/gdelta-points.md).
It is [Fréchet–Urysohn](../ranked-supports/frechet-urysohn.md), hence sequential.
It is totally disconnected as a subspace of a Cantor cube. Local
connectedness would make it [discrete](../../theorems/locally-connected-totally-disconnected-implies-discrete.md).
Then the whole space would serve as a closed discrete kernel for every
neighbourhood assignment, contradicting
[failure of the D-space property](../ranked-supports/van-douwen-d-space.md).

## Description

Since $X$ is [paracompact](../../theorems/regular-lindelof-implies-paracompact.md),
so is [the attachment](../../families/attached-cones/values/paracompact.md).
In particular this is a [meta-Lindelöf](../../families/attached-cones/values/meta-lindelof.md)
[cut-point space](../../families/attached-cones/values/cut-points.md)
which is [not a D-space](../../families/attached-cones/values/non-d.md).
It has a [closed discrete subset of size continuum](../../families/attached-cones/values/closed-discrete-continuum.md).
It is [sequential](../../families/attached-cones/values/sequential.md)
and [fails to be Fréchet–Urysohn](../../families/attached-cones/values/not-frechet.md).
