---
name: A closed-point wedge is a $d$-space iff both summands are
kind: transfer
operator: wedge
clauses:
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~arg1.d-space, ~arg2.d-space, result.d-space]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.d-space, arg1.d-space]
  - [~arg1.has-closed-point, ~arg2.has-closed-point, ~result.d-space, arg2.d-space]
status: lean
lean: TopologyByExample.ClosedPointWedge.dSpace_iff
lean_proof: >-
  ⟨fun hX hY hx hy ↦ by let := hX; let := hY; exact TopologyByExample.ClosedPointWedge.dSpace_iff.mpr ⟨hx, hy⟩,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).1,
  fun hX hY h ↦ by let := hX; let := hY; exact (TopologyByExample.ClosedPointWedge.dSpace_iff.mp h).2⟩
---
## Statement

Suppose $X$ and $Y$ each [have a closed point](../properties/has-closed-point.md).
Their [closed-point wedge](../operators/wedge.md) $X\vee Y$ is
[a $d$-space](../properties/d-space.md) if and only if both summands are $d$-spaces.

## Proof

The [T₀ axiom](wedge-t0.md) holds in the wedge exactly when it holds
in both summands. Write $\leq$ for the specialisation order. In any
space an upper bound $s$ of a set $D$ that belongs to $\overline D$
is a least upper bound. Indeed, for any upper bound $u$ the closed
set $\overline{\{u\}}$ contains $D$ and therefore contains $s$.

Suppose the wedge is a $d$-space. Every nonempty directed set in one
summand is directed in the wedge, since the specialisation order on a
subspace is the restricted order. Its supremum in the wedge belongs to
its closure and thus to the same closed summand. This gives the required
supremum there.

Conversely, suppose both summands are $d$-spaces. Any nonempty directed
set $D$ in the wedge lies in a single summand. Otherwise it would meet
both complements of the summands, which are disjoint open upper sets.
Two points in these respective complements could have no common upper
bound. In the summand containing $D$, its supremum belongs to its
closure. This point remains an upper bound in the closure of $D$ in
the wedge, so is also a supremum there. $\blacksquare$
