---
name: $\sigma$-relatively compact spaces are $\omega$-Menger
kind: implication
hypotheses: [sigma-relatively-compact]
conclusion: omega-menger
status: lean
lean: TopologyByExample.CoverGames.omega_of_sigmaRelative
---
## Statement

Every [$\sigma$-relatively compact](../properties/sigma-relatively-compact.md)
space is [$\omega$-Menger](../properties/omega-menger.md).

## Proof

Write $X$ as a countable union of sets on each of which every open cover of
$X$ has a finite subcover. The same holds for their finite unions $A$.
Assign one inning to each pair $(A,n)$ with $n\ge1$. It suffices to choose
finitely many members of the current $\omega$-cover which between them
contain every subset of $A$ of size at most $n$ in a single member.

In fact every open cover of $X^n$ has a finite subfamily covering $A^n$.
Induct on $n$. For a fixed $x\in X$ take rectangles refining the cover
along $\{x\}\times X^{n-1}$. Apply the induction hypothesis to their
second factors and intersect the corresponding finitely many first
factors. This gives a neighbourhood $V_x$ of $x$ with $V_x\times A^{n-1}$
covered by finitely many members. Finitely many $V_x$ cover $A$.
Apply this fact to the cover by the powers $U^n$ of the current
$\omega$-cover members. On the empty space there are no legal plays. $\blacksquare$
