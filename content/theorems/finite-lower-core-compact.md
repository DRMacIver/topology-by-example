---
name: Core-compactness of finite lower Vietoris hyperspaces
kind: transfer
operator: finite-lower
rule: iff-all
property: core-compact
status: lean
lean: TopologyByExample.FiniteLower.coreCompactSpace_iff
---
## Statement

The [finite lower Vietoris hyperspace](../operators/finite-lower.md)
$\mathcal F_-(X)$ is [core-compact](../properties/core-compact.md)
if and only if $X$ is core-compact.

## Proof

*From $X$ to the hyperspace.* For opens $V\ll U$ of $X$, we have
$H(V)\ll H(U)$. Indeed, pull any open cover of $H(U)$ back along the
[singleton map](finite-lower-frechet-urysohn.md). Finitely many members
cover the singletons of points in $V$. By upward closure they cover
$H(V)$.

There is also a rule for pairs of open families $P'\ll P$ and $Q'\ll Q$
in the hyperspace. Then $P'\cap Q'\ll P\cap Q$. To see this, take an open
cover of $P\cap Q$ and pull it back by the
[union map](finite-lower-coherent.md). The pullbacks cover $P\times Q$.
By the [product rule for way-below pairs](product-core-compact.md)
finitely many cover $P'\times Q'$. Taking unions, the corresponding
members cover $P'\cap Q'$.

Suppose $X$ is core-compact. For $A\in\bigcap_{i=1}^n H(U_i)$
choose $x_i\in A\cap U_i$ and opens $x_i\in V_i\ll U_i$.
We can take $n\ge1$ since $H(X)$ is the entire hyperspace. The two
rules give
$$
 A\in\bigcap_{i=1}^n H(V_i)\ll\bigcap_{i=1}^n H(U_i).
$$
Every neighbourhood contains such a basic neighbourhood, proving
core-compactness.

*From the hyperspace to $X$.* Given $x\in U$ with $U$ open, choose
$\{x\}\in P\ll H(U)$ with $P$ open. Its preimage $V$ under the singleton
map is an open neighbourhood of $x$ inside $U$. Every open cover of $U$
gives a cover of $H(U)$ by hits. Pulling a finite subcover of $P$ back
to $X$ gives a finite subcover of $V$, so $V\ll U$. $\blacksquare$
