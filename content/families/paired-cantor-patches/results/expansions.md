---
name: 'Clopen expansions of decreasing closed sets'
order: 22
status: lean
lean: TopologyByExample.TwinPatches.System.paracompact_of_refinements
---
## Statement

Suppose that whenever closed sets $F_n$ decrease to the empty
set the cover by their complements has a countable clopen
refinement. Then $X$ is countably paracompact.

## Proof

Enumerate the clopen refinement as $(W_i)$. Let $G_n$ be the
complement of the union of those $W_i$ with $i\le n$ and
$W_i\cap F_n=\varnothing$. Then $G_n$ is clopen and contains $F_n$.
Every point lies in some $W_i$ missing some $F_j$ and hence is
outside $G_{\max(i,j)}$. Thus the closures of the open $G_n$
have empty intersection.
Apply [Ishikawa's criterion](../../../theorems/countably-paracompact-closed-sequence-criterion.md). $\blacksquare$
