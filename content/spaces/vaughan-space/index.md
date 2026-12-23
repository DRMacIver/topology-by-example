---
name: Vaughan's space
aliases: ["Vaughan's countably compact, first countable, non-normal space"]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.VaughanSpace.not_normalSpace)"}
lean:
  type: TopologyByExample.VaughanSpace
  module: TopologyByExample.Spaces.VaughanSpace
references:
  - {source: vaughan-1979, locator: "p. 339", note: "the space's properties, and earlier examples under additional axioms"}
  - {source: vaughan-1979, locator: "pp. 340–341", note: "the construction by recursion on the countable ordinals, which the definition here follows, making the choice of a clopen partition at each limit explicit"}
  - {source: vaughan-1979, locator: "pp. 341–342", note: "the proof that the space is not normal"}
  - {source: vaughan-1979, locator: "p. 342, Remark", note: "the remark, without proof, that a construction of F. B. Jones applied to the space gives a countably compact, first countable Hausdorff space that is not completely regular"}
forms:
  subject: Vaughan's space
---
## Definition

The definition follows Vaughan's construction, which builds the topology by recursion on the countable ordinals and chooses, at each limit, a partition of what has been built into two open and closed halves. Here a coherent sequence of finite-to-one functions makes all these choices at once, so that the topology can be written down directly.

*Notation.* Every countable ordinal $\alpha$ is $0$, a successor or a limit; write
$\alpha = \lambda + m$ with $\lambda$ zero or a limit and $m$ finite, and call $\alpha$
*even* if $m$ is even and *odd* otherwise. Fix functions $e_a : \omega_1 \to \mathbb{N}$,
$a < \omega_1$, as in the result that
[there is a coherent sequence of finite-to-one functions](../omega-one/results/coherent-sequence.md):
for every $a$ and $n$ only finitely many $\gamma < a$ have $e_a(\gamma) \le n$, and for
$\mu < a$ only finitely many $\gamma < \mu$ have $e_a(\gamma) \ne e_\mu(\gamma)$.

*The points.* The set $V$ consists of

- a point $(\alpha, i)$ for every countable ordinal $\alpha$ and every $i \in \mathbb{N}$,
  the *column* over $\alpha$;
- a point $t_\alpha$ for every countable ordinal $\alpha$ that is not a limit;
- two points $h_\mu$ and $k_\mu$ for every countable limit ordinal $\mu$.

The *rank* of $(\alpha, i)$ and of $t_\alpha$ is $\alpha$, and that of $h_\mu$ and $k_\mu$ is
$\mu$. Let $H$ consist of the points $h_\mu$ and the points $t_\alpha$ with $\alpha$ even and
nonzero, and $K$ of the points $k_\mu$ and the points $t_\alpha$ with $\alpha$ odd or zero.

*Colours.* For a countable ordinal $l$, each point has a *colour at $l$*, $H$ or $K$. A
point of $H$ has colour $H$ and a point of $K$ has colour $K$, at every $l$. A point
$(\alpha, i)$ has colour $K$ at $l$ if $\alpha$ is not a limit, $t_\alpha \in K$ and
$i \ge e_l(\alpha)$, and colour $H$ at $l$ otherwise. Thus at a limit $\mu$ the colouring at $\mu$ decides, for each point of rank at most $\mu$, whether it
belongs to the neighbourhoods of $h_\mu$ or to those of $k_\mu$.

*The topology.* The *basic neighbourhoods* of a point are the following sets.

- Of $(\alpha, i)$ with $\alpha$ not a limit: $\{(\alpha, i)\}$.
- Of $(\mu, i)$ with $\mu$ a limit: for each $\beta < \mu$, the set
  $\{(\delta, i) : \beta < \delta \le \mu\}$.
- Of $t_\alpha$: for each $n \in \mathbb{N}$, the set $\{t_\alpha\} \cup \{(\alpha, j) : j \ge n\}$.
- Of $h_\mu$ (respectively $k_\mu$): for each $\beta < \mu$ and $n \in \mathbb{N}$, the set
  $W(\beta, n)$ of points $x$ with $\beta < \operatorname{rank} x \le \mu$ that have colour
  $H$ (respectively $K$) at $\mu$ and are not of the form $(\delta, j)$ with $j < n$.

A set $U \subseteq V$ is open if every point of $U$ has a basic neighbourhood contained in
$U$. This is a topology, and
[the basic neighbourhoods of each point form a neighbourhood base at it](results/neighbourhood-base.md);
the proof rests on the fact that
[the colouring at $l$ is locally constant on the points of rank at most $l$](results/colour-locally-constant.md).
**Vaughan's space** is $V$ with this topology.

Over a non-limit $\alpha$ the column is a sequence of isolated points converging to
$t_\alpha$. The columns together form a copy of $\omega_1 \times \mathbb{N}$. At a limit $\mu$,
the points of positive rank at most $\mu$ split into two open and closed halves, those of
colour $H$ and those of colour $K$ at $\mu$, around $h_\mu$ and $k_\mu$.

## Description

The space is [T₀](t0.md) and [zero-dimensional](zero-dimensional.md), its
[basic neighbourhoods being open and closed](results/basic-neighbourhoods-clopen.md); so it
is [completely regular](../../theorems/zero-dimensional-implies-completely-regular.md) and
[totally separated](../../theorems/zero-dimensional-t0-implies-totally-separated.md), hence
[Hausdorff](../../theorems/totally-separated-implies-t2.md). It is [first countable](first-countable.md).
It is also [locally countable](results/countable-compact-neighbourhoods.md):
every point has a countable neighbourhood.
[The sets of points of rank at most $\alpha$ are compact and open](results/initial-parts-compact.md),
so it is [weakly locally compact](weakly-locally-compact.md) and
[ω-bounded](omega-bounded.md): every countable set has compact closure. Hence it is
countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).

It is [not normal](normal.md): [the sets $H$ and $K$ are closed and disjoint](results/h-and-k-closed.md),
but [an open set containing either one contains the part above a fixed height of uncountably many columns](results/open-sets-contain-columns.md),
and [two unbounded sets of countable ordinals interleave below a limit](../omega-one/results/interleaving-unbounded-sets.md),
so that the closures of any two such open sets meet at a point of a column over a limit. So
countable compactness and first countability together do not give normality, even for a
locally compact space. Since [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md),
it is not compact, and then not separable, since
[separable ω-bounded spaces are compact](../../theorems/separable-omega-bounded-implies-compact.md).
