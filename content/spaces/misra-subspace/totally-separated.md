---
value: true
status: lean
lean: instance
---
## Proof

Let $x$ and $y$ be distinct points of $M$. Since $M$ has only one apex $a$, at least one of $x$ and $y$ is not $a$; exchanging the roles of $x$ and $y$ if necessary, assume $x \ne a$.

- If $x$ is a cell, then $\{x\}$ is open in $M$, and closed because $M$ is a subspace of the [Hausdorff](../misra-e0/t2.md) space $E_0$. Hence $\{x\}$ is a clopen set containing $x$ and not $y$.
- If $x = c_\alpha$, put $V = R_\alpha^M \setminus \{y\}$. Then $V$ contains $x$ and avoids $y$. Since $R_\alpha^M$ is open in $M$ and deleting at most one point leaves all but countably many cells in row $\alpha$, the set $V$ is open in $M$. It is also closed in $M$: every point outside $R_\alpha^M$ has an open neighbourhood in $M$ disjoint from $R_\alpha^M$ (its singleton if it is a cell, $R_\gamma^M$ if it is $c_\gamma$ with $\gamma \ne \alpha$, and $A(\alpha)$ if it is $a$), while if $y \in R_\alpha^M$ then $y \ne c_\alpha$ is a cell, whose open singleton $\{y\}$ is disjoint from $V$. Thus $V$ is clopen.

In either case, a clopen subset of $M$ separates $x$ from $y$, so $M$ is totally separated. $\blacksquare$
