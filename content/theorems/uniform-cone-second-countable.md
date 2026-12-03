---
name: Uniform-height cones preserve second countability
kind: transfer
operator: uniform-cone
rule: all-implies
property: second-countable
lean: TopologyByExample.UniformCone.secondCountableTopology
status: lean
---
## Statement

If $X$ is [second countable](../properties/second-countable.md), then its [uniform-height cone](../operators/uniform-cone.md) $C_u(X)$ is second countable.

## Proof

Because both $X$ and $(0, 1]$ are second countable, the open cylinder $X \times (0, 1]$ has a countable open base $\mathcal{B}$. Adjoining the open strips $\{v\} \cup (X \times (0, q))$ for all positive rational $q$ yields a countable collection of open subsets of $C_u(X)$. Every open set in $C_u(X)$ containing a positive-height point contains a member of $\mathcal{B}$ around that point, and every open neighbourhood of the apex $v$ contains a strip of some positive rational height $q$. Hence this countable collection is a base for $C_u(X)$. $\blacksquare$
