---
name: A meta-Lindelöf finite support extension has countable base space
kind: transfer
operator: finite-support-extension
clauses:
  - [~result.meta-lindelof, arg1.countable]
status: lean
lean: TopologyByExample.FiniteSupportExtension.countable_of_metaLindelof
---
## Statement

If the [finite support extension](../operators/finite-support-extension.md)
of $X$ is [meta-Lindelöf](../properties/meta-lindelof.md),
then $X$ is [countable](../properties/countable.md).

## Proof

For each finite $F\subseteq X$ take the open set consisting of all
original points and the vertices $v_A$ with $A\subseteq F$.
These sets cover the extension. Take a point-countable open refinement.

Every refinement member containing any vertex also contains
$v_{\varnothing}$. Thus only countably many members meet the vertices.
Each of them contains only finitely many singleton vertices, since it
lies inside one of the original open sets. Together they cover
$v_{\{x\}}$ for every $x\in X$, proving the claim. $\blacksquare$
