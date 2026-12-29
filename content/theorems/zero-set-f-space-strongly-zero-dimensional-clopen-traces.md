---
name: Realising every subset of a sequence by a clopen set
kind: general
concerns: {properties: [zero-set-f-space, strongly-zero-dimensional, tychonoff-space]}
status: lean
lean: TopologyByExample.ZeroSetFSpace.exists_separated_sequence
---
## Statement

Let $X$ be a [strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md).
If $X$ has an infinite [Tychonoff](../properties/tychonoff-space.md)
continuous image, there is a sequence $(x_n)$ in $X$ such that every
$S\subseteq\mathbb N$ has the form $\{n:x_n\in C\}$ for some clopen set $C$.

## Proof

Let $f:X\to Y$ be continuous with infinite image $Z$ in a Tychonoff space $Y$.
Choose [pairwise disjoint nonempty open sets](infinite-hausdorff-disjoint-open-sequence.md)
$U_n$ in $Z$ and points $x_n$ with $f(x_n)\in U_n$.
The subspace $Z$ is [completely regular](subspace-completely-regular.md).
Thus for each $n$ there is a continuous $h_n:Z\to[0,1]$ taking
the value $1$ at $f(x_n)$ and vanishing outside $U_n$.

For $S\subseteq\mathbb N$ let $V_S$ be the cozero set of the continuous
function
$$
x\longmapsto\sum_{n\in S}2^{-n-1}h_n(f(x)).
$$
The series converges uniformly. Since its terms are nonnegative,
$V_S$ is the union over $n\in S$ of the cozero sets of $h_n\circ f$.
Thus $V_S$ and $V_{\mathbb N\setminus S}$ are disjoint and contain
the corresponding terms of the sequence. Enlarge them to disjoint
zero sets. Strong zero-dimensionality gives a clopen set $C$ containing
the first zero set and missing the second, as required. $\blacksquare$
