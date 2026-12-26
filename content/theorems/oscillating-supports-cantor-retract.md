---
name: "A Cantor retract of the space of oscillating supports"
kind: general
concerns:
  spaces: [oscillating-supports]
  properties: [scattered, has-nontrivial-convergent-sequence, compact, van-douwen-d-space]
status: lean
lean: TopologyByExample.OscillatingSupports.cantor_retract
---
## Statement

The [space of oscillating supports](../spaces/oscillating-supports/index.md)
has a retract homeomorphic to [Cantor space](../spaces/cantor-set/index.md).

## Proof

The space [fails the D-space property](../spaces/oscillating-supports/van-douwen-d-space.md).
Being Hausdorff, it cannot be compact. Indeed in a compact space finitely
many assigned neighbourhoods suffice, and a finite set in a Hausdorff
space is closed and discrete.

Take a countable open cover without a finite subcover, using
[Lindelöfness](../spaces/oscillating-supports/hereditarily-lindelof.md).
Choose $x_n$ outside the first $n$ members. Each point has an open
neighbourhood meeting $\{x_n:n\in\mathbb N\}$ in only finitely many
points. Thus this set is closed and discrete, and it is infinite since
no point occurs infinitely often. Apply the
[binary cube retraction](oscillating-supports-binary-retract.md). $\blacksquare$
