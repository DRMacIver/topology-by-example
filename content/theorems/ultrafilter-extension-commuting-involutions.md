---
name: 'A fixed-point-free involution yields commuting involutions of an ultrafilter closed extension without a common fixed point'
kind: general
concerns:
  operators: [ultrafilter-attachment]
  properties: [fixed-point-property, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.CantorUltrafilter.no_common
---
## Statement

Let $E=R\sqcup\mathbb N$ be the
[ultrafilter attachment](../operators/ultrafilter-attachment.md)
with all of $R$ marked and a free ultrafilter on $\mathbb N$.
If $R$ has a fixed-point-free involutive homeomorphism, $E$ has
a sequence of commuting involutive homeomorphisms with no common
fixed point.

## Proof

Use the given involution on $R$ at every step. On $\mathbb N$ let the
$n$th map interchange $2n$ and $2n+1$ and fix all other points.
Each map is a homeomorphism since its restriction to $R$ preserves
openness and changing a large set at finitely many natural numbers
preserves largeness. The swaps have disjoint supports, so all maps
commute. Every point of $R$ moves at every step and each natural
number moves at one step. $\blacksquare$
