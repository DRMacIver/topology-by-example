---
name: 'Appending a finite-set factor preserves and reflects the Katětov order'
kind: general
concerns:
  properties: [alpha-3, alpha-4]
status: lean
lean: TopologyByExample.Alpha.Timing.fubini_below_iff
---
## Statement

Let $I,J$ be proper ideals on $\mathbb N$ containing the finite sets.
Write $I\otimes\mathrm{Fin}$ for the sets of pairs whose infinite
sections are indexed by a member of $I$. In the
[Katětov order](alpha-timing-katetov.md) we have
$$
 I\otimes\mathrm{Fin}\le_K J\otimes\mathrm{Fin}
 \quad\Longleftrightarrow\quad I\le_K J.
$$

## Proof

*Preservation.* A map $f$ witnessing $I\le_K J$ gives the reduction on pairs
$(i,j)\mapsto(f(i),j)$, since the set of infinite sections of a
preimage is the preimage of the set of infinite sections.

*Reflection.* Suppose $I\not\le_K J$. Fix an arbitrary map $u$ on pairs.
Label each input $(i,j)$ by the first coordinate of $u(i,j)$.
For each $i$ select an infinite set $B_i$ of inputs with first
coordinate $i$ as follows.

* If some label occurs infinitely often, choose one such label
  $g(i)$ and keep only inputs of this label.
* Otherwise put $g(i)=0$ and keep just the inputs with label at
  least $i$. This deletes finitely many inputs.

Since $g$ cannot witness a reduction, some $H\notin J$ has
$g[H]\in I$. Take $B=\bigcup_{i\in H}B_i$. Every label
$r\notin g[H]$ occurs only finitely often in $B$. It can occur
only in the second case, and then only in rows $i\le r$.
Consequently $u[B]\in I\otimes\mathrm{Fin}$ while
$B\notin J\otimes\mathrm{Fin}$. Hence $u$ cannot witness the
claimed reduction. $\blacksquare$

## Strict increase of the finite powers

Projection gives $I\le_K I\otimes\mathrm{Fin}$. The first step
from $\mathrm{Fin}$ to its square is strict. Indeed, every infinite
set of pairs contains an infinite member of the square. Take one
infinite section if there is one, and otherwise the whole set.
Given a map from $\mathbb N$ into pairs, either its range is finite
or we may pull back such an infinite subset of the range. In either
case some member of the square has infinite preimage. The theorem
now gives strict increase at every finite step by induction, starting
with the [timing rules for $\alpha_4$ and $\alpha_3$](alpha-timing-infinite.md).
$\blacksquare$
