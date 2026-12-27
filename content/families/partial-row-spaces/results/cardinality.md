---
name: 'Counting prefixes by their lengths'
order: 6
when: [dense, few]
status: lean
lean: TopologyByExample.InitialRows.cardinality
---
## Statement

If $D$ is dense in $2^L$ and $|D|<\operatorname{cf} L$, then
$|X(L,D)|=|L|$.

## Proof

The prefixes of a single row in $D$ realise every length. Conversely
a length and a row determine a prefix, so there are at most
$|L|\cdot |D|=|L|$ prefixes. Here $L$ is infinite and
$0<|D|<\operatorname{cf} L\le |L|$. $\blacksquare$
