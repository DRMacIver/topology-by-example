---
name: Lindelöf spaces smaller than the pseudo-intersection number are Rothberger
kind: general
status: lean
lean: TopologyByExample.rothberger_of_lt_pseudoIntersectionNumber
concerns:
  properties: [lindelof, rothberger]
---
## Statement

Every [Lindelöf](../properties/lindelof.md) space of cardinality less than the [pseudo-intersection number](../axioms/pseudo-intersection-number-continuum.md) $\mathfrak p$ is [Rothberger](../properties/rothberger.md).

## Proof

Let $X$ be such a space and let $(\mathcal U_n)$ be a sequence of nonempty open covers. From each cover take a countable subcover $(U_{n,k})_{k\in\mathbb N}$, allowing repetitions. For each $x\in X$ choose $f_x$ with $x\in U_{n,f_x(n)}$ for every $n$.

Work on the countably infinite set of nonempty finite partial functions from $\mathbb N$ to $\mathbb N$. For each $x$ require a partial function to agree with $f_x$ somewhere in its domain. For each $m\in\mathbb N$ also impose the requirement that the whole domain lie above $m$. Any finite list of requirements has infinitely many solutions. Use a different sufficiently large index for each of the finitely many points.

There are fewer than $\mathfrak p$ requirements, so their solution sets have an infinite pseudo-intersection. All but finitely many functions in it have domain above any prescribed bound. We can therefore choose a sequence of them with pairwise disjoint domains. Extend their union to a total function $g$. Each $f_x$ agrees somewhere with $g$, so the sets $U_{n,g(n)}$ cover $X$. $\blacksquare$
