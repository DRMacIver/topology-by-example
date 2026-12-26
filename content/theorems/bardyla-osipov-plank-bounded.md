---
name: 'Bounding the coordinates of a deleted plank gives $\kappa$-boundedness'
kind: general
status: lean
lean: TopologyByExample.BardylaOsipov.kappaBounded_plank
references:
  - {source: bardyla-osipov-2020, locator: "Proof of Theorem 3", note: 'For the ordinal plank of lengths $\kappa^{++}$ and $\kappa^{+++}$.'}
---
## Statement

Let $\kappa$ be a cardinal. Let $M,N$ be complete linear orders with greatest elements $t,u$ respectively and with the [order topology](../glossary/order-topology.md). Assume that in each order every subset of size at most $\kappa$ below the greatest element has supremum strictly below it, including the empty set with supremum the least element. Then the *deleted plank*
$$
 P=(M\times N)\setminus\{(t,u)\}
$$
with its subspace topology is [$\kappa$-bounded](bardyla-osipov-bounded.md).

## Proof

Take $A\subseteq P$ with $|A|\le\kappa$. The set of first coordinates $x<t$ occurring in $A$ has an upper bound $s<t$. Likewise the second coordinates $y<u$ occurring in $A$ have an upper bound $v<u$. At least one of the two coordinates of any point of $A$ is below its greatest element. Hence
$$
 A\subseteq(\{x:x\le s\}\times N)\cup(M\times\{y:y\le v\})\subseteq P.
$$
The factors $M,N$ are [compact](complete-linearly-orderable-implies-compact.md), so their [product is compact](product-compact.md). The displayed union is closed in the product, hence compact and closed in $P$. The closure of $A$ in $P$ is a closed subset of this compact set and is compact. $\blacksquare$
