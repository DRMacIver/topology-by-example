---
name: Lefschetz numbers from the even projective generators
kind: general
concerns: {properties: [rationally-acyclic, fixed-point-property, euler-characteristic-zero]}
status: lean
lean: TopologyByExample.BlowUp.CP.number_of_map
---
## Statement

Let $X$ be nonempty and path connected and let $p:X\to\mathbb{CP}^n$ be continuous.
Assume that in each degree $2k$ with $1\le k\le n$ the group
$H_{2k}(X;\mathbb Q)$ is one-dimensional and $p_*$ is surjective
on rational homology. Assume all other positive rational homology
groups of $X$ vanish. Then every continuous $f:X\to X$ has
$$
L(f)=1+t+\cdots+t^n,\qquad t=\operatorname{tr}(f_*|H_2(X;\mathbb Q)).
$$

## Proof

The trace on $H_0$ is one because $X$ is path connected. The
[trace in degree $2k$](projective-trace-transfer.md) is $t^k$
for $1\le k\le n$. These traces appear with positive signs, and
all remaining homology groups vanish. $\blacksquare$
