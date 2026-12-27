---
name: Line with doubled rationals
aliases: [real line with the rational points doubled]
construction: base
conditions:
  - {condition: nonempty, status: lean, lean: instance}
lean:
  type: "TopologyByExample.LineWithDoubledRationals"
  module: TopologyByExample.Spaces.LineWithDoubledRationals
forms:
  subject: the line with doubled rationals
---
## Definition

The **line with doubled rationals** is the set $X = \mathbb{R} \cup \{q' : q \in \mathbb{Q}\}$, the
real line together with a second copy $q'$ of each rational number $q$. A set $U \subseteq X$ is
open when $U \cap \mathbb{R}$ is open in the real line and, for every $q'\in U$, there is
$\varepsilon > 0$ with $t \in U$ whenever $0 < |t - q| < \varepsilon$. So $\mathbb{R}$ is an open
subspace carrying its usual topology, and the sets
$$\{q'\} \cup \bigl((q-\varepsilon, q+\varepsilon) \setminus \{q\}\bigr), \qquad \varepsilon > 0,$$
form a neighbourhood base at $q'$. Equivalently, it is the subspace of the
[everywhere doubled line](../everywhere-doubled-line/index.md) formed by the lower line and the upper
points over the rational numbers.

## Description

For each rational $q$ the set $N_q = \{q'\} \cup (\mathbb{R} \setminus \{q\})$ is open, and sending
$q'$ to $q$ is a homeomorphism of $N_q$ onto the real line; together with $\mathbb{R}$ itself these
sets cover $X$, so the space is [locally 1-Euclidean](locally-one-euclidean.md) and
[locally compact](locally-compact.md). Countably many of them cover $X$ and each has a countable base,
so $X$ is [second countable](second-countable.md). The points $q$ and $q'$ have the same punctured
neighbourhoods, so the space is [not Hausdorff](t2.md), and the pair $\{q, q'\}$ is closed and
discrete but cannot be separated, so the space is
[not collectionwise Hausdorff](collectionwise-hausdorff.md). The set of doubled points is closed and
discrete, and every compact set meets it in a finite set and is bounded in the first coordinate;
the compact sets $[-n,n] \cup \{q_0', \dots, q_n'\}$ therefore exhaust the space
[hemicompactly](hemicompact.md), where $q_0, q_1, \dots$ enumerates the rationals. The closure of
every neighbourhood of a point of $\mathbb{R}$ contains infinitely many doubled points, so the space
is [not locally relatively compact](locally-relatively-compact.md). Because the doubled points
form a closed discrete set whose coordinates remain dense after removing any finite part, the Baire
category theorem shows that the space is [not countably metacompact](countably-metacompact.md), and
by a further Baire category argument it is [not symmetrizable](symmetrizable.md). It has a
[$G_\delta$-diagonal](gdelta-diagonal.md).
