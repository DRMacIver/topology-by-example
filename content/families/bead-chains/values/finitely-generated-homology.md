---
property: finitely-generated-homology
value: false
when: [nonzero]
status: lean
lean: TopologyByExample.BeadChain.not_fg_homology
lean_proof: "TopologyByExample.BeadChain.not_fg_homology p h_nonzero"
---
The map fixing $X_i$ and sending everything else to $p_i$ is
a retraction. Indeed the traces of each open preimage are open and
each included marked point brings both adjacent points with it.

Suppose the first integral homology group of the chain had a finite
generating set. Cycles representing these generators together have
compact support, covered by finitely many blocks. Retract to a copy
outside those blocks. The map is constant on the supports and kills
every generator, yet induces a surjection onto the nonzero first
homology of $X$. $\blacksquare$
