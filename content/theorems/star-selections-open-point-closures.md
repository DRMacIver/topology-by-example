---
name: Star selections and open sets containing point closures
kind: general
concerns: {properties: [star-compact, star-lindelof]}
status: lean
lean: TopologyByExample.StarCover.FamilyStar.small_univ_of_pointClosure
---
## Statement

Let $(U_i)_{i\in I}$ be a locally finite family of open sets in
$X$, each containing the closure of a singleton. Then $I$ is finite
if $X$ is [star-compact](../properties/star-compact.md) and countable
if $X$ is [star-Lindelöf](../properties/star-lindelof.md).

## Proof

For each $i$ choose $p_i$ with
$\overline{\{p_i\}}\subseteq U_i$. For every $x\in X$ choose an open
neighbourhood meeting only finitely many terms. For each such term
$U_i$, intersect the neighbourhood with $U_i$ if
$x\in\overline{\{p_i\}}$ and remove $\overline{\{p_i\}}$ otherwise.
The resulting set $W_x$ is still an open neighbourhood of $x$.
Whenever $p_i\in W_x$, we have $W_x\subseteq U_i$.

From the cover by the $W_x$ select a finite or countable subfamily
whose union has full star, according to the hypothesis. For each
$U_i$, some $W_x$ containing $p_i$ meets a selected member.
Hence $U_i$ meets that member as well. Each selected member meets
only finitely many terms, so the set of indices has the required
size. $\blacksquare$
