---
name: Sequential pseudocompactness in the α-topology
kind: transfer
operator: nowhere-dense-refinement
rule: iff-all
property: sequentially-pseudocompact
status: lean
lean: TopologyByExample.NowhereDenseRefinement.sequentiallyPseudocompact_iff
---
## Statement

The [nowhere dense refinement](../operators/nowhere-dense-refinement.md)
$X^\alpha$ is [sequentially pseudocompact](../properties/sequentially-pseudocompact.md)
if and only if $X$ is.

## Proof

If the refinement is sequentially pseudocompact, apply the defining
condition to a sequence of original open sets. The resulting point and
subsequence still work when testing only original neighbourhoods.

Conversely suppose $X$ is sequentially pseudocompact, and let $(U_n)$
be a sequence of nonempty refined open sets. Each $U_n$ has nonempty
original interior since it is an [open set with a nowhere dense subset
removed](nowhere-dense-refinement-difference.md). Pass to a subsequence
and choose $x$ so that each original neighbourhood of $x$ meets
all sufficiently late interiors along the subsequence.

Take a basic refined neighbourhood $V\setminus E$ of $x$. Whenever $V$
meets the original interior of $U_n$, the intersection is nonempty
and open, so some point of it lies outside the nowhere dense set $E$.
Thus $V\setminus E$ meets every sufficiently late $U_n$ along the
subsequence. $\blacksquare$
