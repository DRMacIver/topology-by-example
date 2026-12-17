---
name: Cone over the lexicographic square
aliases: [cone over the lexicographically ordered square]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: TopologyByExample.ConeLexicographicSquare
  module: TopologyByExample.Spaces.ConeLexicographicSquare
forms:
  subject: the cone over the lexicographic square
---
## Definition

Let $L$ be the [lexicographic square](../lexicographic-square/index.md): the set
$I^2 = [0, 1] \times [0, 1]$ with the order topology of the order
$(a, b) < (c, d)$ iff $a < c$, or $a = c$ and $b < d$. Let
$Z = L \times [0, 1)$, with the product topology. The **cone over the
lexicographic square** is the
[one-point compactification](../../operators/one-point-compactification.md)
$K = Z \cup \{v\}$ of $Z$; the new point $v$ is the *apex*. So a set $W \subseteq K$
is open exactly when $W \cap Z$ is open in $Z$ and, in case $v \in W$, the set
$Z \setminus W$ is compact.

The *height* of a point is $h(p, t) = t$ for $(p, t) \in Z$, and $h(v) = 1$. For
$0 \le r < 1$ let $H_r = \{z \in K : h(z) > r\} = \{v\} \cup L \times (r, 1)$.

The sets $H_r$ are open and form a neighbourhood base at $v$. The complement of
$H_r$ is $L \times [0, r]$, which is closed in $Z$ and compact, since $L$ is
[completely linearly orderable](../lexicographic-square/complete-linearly-orderable.md)
and hence [compact](../../theorems/complete-linearly-orderable-implies-compact.md); so $H_r$ is
open. Conversely, if $W$ is open and contains $v$, the set $Z \setminus W$ is
compact, so its image under the continuous projection $(p, t) \mapsto t$ is a
compact subset of $[0, 1)$, contained in $[0, r]$ for some $r < 1$; then
$H_r \subseteq W$.

## Description

The cone is [compact](compact.md), [Hausdorff](t2.md) and
[first countable](first-countable.md). It is [injectively path connected](injectively-path-connected.md)
(hence [path connected](../../theorems/injectively-path-connected-implies-path-connected.md)),
every point being joined to the apex along its vertical ray, and
[locally connected](locally-connected.md); indeed
[the apex has a neighbourhood base of path connected sets](results/apex-path-connected-neighbourhoods.md).
But it is [not locally path connected](locally-path-connected.md), because the
square is not: away from the apex,
[a path stays over one vertical segment of the square](results/paths-avoiding-apex.md).
So a path connected, locally connected, compact Hausdorff space need not be locally
path connected.

The cone is [not separable](separable.md), since the square is not, and
[not completely normal](completely-normal.md); hence it is
[not perfectly normal](../../theorems/perfectly-normal-implies-completely-normal.md)
and [not metrizable](../../theorems/metrizable-implies-perfectly-normal.md).
