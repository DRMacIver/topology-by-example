---
name: 'Monotone normality is hereditary'
kind: general
concerns:
  properties: [monotonically-normal]
status: lean
lean: TopologyByExample.monotoneNormal_of_embedding
references:
  - source: borges-1972-four-generalizations
    locator: Section 3, result 5, p. 76
---
## Statement

Every subspace of a
[monotonically normal](../properties/monotonically-normal.md) space is
monotonically normal.

## Proof

Let $\mu$ be an operator on $X$ witnessing monotone normality. For each
open subset $V$ of the subspace $A$, choose an open $U_V$ of $X$ with
$V=A\cap U_V$. Use
$$
\nu(x,V)=A\cap\mu(x,U_V).
$$
If $\nu(x,V)$ and $\nu(y,W)$ meet then $x\in U_W$ or $y\in U_V$,
hence $x\in W$ or $y\in V$. The subspace also inherits $T_1$.
$\blacksquare$
