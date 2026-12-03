---
name: Disjoint closed sets have disjoint compactification hulls
kind: general
status: lean
lean: TopologyByExample.disjoint_stoneCech_hulls
---
## Statement

Let $X$ be [normal](../properties/normal.md), and let $A, B \subseteq X$ be
disjoint closed sets. Under the canonical map $j : X \to \beta X$ into the
Stone–Čech compactification of $X$, the closures of $j(A)$ and $j(B)$ in
$\beta X$ are disjoint.

## Proof

By [Urysohn's lemma](urysohns-lemma.md), there is a continuous map $f : X \to I$
equal to $0$ on $A$ and $1$ on $B$. By the universal property of $\beta X$, $f$
extends to a continuous map $F : \beta X \to I$ satisfying $F \circ j = f$.
Since $F$ vanishes on $j(A)$ and $F^{-1}(\{0\})$ is closed, $F$ vanishes on
$\overline{j(A)}$; similarly $F$ takes the value $1$ on $\overline{j(B)}$. Hence
no point belongs to both closures. $\blacksquare$
