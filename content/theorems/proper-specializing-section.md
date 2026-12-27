---
name: A criterion for properness using a section
kind: general
concerns: {properties: [compact]}
status: lean
lean: TopologyByExample.proper_of_specializing_section
---
## Statement

Let $p:Y\to X$ and $s:X\to Y$ be continuous with $p\circ s=\operatorname{id}_X$.
Suppose that $s(p(y))\in\overline{\{y\}}$ for every $y\in Y$.
Then $p$ is closed with [compact](../properties/compact.md) fibres.

## Proof

For a closed $C\subseteq Y$, the image $p[C]$ equals $s^{-1}[C]$.
Indeed $y\in C$ implies $s(p(y))\in C$, and $p(s(x))=x$ for every $x$.
Thus $p[C]$ is closed. For any $x\in X$, a single open set containing
$s(x)$ contains the entire fibre over $x$. This gives compactness. $\blacksquare$
