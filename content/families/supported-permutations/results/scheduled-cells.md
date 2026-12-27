---
name: 'Two choices in each cylinder'
order: 27
status: lean
lean: TopologyByExample.PointwisePerm.Data.scheduled_plan
---
## Statement

In $\operatorname{Count}(I)$ let $a_n(C)$ and $b_n(C)$ be
permutations assigned to each nonempty cylinder $C$ at each
stage $n$. There are successive partitions into cylinders, each
refining the last, with the following property. Let $C_n$ be the
cell containing a fixed $g$ at stage $n$. If $a_n(C_n),b_n(C_n)$
both belong to $C_n$ for every $n$, then these two sequences
converge to the same permutation.

## Proof

Begin with the whole group. For each cylinder, list the union
of the supports of all permutations assigned to it, allowing
repetitions or padding as needed. At stage $n$, refine each cell
by testing forward and inverse values on the first $n$ entries
of its list and of each ancestor's list. In a cell of the
refinement, prescribing an inverse value is just prescribing a
forward value at the named preimage. Only finitely many questions
are asked, so the cells are again clopen cylinders.

Follow $g$ and let $S$ be the union of the supports listed along
its branch, omitting padding. Every $x\in S$ is eventually tested
in both directions. Thus the forward and inverse values of the
chosen permutations there stabilize to those of $g$. Each chosen
permutation fixes the complement of $S$, so these eventual values
show that $g$ maps $S$ onto $S$. The common limit agrees with
$g$ on $S$ and fixes the complement. $\blacksquare$
