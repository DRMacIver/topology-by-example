---
name: Products of perfectly normal and metrizable spaces
kind: transfer
operator: product
clauses:
  - [~arg1.perfectly-normal, ~arg2.metrizable, result.perfectly-normal]
  - [~arg1.perfectly-normal, ~arg2.metrizable, result.normal]
exchange: true
status: lean
lean: TopologyByExample.Morita.perfectlyNormalSpace_prod_of_metrizable
lean_proof: "⟨fun _ _ ↦ TopologyByExample.Morita.perfectlyNormalSpace_prod_of_metrizable X Y, fun _ _ ↦ TopologyByExample.Morita.normalSpace_prod_of_perfectlyNormal_of_metrizable X Y⟩"
---
## Statement

The [product](../operators/product.md) of a [perfectly normal](../properties/perfectly-normal.md)
space $X$ and a [metrizable](../properties/metrizable.md) space $M$ is perfectly normal. In
particular it is [normal](../properties/normal.md).

The same holds with the two factors exchanged.

## Proof

A space is perfectly normal exactly when every closed set is the zero set of a continuous function
to $[0,1]$. Fix a metric on $M$ and let $F\subseteq X\times M$ be closed. Since [metrizable spaces are paracompact](metrizable-implies-paracompact.md), for each $n\ge1$ the space $M$ has a locally finite open cover $\mathcal B_n$ by sets each contained in a ball of radius $1/n$.
For $B\in\mathcal B_n$ let $O_B$ be the union of all open $U\subseteq X$ with $(U\times B)\cap
F=\varnothing$. Then
$$
(X\times M)\setminus F=\bigcup_n\bigcup_{B\in\mathcal B_n}O_B\times B.
$$
The right side is contained in the left by definition. Conversely let $(x,m)\notin F$. Some open
$U\ni x$ and $\varepsilon>0$ have $(U\times\{m':d(m,m')<\varepsilon\})\cap F=\varnothing$. Take
$n>2/\varepsilon$ and $B\in\mathcal B_n$ containing $m$. Any two points of $B$ are at distance less
than $2/n<\varepsilon$, so $U\subseteq O_B$.

Both $X$ and $M$ are perfectly normal. So there are continuous functions $\varphi_B\colon X\to[0,1]$
and $\psi_B\colon M\to[0,1]$ that are positive exactly on $O_B$ and on $B$. As $\mathcal B_n$ is
locally finite, the function
$$
g_n(x,m)=\min\Bigl(1,\sum_{B\in\mathcal B_n}\varphi_B(x)\psi_B(m)\Bigr)
$$
is continuous. It is positive exactly on $\bigcup_{B\in\mathcal B_n}O_B\times B$. The function
$\sum_{n\ge1}2^{-n}g_n$ is continuous with values in $[0,1]$, and its zero set is $F$.

Exchanging the two factors changes the product only by a homeomorphism, which gives the same for the
other order. $\blacksquare$
