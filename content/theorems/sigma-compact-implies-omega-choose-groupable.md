---
name: Compact exhaustions give groupable ω-subcovers
kind: implication
hypotheses: [sigma-compact]
conclusion: omega-choose-groupable
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaChooseGroupable.of_sigmaCompact
---
## Statement

Every [σ-compact](../properties/sigma-compact.md) space $X$ has the
[groupable ω-subcover property](../properties/omega-choose-groupable.md).

## Proof

Fix an open $\omega$-cover $\mathcal U$ of $X$. For each $i\in\mathbb N$
take an increasing compact cover $(K_{i,n})_n$ of $X^i$. Such a cover
is obtained by taking powers of an increasing compact cover of $X$.

At stage $n$ discard all members used in previous blocks. The remaining
family is still an $\omega$-cover. Indeed, to cover a finite set, first
enlarge it by one point missed by each discarded member. For every
$i\le n$, cover $K_{i,n}$ by finitely many sets $U^i$ coming from
remaining members $U$. Put all the members used at this stage in the
$n$th block. Include an unused member if necessary to keep it nonempty.

A finite set of size $i$ can be listed as a tuple in $X^i$. For all
large $n$ this tuple belongs to $K_{i,n}$ and $n\ge i$. Thus a single
member of each sufficiently late block contains the whole finite set. $\blacksquare$
