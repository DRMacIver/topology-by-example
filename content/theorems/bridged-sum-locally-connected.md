---
name: A bridged sum is locally connected iff both summands are
kind: transfer
operator: bridged-sum
rule: iff-all
property: locally-connected
status: lean
lean: TopologyByExample.BridgedSum.locallyConnected_iff
---
## Statement

The [bridged sum](../operators/bridged-sum.md) $\operatorname{Br}(X,Y)$ is
[locally connected](../properties/locally-connected.md) if and only if $X$ and $Y$
are both locally connected.

## Proof

Local connectedness passes to quotients. Indeed, let $q\colon Z\to W$
be a quotient map from a locally connected space, let $U$ be open in
$W$, and let $C$ be a component of $U$. The inverse image $q^{-1}(C)$ is
a union of components of $q^{-1}(U)$, since each component maps to a
connected set. Those components are open. Hence $q^{-1}(C)$ is open and
so is $C$, which gives local connectedness.

If the two summands are locally connected, so is their disjoint sum
with the interval, hence also its quotient. Conversely, each nonempty
summand is the image of a retraction, which is a quotient map because
it has a continuous section. The condition is vacuous on the empty space. $\blacksquare$
