---
name: A product of two nonempty spaces is scattered iff both factors are
kind: transfer
operator: product
rule: iff-all
property: scattered
conditions: [arg1.nonempty, arg2.nonempty]
forward_lean: instance
status: lean
lean: TopologyByExample.scatteredSpace_prod_iff
---
## Statement

If $X$ and $Y$ are nonempty, then $X \times Y$ is [scattered](../properties/scattered.md) if and only if $X$ and $Y$ are both scattered.

## Proof

*If $X$ and $Y$ are scattered.* Let $A \subseteq X \times Y$ be nonempty. Its projection $A_1 = \{x : (x, y) \in A \text{ for some } y\}$ is a nonempty subset of $X$, so it has a point $x_0$ and an open set $U$ of $X$ with $U \cap A_1 = \{x_0\}$. The set $A_2 = \{y : (x_0, y) \in A\}$ is a nonempty subset of $Y$, so it has a point $y_0$ and an open set $V$ of $Y$ with $V \cap A_2 = \{y_0\}$. Then $(x_0, y_0) \in A$ and $(U \times V) \cap A = \{(x_0, y_0)\}$: if $(x, y) \in A$ lies in $U \times V$, then $x \in U \cap A_1$, so $x = x_0$, and then $y \in V \cap A_2$, so $y = y_0$. So $(x_0, y_0)$ is isolated in $A$.

*If $X \times Y$ is scattered.* Since $Y$ is nonempty, we may choose $y_0 \in Y$. The map $x \mapsto (x, y_0)$ from $X$ to $X \times Y$ is injective and continuous, so $X$ is scattered, by the theorem that [a space mapping injectively and continuously into a scattered space is scattered](injective-continuous-scattered.md). Exchanging the roles of $X$ and $Y$, with a point of the nonempty space $X$, gives the same for $Y$. $\blacksquare$

The hypothesis that both spaces are nonempty is needed for the second direction only: if $Y$ is empty, then $X \times Y$ is empty, and so scattered, whatever $X$ is.
