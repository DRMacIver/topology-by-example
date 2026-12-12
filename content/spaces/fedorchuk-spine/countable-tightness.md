---
value: true
status: lean
lean: TopologyByExample.FedorchukSpine.countablyTightSpace
lean_proof: "TopologyByExample.FedorchukSpine.countablyTightSpace required_pos_diamond"
---
The compact product $F\times F$ [has countable tightness](../../theorems/product-countable-tightness-compact-t2.md), inherited by $Y\times F$ and passed to the quotient $Q$. Indeed, a set containing the closures of its countable subsets pulls back to a set with the same property, hence to a closed set. Suppose every countable subset of $A\subseteq Q$ has compact closure in $Q$. The same holds for every countable subset of $\overline A$ in $Q$, by taking a countable union of countable witnesses.

If $\overline A\cup\{a\}$ is noncompact, an open cover with no finite subcover has a member about $a$ whose removal leaves a noncompact closed subset $E$ of $Q$. Its lift is closed in $Y\times F$ and homeomorphic to $E$, so its closure in $F\times F$ meets the deleted fibre. A countable subset witnesses this, contradicting compactness of the closure of its image in $E$. Thus $\overline A$ is compact, so infinity is not in the closure of $A$. $\blacksquare$
