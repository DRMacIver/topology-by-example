---
name: 'Dendrites, circles and uncountable groups'
status: lean
lean: TopologyByExample.juliaSet_group_trichotomy
order: 9
when: [locally-connected]
---
## Statement

If $J_c$ is locally connected, it is a dendrite or a Jordan curve,
or its fundamental group is nonabelian and uncountable at every basepoint
and both $H_1(J_c;\mathbb Z)$ and $H_1(J_c;\mathbb Q)$ are uncountable.

## Proof

The [dendrite](dendrite.md) and [circle](circle.md) cases leave just
the case of disconnected interior. Then $K_c$ has
[infinitely many interior components](../../filled-quadratic-julia-sets/results/components.md).
As in the [dendrite test](dendrite.md), their boundaries are Jordan curves
in $J_c$. Our space $J_c$ is a locally connected metric continuum, hence
locally path connected and path connected.

Choose $n$ of the components and a point in each. Winding numbers about the
chosen points map $\pi_1(J_c,x)$ onto $\mathbb Z^n$. For each chosen domain
follow a path from $x$ to its boundary, traverse the boundary once positively
and return by the reverse path. This gives the corresponding unit vector
since the bounded side is exactly that domain. Surjections for arbitrarily
large $n$ preclude finite generation. Consequently $J_c$ cannot be semilocally
simply connected, by the [finite generation theorem](../../../theorems/compact-hausdorff-locally-path-connected-semilocally-simple-fg-fundamental.md).

Finally $J_c$ has [dimension at most one](../values/dim-at-most-one.md).
In this setting [abelianity](../../../theorems/dimension-one-abelian-semilocally-simple.md)
or countability of any of the [fundamental group](../../../theorems/curve-countable-fundamental-group.md),
[integral first homology](../../../theorems/curve-countable-integral-homology.md)
and [rational first homology](../../../theorems/curve-countable-rational-homology.md)
would give semilocal simple connectedness. Paths between basepoints
induce isomorphisms, so nonabelianity at one basepoint gives nonabelianity
at every basepoint. $\blacksquare$
