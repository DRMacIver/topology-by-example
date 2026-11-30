---
name: A retract of a normal space is normal
kind: general
status: lean
lean: TopologyByExample.normalSpace_of_leftInverse
concerns:
  properties: [normal]
---
## Statement

Let $f : X \to Y$ and $g : Y \to X$ be continuous maps with $g(f(x)) = x$ for
every $x \in X$. If $Y$ is [normal](../properties/normal.md), then so is $X$.

## Proof

We apply the theorem that
[a space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal](continuous-map-normal-criterion.md)
to $f$. Let $A \subseteq X$ be closed. The set $g^{-1}(A)$ is closed and contains
$f(A)$, since $g(f(a)) = a$; so $\overline{f(A)} \subseteq g^{-1}(A)$. Hence, for
disjoint closed sets $A$ and $B$, the closures $\overline{f(A)}$ and
$\overline{f(B)}$ lie in the disjoint sets $g^{-1}(A)$ and $g^{-1}(B)$.
$\blacksquare$
