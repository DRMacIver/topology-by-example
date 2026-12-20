---
name: Strongly Choquet Gδ spaces are quasi-sober
kind: implication
hypotheses: [gdelta-space, strongly-choquet]
conclusion: quasi-sober
status: lean
lean: TopologyByExample.StronglyChoquetSpace.quasiSober_of_gdeltaSpace
---
## Statement

Every [strongly Choquet](../properties/strongly-choquet.md)
[$G_\delta$ space](../properties/gdelta-space.md) is
[quasi-sober](../properties/quasi-sober.md).

## Proof

Let $D$ be a nonempty irreducible closed set and $x\in D$. Write
$C=\overline{\{x\}}=\bigcap_n U_n$ with each $U_n$ open. The sets
$F_n=C\cup(X\setminus U_n)$ form a countable closed cover.

Some $F_n$ contains a nonempty relatively open subset of $D$.
Otherwise play against a winning strategy in the strong Choquet
game. On turn $n$ mark a point of $D$ in the previous reply but
outside $F_n$, taking the previous reply minus $F_n$ as the new open
set. The resulting play has empty intersection, a contradiction.

By irreducibility this relatively open subset meets $U_n$, since
$x\in U_n\cap D$. Thus $C$ contains a nonempty relatively open
subset of $D$, which is dense in $D$ by irreducibility. Consequently
$D=C$, so $x$ is generic for $D$. $\blacksquare$
