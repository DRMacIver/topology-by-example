---
name: Sequentiality from a map with sequential fibres
kind: general
concerns:
  properties: [regular, sequentially-compact, sequential, t2]
status: lean
lean: TopologyByExample.Alpha.sequential_of_fibres
---
## Statement

Let $X$ be [regular](../properties/regular.md) and
[sequentially compact](../properties/sequentially-compact.md).
Suppose $f:X\to Y$ is continuous, $Y$ is
[sequential](../properties/sequential.md) and [Hausdorff](../properties/t2.md),
and each fibre $f^{-1}(\{y\})$ is sequential. Then $X$ is sequential.

## Proof

Let $A\subseteq X$ be sequentially closed and $x\in\overline A$.
Given any neighbourhood $U$ of $x$, take a closed neighbourhood
$V\subseteq U$. The image $f(A\cap V)$ is sequentially closed.
Indeed, lift any converging sequence in this image to points of
$A\cap V$. A subsequence of these points converges, and its limit
lies in $A\cap V$. By continuity and uniqueness of limits in $Y$,
the image of this limit is the limit of the original sequence.

Since $Y$ is sequential, $f(A\cap V)$ is closed. It contains $f(x)$
because $x\in\overline{A\cap V}$. So $U$ meets $A$ on the fibre
through $x$. In this fibre $x$ therefore belongs to the closure of
the trace of $A$. The trace is sequentially closed and the fibre is
sequential, giving $x\in A$. $\blacksquare$
