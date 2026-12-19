---
name: Recovering a family of group topologies from its join
kind: general
concerns:
  properties: [admits-topological-group-structure, t1]
status: lean
lean: TopologyByExample.FrechetJoin.joined_iff
---
## Statement

For a nontrivial $T_1$ abelian topological group $G$ take the
[topologies $\tau_A$ on $E(L)$](independent-group-conjugate.md).
The join over a subfamily $\mathcal T$ is coarser than or equal to
the join over $\mathcal S$ exactly when $\mathcal T\subseteq\mathcal S$.

## Proof

Inclusion of families gives inclusion of the generated topologies.
For $A\notin\mathcal S$ fix a nonzero $b\in G$. Every neighbourhood
of zero in the join over $\mathcal S$ contains a basic one imposing
conditions on only finitely many tests and finitely many terms of the
sequence. By [interpolation](independent-group-tests.md), keep the
indicated test values zero while requiring $h_A(\ell)=b$. Keep the
specified terms zero and put $\ell$ everywhere else. Thus the condition
$h_A(\ell)\ne b$ fails to give an open set in this join, although it
is open in $\tau_A$. This excludes $A$ from $\mathcal T$ whenever
the join over $\mathcal T$ is contained in the one over $\mathcal S$. $\blacksquare$
