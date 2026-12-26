---
name: 'An upper bound for discrete subspaces'
order: 5
status: lean
lean: TopologyByExample.Pruefer.discrete_size
---
## Statement

Every discrete subspace $E$ of $P_A$ has cardinality at most
$\max(\aleph_0,|A|)$.

## Proof

Each open chart and $H$ meet $E$ in a countable set. Indeed in
a countable base of any such open subspace we can choose distinct
basic sets isolating its points of $E$. Taking the union over
the charts and $H$ gives the bound. $\blacksquare$
