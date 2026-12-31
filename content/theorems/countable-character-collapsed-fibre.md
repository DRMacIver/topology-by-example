---
name: Countable character at a collapsed fibre over a countably compact space
kind: general
concerns:
  properties: [countably-compact, first-countable]
status: lean
lean: TopologyByExample.Alpha.countable_apex_of_compact
---
## Statement

Let $f:X\times Y\to Z$ be a continuous surjection and let $g:Z\to Y$
be continuous with $g(f(x,y))=y$. Suppose $f(x,g(z))=z$ for every
$x\in X$. If $X$ is [countably compact](../properties/countably-compact.md)
and $Y$ is [first countable](../properties/first-countable.md),
then $z$ has a countable neighbourhood base.

## Proof

Take a decreasing neighbourhood base $(V_n)$ at $g(z)$. We claim
that the sets $g^{-1}(V_n)$ form a neighbourhood base at $z$.
They are neighbourhoods by continuity of $g$.

Suppose a neighbourhood $W$ of $z$ contains none of them. Choose
$(x_n,y_n)$ with $f(x_n,y_n)\in g^{-1}(V_n)\setminus W$.
Then $y_n\in V_n$, so $y_n\to g(z)$. By countable compactness,
$(x_n)$ has a cluster point $x$. Consequently $(x,g(z))$ is a
cluster point of the sequence of pairs. Its image $z$ is a cluster
point of their images by continuity of $f$, contradicting the choice
of $W$. $\blacksquare$
