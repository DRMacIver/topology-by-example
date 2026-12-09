---
name: A closed extension preserves countable tightness
kind: transfer
operator: closed-extension
clauses:
  - [~arg1.countable-tightness, result.countable-tightness]
status: lean
lean: TopologyByExample.closedExtension_countablyTightSpace
---
## Statement

If $X$ has [countable tightness](../properties/countable-tightness.md), then so does its closed extension $X^*$.

## Proof

Let $A \subseteq X^*$ and $z \in \overline{A}$. If the added dense point $p$ belongs to $A$, then $z \in \overline{\{p\}}$. Otherwise $p \notin A$, so $z \in X$ lies in the closure of a countable subset $C \subseteq A \cap X$ in $X$, hence also in $X^*$. $\blacksquare$
