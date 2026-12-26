---
name: First-countable spaces are strictly Fréchet–Urysohn
kind: implication
hypotheses: [first-countable]
conclusion: strictly-frechet-urysohn
status: lean
lean: TopologyByExample.StrictlyFrechetUrysohn.of_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md) space is
[strictly Fréchet–Urysohn](../properties/strictly-frechet-urysohn.md).

## Proof

Take $x\in\bigcap_n\overline{A_n}$ and a decreasing neighbourhood base
$(U_n)$ at $x$. Choose $a_n\in A_n\cap U_n$. Every neighbourhood of $x$
contains some $U_m$ and therefore contains $a_n$ whenever $n\ge m$. $\blacksquare$
