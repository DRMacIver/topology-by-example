---
name: Hereditary connectedness gives pointed contractions
kind: implication
hypotheses: [hereditarily-connected]
conclusion: pointed-contractions
status: lean
lean: TopologyByExample.PointedContractions.of_hereditarilyConnected
---
## Statement

Every [hereditarily connected](../properties/hereditarily-connected.md)
space admits [pointed contractions at every point](../properties/pointed-contractions.md).

## Proof

Fix $x\in X$. Write $a\leadsto b$ if every open set containing $b$
contains $a$. Any two points are comparable by
[hereditary connectedness](../properties/hereditarily-connected.md).

Define $f(y)=x$ when $x\leadsto y$ and $f(y)=y$ otherwise.
Then $f(y)\leadsto y$ and $f(y)\leadsto x$ for every $y$. If an open
set $U$ contains $x$, its preimage under $f$ is $X$. If it misses
$x$, every $y\in U$ satisfies $f(y)=y$, and no point outside $U$
maps into $U$. Hence $f^{-1}(U)=U$ in this case, so $f$ is continuous.

For either $g=\operatorname{id}_X$ or $g=\operatorname{const}_x$,
keep $f$ until the last instant and then switch to $g$. This is a
homotopy since the preimage of an open set $U$ is
$$
([0,1)\times f^{-1}(U))\cup([0,1]\times g^{-1}(U)).
$$
Both homotopies fix $x$. Reverse the first and follow it by the
second. $\blacksquare$
