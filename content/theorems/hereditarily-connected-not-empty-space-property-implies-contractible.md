---
name: A space that is hereditarily connected and nonempty is contractible
kind: implication
hypotheses:
- hereditarily-connected
- ~empty-space-property
conclusion: contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.a8_1
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_1 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is hereditarily connected](../properties/hereditarily-connected.md) and [is nonempty](../properties/empty-space-property.md), then $X$ [is contractible](../properties/contractible.md).

## Proof

Choose $a\in X$, using nonemptiness. For each $x\in X$ there is a point
$m(x)\in\{x,a\}$ belonging to every open set that meets $\{x,a\}$.
Otherwise one open set would meet the pair only at $x$ and another
only at $a$, making it a disconnected two-point subspace.

Put $H(x,0)=x$, $H(x,1)=a$ and $H(x,t)=m(x)$ for $0<t<1$. For any
open $U\subseteq X$, the inverse image $H^{-1}(U)$ is $U\times[0,1)$
if $a\notin U$, and $(U\times[0,1))\cup(X\times(0,1])$ if $a\in U$.
Both sets are open in $X\times[0,1]$. Thus $H$ contracts $X$ to $a$
and fixes $a$ throughout. $\blacksquare$

## Examples

* [The circle](../spaces/circle/index.md) is not contractible and is nonempty.
* [The empty space](../spaces/empty-space/index.md) is not contractible and is hereditarily connected.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is nonempty and is hereditarily connected.
