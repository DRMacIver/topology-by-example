---
name: Countable extent gives countable spread in Toronto spaces without isolated points
kind: implication
hypotheses: [toronto, ~has-isolated-point, countable-extent]
conclusion: countable-spread
status: lean
lean: TopologyByExample.TorontoSpace.countableSpread
---
## Statement

Every [Toronto space](../properties/toronto.md) of
[countable extent](../properties/countable-extent.md) without
[isolated points](../properties/has-isolated-point.md) has
[countable spread](../properties/countable-spread.md).

## Proof

Suppose $X$ is infinite, since finite spaces have countable spread.
Let $D$ be a nonempty discrete subspace and fix $d\in D$. Choose an
open set $U$ with $U\cap D=\{d\}$. The subspace $Y=U\cup D$ has
nonempty interior, so it is
[homeomorphic to $X$](toronto-interior-homeomorphic.md).

Now $D\setminus\{d\}=Y\setminus U$ is closed and discrete in $Y$.
As $Y$ has countable extent, this set is countable, and so is $D$.
$\blacksquare$
