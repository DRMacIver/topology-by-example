---
name: 'Principal cones under maps into submaximal spaces'
kind: general
concerns:
  properties: [submaximal, locally-connected, compact]
status: lean
lean: TopologyByExample.SubmaximalSpace.isOpen_specializes
---
## Statement

Let $P$ be [compact](../properties/compact.md) and
[locally connected](../properties/locally-connected.md), and
$f:P\to X$ continuous with $X$ [submaximal](../properties/submaximal.md).
Order $X$ by $x\le y$ if $x\in\overline{\{y\}}$.
Then $f^{-1}(\mathord{\uparrow}x)$ is open for every $x\in X$,
where $\mathord{\uparrow}x=\{y:x\le y\}$.

## Proof

Fix $p$ with $x\le f(p)$. The
[small connected set argument](submaximal-implies-semilocally-simply-connected.md)
gives a neighbourhood $U$ of $f(p)$ such that any connected subset
of $U$ containing $f(p)$ and lying in a compact set is contained
in $\mathord{\uparrow}f(p)$.

By local connectedness choose a connected open neighbourhood $V$ of
$p$ inside $f^{-1}(U)$. Its image is connected, contains $f(p)$
and lies in the compact set $f(P)$. Thus
$f(V)\subseteq\mathord{\uparrow}f(p)\subseteq\mathord{\uparrow}x$,
as required. $\blacksquare$
