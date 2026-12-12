---
name: First countable Noetherian $d$-spaces are countable
kind: implication
hypotheses: [noetherian, d-space, first-countable]
conclusion: countable
status: lean
lean: TopologyByExample.OpenProblems.Solutions.TbeOp5147.countable_of_noetherian_of_dSpace_of_firstCountable
---
## Statement

Every [first countable](../properties/first-countable.md)
[Noetherian](../properties/noetherian.md) [$d$-space](../properties/d-space.md)
is [countable](../properties/countable.md).

## Proof

Write $x\le y$ if every open neighbourhood of $x$ contains $y$.
This is a partial order since a $d$-space is T₀. Suppose $X$ is
uncountable. By the descending chain condition on closed sets, there
is a minimal uncountable closed subset $F$ of $X$.

Every countable subset $C$ of $F$ has a strict upper bound in $F$.
Indeed, choose a countable open neighbourhood base $(U_{x,n})_{n\in\mathbb N}$
at each $x\in C$. Each $F\setminus U_{x,n}$ is a proper closed subset
of $F$, hence countable. Choose $y\in F$ outside $C$ and all these
countably many exceptional sets. Then $x<y$ for every $x\in C$.

By transfinite recursion choose a strictly increasing chain
$(x_\alpha)_{\alpha<\omega_1}$ in $F$, taking a strict upper bound of
the countably many earlier terms at each step. The chain is directed,
so it has a supremum $s$ in its closure. Each member $V_n$ of a
countable open neighbourhood base at $s$ contains some $x_{\alpha_n}$.
The countable set of ordinals $\alpha_n$ has an upper bound
$\alpha<\omega_1$. Since open sets are upper sets, $x_\alpha$ belongs
to every $V_n$. Thus $s\le x_\alpha$, contradicting
$x_\alpha<x_{\alpha+1}\le s$. $\blacksquare$
