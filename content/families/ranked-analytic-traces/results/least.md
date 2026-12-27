---
name: 'Hereditary separability for increasing grades'
order: 32
status: lean
lean: TopologyByExample.RankedTrace.Graded.hs
---
## Statement

Every graded trace with well-ordered grades is hereditarily separable.

## Proof

Fix a subspace $S$. For each ordinary basic cylinder meeting $S$,
choose a point of $S$ in it of least grade. There are countably many
choices. Given $x\in S$, refine its neighbourhood to a
[graded patch](grading.md) with ordinary part a cylinder.
The chosen point of that cylinder has grade at most $a(x)$,
so lies in the patch. $\blacksquare$
