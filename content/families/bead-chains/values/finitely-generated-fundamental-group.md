---
property: finitely-generated-fundamental-group
value: false
when: [acyclic, nonabelian]
status: lean
lean: TopologyByExample.BeadChain.not_fg_group
lean_proof: "by have := h_acyclic.pathConnected; exact TopologyByExample.BeadChain.not_fg_group p h_nonabelian"
---
The chain is [path connected](acyclic.md). Suppose finitely many
loops at $e_0$ generate its fundamental group. Their images lie in a
finite union of blocks. The [retraction](finitely-generated-homology.md)
to a copy $X_i$ outside this union sends each loop to the constant
loop at $p_i$.

Yet the induced map is surjective. At $p_i$ it splits the inclusion
of the copy, and changing basepoint along a path from $e_0$ to $p_i$
gives isomorphisms on both fundamental groups. This would make the
fundamental group of $X$ trivial, contradicting noncommutativity. $\blacksquare$
