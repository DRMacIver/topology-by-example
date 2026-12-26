---
name: 'Locally relatively compact $C$-spaces are strongly paracompact'
kind: implication
hypotheses: [c-space, locally-relatively-compact]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.CSpace.stronglyParacompact_of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
[$C$-space](../properties/c-space.md) is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

Let $\mathcal A$ consist of the open sets contained in a
[principal upper set](../glossary/specialisation-preorder.md) $\uparrow p$.
These sets cover $X$ by the $C$-space property. They refine every open
cover, since any member containing $p$ contains all of $\uparrow p$.
We show that the inclusion-maximal members of $\mathcal A$ form a
star-finite cover.

*Covering a closure.* Suppose a finite family $\mathcal F\subseteq\mathcal A$
covers $\overline T$. Every $V\in\mathcal A$ meeting $T$ lies in a
member of $\mathcal F$. Indeed, take $p$ with $V\subseteq\uparrow p$.
Every neighbourhood of $p$ contains $V$, so $p\in\overline T$. Any
member of $\mathcal F$ containing $p$ contains $V$.

In particular, every maximal member of $\mathcal A$ meeting $T$
belongs to $\mathcal F$. These maximal members cover $T$. For
$x\in T$, choose an inclusion-maximal member $U$ of $\mathcal F$
containing $x$. Any $V\in\mathcal A$ containing $U$ meets $T$ and
therefore lies in some member of $\mathcal F$. This member must be
$U$, so $U$ is maximal in $\mathcal A$.

*Star-finiteness.* Each point has an open neighbourhood $T$ with
compact closure. Finitely many members of $\mathcal A$ cover this
closure. Thus the maximal members of $\mathcal A$ cover $X$, and
only finitely many meet each such $T$. For a maximal member $V$,
take $p$ with $V\subseteq\uparrow p$ and choose such a neighbourhood
$T$ of $p$. Since $V\subseteq T$, only finitely many maximal members
meet $V$. $\blacksquare$

In particular, a countably paracompact $C$-space is strongly paracompact
if it is either
[meta-Lindelöf](core-compact-countably-paracompact-meta-lindelof-implies-locally-relatively-compact.md)
or [submetacompact](core-compact-countably-paracompact-submetacompact-implies-locally-relatively-compact.md).
Indeed, a $C$-space is [locally compact](c-space-implies-locally-compact.md),
hence [core-compact](locally-compact-implies-core-compact.md), so each of
these hypotheses gives local relative compactness.
