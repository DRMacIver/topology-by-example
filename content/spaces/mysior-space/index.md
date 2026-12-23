---
name: Mysior's space
aliases: [Mysior's regular space that is not completely regular]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance, lean_proof: "⟨TopologyByExample.Mysior.infty⟩"}
  - {condition: nontrivial, status: lean, lean: instance, lean_proof: "by nontrivial_of_literal (TopologyByExample.Mysior.not_completelyRegularSpace)"}
lean:
  type: TopologyByExample.Mysior
  module: TopologyByExample.Spaces.SparseTwin051
references:
  - {source: mysior-1981, locator: "p. 652, second paragraph", note: "construction of the space"}
forms:
  subject: Mysior's space
---
## Definition

The points of $X$ are the points $(x, y)$ of the closed upper half-plane,
$x \in \mathbb{R}$ and $y \ge 0$, together with one further point $\infty$. The
points $(x, 0)$ form the *base line*. For $x \in \mathbb{R}$ the *wedge* at $x$ is
the union of two segments of height $2$ starting at $(x, 0)$, one vertical and one
of slope $1$ leaning to the right,
$$W_x = \{(x, t) : 0 \le t < 2\} \cup \{(x + t, t) : 0 \le t < 2\},$$
and for $n \in \mathbb{N}$ the *tail* is the set
$T_n = \{\infty\} \cup \{(x, y) : x > n\}$, consisting of $\infty$ and everything
to the right of the vertical line through $(n, 0)$. A set $U \subseteq X$ is open if

- for each $(x, 0) \in U$, all but finitely many points of $W_x$ lie in $U$, and
- if $\infty \in U$, then $T_n \subseteq U$ for some $n$.

These sets form a topology: the conditions are preserved by unions, and by
intersections of two sets, since $W_x \setminus (U \cap V)$ is the union of
$W_x \setminus U$ and $W_x \setminus V$, and $T_m \cap T_n = T_{\max(m, n)}$.

Hence every point $(x, y)$ with $y > 0$ is isolated, a neighbourhood of $(x, 0)$ is
a set containing it and all but finitely many points of $W_x$, and the tails form
a neighbourhood base at $\infty$. The point $(x, 0)$ is the only point of the base
line in $W_x$, and two different wedges meet in at most one point, which is off
the base line.

## Description

The space is [T₁](t1.md) and [regular](regular.md) but
[not completely regular](completely-regular.md): every continuous real function
[takes the value it has at $\infty$ at all but countably many points of the base line](results/functions-constant-on-base-line.md),
so no continuous function separates $\infty$ from the closed set of points
$(x, 0)$ with $x \le 0$. It is therefore Urysohn, since
[T₀ regular spaces are Urysohn](../../theorems/t0-regular-implies-urysohn.md), and
Hausdorff, but not normal, since
[T₁ spaces are R₀](../../theorems/t1-implies-r0.md) and
[normal R₀ spaces are completely regular](../../theorems/normal-r0-implies-completely-regular.md). It is even
[totally separated](totally-separated.md), yet not zero-dimensional, since
[zero-dimensional spaces are completely regular](../../theorems/zero-dimensional-implies-completely-regular.md).
So total separation, even with regularity, does not imply zero-dimensionality.

It is [not first countable](first-countable.md) at the points of the base line,
[not separable](separable.md), and has an
[uncountable closed discrete set](countable-extent.md), so it is neither Lindelöf
nor countably compact. Every [wedge is compact](results/wedges-compact.md), but
the point $\infty$ [has no compact neighbourhood](weakly-locally-compact.md).
