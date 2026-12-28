---
name: Hereditary paracompactness of compact nodec spaces
kind: implication
hypotheses: [compact, nodec]
conclusion: hereditarily-paracompact
status: lean
lean: TopologyByExample.NodecSpace.hereditarilyParacompact
---
## Statement

Every [compact](../properties/compact.md)
[nodec](../properties/nodec.md) space is
[hereditarily paracompact](../properties/hereditarily-paracompact.md).

## Proof

Let $S\subseteq X$ and write an open cover of $S$ as the traces
of open sets $V_i$ of $X$. Only [finitely many points of $X$](nodec-compact-hyperconnected.md)
lack a hyperconnected open neighbourhood. Choose finitely many
$V_i$ covering those points that lie in $S$ and let $W$ be their
union.

Take a maximal pairwise disjoint family $\mathcal M$ of nonempty
open subsets of $X$ disjoint from $W$, each contained in some $V_i$.
Put $A=W\cup\bigcup\mathcal M$. Then $S\subseteq\overline A$,
since otherwise $V_i\setminus\overline A$ for some $i$ could be
added to the family. The boundary of $A$ is nowhere dense, hence
[closed and discrete](nodec-iff-nowhere-dense-discrete.md) and
therefore finite.

Take the traces on $S$ of the finitely many $V_i$ first chosen,
the members of $\mathcal M$ and finitely many more $V_i$ covering
$S\setminus A$. These form an open refinement covering $S$.
It is locally finite, since $W$ misses every member of $\mathcal M$
and each point of $S\setminus W$ has a hyperconnected open
neighbourhood meeting at most one member of $\mathcal M$.
$\blacksquare$
