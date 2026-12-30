---
name: 'Recognizing arbitrary subsets of a small second countable T₁ space'
kind: general
concerns:
  properties: [second-countable, t1]
status: lean
lean: TopologyByExample.NodecMartin.closed_cover
---
## Statement

Let $\kappa$ be infinite and assume $\mathsf{MA}(\kappa)$.
If $E$ has cardinality at most $\kappa$ in a
[second countable](../properties/second-countable.md)
[$T_1$](../properties/t1.md) space, then every subset of $E$ is
relatively $F_\sigma$, hence also relatively $G_\delta$.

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

Apply the same argument to $E\setminus A$ for the other conclusion. $\blacksquare$
