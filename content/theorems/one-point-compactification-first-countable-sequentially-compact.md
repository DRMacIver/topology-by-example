---
name: The one-point compactification of a first countable space is sequentially compact
kind: transfer
operator: one-point-compactification
clauses:
  - [~arg1.first-countable, result.sequentially-compact]
status: lean
lean: TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology
lean_proof: "fun _ ↦ TopologyByExample.seqCompactSpace_onePoint_of_firstCountableTopology"
---
## Statement

If $X$ is [first countable](../properties/first-countable.md), then $X^*$ is
[sequentially compact](../properties/sequentially-compact.md).

## Proof

Let $(z_n)$ be a sequence in $X^*$. If it converges to $\infty$ there is nothing to
prove. Otherwise some neighbourhood of $\infty$ omits $z_n$ for infinitely many $n$.
That neighbourhood contains a basic one, $\{\infty\} \cup (X \setminus K)$ with $K$ a
closed compact subset of $X$, so $z_n \in K$ for infinitely many $n$. The set $K$, a
compact subset of the first countable space $X$, is sequentially compact. Indeed, let
$(k_n)$ be a sequence in $K$. Some $x \in K$ has every neighbourhood containing $k_n$ for
infinitely many $n$: otherwise each point of $K$ has an open neighbourhood containing $k_n$
for only finitely many $n$, finitely many of these neighbourhoods cover $K$, and since every
$k_n$ lies in $K$ this accounts for only finitely many $n$, which is absurd. Let
$N_1 \supseteq N_2 \supseteq \cdots$ be a base of neighbourhoods at $x$ (the finite
intersections of a countable one); choosing $n_1 < n_2 < \cdots$ with $k_{n_j} \in N_j$
gives a subsequence converging to $x$. Applied to the terms $z_n$ lying in $K$, this gives a
subsequence of $(z_n)$ converging in $X$ to a point of $K$, and hence converging in $X^*$,
since the inclusion of $X$ in $X^*$ is continuous. $\blacksquare$

For instance, the rationals are first countable, so the
[one-point compactification of the rationals](../spaces/opc-rationals/index.md) is
sequentially compact, although it is
[not first countable](../spaces/opc-rationals/first-countable.md).
