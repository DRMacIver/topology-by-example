---
name: A space that is hereditarily connected and nonempty admits an H-space structure
kind: implication
hypotheses:
- hereditarily-connected
- ~empty-space-property
conclusion: h-space
status: lean
lean: TopologyByExample.ForbiddenTriples.a8_2
lean_proof: Classical.byContradiction (fun hn ↦ @TopologyByExample.ForbiddenTriples.a8_2 _ _ inferInstance h2 hn)
---
## Statement

If a space $X$ [is hereditarily connected](../properties/hereditarily-connected.md) and [is nonempty](../properties/empty-space-property.md), then $X$ [admits an H-space structure](../properties/h-space.md).

## Proof

Choose a basepoint $a$ in the nonempty space $X$. The
[contraction of a nonempty hereditarily connected space](hereditarily-connected-not-empty-space-property-implies-contractible.md)
can be taken to end at $a$ and fix $a$ throughout. Define
$\mu(x,y)=a$ for every $x,y\in X$. This multiplication is continuous
and $\mu(a,a)=a$. Both translations by $a$ are the constant map with
value $a$, so the contraction gives the required homotopies to the
identity relative to $\{a\}$. $\blacksquare$

## Examples

* [The sphere](../spaces/sphere/index.md) is nonempty and does not admit an H-space structure.
* [The two-point indiscrete space](../spaces/indiscrete-pair/index.md) is nonempty and is hereditarily connected.
* [The empty space](../spaces/empty-space/index.md) does not admit an H-space structure and is hereditarily connected.
