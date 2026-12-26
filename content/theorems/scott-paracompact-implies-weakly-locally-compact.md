---
name: Paracompact Scott spaces have compact neighbourhoods
kind: implication
hypotheses: [scott, paracompact]
conclusion: weakly-locally-compact
status: lean
lean: TopologyByExample.ScottTopologySpace.weaklyLocallyCompact_of_paracompact
---
## Statement

Every [paracompact](../properties/paracompact.md) space with the
[Scott topology](../properties/scott.md) is
[weakly locally compact](../properties/weakly-locally-compact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md)
preserves [paracompactness](kolmogorov-quotient-paracompact.md)
and the [Scott topology](kolmogorov-quotient-scott.md), and reflects
[weak local compactness](kolmogorov-quotient-weakly-locally-compact.md).
We may therefore assume $X$ is $T_0$.

Write $D$ for the set of closed points. Every point lies above a
[closed point](t0-submetacompact-nonempty-implies-has-closed-point.md)
in the [specialisation order](../glossary/specialisation-preorder.md),
since paracompact spaces are
[metacompact](paracompact-implies-metacompact.md) and hence
[submetacompact](metacompact-implies-submetacompact.md).

The sets $U_x=X\setminus(D\setminus\{x\})$ for $x\in X$ form an open
cover because [every subset of $D$ is closed](scott-closed-points.md).
Take a locally finite open refinement. For each $d\in D$ choose a
member $V_d$ containing $d$. These members are distinct since each
$U_x$ contains at most one closed point. Moreover $V_d$ contains
the entire upper set $\uparrow d$.

Given $y\in X$, let $W$ be a neighbourhood of $y$ meeting only
finitely many of the $V_d$, say those indexed by $E\subseteq D$.
For $z\in W$ take a closed point $d\le z$. Then $z\in V_d$ and
$d\in E$. Thus
$$
W\subseteq\bigcup_{d\in E}\uparrow d.
$$
Each $\uparrow d$ is compact since every open set containing $d$
contains $\uparrow d$. Their finite union is therefore a compact
neighbourhood of $y$. $\blacksquare$

In particular such a space has
[closed compact neighbourhoods](paracompact-weakly-locally-compact-implies-locally-relatively-compact.md)
and is [strongly paracompact](scott-locally-relatively-compact-implies-strongly-paracompact.md).
