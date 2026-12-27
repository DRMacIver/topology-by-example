---
name: "The closure of a compact set under a locally finite base"
kind: general
concerns: {properties: [locally-finite-base, compact]}
status: lean
lean: TopologyByExample.HasLocallyFiniteBase.compact_of_subset_closure
---
## Statement

In a space with a [locally finite base](../properties/locally-finite-base.md)
every subset of the closure of a [compact](../properties/compact.md) set
is compact.

## Proof

Cover a compact set $K$ by finitely many open sets each meeting only
finitely many members of the base. Each basic open set meeting
$\overline K$ meets $K$, so only finitely many basic open sets meet
$\overline K$. Given an open cover of $A\subseteq\overline K$, take
the basic open sets meeting $A$ and lying in some cover member.
They cover $A$ and are finite in number, so one cover member for
each suffices. $\blacksquare$
