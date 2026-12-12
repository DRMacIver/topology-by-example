---
name: 'First-countable Noetherian $d$-spaces are countable'
kind: implication
hypotheses: [noetherian, d-space, first-countable]
conclusion: countable
status: lean
lean: TopologyByExample.HarvestedImplications.countable_of_noetherian_dSpace_firstCountable
---
## Statement

Every [first-countable](../properties/first-countable.md)
[Noetherian](../properties/noetherian.md) [$d$-space](../properties/d-space.md)
is [countable](../properties/countable.md).

## Proof

Suppose the space is uncountable. The descending chain condition on closed sets
gives a minimal uncountable closed set $F$. Write $\le$ for the specialisation
order. We construct a strictly increasing chain of length $\omega_1$ in $F$ and
derive a contradiction at its supremum.

*Extending a countable set.* Given a countable $C\subseteq F$, take a countable
open neighbourhood base at each $x\in C$. For each such neighbourhood $U$,
the proper closed subset $F\setminus U$ of $F$ is countable by minimality.
Choose $y\in F$ outside $C$ and all these countably many differences.
Then $y$ belongs to every neighbourhood of every $x\in C$, so $x<y$.

*The chain and its supremum.* At each stage $\alpha<\omega_1$, choose
$x_\alpha\in F$ strictly above all earlier points, using the preceding step.
This chain is directed, so it has a supremum $s$ in its closure by the
$d$-space property. Each member of a countable open neighbourhood base at $s$
contains a chain point. The indices of the chosen points have a common upper
bound $\beta<\omega_1$. Open sets are upward closed, so $x_\beta$ belongs to
every neighbourhood of $s$. This gives $s\le x_\beta$, contradicting
$x_\beta<x_{\beta+1}\le s$. $\blacksquare$
