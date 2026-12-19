---
name: A compact-open obstruction for double cofinite-point extensions
kind: transfer
operator: double-cofinite-point
clauses:
  - [~arg1.t2, ~arg1.homogeneous, ~arg1.zero-dimensional, ~result.compact-open-homeo-group, arg1.weakly-locally-compact, arg1.anticompact]
status: lean
lean: TopologyByExample.CofinitePoint.Double.obstruction
lean_proof: "fun _ _ _ h ↦ TopologyByExample.CofinitePoint.Double.obstruction (X := X) h"
---
## Statement

Let $X$ be a [homogeneous](../properties/homogeneous.md),
[zero-dimensional](../properties/zero-dimensional.md)
[Hausdorff](../properties/t2.md) space. If the
[double cofinite-point extension](../operators/double-cofinite-point.md)
has a [topological homeomorphism group in the compact-open topology](../properties/compact-open-homeo-group.md),
then $X$ is [weakly locally compact](../properties/weakly-locally-compact.md)
or [anticompact](../properties/anticompact.md).

## Proof

Put $Y=E(X)$ and $Z=E(Y)$, writing $p$ for the point added to $Y$ to form
$Z$. We show that extension by fixing $p$ embeds the homeomorphism group
of $Y$ as a topological subgroup of the homeomorphism group of $Z$.

First, for $a,b\in Y$ the condition $h(a)=b$ is open in the compact-open
topology on $\operatorname{Homeo}(Y)$. If $Y\setminus\{a\}$ is compact,
use the test $h[Y\setminus\{a\}]\subseteq Y\setminus\{b\}$. Otherwise
$a$ is the unique point whose complement is noncompact, since any subset
containing the first added point is [compact](cofinite-point-compact.md).
Then $a$ is fixed by all homeomorphisms.

Consider a compact-open test $g[K]\subseteq U$ on $Z$ applied to the
extensions of homeomorphisms $h$ of $Y$. When $p\notin K$ this is a
compact-open test on $Y$. When $p\in K$ the test is impossible unless
$p\in U$. In that case it requires that each of the finitely many
$b\in Z\setminus U$ be the image under $h$ of some $a\in Y\setminus K$.
This is open by the preceding paragraph, proving continuity of extension.
Conversely every compact-open test on $Y$ is one on $Z$ since $Y$ is open
there. This proves the embedding.

It follows that the compact-open homeomorphism group of $Y$ is a
topological group, and the [single-extension obstruction](cofinite-point-compact-open-obstruction.md)
gives the conclusion. $\blacksquare$
