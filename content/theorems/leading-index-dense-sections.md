---
name: 'The label space is a retract through every point of a dense set'
kind: general
concerns:
  properties: [countable, t1, almost-discrete, homogeneous]
status: lean
lean: TopologyByExample.Alpha.Leading.dense_section
---
## Statement

Take a [leading-index group](../families/leading-index-groups/index.md)
$G$ with [$T_1$](../properties/t1.md) label space $X$ and root $r$.
Suppose each point of $X$ other than $r$ is isolated.
For each dense $D\subseteq G$ and $a\in D$, the continuous map
$\ell_a:D\to X$ reading the label of an upward step from $a$ and
taking the value $r$ elsewhere has a continuous section $s$ with
$s(r)=a$.

## Proof

For each $n$ use density to choose $s(e(n))\in D$ above $a$ with
leading index $n$. Such steps form a nonempty open set by the
[finite prefix argument](../families/leading-index-groups/values/zero-dimensional.md).
Set $s(r)=a$. The inverse image of the basic neighbourhood
$N(a,U)\cap D$ is $U$ for every neighbourhood $U$ of $r$, so $s$ is
continuous at $r$. The other points are isolated.

By construction $\ell_a s$ is the identity. The label map itself
is [continuous](../families/leading-index-groups/results/embedding.md),
since it is locally constant away from $a$ and the preimage of
$U$ contains $N(a,U)\cap D$.
$\blacksquare$
