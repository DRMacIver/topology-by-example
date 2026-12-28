---
name: 'No open part is semilocally simply connected'
status: lean
lean: TopologyByExample.not_semiSimple_open_boundaryJuliaGraph
order: 5
---
## Statement

Every nonempty open subspace of $\mathcal J_B$ fails to be
semilocally simply connected.

## Proof

Take a nonempty open subspace $U$ and a fibre meeting it.
[In this fibre](loops.md) we can choose a point of $U$ with
arbitrarily small loops distinguished by homomorphisms on the
abelianised fundamental group of the entire graph. Since $U$ is open,
each neighbourhood in $U$ of that point contains two such loops with
distinct classes. At least one is essential in the graph and hence
in $U$. $\blacksquare$
