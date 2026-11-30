---
name: Continuous real functions are constant on the base line off a countable set
status: lean
lean: TopologyByExample.Mysior.countable_setOf_apply_ne
order: 2
---
## Statement

Let $f : X \to \mathbb{R}$ be continuous. Then $f(x, 0) = f(\infty)$ for all but
countably many $x \in \mathbb{R}$.

## Proof

For $q \in \mathbb{Q}$ and $j \in \mathbb{N}$ let
$C_j = \{z : |z - f(\infty)| \ge 1/(j + 1)\}$, a closed set not containing
$f(\infty)$. By the result that
[values on the base line propagate to $\infty$](mysior-lemma.md), only finitely
many $x \in (q, q + 1)$ have $f(x, 0) \in C_j$. If $f(x, 0) \ne f(\infty)$, then
$f(x, 0) \in C_j$ for some $j$, and $x \in (q, q + 1)$ for a rational $q$ with
$x - 1 < q < x$. So the set of such $x$ is contained in a countable union of
finite sets. $\blacksquare$
