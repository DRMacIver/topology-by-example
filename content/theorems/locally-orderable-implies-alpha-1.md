---
name: 'Locally orderable spaces have property $\alpha_1$'
kind: implication
hypotheses: [locally-orderable]
conclusion: alpha-1
status: lean
lean: TopologyByExample.LocallyOrderableSpace.alphaOne
cross_ids:
  pi-base: [T000808]
---
## Statement

Every locally orderable space has property $\alpha_1$.

## Proof

Suppose the countably infinite sets $S_n$ converge to $x$. Intersect
their union together with $x$ with an orderable neighbourhood of $x$.
This countable generalized ordered subspace has countable tightness
and hence is first countable. Choose a decreasing neighbourhood base
$V_n$ at $x$ in this subspace. Each $V_n$ contains all but finitely many
points of $S_n$, and $A=\bigcup_n (S_n\cap V_n)$ converges to $x$.
Indeed, only the first $k$ terms can contribute points outside $V_k$,
and each contributes only finitely many.
$\blacksquare$
