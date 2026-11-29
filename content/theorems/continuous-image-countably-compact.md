---
name: Continuous images of countably compact sets are countably compact
kind: general
status: lean
lean: IsCountablyCompact.image
concerns:
  properties: [countably-compact]
---
## Statement

Call a subset of a space *countably compact* if every sequence in it has a
cluster point in it: a point every neighbourhood of which contains the $n$-th
term of the sequence for infinitely many $n$. If $f : X \to Y$ is continuous and $A \subseteq X$ is
countably compact, then $f(A)$ is countably compact. In particular a continuous
surjective image of a [countably compact](../properties/countably-compact.md)
space is countably compact.

## Proof

Let $(y_n)$ be a sequence in $f(A)$, and choose $a_n \in A$ with
$f(a_n) = y_n$. The sequence $(a_n)$ has a cluster point $a \in A$. Let $V$ be a
neighbourhood of $f(a)$ in $Y$. Then $f^{-1}(V)$ is a neighbourhood of $a$, so
it contains $a_n$ for infinitely many $n$, and $V$ contains $y_n$ for those $n$.
Thus $f(a) \in f(A)$ is a cluster point of $(y_n)$, and $f(A)$ is countably
compact. For the second sentence, take $A = X$; then $f(X) = Y$, and the space $Y$
is countably compact by the characterisation of
[countable compactness](../properties/countably-compact.md) by cluster points of
sequences. $\blacksquare$
