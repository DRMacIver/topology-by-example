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

If $X$ and $Y$ are second countable, so is $X \times Y$.

## Proof

If $\mathcal{B}_X$, $\mathcal{B}_Y$ are countable bases, the countably many boxes
$B \times C$ ($B \in \mathcal{B}_X$, $C \in \mathcal{B}_Y$) form a base: an open
set is a union of open boxes $U \times V$, and each $U \times V$ is the union of
the boxes $B \times C$ with $B \subseteq U$, $C \subseteq V$. $\blacksquare$
