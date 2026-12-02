---
name: Diamond gives a whole-ladder guessing system
kind: general
status: lean
lean: TopologyByExample.OrdinalCombinatorics.Diamond.guessing_ladders
references:
- {source: nyikos-1999-dowker, locator: "Section 1.2, p. 266"}
---
## Statement

Assume [diamond](../axioms/diamond.md). For every nonzero countable limit ordinal
$\lambda$, there is a strictly increasing sequence $L_\lambda$ cofinal in
$\lambda$, such that every uncountable subset of $\omega_1$ contains the range
of some $L_\lambda$.

## Proof

At $\lambda$, if the diamond guess is cofinal in $\lambda$, choose the ladder
inside that guess. Otherwise choose any ladder cofinal in $\lambda$.
For an uncountable $S\subseteq\omega_1$, the limit points of $S$ form a club.
At a stage in this club where the diamond guess equals $S\cap\lambda$, the
guess is cofinal in $\lambda$. The chosen ladder is therefore contained in $S$.
$\blacksquare$
