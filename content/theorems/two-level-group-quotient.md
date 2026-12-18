---
name: 'Every group is a quotient of the fundamental group of a locally finite space'
kind: general
concerns:
  properties: [finitely-generated-fundamental-group, abelian-fundamental-group, locally-finite]
  spaces: [countable-two-level-space]
status: lean
lean: TopologyByExample.TwoTops.quotient
---
## Statement

For each group $G$, the fundamental group $\pi_1(X_G,a)$ of the
[two-level space](two-level-group-cover.md) admits a surjective
homomorphism onto $G$.

## Proof

Lift a loop based at $a$ to the [covering](two-level-group-cover.md)
starting at $a_1$ and read off the index $g$ of its endpoint $a_g$.
Homotopy lifting makes this independent of the representative.
Translation by $g$ carries the lift of the next loop starting at $a_1$
to the lift starting at $a_g$, so concatenation multiplies the indices
in traversal order. With the convention that loops multiply in the
opposite order, take the inverse of the index to obtain a homomorphism.
Every index occurs, since the [covering space is path connected](two-level-cover-path-connected.md)
and any path from $a_1$ to $a_g$ projects to a loop at $a$. $\blacksquare$
