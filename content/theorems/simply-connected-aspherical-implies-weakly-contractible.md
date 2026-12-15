---
name: Simply connected aspherical spaces are weakly contractible
kind: implication
hypotheses: [simply-connected, aspherical]
conclusion: weakly-contractible
status: lean
lean: TopologyByExample.ForbiddenTriples.weakContractible_of_simplyConnected_aspherical
---
## Statement

Every [simply connected](../properties/simply-connected.md)
[aspherical](../properties/aspherical.md) space is
[weakly contractible](../properties/weakly-contractible.md).

## Proof

Let $X$ be such a space. It is nonempty and path connected, so the two
values of any map $S^0\to X$ can be joined by a path. Moving one value
along this path while keeping the other fixed gives a homotopy to a
constant map.

For $n \ge 1$, take a continuous map $f:S^n\to X$ and a point $p\in S^n$.
The based homotopy class of $f$ belongs to $\pi_n(X,f(p))$. This group
is trivial by simple connectedness if $n=1$ and by asphericity if
$n\ge 2$. Thus $f$ is homotopic to the constant map at $f(p)$, even
through maps fixing the value at $p$. $\blacksquare$
