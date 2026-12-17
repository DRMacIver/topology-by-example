---
name: The uncountable quotient wedge of the colimit power of the gated continuum
aliases: []
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.GatedWedge.Space
  module: TopologyByExample.Spaces.GatedWedge
forms:
  subject: the uncountable quotient wedge of the colimit power of the gated continuum
---
## Definition

Let $B$ be the [colimit power of the gated continuum](../colimit-gated-continuum/index.md) with
basepoint $b_0 \in B$. Form the wedge sum of $\omega_1$ copies of $(B, b_0)$ by identifying the
basepoint of every copy to a single apex $p_0$, and equip the resulting set
$$
X = \bigvee_{\alpha < \omega_1} (B, b_0)
$$
with the quotient topology: a subset $U \subseteq X$ is open if and only if its preimage under each
branch inclusion $\iota_\alpha : B \to X$ is open in $B$.

## Description

Each branch $\iota_\alpha(B)$ embeds as a closed subspace of $X$, and its punctured part
$\iota_\alpha(B \setminus \{b_0\})$ is open in $X$. Because $B$ is paracompact Hausdorff, $X$ is
[paracompact](paracompact.md) and [Hausdorff](t2.md), while the uncountably many disjoint open
punctured branches witness that $X$ is [not Lindelöf](lindelof.md). The unions of the $n$-th
stages across all branches are closed nowhere-dense sets covering $X$, so $X$ is
[meagre in itself](second-category.md). The quotient wedge topology preserves
[connectedness](connected.md) and [local connectedness](locally-connected.md). Any sequence
converging to the apex either meets some branch infinitely often—forcing it to be eventually
constant by sequential discreteness of $B$—or meets every branch finitely often and hence forms a
closed discrete set; thus $X$ is [sequentially discrete](sequentially-discrete.md). Since a single
branch embeds as a closed copy of $B$, $X$
[contains a copy of $\beta\mathbb{N}$](contains-beta-nat.md) and has
[cardinality $2^{\mathfrak{c}}$](cardinality-2-to-c.md).
