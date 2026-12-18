---
name: Regular open neighbourhoods in the finite upper hyperspace
kind: transfer
operator: finite-upper
clauses:
  - [~arg1.regular, result.semiregular]
status: lean
lean: TopologyByExample.FiniteUpper.open_box
lean_proof: 'fun h ↦ by let := h; exact inferInstance'
---
## Statement

The [finite upper hyperspace](../operators/finite-upper.md) of a regular
space is semiregular.

## Proof

Given $A\in\Box U$ with $U$ open, choose an open $V$ with
$A\subseteq V\subseteq\overline V\subseteq U$ by taking a finite union
of neighbourhoods whose closures lie in $U$. The regular open set
$\operatorname{int}\overline{\Box V}$ contains $A$.

If $B$ lies in this interior then so does $\{x\}$ for each $x\in B$.
For $x\notin\overline V$ the box of $X\setminus\overline V$ would be a
neighbourhood of $\{x\}$ disjoint from $\Box V$. Thus $B\subseteq\overline V$
and the regular open neighbourhood lies in $\Box U$. $\blacksquare$
