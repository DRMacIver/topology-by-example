---
name: A closed extension is path connected
kind: transfer
operator: closed-extension
clauses:
  - [result.path-connected]
status: lean
lean: instance
---
## Statement

For every space $X$, the closed extension $X^+$ is
[path connected](../properties/path-connected.md).

## Proof

Every nonempty open set of $X^+$ contains the new point $p$. Let $x \in X^+$, and
let $\gamma : [0, 1] \to X^+$ send every $t < 1$ to $p$ and $1$ to $x$. It is
continuous: an open set containing $x$ is nonempty, so it also contains $p$, and
the preimage of an open set is therefore $\emptyset$, $[0, 1)$ or $[0, 1]$, all
open. So $\gamma$ is a path from $p$ to $x$. Since $X^+$ is nonempty and $p$ is
joined to every point, $X^+$ is path connected, by the equivalent form of
[path connectedness](../properties/path-connected.md) for nonempty spaces.
$\blacksquare$

By the theorem that [path connected spaces are connected](path-connected-implies-connected.md),
$X^+$ is also connected.
