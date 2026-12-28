---
name: Cutting a continuum down to a spoke
status: lean
lean: TopologyByExample.FoldedFan.cut_spoke
---
## Statement

The intersection of a compact connected subset $K$ of $F$ with a
spoke is connected or empty.

## Proof

A clopen partition of the address space into two nonempty parts splits
the fan into two compact sets meeting only at $o$. Thus the
[cutting lemma](../../../theorems/connected-cut-single-point.md)
applies to $K$. Fix more and more initial coordinates of the
address. The resulting closed sectors decrease to the given spoke,
so their intersections with $K$ decrease to the required set.
An intersection of nested compact connected sets in a Hausdorff
space is connected if nonempty. $\blacksquare$
