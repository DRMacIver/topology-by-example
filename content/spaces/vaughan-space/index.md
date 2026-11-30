---
name: Vaughan's space
aliases: ["Vaughan's countably compact, first countable, non-normal space"]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.VaughanSpace.pt ⊥ 0⟩"}
lean:
  type: TopologyByExample.VaughanSpace
  module: TopologyByExample.Spaces.VaughanSpace
references:
  - {source: vaughan-1979, locator: "p. 339", note: "the space's properties, and earlier examples under additional axioms"}
  - {source: vaughan-1979, locator: "pp. 340–341", note: "the construction by recursion on the countable ordinals, of which the space here is one instance"}
  - {source: vaughan-1979, locator: "pp. 341–342", note: "the proof that the space is not normal"}
  - {source: vaughan-1979, locator: "p. 342, Remark", note: "a different space, obtained from this one by a construction of F. B. Jones, which is not completely regular"}
forms:
  subject: Vaughan's space
---
## Definition

*Notation.* Every countable ordinal $\alpha$ is $0$, a successor or a limit; write
$\alpha = \lambda + m$ with $\lambda$ zero or a limit and $m$ finite, and call $\alpha$
*even* if $m$ is even and *odd* otherwise. Fix the functions $e_a$, $a < \omega_1$, of the
result that
[there is a coherent sequence of finite-to-one functions](../omega-one/results/coherent-sequence.md):
each $e_a$ takes each value at only finitely many ordinals below $a$, and $e_a$ and $e_\mu$
differ at only finitely many ordinals below $\mu$ when $\mu < a$.

*The points.* The set $V$ has
- a point $(\alpha, i)$ for every countable ordinal $\alpha$ and every $i \in \mathbb{N}$:
  the *column* over $\alpha$;
- a point $t_\alpha$ for every countable ordinal $\alpha$ that is not a limit;
- two points $h_\mu$ and $k_\mu$ for every countable limit ordinal $\mu$.

The *rank* of $(\alpha, i)$ and of $t_\alpha$ is $\alpha$, and that of $h_\mu$ and $k_\mu$ is
$\mu$. Let $H$ consist of the points $h_\mu$ and the points $t_\alpha$ with $\alpha$ even and
nonzero, and $K$ of the points $k_\mu$ and the points $t_\alpha$ with $\alpha$ odd or zero.

*Colours.* For a countable ordinal $l$, give each point a *colour at $l$*, $H$ or $K$: the
points of $H$ have colour $H$ and those of $K$ colour $K$; a point $(\alpha, i)$ has colour
$K$ if $\alpha$ is not a limit, $t_\alpha \in K$ and $i \ge e_l(\alpha)$, and colour $H$
otherwise.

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

So each column over a non-limit $\alpha$ is a sequence of isolated points converging to
$t_\alpha$; the columns together form a copy of $\omega_1 \times \mathbb{N}$; and the points
over a limit $\mu$ split what lies below into two open and closed halves, one around
$h_\mu$ and one around $k_\mu$. The construction is Vaughan's recursion on the countable
ordinals, in which at each limit a partition into two such halves has to be chosen; here
the coherent sequence makes that choice once and for all, so that the topology can be
given directly by neighbourhood bases. The space is one instance of his construction.

## Description

The space is [T₀](t0.md) and [zero-dimensional](zero-dimensional.md), its
[basic neighbourhoods being open and closed](results/basic-neighbourhoods-clopen.md); so it
is completely regular and Hausdorff. It is [first countable](first-countable.md).
[The sets of points of rank at most $\alpha$ are compact and open](results/initial-parts-compact.md),
so it is [weakly locally compact](weakly-locally-compact.md) and
[ω-bounded](omega-bounded.md): every countable set has compact closure. Hence it is
countably compact, since
[ω-bounded spaces are countably compact](../../theorems/omega-bounded-implies-countably-compact.md).

It is [not normal](normal.md): [the sets $H$ and $K$ are closed and disjoint](results/h-and-k-closed.md),
but an open set containing either one contains, from some height on, uncountably many
[columns](results/open-sets-contain-columns.md), and columns of the two kinds
[interleave below a limit](../omega-one/results/interleaving-unbounded-sets.md). So
countable compactness and first countability together do not give normality, even for a
locally compact space. Since [compact Hausdorff spaces are normal](../../theorems/compact-t2-implies-normal.md),
it is not compact, and then not separable, since
[separable ω-bounded spaces are compact](../../theorems/separable-omega-bounded-implies-compact.md).

It is not to be confused with a related space obtained from it by a construction of
F. B. Jones, which is first countable, countably compact and regular but not completely
regular.
