---
name: Countable outer bases in a finite support extension
kind: general
concerns:
  operators: [finite-support-extension]
  properties: [countable-type]
status: lean
lean: TopologyByExample.FiniteSupportExtension.countableCharacter_iff
---
## Statement

For a subset $K$ of the
[finite support extension](../operators/finite-support-extension.md)
$F(X)$, let $S(K)$ be the union of the supports of its points. Then
$K$ has a [countable outer base](../properties/countable-type.md) in $F(X)$ if and only if $S(K)$ has
a countable outer base in $X$.

## Proof

The trace on $X$ of any open set containing $K$ contains $S(K)$.
Conversely, if $V$ is open in $X$ and contains $S(K)$, put
$$
E(V)=V\cup\{v_B:B\subseteq A\text{ for some }v_A\in K\}.
$$
This set contains $K$ and is open in $F(X)$. Indeed, its trace is
$V$, and for each included vertex $v_B$ it contains every point
supported in $B$.

Taking traces of a countable outer base at $K$ gives one at $S(K)$,
since every $V$ as above is the trace of $E(V)$. In the other direction
apply $E$ to the members of a countable outer base at $S(K)$. For any
open set $U$ containing $K$, choose a base member $V\subseteq U\cap X$.
All the vertices in $E(V)$ already belong to $U$, so $E(V)\subseteq U$.
$\blacksquare$
