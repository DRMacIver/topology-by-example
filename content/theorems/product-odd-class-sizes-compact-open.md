---
name: Compact-open group operations with a finite factor of odd class sizes
kind: transfer
operator: product
conditions: [arg1.classes-of-size-at-most-two, arg2.distinct-class-sizes, arg2.odd-class-sizes]
clauses:
  - [~arg1.compact-open-homeo-group, ~arg2.finite, ~arg2.connected, ~arg2.has-closed-point, result.compact-open-homeo-group]
status: lean
lean: TopologyByExample.ClassSize.compactOpen_odd
lean_proof: |-
  fun _ _ _ _ ↦ by
    let := TopologyByExample.nonempty_of_hasClosedPoint (X := Y)
    let : ConnectedSpace Y := ⟨inferInstance⟩
    exact TopologyByExample.ClassSize.compactOpen_odd c1 c2 c3
---
## Statement

Partition each space into classes of points with identical open
neighbourhoods. Suppose the classes of $X$ have at most two elements
and $X$ has a [compact-open topological homeomorphism group](../properties/compact-open-homeo-group.md).
Let $Y$ be a finite connected space with a
[closed point](../properties/has-closed-point.md) and classes of
pairwise distinct odd sizes. Then $X\times Y$ also has a compact-open
topological homeomorphism group.

## Proof

The class of $(x,y)$ has size $|[y]|$ or $2|[y]|$. Its odd part
determines $[y]$, so each homeomorphism $h$ preserves the second
coordinate up to indistinguishability. A closed point $b$ of $Y$
has singleton class, so $h$ acts on $X\times\{b\}$ by an actual
homeomorphism $f$ of $X$.

On the [T₀ quotient](../operators/kolmogorov-quotient.md) of $X$ the projected maps
$x\mapsto\pi_X h(x,y)$ give homeomorphisms independent of $y$ by the
[specialisation argument](product-distinct-class-sizes-compact-open.md).
Hence $h$ is pointwise indistinguishable from $f\times\mathrm{id}_Y$.
Restriction to the slice through $b$ is continuous, and lifting back
preserves every compact-open condition as in the same argument. $\blacksquare$
