---
value: false
status: lean
lean: TopologyByExample.ApexRows.not_compactBounded
---
## Proof

Every compact set contains only finitely many row limits. Indeed,
cover it by the rows and the open set consisting of $p$ and the
isolated points. A finite subcover includes only finitely many rows.

Now enumerate the open singletons $\{d_{i,m}\}$ with $i,m\in\mathbb N$.
A compact set meeting all of them would be closed by
[Hausdorffness](totally-separated.md), so it would contain $t_i$
for every $i\in\mathbb N$. This contradicts the finiteness just proved.
$\blacksquare$
