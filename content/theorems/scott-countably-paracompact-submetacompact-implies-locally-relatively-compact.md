---
name: Closed compact neighbourhoods in countably paracompact submetacompact Scott spaces
kind: implication
hypotheses: [scott, countably-paracompact, submetacompact]
conclusion: locally-relatively-compact
status: lean
lean: TopologyByExample.ScottTopologySpace.locallyRelativelyCompact_of_countablyParacompact_submeta
---
## Statement

Every [countably paracompact](../properties/countably-paracompact.md)
[submetacompact](../properties/submetacompact.md) space with the
[Scott topology](../properties/scott.md) is
[locally relatively compact](../properties/locally-relatively-compact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) preserves
[countable paracompactness](kolmogorov-quotient-countably-paracompact.md),
[submetacompactness](kolmogorov-quotient-submetacompact.md) and the
[Scott topology](kolmogorov-quotient-scott.md), and reflects
[local relative compactness](kolmogorov-quotient-locally-relatively-compact.md).
We may therefore assume $X$ is $T_0$.

*Compact closures.* In the
[specialisation order](../glossary/specialisation-preorder.md)
put $F_y=\overline{\uparrow y}$ for each $y\in X$. Given a countable
cover of $F_y$ by open sets of $X$, adjoin $X\setminus F_y$ and take
a locally finite open refinement covering $X$. Each refinement member
meeting $F_y$ meets $\uparrow y$ and hence meets every neighbourhood
of $y$. There are only finitely many such members, so the original
cover has a finite subcover of $F_y$. Thus $F_y$ is countably compact.
As a closed subspace it inherits submetacompactness and is therefore
[compact](countably-compact-submetacompact-implies-compact.md).

*Reaching closed points.* Write $D$ for the set of closed points.
Each $\overline{\{y\}}$ is a closed subset of $F_y$, hence compact.
By compactness every chain of nonempty closed subsets of this closure
has nonempty intersection. Zorn's lemma gives a minimal nonempty
closed subset. Every point of this subset has it as its closure, so
$T_0$ makes it a singleton. Thus some $d\in D$ lies below $y$.

For $d\in D$ put $N(d)=D\cap F_d$. This set is finite since
$D$ is [closed and discrete](scott-closed-points.md). Fix $x\in X$
and choose $d\in D$ below $x$. Starting with $\{d\}$, repeatedly
adjoin $N(e)$ for every point $e$ present. The union $S$ of these
finite stages is countable and contains $N(e)$ for every $e\in S$.

The set $C=\bigcup_{e\in S}\uparrow e$ is upper and also lower.
Indeed, if $z\le y$ and $e\le y$ with $e\in S$, choose $p\in D$
below $z$. Then $p\in\overline{\{y\}}\subseteq F_e$, so
$p\in N(e)\subseteq S$ and $z\in C$. Every nonempty directed set
with supremum in $C$ therefore lies entirely in $C$. This makes
$C$ a Scott-open neighbourhood of $x$.

*The countable cover.* Every subset of $D$ is closed, so
$X\setminus S$ and the sets $X\setminus(S\setminus\{e\})$ for
$e\in S$ form a countable open cover. Take a locally finite open
refinement and for each $e\in S$ choose a member $V_e$ containing
$e$. These members are distinct since no member of the cover
contains two points of $S$. Each $V_e$ contains $\uparrow e$.

Choose a neighbourhood $W$ of $x$ meeting only finitely many $V_e$,
say those indexed by $E\subseteq S$. Then
$$
W\cap C\subseteq\bigcup_{e\in E}\uparrow e
\subseteq\bigcup_{e\in E} F_e.
$$
The last union is a closed compact neighbourhood of $x$. $\blacksquare$

It follows that $X$ is
[strongly paracompact](scott-locally-relatively-compact-implies-strongly-paracompact.md).
