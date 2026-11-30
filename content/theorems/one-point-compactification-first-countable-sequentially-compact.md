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
compact subset of the first countable space $X$, is sequentially compact: a sequence in
$K$ has a cluster point $x \in K$ by compactness, and a countable neighbourhood base at
$x$ gives a subsequence converging to $x$. So these terms have a subsequence converging
to a point of $K$ in $X$, and hence in $X^*$, since the inclusion of $X$ in $X^*$ is
continuous. $\blacksquare$

For instance, the rationals are first countable, so the
[one-point compactification of the rationals](../spaces/opc-rationals/index.md) is
sequentially compact, although it is
[not first countable](../spaces/opc-rationals/first-countable.md).
