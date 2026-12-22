---
name: Coherence of the space of paired intervals
kind: general
concerns: {properties: [artinian, coherent, locally-finite]}
status: lean
lean: TopologyByExample.PairedInterval.coherent_iff
---
## Statement

Let $A$ be a well-order in its lower set topology. The
[paired interval space](artinian-paired-intervals.md) $I(A)$
is [coherent](../properties/coherent.md) if and only if $A$
is [locally finite](../properties/locally-finite.md).

## Proof

*Suppose $A$ is locally finite.* Then $I(A)$ is locally finite,
since the least neighbourhood of $[s,t]_b$ uses only endpoints in
the finite set $\{r\in A:r\le t\}$. Thus $I(A)$ is
[anticompact](locally-finite-implies-anticompact.md), hence
[coherent](anticompact-implies-coherent.md).

*Suppose $I(A)$ is coherent.* For each $t\in A$ take the principal
lower sets at $[t,t]_0$ and $[t,t]_1$. These are saturated and
compact, since an open set containing their greatest element contains
the corresponding whole lower set. Their intersection consists
precisely of intervals whose upper endpoint is strictly below $t$.
It is compact by coherence. The continuous upper endpoint projection
therefore makes $\{r\in A:r<t\}$ compact.

By induction on $t$, each $\{r:r\le t\}$ is finite. Indeed, cover
the compact strict initial segment at $t$ by the principal lower
sets at its members. They are finite by induction, so a finite
subcover gives finiteness of the strict initial segment. Adjoin
$t$ to obtain a finite neighbourhood.
