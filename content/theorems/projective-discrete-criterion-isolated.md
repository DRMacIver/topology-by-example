---
name: Projective covering properties tested on the base and closed discrete subspaces
kind: general
concerns: {properties: [projectively-sigma-compact, projectively-menger, projectively-hurewicz, projectively-rothberger]}
status: lean
lean: TopologyByExample.Projectively.IsolatedRetraction.iff_discrete
---
## Statement

Suppose $p:E\to X$ is continuous with a continuous section $i:X\to E$.
Every point outside $i[X]$ is isolated. Suppose also that $p$ has a section
$s:X\to E$ whose values are closed isolated points.

Take any of [projective σ-compactness](../properties/projectively-sigma-compact.md),
the [projective Menger](../properties/projectively-menger.md),
[projective Hurewicz](../properties/projectively-hurewicz.md) and
[projective Rothberger](../properties/projectively-rothberger.md) properties.
Then $E$ has the property exactly when $X$ and every closed discrete subspace
of $E$ have it.

## Proof

Necessity follows by [projection](projective-selection-continuous-images.md)
and [inheritance by closed discrete subspaces](projective-closed-discrete-isolated.md).
For sufficiency take a continuous surjection $f:E\to Y$ onto a separable
metrizable space and fix a compatible metric $d$ on $Y$. For $n\ge 1$ put
$$
D_n=\{e\in E:d(f(e),f(i(p(e))))\ge 1/n\}.
$$
Each $D_n$ is closed and consists of isolated points, as it misses $i[X]$.
The space $Y$ is the union of $f[i[X]]$ and the images $f[D_n]$.
Apply the [countable cover theorem](projective-selection-countable-covers.md)
and then test $Y$ by its identity map. $\blacksquare$
