---
value: false
status: lean
lean: TopologyByExample.UltrafilterTopology.not_hasDispersionPoint
lean_proof: "TopologyByExample.UltrafilterTopology.not_hasDispersionPoint Filter.hyperfilter_le_cofinite"
---
For any point $p \in X$, its complement $A = X \setminus \{p\}$ is cofinite and therefore belongs to the free ultrafilter $F$. If $U$ and $V$ are open subsets of $X$ that both meet $A$, then $U$ and $V$ are nonempty and thus belong to $F$, so $U \cap V \cap A \in F$ and in particular $U \cap V \cap A \ne \emptyset$. Hence $A$ is not the union of two disjoint nonempty sets open in $A$, so $A$ is connected. Because $A$ is infinite, it has more than one point and is therefore not totally disconnected. Thus $X$ has no [dispersion point](../../properties/has-dispersion-point.md). $\blacksquare$
