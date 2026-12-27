---
name: A subspace of Cantor space without the γ property at the pseudointersection number
kind: general
concerns: {properties: [gamma-space]}
status: lean
lean: TopologyByExample.exists_not_gamma_at_pseudoIntersectionNumber
---
## Statement

There is a subspace of [Cantor space](../spaces/cantor-set/index.md)
of size at most the
[pseudointersection number](../axioms/pseudo-intersection-number-continuum.md)
$\mathfrak p$ without the [γ property](../properties/gamma-space.md).

## Proof

Take a family $\mathcal F$ of $\mathfrak p$ subsets of $\mathbb N$
whose finite intersections are infinite and which has no infinite
pseudointersection. Regard its members as characteristic functions and
call the resulting subspace $C$. Put
$$
U_n=\{x\in C:x(n)=1\}.
$$
Only finitely many indices give $U_n=C$, since otherwise these indices
would yield an infinite pseudointersection. Discard them. The remaining
clopen sets form an $\omega$-cover since every finite subset of $C$ lies
in infinitely many terms. A γ-subcover would give a sequence of distinct
sets $U_{n_k}$ eventually containing each point. Then the infinite set
$\{n_k:k\in\mathbb N\}$ would be almost contained in each member of
$\mathcal F$, a contradiction. $\blacksquare$
