---
name: Countable closed pseudocharacter in countably compact spaces
kind: implication
hypotheses: [countably-compact, countable-closed-pseudocharacter]
conclusion: first-countable
status: lean
lean: TopologyByExample.CountableClosedPseudocharacter.firstCountable_of_countablyCompact
---
## Statement

Every [countably compact](../properties/countably-compact.md) space of
[countable closed pseudocharacter](../properties/countable-closed-pseudocharacter.md)
is [first countable](../properties/first-countable.md).

## Proof

At each $x$ fix decreasing open neighbourhoods $U_n$ whose closures
intersect in $\{x\}$. For every open neighbourhood $V$ of $x$, its
closed complement is countably compact. By the
[increasing cover argument](countable-closed-pseudocharacter-implies-strongly-kc.md)
some $U_n$ misses that complement, so $U_n\subseteq V$. Thus the $U_n$
form a countable neighbourhood base at $x$. $\blacksquare$
