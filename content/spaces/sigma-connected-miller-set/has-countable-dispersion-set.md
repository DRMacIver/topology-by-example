---
value: true
status: lean
lean: TopologyByExample.SigmaConnectedMillerSet.hasCountableDispersionSet
lean_proof: TopologyByExample.SigmaConnectedMillerSet.hasCountableDispersionSet required_pos_ch
---
## Proof

The set $D$ is countable. We show that every connected subset of $M \setminus D$ has at most one
point. Let $S \subseteq M \setminus D$ be connected with at least two points. It is dense in $K$,
since [every connected subset of $M$ with at least two points is dense in $K$](biconnected.md).
The local curve $J_0$ separates $K$: $K \setminus J_0$ is the union of two disjoint nonempty open
subsets $U$, $V$ of $K$. The dense set $S$ meets both $U$ and $V$, so, being connected, it is not
contained in $U \cup V$ and meets $J_0$. But $J_0 \cap M \subseteq \delta_0 \subseteq D$, since
$J_0$ misses $D \setminus \delta_0$ and the points chosen at stage $0$, and the points chosen at
later stages lie outside $J_0$. So $S$ meets $D$, a contradiction. $\blacksquare$
