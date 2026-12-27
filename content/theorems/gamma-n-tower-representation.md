---
name: 'Representing a $\gamma\mathbb N$-space by a tower'
kind: general
status: lean
lean: TopologyByExample.CompactHausdorff.exists_homeomorph_gammaN_of_gammaNSpace
concerns:
  properties: [locally-compact, t2, separable]
references:
  - source: nyikos-soukup-velickovic-1995
    locator: p. 11
    note: definition of the space and statement of the representation
---
## Statement

A *$\gamma\mathbb N$-space* is a [locally compact](../properties/locally-compact.md)
[Hausdorff](../properties/t2.md) space $\Gamma$ with a countable open
dense discrete subspace $M$ such that $\Gamma\setminus M$ is homeomorphic
to $\omega_1$ with the order topology. Every such space is homeomorphic to
$\gamma(A)$ for some
[increasing $\omega_1$-tower](oca-no-completely-normal-tower-space.md).

## Proof

The set $M$ is infinite, since a finite subset would be closed and could
not be dense with nonempty complement. Identify $M$ with $\mathbb N$ and
its complement with $\omega_1$.

*Compact open sets.* For each $\alpha<\omega_1$ the interval $[0,\alpha]$
is compact and clopen in the remainder. The tail $(\alpha,\omega_1)$ is
therefore closed in $\Gamma$. Cover $[0,\alpha]$ by finitely many open
sets whose closures are compact and miss that tail. Such neighbourhoods
exist by local compactness and regularity. Their union $K_\alpha$ is open
and has compact closure. Its closure adds no point of the remainder and
no point of $M$, since the latter points are isolated. Thus $K_\alpha$
is compact and clopen, with ordinal trace $[0,\alpha]$.

Put $A_\alpha=K_\alpha\cap M$. Every open set containing a point of the
remainder meets $M$ infinitely often, since we could remove any finite
intersection and contradict density. Thus each $A_\alpha$ is infinite.
For $\xi<\eta$, the compact set $K_\xi\setminus K_\eta$ consists of
isolated points, so is finite. The open set $K_\eta\setminus K_\xi$
contains $\eta$ and hence meets $M$ infinitely often. This gives precisely
the tower conditions.

*The neighbourhoods.* With $K_{-1}=\varnothing$, the sets
$(K_\alpha\setminus K_\xi)\setminus F$ for $\xi<\alpha$ and finite
$F\subseteq M$ are the basic sets of $\gamma(A)$ and are open in $\Gamma$.
Conversely, if $U$ is an open neighbourhood of $\alpha$, choose
$\xi<\alpha$, allowing $-1$, with $(\xi,\alpha]\subseteq U$. Then
$K_\alpha\setminus(K_\xi\cup U)$ is a compact subset of $M$, hence finite.
Removing this set gives the required basic neighbourhood inside $U$.
The two topologies agree also at the isolated points. $\blacksquare$
