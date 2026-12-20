---
name: Partitioning an infinite set into smaller sets
kind: general
concerns:
  properties: [finite]
status: lean
lean: TopologyByExample.TorontoStudy.exists_small_partition
---
## Statement

Every infinite set $X$ of size $\kappa$ has a partition into
$\operatorname{cf}(\kappa)$ nonempty blocks of sizes less than $\kappa$.

## Proof

Identify $X$ with the initial ordinal $\kappa$. Choose a cofinal
set $C\subseteq\kappa$ of least cardinality, namely
$\operatorname{cf}(\kappa)$. For each $\alpha<\kappa$ select
$c\in C$ with $\alpha\le c$, fixing the members of $C$. The
fibre over $c$ contains $c$ and lies in $[0,c]$, which has
cardinality less than $\kappa$ since $\kappa$ is an infinite
initial ordinal. $\blacksquare$
