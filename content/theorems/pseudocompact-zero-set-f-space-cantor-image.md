---
name: Mapping onto Cantor space by clopen coordinates
kind: general
concerns: {properties: [pseudocompact, zero-set-f-space, strongly-zero-dimensional, tychonoff-space]}
status: lean
lean: TopologyByExample.ZeroSetFSpace.surjective_cantor
---
## Statement

Suppose $X$ is a [pseudocompact](../properties/pseudocompact.md),
[strongly zero-dimensional](../properties/strongly-zero-dimensional.md)
[F-space in the zero-set sense](../properties/zero-set-f-space.md).
If $X$ has an infinite [Tychonoff](../properties/tychonoff-space.md)
continuous image, it maps continuously onto
[Cantor space](../spaces/cantor-set/index.md) $\{0,1\}^{\mathbb N}$.

## Proof

Choose a [sequence $(x_n)$ on which the clopen sets realise every subset of the indices](zero-set-f-space-strongly-zero-dimensional-clopen-traces.md).
Let $(d_n)$ enumerate the eventually zero binary sequences. They are
dense in Cantor space since any finite initial segment extends to one.
For each $j$ choose a clopen set $C_j$ with
$$
x_n\in C_j\quad\Longleftrightarrow\quad d_n(j)=1.
$$
Then $g(x)=(\mathbf 1_{C_j}(x))_{j\in\mathbb N}$ is continuous and
$g(x_n)=d_n$.

The image $g[X]$ is pseudocompact, since any continuous real function
on it pulls back to a bounded function on $X$. It is metrizable, hence
completely regular and [paracompact](metrizable-implies-paracompact.md),
so [metacompact](paracompact-implies-metacompact.md). Therefore
it is [compact](completely-regular-pseudocompact-metacompact-implies-compact.md).
It is both closed and dense in Cantor space, so equals the whole space.
$\blacksquare$
