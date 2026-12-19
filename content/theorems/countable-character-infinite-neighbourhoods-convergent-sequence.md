---
name: Injective sequences converging to a point of countable character
kind: general
concerns: {properties: [first-countable, has-nontrivial-convergent-sequence, locally-finite]}
status: lean
lean: TopologyByExample.NetworkSequences.sequence_at
---
## Statement

Suppose a point $x$ has a [countable neighbourhood base](../properties/first-countable.md)
and every neighbourhood of $x$ is infinite. Then an
[injective sequence](../properties/has-nontrivial-convergent-sequence.md)
converges to $x$.

## Proof

Enumerate a neighbourhood base at $x$, repeating terms if necessary.
Taking successive finite intersections gives a decreasing base
$B_0\supseteq B_1\supseteq\cdots$. At stage $n$, choose
$x_n\in B_n\setminus\{x_0,\ldots,x_{n-1}\}$, which is possible since
$B_n$ is infinite. The terms are distinct by construction. Every
neighbourhood of $x$ contains some $B_n$, so contains $x_m$ for all
$m\ge n$. $\blacksquare$
