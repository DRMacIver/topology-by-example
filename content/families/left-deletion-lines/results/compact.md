---
name: 'Compactness and left gaps'
order: 8
status: lean
lean: TopologyByExample.LeftDeletion.Line.compact_iff
---
## Statement

A subset $K$ is compact in $X_{\mathcal I}$ if and only if it is
ordinarily compact and for each $x\in K$ some $a<x$ satisfies
$K\cap(a,x)=\varnothing$.

## Proof

*Ordinary compactness and the gaps suffice.* The identity on $K$
from the ordinary to the refined topology is continuous. Indeed, a
refined neighbourhood at $x$ [contains a right interval](neighbourhoods.md)
$[x,b)$ for some $b>x$, so its trace contains $(a,b)\cap K$ for a left gap
$(a,x)$. The continuous image of the ordinary compactum is compact.

*Compactness forces the gaps.* The identity from the refined compact
set to its ordinary image is a continuous bijection into a Hausdorff
space. Thus the image is compact and the two relative topologies
coincide. Without a gap at $x$ we could choose points of $K$ in
$(x-1/n,x)$ for all $n\ge1$. They would converge to $x$ in both
topologies, contrary to the [left sequence obstruction](left-sequences.md). $\blacksquare$
