---
name: A space mapping continuously into a normal space so that disjoint closed sets have images with disjoint closures is normal
kind: general
status: lean
lean: Continuous.normalSpace_of_disjoint_closure_image
concerns:
  properties: [normal]
---
## Statement

Let $f : X \to Y$ be a continuous map into a [normal](../properties/normal.md)
space $Y$ such that for any two disjoint closed sets $A, B \subseteq X$ the
closures $\overline{f(A)}$ and $\overline{f(B)}$ are disjoint. Then $X$ is
normal.

## Proof

Let $A$ and $B$ be disjoint closed subsets of $X$. The closed sets
$\overline{f(A)}$ and $\overline{f(B)}$ are disjoint, so there are disjoint open
sets $U \supseteq \overline{f(A)}$ and $V \supseteq \overline{f(B)}$. Their
preimages $f^{-1}(U)$ and $f^{-1}(V)$ are disjoint open sets, and they contain
$A$ and $B$. $\blacksquare$
