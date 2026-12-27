---
name: 'The Hurewicz property and sigma-compact hulls'
kind: general
status: lean
lean: TopologyByExample.SelectionPrinciples.hurewicz_iff_sigmaCompact_between
references:
  - source: tsaban-2011-selection-survey
    locator: §2, Problem 2.3
---
## Statement

Let $S$ be a subset of a locally compact Hausdorff space $X$.
Then $S$ is [Hurewicz](selection-principles.md) if and only if
every $G_\delta$ set $G$ with $S\subseteq G\subseteq X$ admits
a $\sigma$-compact $F$ with $S\subseteq F\subseteq G$.

For [$F_{\sigma\delta}$ sets](hurewicz-f-sigma-delta.md) this can
fail even in the real line.

## Proof

Write $G=\bigcap_n G_n$ with $G_n$ open and decreasing.
At each $n$ cover $S$ by open sets with compact closures inside
$G_n$. Hurewicz implies Lindelöf, since the Menger property applied
to a constant cover gives a countable subcover. Reduce to countable
covers. Choose finite initial parts whose unions contain every
point of $S$ eventually. For this familiar form of Hurewicz
selection, one can use the increasing initial unions simultaneously
for the first $n+1$ covers, intersecting one initial union of each.
Pass along distinct selected unions with unbounded indices and
use each to bound the corresponding initial parts at earlier
indices. Terms admitting finite subcovers can be dealt with
separately.

Let $K_n$ be the union of the closures corresponding to the finite
choices. Then
$$
 F=\bigcup_m\bigcap_{n\geq m}K_n
$$
contains $S$ and lies in $G$. Each intersection is closed in
$K_m$, hence compact.

Conversely lift the members of each cover of $S$ to open sets in
$X$ with the specified traces. The intersection of the unions of
these lifted covers is a $G_\delta$ containing $S$. Take a
$\sigma$-compact intermediate space and exhaust it by increasing
compact sets $F_n$. In cover $n$ take finitely many lifted members
covering $F_n$ and return to their traces. The unions contain
each point of $S$ eventually. If none of the original covers has
a finite subcover the unions are proper and have infinite range,
giving a $\gamma$-cover. $\blacksquare$
