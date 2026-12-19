---
name: Compactness from closures of finite subfamilies in paracompact spaces
kind: general
concerns:
  properties: [paracompact, compact]
status: lean
lean: TopologyByExample.SatE.isCompact_of_finite_dense_of_paracompact
---
## Statement

Let $C$ be a closed subset of a [paracompact](../properties/paracompact.md)
space $X$. Suppose every open cover of $X$ has a finite subfamily
whose union has closure containing $C$. Then $C$ is compact.

## Proof

Given a cover of $C$ by open sets of $X$, adjoin $X\setminus C$ and
take a locally finite open refinement. The open sets meeting only
finitely many members of the refinement cover $X$. By hypothesis
finitely many such sets have union $D$ with $C\subseteq\overline D$.

Every member of the refinement meeting $C$ meets $D$, since it is
open. There are only finitely many such members. Each lies in a
member of the original cover, giving a finite subcover of $C$. $\blacksquare$
