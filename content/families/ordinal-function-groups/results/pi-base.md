---
name: 'A point-finite $\pi$-base'
order: 5
status: lean
lean: TopologyByExample.OrdinalFunction.point_finite
references:
  - source: tkachuk-point-countable-pi-bases
    locator: 'Corollary 3.10, p. 60'
    note: 'The point-countable conclusion there uses consecutive pairs. On a closed ordinal, compactness gives finiteness at a fixed positive scale.'
---
## Statement

$H_\alpha(G)$ has a *point-finite $\pi$-base*, a family of nonempty
open sets such that every nonempty open set contains a member and
each point belongs to only finitely many members.

## Proof

Use the jump sets $J_i$ of the [density argument](invariants.md).
For each nonempty open set $U$, all but finitely many $J_i$ meet
$U$. Indeed, choose a nonempty basic open set inside $U$. Except
for finitely many $i$, both $i$ and $i+1$ are outside its finite
set of coordinates. [Interpolate](interpolation.md) the values
$y,z$ there while retaining the prescribed coordinates.

Take a base $\mathcal B$ of size $\aleph_\alpha$ consisting of
nonempty sets and choose distinct indices $i(B,n)<\kappa$ for all
$(B,n)\in\mathcal B\times\mathbb N$. Retain the nonempty sets
$B\cap J_{i(B,n)}$. Every $B$ contains one, giving a $\pi$-base.
Each function belongs to only [finitely many jump sets](jumps.md)
and no index is used twice. $\blacksquare$
