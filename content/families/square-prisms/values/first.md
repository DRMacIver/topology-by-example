---
property: trivial-first-homology
value: true
when: [no-klein]
status: lean
lean: TopologyByExample.CWSquarePrisms.first
lean_proof: "(TopologyByExample.CWSquarePrisms.first a o).mpr h_no_klein"
---
The first integral homology groups of [$Q$](homology.md) and
[$D$](../../torsion-prisms/values/first.md) both vanish.
By Künneth the first homology of their product is the direct sum of
these groups, since both spaces are path connected and their degree-zero
groups are free. In either case the space
[deformation retracts to $Y$](../index.md). $\blacksquare$
