---
name: The Sorgenfrey plane embeds in the continuum cube
status: lean
lean: TopologyByExample.ContinuumCube.exists_isEmbedding_sorgenfreyPlane
---
## Statement

The [Sorgenfrey plane](../../sorgenfrey-plane/index.md) admits a topological embedding into $I^I$.

## Proof

For each point $x$ of the [Sorgenfrey line](../../sorgenfrey-line/index.md) $\mathbb{S}$, define a
function $F_x : \mathbb{R} \to I$ by $F_x(a) = 1$ if $a \le x$ and $F_x(a) = 0$ otherwise. The map
$F : \mathbb{S} \to I^{\mathbb{R}}$ given by $x \mapsto F_x$ is continuous because each coordinate
$x \mapsto F_x(a)$ is the indicator function of the ray $[a, \infty)$, which is clopen in
$\mathbb{S}$.

Moreover $F$ is an embedding. If $x \ne y$, say $x < y$, then $F_x(y) = 0 \ne 1 = F_y(y)$, so $F$
is injective. To see that $F$ induces the Sorgenfrey topology, for any $a < b$ in
$\mathbb{R}$, the open set $\{g \in I^{\mathbb{R}} : g(a) > 1/2 \text{ and } g(b) < 1/2\}$ has
preimage $\{x \in \mathbb{S} : a \le x < b\} = [a, b)$ under $F$. Thus every basic open set of
$\mathbb{S}$ is the preimage of an open set in $I^{\mathbb{R}}$.

Applying $F$ in both coordinates gives an embedding
$F \times F : \mathbb{S} \times \mathbb{S} \to I^{\mathbb{R}} \times I^{\mathbb{R}}$. Identifying
$I^{\mathbb{R}} \times I^{\mathbb{R}}$ homeomorphically with $I^{\mathbb{R} \sqcup \mathbb{R}}$
and using a bijection $\mathbb{R} \sqcup \mathbb{R} \to I$ (since
$|\mathbb{R} \sqcup \mathbb{R}| = \mathfrak{c} = |I|$) yields a homeomorphism
$I^{\mathbb{R}} \times I^{\mathbb{R}} \cong I^I$, and composing with $F \times F$ gives an embedding
of $\mathbb{S} \times \mathbb{S}$ into $I^I$. $\blacksquare$
