---
name: A sequence with two limits in the right attachment
kind: transfer
operator: right-attachment
conditions: [arg1.nonempty]
clauses:
  - [~result.hyperconnected]
  - [~result.scattered]
  - [~result.anticompact]
  - [~result.coherent]
status: lean
lean: TopologyByExample.RightAttachment.not_coherent
lean_proof: >-
  ⟨TopologyByExample.RightAttachment.not_hyperconnected,
  TopologyByExample.RightAttachment.not_scattered,
  TopologyByExample.RightAttachment.not_anticompact,
  TopologyByExample.RightAttachment.not_coherent⟩
---
## Statement

For nonempty $X$ the [right attachment](../operators/right-attachment.md)
is neither hyperconnected nor scattered. It also fails anticompactness
and coherence.

## Proof

The product $P=\mathbb Q\times X$ and $\{p\}$ are disjoint nonempty
open sets. Fix $x\in X$. The subspace $\mathbb Q\times\{x\}$ has no
isolated point. Choose rationals $u_n$ in $(0,1)$ decreasing strictly
to zero. The sequence $(u_n,x)$ converges both to $(0,x)$ and to $s_0$.

Adjoining either limit to the range gives an infinite compact set.
Take the saturations of these two compact sets. They are compact since
any open union covering a set also covers its saturation. The first
saturation lies in $P$ and the second in $W(0,1)$. Their intersection
therefore projects onto a subset of $(0,1)$ containing every $u_n$.
This image is not closed in $\mathbb Q$, so the intersection is not
compact. $\blacksquare$
