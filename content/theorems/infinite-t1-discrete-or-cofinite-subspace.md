---
name: An infinite T₁ space has an infinite discrete or cofinite subspace
kind: general
concerns:
  properties: [finite, t1, discrete, has-cofinite-topology]
status: lean
lean: TopologyByExample.TorontoStudy.discrete_or_cofinite
references:
  - {source: ginsburg-sands-1979, locator: "pp. 574–576", note: "Selection theorem"}
  - {source: benham-et-al-ginsburg-sands-2024, locator: "Theorem 1.1 and §2", note: "Account of the selection argument"}
---
## Statement

Every infinite [T₁ space](../properties/t1.md) has an infinite subspace
that is [discrete](../properties/discrete.md) or has the
[cofinite topology](../properties/has-cofinite-topology.md).

## Proof

Suppose no infinite subspace has the cofinite topology. In every
infinite subspace all sets with finite complement are open, since
points are closed. Thus for each infinite $S$ there is an open $U$
in the ambient space meeting $S$ with $S\setminus U$ infinite.

Start with $S_0=X$. At step $n$ take such an open $U_n$ for $S_n$,
choose $x_n\in S_n\cap U_n$ and put $S_{n+1}=S_n\setminus U_n$.
Then $U_n$ contains $x_n$ but no later point. Deleting the finitely
many earlier points from $U_n$ leaves an open set isolating $x_n$
in the chosen sequence. $\blacksquare$
