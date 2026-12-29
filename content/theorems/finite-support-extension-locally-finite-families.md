---
name: Locally finite families in finite support extensions
kind: general
concerns:
  operators: [finite-support-extension]
status: lean
lean: TopologyByExample.FiniteSupportExtension.locallyFinite_base
---
## Statement

Every locally finite indexed family of subsets of $X$ remains locally
finite in the [finite support extension](../operators/finite-support-extension.md)
$F(X)$.

## Proof

Fix $z\in F(X)$ and write $A$ for its support. For each $x\in A$
choose an open neighbourhood $U_x$ in $X$ meeting only finitely many
members of the family. Then
$$
\left\{y\in F(X):\operatorname{supp}(y)\subseteq
  \bigcup_{x\in A}U_x\right\}
$$
is an open neighbourhood of $z$ by the definition of the topology.
Its trace on $X$ is the union of the $U_x$. Since $A$ is finite,
only finitely many members of the family meet this trace, and every
member of the family lies in $X$. $\blacksquare$
