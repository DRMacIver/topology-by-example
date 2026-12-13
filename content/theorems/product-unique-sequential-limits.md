---
name: A product of two nonempty spaces has unique sequential limits iff both factors do
kind: transfer
operator: product
rule: iff-all
property: unique-sequential-limits
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: TopologyByExample.CoreProductTransfers.uniqueSequentialLimitsSpace_prod
axioms: []
status: lean
lean: TopologyByExample.CoreProductTransfers.uniqueSequentialLimitsSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ [has unique sequential limits](../properties/unique-sequential-limits.md) if and only if $X$ and $Y$ both have unique sequential limits.

## Proof

*If $X$ and $Y$ have unique sequential limits.* Let $(x_n, y_n)$ be a sequence in $X \times Y$ converging to both $(a, b)$ and $(a', b')$. By continuity of the projections, $(x_n)$ converges to both $a$ and $a'$ in $X$, so $a = a'$, and $(y_n)$ converges to both $b$ and $b'$ in $Y$, so $b = b'$. Hence $(a, b) = (a', b')$.

*If $X \times Y$ has unique sequential limits.* Since $Y$ is nonempty, choose $y_0 \in Y$. If a sequence $(x_n)$ in $X$ converges to both $a$ and $a'$, then by continuity of $x \mapsto (x, y_0)$ the sequence $(x_n, y_0)$ converges to both $(a, y_0)$ and $(a', y_0)$ in $X \times Y$, so $(a, y_0) = (a', y_0)$ and therefore $a = a'$. Exchanging the roles of $X$ and $Y$ gives the same for $Y$, using the nonemptiness of $X$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty and therefore has unique sequential limits, whatever $X$ is.
