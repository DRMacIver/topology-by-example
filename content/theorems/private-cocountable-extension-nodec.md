---
name: 'The nodec condition in the private co-countable extension'
kind: transfer
operator: private-cocountable-extension
conditions: [arg1.nonempty, arg2.nonempty]
clauses:
  - [~result.nodec, arg1.discrete]
  - [~result.nodec, arg2.partition-topology]
  - [~arg1.discrete, ~arg2.partition-topology, result.nodec]
status: lean
lean: TopologyByExample.PrivateCocountableExtension.nodec_iff
lean_proof: >-
  ⟨fun h ↦ (TopologyByExample.PrivateCocountableExtension.nodec_iff.mp h).1,
  fun h ↦ (TopologyByExample.PrivateCocountableExtension.nodec_iff.mp h).2,
  fun h k ↦ TopologyByExample.PrivateCocountableExtension.nodec_iff.mpr ⟨h, k⟩⟩
---
## Statement

Let $X,N$ be nonempty. The [private co-countable extension](../operators/private-cocountable-extension.md)
$P(X,N)$ is [nodec](../properties/nodec.md) if and only if
$X$ is [discrete](../properties/discrete.md) and $N$ has a
[partition topology](../properties/partition-topology.md).

## Proof

Suppose the extension is nodec. Its original subspace $X$ is closed
and nowhere dense because every neighbourhood of an original point
contains a whole copy of $N$. Hence $X$ is
[discrete](nodec-iff-nowhere-dense-discrete.md).

If some $\{n\}$ were nowhere dense in $N$, take the set of its
replicas in all copies. This set is nowhere dense. Indeed any nonempty
open set meets some open copy of $N$, where we can shrink further
to avoid its replica. Yet every neighbourhood of each original point
meets this set, contradicting closedness. Thus $\overline{\{n\}}$
has nonempty interior for every $n$. Any nonempty open subset of
$\overline{\{n\}}$ contains $n$, so each singleton closure is a
neighbourhood of its point. Every closed subset of $N$ is therefore
open, giving a partition topology.

Conversely, if $N$ has a partition topology,
[no nonempty subset of it is nowhere dense](partition-topology-implies-nodec.md).
A nowhere dense set in the extension must then avoid every open copy
of $N$. It is closed as a subset of the closed discrete $X$. $\blacksquare$
