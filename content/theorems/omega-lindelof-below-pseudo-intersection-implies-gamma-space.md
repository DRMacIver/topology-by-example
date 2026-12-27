---
name: Small ω-Lindelöf spaces have the γ property
kind: general
concerns: {properties: [omega-lindelof, gamma-space]}
status: lean
lean: TopologyByExample.SelectionPrinciples.OmegaGamma.of_small
---
## Statement

If $X$ is [ω-Lindelöf](../properties/omega-lindelof.md)
and $|X|$ is less than the
[pseudointersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$, then $X$ is a [γ-space](../properties/gamma-space.md).

## Proof

Take a countable $\omega$-subcover of the given open $\omega$-cover
and list it as $U_n$, repeating each member infinitely often.
For each $x\in X$ put $A_x=\{n:x\in U_n\}$. Every finite intersection
of the $A_x$ is infinite. Since the family has size below $\mathfrak p$,
there is an infinite set $B\subseteq\mathbb N$ with $B\setminus A_x$
finite for every $x$. Thus every point is in all but finitely many of
the sets $U_n$ for $n\in B$. Each set is proper, so none can occur
infinitely often among these terms. Their range is a γ-subcover. $\blacksquare$
