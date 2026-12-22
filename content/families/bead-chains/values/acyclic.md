---
property: acyclic
value: true
when: [acyclic]
status: lean
lean: TopologyByExample.BeadChain.acyclic
lean_proof: "TopologyByExample.BeadChain.acyclic p h_acyclic"
---
The copies are path connected. One can join $e_i$ to either
adjacent marked point by a path constant at $e_i$ until its final
instant, so the chain is path connected.

Each block deformation retracts onto its copy of $X$ by moving
the two adjacent points to the marked point at the final instant.
This is continuous because every open neighbourhood of the marked
point contains both points. Hence each block has zero reduced
integral homology. So does each finite consecutive union of blocks,
by Mayer–Vietoris since each successive intersection is a singleton.

Every singular cycle is supported on a compact set, covered by
finitely many blocks. Enlarge their indices to a finite interval.
In positive degrees the cycle bounds in that union, hence in the chain. $\blacksquare$
