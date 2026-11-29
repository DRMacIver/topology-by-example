---
name: Continuous images of countably compact sets are countably compact
kind: general
status: lean
lean: IsCountablyCompact.image
concerns:
  properties: [countably-compact]
---
## Statement

If $f : X \to Y$ is continuous and $A \subseteq X$ is countably compact (every
sequence in $A$ has a cluster point in $A$), then $f(A)$ is countably compact. In particular a continuous
surjective image of a [countably compact](../properties/countably-compact.md)
space is countably compact.

## Proof

Let $(y_n)$ be a sequence in $f(A)$, and choose $a_n \in A$ with
$f(a_n) = y_n$. The sequence $(a_n)$ has a cluster point $a \in A$. If $V$ is a
neighbourhood of $f(a)$ in $Y$, then $f^{-1}(V)$ is a neighbourhood of $a$, so
it contains $a_n$ for infinitely many $n$, and $V$ contains $y_n$ for those
$n$. So $f(a) \in f(A)$ is a cluster point of $(y_n)$, and $f(A)$ is countably
compact by the characterisation of
[countable compactness](../properties/countably-compact.md) by cluster points
of sequences. $\blacksquare$
