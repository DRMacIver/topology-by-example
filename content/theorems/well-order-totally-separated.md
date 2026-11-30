---
name: A well-ordered set with its order topology is totally separated
kind: general
status: lean
lean: TopologyByExample.totallySeparatedSpace_of_wellFoundedLT
concerns:
  properties: [totally-separated, linearly-orderable]
---
## Statement

Let $X$ carry the order topology of a linear order $<$ in which every nonempty
subset has a least element. Then $X$ is
[totally separated](../properties/totally-separated.md).

## Proof

Let $a < b$ in $X$, and let $d$ be the least element of the nonempty set
$\{c : a < c \le b\}$. Then $a < d \le b$ and no point lies strictly between $a$
and $d$. So the hypothesis of the theorem that
[a linear order with a jump between any two points is totally separated](jumps-totally-separated.md)
holds, with the jump from $a$ to $d$, and $X$ is totally separated.
$\blacksquare$
