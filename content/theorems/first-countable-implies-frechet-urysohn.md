---
name: First countable spaces are Fréchet–Urysohn
kind: implication
hypotheses: [first-countable]
conclusion: frechet-urysohn
status: lean
lean: instance
cross_ids:
  pi-base: [T000183]
---
## Statement

Every first countable space is
[Fréchet–Urysohn](../properties/frechet-urysohn.md).

## Proof

Let $X$ be first countable, $A \subseteq X$ and $x \in \overline{A}$. Let
$B_0 \supseteq B_1 \supseteq \cdots$ be a decreasing neighbourhood base at $x$
(see [first countable](../properties/first-countable.md)). Each $B_n$ meets $A$,
so we may choose $a_n \in B_n \cap A$. Every neighbourhood of $x$ contains some
$B_m$, and hence $a_n$ for all $n \ge m$. So $a_n \to x$. $\blacksquare$
