---
name: 'A closed carrier gives a clopen decomposition'
order: 11
when: [carrier]
status: lean
lean: TopologyByExample.OrdinalPatches.System.Carrier.parts
---
## Statement

Let $A$ be a closed carrier. Its copy in $X(K)$ is clopen
and homeomorphic to $A$ with its ordinary ordinal subspace
topology. It is countably compact. Its complement is discrete.

## Proof

The ordinary closed set $A$ remains closed, and each patch
at a point of $A$ lies in $A$, giving openness. For $x\in A$
the patch $[0,x]\cap A$ is a relative ordinary neighbourhood
by [openness of the initial segment](../../../spaces/omega-one/results/closed-initial-segments-open.md).
Hence the relative topology on $A$ is unchanged.
It is countably compact as a closed subset of the
[$\omega$-bounded](../../../spaces/omega-one/omega-bounded.md)
and therefore [countably compact](../../../theorems/omega-bounded-implies-countably-compact.md)
ordinal space. Off $A$ the patches are singletons. $\blacksquare$
