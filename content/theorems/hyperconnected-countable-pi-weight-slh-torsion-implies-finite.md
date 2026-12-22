---
name: Hyperconnected strongly locally homogeneous spaces with a countable π-base and torsion homeomorphism group
kind: implication
hypotheses: [hyperconnected, t1, countable-pi-weight, strongly-locally-homogeneous, torsion-homeomorphism-group]
conclusion: finite
status: lean
lean: TopologyByExample.HomeoGroups.finite_of_preirreducible_piWeight_slh_torsion
---
## Statement

A [hyperconnected](../properties/hyperconnected.md) [T₁](../properties/t1.md)
[strongly locally homogeneous](../properties/strongly-locally-homogeneous.md)
space with a [countable π-base](../properties/countable-pi-weight.md) and a
[torsion homeomorphism group](../properties/torsion-homeomorphism-group.md)
is [finite](../properties/finite.md).

## Proof

Suppose $X$ is infinite. Enumerate the complements of the members of a
countable π-base as $K_0,K_1,\ldots$. Every proper closed set is contained
in some $K_n$. A finite union of proper closed sets is proper by
hyperconnectedness.

Start with the identity and protect its values on the empty set.
Given a homeomorphism $h$ whose values are protected on a proper closed
set $C$, choose $p$ outside $h[C]$. At step $n$, alter $h$ so that $p$
does not return to itself in the first $n+1$ iterates. For $i=1,\ldots,n+1$,
if $p$ returns at the $i$th step, postcompose with a homeomorphism moving
$p$ and fixing $h[C]$ and all prior positive iterates of $p$. Such a motion
exists by strong local homogeneity since the set to be fixed is closed
and misses $p$, and no point is isolated. Earlier iterates and protected
values are unchanged.

For the resulting map $g$, enlarge $C$ by adjoining $K_n$, $g^{-1}[K_n]$
and the points $p,g(p),\ldots,g^n(p)$. This is still a proper closed set.
Agreement with $g$ on it prevents the $(n+1)$st power from being the identity.

The protected sets exhaust $X$ since singletons are proper closed.
The eventual values define an injection since any two points are eventually
protected. They give a surjection since the protected images exhaust $X$ too.
Every proper closed set lies in some $K_n$, so its image and preimage agree
with those under the corresponding $g$. Thus the limiting bijection is a
homeomorphism, yet it has infinite order. $\blacksquare$
