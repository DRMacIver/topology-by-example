---
name: 'If $\mathsf{MA}(\kappa)$, all subsets of a set of size at most $\kappa$ in a second countable T₁ space are relatively $F_\sigma$'
kind: general
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.NodecMartin.closed_cover
---
## Statement

Let $\kappa$ be an infinite cardinal. Assume $\mathsf{MA}(\kappa)$, the
statement of [$\mathsf{MA}(\aleph_1)$](../axioms/martins-axiom-aleph-one.md)
with $\kappa$ in place of $\aleph_1$. If $E$ is a subset of cardinality at
most $\kappa$ in a [second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space, then every subset of $E$ is
relatively [$F_\sigma$](../glossary/g-delta-and-f-sigma-sets.md) in $E$.

## Proof

Fix $A\subseteq E$. Use conditions consisting of a finite sequence
of finite unions of basic open sets from a fixed countable base,
and a finite set of committed points of $E$. Extensions enlarge
the commitments and append terms. Each new term must include the
previously committed points of $E\setminus A$ and miss the previously
committed points of $A$.

A finite list of such tests is always possible, since finite sets
are closed. Thus conditions can be extended to arbitrary length,
and any point can be added to the commitments. Conditions with
the same sequence are compatible by taking the union of their
commitments. There are only countably many possible sequences,
giving the countable chain condition.

Apply $\mathsf{MA}(\kappa)$ to the length and commitment requirements.
The resulting sequence $(U_n)$ of open sets eventually recognizes
membership in $E\setminus A$ correctly at each point. Hence

$$A=E\cap\bigcup_k\bigcap_{n\ge k}(X\setminus U_n).$$

This is a union of relatively closed subsets of $E$. $\blacksquare$

Taking complements, every subset of $E$ is also relatively $G_\delta$. The
conclusion also holds, with no use of Martin's axiom, for
[sets of size below the pseudo-intersection number](q-sets-below-pseudointersection.md).
