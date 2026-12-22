---
name: Covering obstructions in the right attachment
kind: transfer
operator: right-attachment
clauses:
  - [~result.limit-point-compact]
  - [~result.weakly-locally-compact]
  - [~result.countably-metacompact]
status: lean
lean: TopologyByExample.RightAttachment.not_limitPointCompact
lean_proof: >-
  ⟨TopologyByExample.RightAttachment.not_limitPointCompact,
  TopologyByExample.RightAttachment.not_weaklyLocallyCompact,
  TopologyByExample.RightAttachment.not_countablyMetacompact⟩
---
## Statement

The [right attachment](../operators/right-attachment.md) fails limit point
compactness, weak local compactness and countable metacompactness.

## Proof

Every neighbourhood of a shadow contains a sequence of shadows with
strictly increasing coordinates. Its range has no accumulation point.
Indeed, at any shadow $s_t$ choose the right endpoint of a basic
neighbourhood to be the first coordinate of the sequence greater than
$t$, or any rational above $t$ if there is no such coordinate.
The product and $\{p\}$ are open and miss all shadows.
This infinite set cannot lie in a compact subset, so no shadow has a
compact neighbourhood.

The sets $W(q,q+1)\cup (\mathbb Q\times X)$ for $q\in\mathbb Q$ form
a countable open cover. In any open refinement each member containing
a shadow contains $p$ and has shadow coordinates bounded above.
Finitely many such members cannot cover all the shadows, so no open
refinement covering the space is point-finite. $\blacksquare$
