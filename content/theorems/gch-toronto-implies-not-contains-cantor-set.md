---
name: Under GCH, Toronto spaces contain no Cantor set
kind: implication
hypotheses: [toronto]
conclusion: ~contains-cantor-set
axioms: [gch]
status: lean
lean: TopologyByExample.TorontoBeta.no_cantor
---
## Statement

Assume [GCH](../axioms/gch.md). No [Toronto space](../properties/toronto.md)
[contains a Cantor set](../properties/contains-cantor-set.md).

## Proof

Suppose $X$ contains a copy of Cantor space. As in the
[cardinality argument](toronto-cardinality-at-most-c-imply-not-contains-cantor-set.md),
a clopen half $K$ of that copy has closure of size less than $|X|$.
Then $Y=K\cup(X\setminus\overline K)$ has the same cardinality as $X$.
It is therefore homeomorphic to $X$.

In $Y$ the copy $K$ is closed. It is Hausdorff and has a countable
base, hence a countable network. By the
[closed subspace theorem](gch-toronto-closed-countable-network.md)
it must be countable, a contradiction. $\blacksquare$
