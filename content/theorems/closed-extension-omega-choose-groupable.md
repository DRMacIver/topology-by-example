---
name: Groupable ω-subcovers of closed extensions
kind: transfer
operator: closed-extension
conditions: [arg1.nonempty]
clauses:
  - [~result.omega-choose-groupable, arg1.omega-choose-groupable]
  - [~arg1.omega-choose-groupable, result.omega-choose-groupable]
status: lean
lean: TopologyByExample.ClosedExtension.omegaChooseGroupable_iff
lean_proof: >-
  ⟨TopologyByExample.ClosedExtension.omegaChooseGroupable_iff.mp,
  TopologyByExample.ClosedExtension.omegaChooseGroupable_iff.mpr⟩
---
## Statement

Let $X$ be a nonempty space. Every $\omega$-cover of its
[closed extension](../operators/closed-extension.md) $X^+$ has a
[groupable $\omega$-subcover](../properties/omega-choose-groupable.md) if and only if every
$\omega$-cover of $X$ has one.

## Proof

Write $p$ for the new point. The nonempty open subsets of $X^+$ are the sets $U\cup\{p\}$ with $U$
open in $X$, and $U\cup\{p\}$ is proper exactly when $U$ is.

*From $X^+$ to $X$.* Let $\mathcal U$ be an $\omega$-cover of $X$. The sets $U\cup\{p\}$ for
$U\in\mathcal U$ form an $\omega$-cover of $X^+$, since $U\cup\{p\}$ contains a finite set $F$
whenever $U$ contains $F\cap X$. Take a groupable $\omega$-subcover and remove $p$ from its
members. This gives a subfamily of $\mathcal U$ with a partition into nonempty finite groups. For finite
$F\subseteq X$, all but finitely many groups of the original partition have a member containing $F$,
and so do the corresponding groups.

*From $X$ to $X^+$.* Let $\mathcal U$ be an $\omega$-cover of $X^+$. The traces $U\cap X$ of its members form
an $\omega$-cover of $X$. They are proper, because an open set containing the nonempty set $X$
also contains $p$. Take a groupable $\omega$-subcover $\mathcal V$ of the traces, and for each
$V\in\mathcal V$ choose $U_V\in\mathcal U$ with trace $V$. The map $V\mapsto U_V$ is injective, so
the sets $U_V$ inherit the partition. Let $F\subseteq X^+$ be finite and
let $x\in X$. All but finitely many groups have a member $V$ containing
$(F\cap X)\cup\{x\}$. The open set $U_V$ then contains $x$, hence also $p$, and so $F\subseteq U_V$. $\blacksquare$
