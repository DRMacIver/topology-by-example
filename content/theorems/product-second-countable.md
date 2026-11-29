---
name: A product of two second countable spaces is second countable
kind: transfer
operator: product
rule: all-implies
property: second-countable
axioms: []
status: lean
lean: instance
---
## Statement

If $X$ and $Y$ are second countable, then so is $X \times Y$.

## Proof

Let $\mathcal{B}_X$ and $\mathcal{B}_Y$ be countable bases of $X$ and $Y$. We show
that the countable family of boxes $B \times C$, with $B \in \mathcal{B}_X$ and
$C \in \mathcal{B}_Y$, is a base of $X \times Y$. An open set of $X \times Y$ is a
union of open boxes $U \times V$, and each such box is the union of the boxes
$B \times C$ with $B \subseteq U$ and $C \subseteq V$. $\blacksquare$
