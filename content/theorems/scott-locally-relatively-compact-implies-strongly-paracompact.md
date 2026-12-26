---
name: Locally relatively compact Scott spaces are strongly paracompact
kind: implication
hypotheses: [scott, locally-relatively-compact]
conclusion: strongly-paracompact
status: lean
lean: TopologyByExample.ScottTopologySpace.stronglyParacompact_of_locallyRelativelyCompact
---
## Statement

Every [locally relatively compact](../properties/locally-relatively-compact.md)
space with the [Scott topology](../properties/scott.md) is
[strongly paracompact](../properties/strongly-paracompact.md).

## Proof

The [Kolmogorov quotient](../operators/kolmogorov-quotient.md) preserves
[local relative compactness](kolmogorov-quotient-locally-relatively-compact.md)
and the [Scott topology](kolmogorov-quotient-scott.md) and reflects
[strong paracompactness](kolmogorov-quotient-strongly-paracompact.md).
We may therefore assume that $X$ is $T_0$.

*The closed points.* Let $D$ be the set of closed points of $X$. It
is [closed and discrete](scott-closed-points.md), so every compact
subset of $X$ contains only finitely many points of $D$.

For each $x\in X$ the closure of $\{x\}$ is a closed subset of a
compact closed neighbourhood of $x$ and hence compact. A chain of nonempty
closed subsets of this compact closure has nonempty intersection,
so Zorn's lemma gives a minimal one. Every point of this minimal
set has it as its closure, so the $T_0$ condition makes it a singleton.
Thus some $d\in D$ lies below $x$ in the
[specialisation order](../glossary/specialisation-preorder.md).

*The closed cover.* For each $d\in D$ put $F_d=\overline{\uparrow d}$.
Every neighbourhood of $d$ contains $\uparrow d$. Choosing one with
compact closure shows that $F_d$ is compact. The $F_d$ cover $X$ by
the preceding paragraph.

The family is locally finite. Indeed an open neighbourhood $W$ with
compact closure meets $F_d$ only if it meets $\uparrow d$. In that case
$d$ belongs to $\overline W$, so only finitely many $d$ are possible.

*Refining an open cover.* For each $d\in D$ choose a member $U_d$ of
the given cover containing $d$. The set
$$
V_d=U_d\setminus\bigcup_{e\in D,\ d\notin F_e} F_e
$$
is an open neighbourhood of $d$, since the union removed is locally
finite and closed. Each $V_d$ contains $\uparrow d$, so these sets cover.

If $V_d$ and $V_z$ meet, choose $F_e$ containing a point of their
intersection. Both $d$ and $z$ belong to $F_e$ by construction.
Only finitely many $F_e$ contain $d$, and each contains only finitely
many members of $D$. Hence $V_d$ meets only finitely many $V_z$.
$\blacksquare$
