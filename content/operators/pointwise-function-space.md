---
name: Pointwise function space
arity: 2
lean: "TopologyByExample.PointwiseFunctionSpace {arg1} {arg2}"
notation: 'C_p({arg1}, {arg2})'
phrase: "the pointwise function space from {arg1} to {arg2}"
---
## Definition

The **pointwise function space** $C_p(X, Y)$ of two topological spaces $X$ and $Y$ is the set of all continuous functions $f : X \to Y$, endowed with the **topology of pointwise convergence**: the subspace topology inherited from the product space $Y^X$. A subbasis consists of the sets $\{f \in C_p(X, Y) : f(x) \in U\}$ for $x \in X$ and $U \subseteq Y$ open.

## Notes

Because $C_p(X, Y)$ embeds into the product $Y^X$, separation properties of $Y$ that pass to products and subspaces—including [$T_0$](../theorems/pointwise-function-space-t0.md), [$T_1$](../theorems/pointwise-function-space-t1.md), [Hausdorff](../theorems/pointwise-function-space-t2.md), [regular](../theorems/pointwise-function-space-regular.md), and [completely regular](../theorems/pointwise-function-space-completely-regular.md)—pass from $Y$ to $C_p(X, Y)$.

For a Tychonoff domain $X$ and real target, the
[first countability test](../theorems/pointwise-function-space-first-countable-domain.md)
and the [metrization theorem](../theorems/pointwise-function-space-metrizable.md)
show that $C_p(X)$ is first countable exactly when it is metrizable,
and both are equivalent to countability of $X$.
[Countable tightness](../theorems/cp-countable-tightness-finite-powers.md)
instead depends on whether all finite powers of $X$ are Lindelöf.

For Tychonoff $X$, the [Gerlits–Nagy theorem](../theorems/gerlits-nagy-pointwise-functions.md)
characterises the Fréchet–Urysohn property of $C_p(X)$ by the selection
property $S_1(\Omega,\Gamma)$ of $X$. For compact Hausdorff $X$,
[sequentiality and the Fréchet–Urysohn property](../theorems/cp-sequential-compact-domain.md)
are both equivalent to scatteredness of $X$.

For example, [the rationals](../spaces/cp-rationals/index.md) give a
metrizable meagre function space. The [unit interval](../spaces/cp-unit-interval/index.md)
gives countable tightness without sequentiality, and the
[Sorgenfrey line](../spaces/cp-sorgenfrey-line/index.md) gives separability
without countable tightness.

For a completely regular domain the
[zero function is a $G_\delta$ point](../theorems/cp-separable-domain.md)
of $C_p(X)$ exactly when $X$ is separable. For the discrete real line,
the [first iterate](../spaces/reals-continuum-power/results/pointwise-functions.md)
is separable and the [second](../spaces/cp-reals-continuum-power/index.md) is nonseparable.

For infinite Tychonoff $X$, finite interpolation also gives a
[closed Hilbert cube](../theorems/pointwise-function-space-closed-hilbert-cube.md)
inside $C_p(X)$. No point has a compact neighbourhood by the
[finite support argument](../theorems/pointwise-function-space-nowhere-locally-compact.md).

For Tychonoff $X$, the choice of range changes the test for σ-compactness.
[Real-valued functions](../theorems/cp-real-sigma-compact.md) give a
σ-compact space exactly when $X$ is finite. For
[interval-valued functions](../theorems/cp-unit-interval-target-sigma-compact.md)
the condition is discreteness of $X$.

Boolean functions depend only on the [clopen image](../theorems/pointwise-function-space-clopen-image.md)
of $X$. They form a space with the
[countable chain condition](../theorems/pointwise-function-space-ccc-totally-separated-target.md).
It is [compact](../theorems/boolean-pointwise-compact.md) precisely when
the clopen image is discrete. Examples include the
[two constants on the interval](../spaces/finite-discrete/results/boolean-pointwise-interval.md),
[clopen subsets of the Cantor set](../spaces/cp-bool-cantor/index.md) and
[all subsets of the discrete real line](../spaces/cantor-cube-continuum/results/boolean-pointwise-functions.md).
