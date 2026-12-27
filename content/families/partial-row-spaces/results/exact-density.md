---
name: 'Density with few full rows'
order: 5
when: [dense]
status: lean
lean: TopologyByExample.InitialRows.density_eq
---
## Statement

If $D$ is dense in $2^L$ and $|D|\le\operatorname{cf} L$, then
$d(X(L,D))=\operatorname{cf} L$.

## Proof

The [lower bound](density.md) always holds for dense $D$. For the
upper bound choose a cofinal set $A\subseteq L$ of size
$\operatorname{cf} L$. Take all prefixes of rows in $D$ at lengths
in $A$. Every prefix can be extended along its full row to one of
these lengths, so [every open set](specialisation.md) containing it
also contains such an extension. The set of chosen prefixes is dense
and has size at most $|A|\cdot |D|\le\operatorname{cf} L$, since
the cofinality is infinite. $\blacksquare$
