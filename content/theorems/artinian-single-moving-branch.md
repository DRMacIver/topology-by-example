---
name: Moving points inside a single unbounded branch
kind: general
concerns:
  properties: [artinian, t0, finite, connected, ultraconnected, rigid,
    has-closed-point, has-isolated-point, has-cut-point, coherent, compact,
    countably-compact, lindelof, locally-countable, locally-finite, pseudonormal,
    extremally-disconnected, dim-at-most-one, contractible, pointed-contractions,
    h-space, finite-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Branches.solo_tests
---
## Statement

Choose a closed point $x$ in a finite connected [rigid](../properties/rigid.md)
T₀ space $X$. Let $T$ be an infinite [ultraconnected](../properties/ultraconnected.md)
[Artinian](../properties/artinian.md) T₀ space without closed points.
Suppose $T$ has abelian homeomorphism group and a nonidentity homeomorphism
$g$ whose fixed points are fixed by every homeomorphism.

Join $X$ to a single [branch](artinian-branches.md) consisting of $T$
and a joining point $q$. A set is open when its traces on $X$ and $T$
are open and it includes $q$ whenever it contains $x$ or meets $T$.

The resulting Artinian T₀ space $E$ has closed points and fails
[pseudonormality](../properties/pseudonormal.md). It has a generic
point when $X$ is a singleton and fails to be extremally disconnected
otherwise.

* $E$ agrees with $X$ on connectedness, path connectedness, the
  homotopy group and homology properties, Euler characteristic zero,
  contractibility, pointed contractions at every point, existence of
  an H-space structure and the bound
  [dimension at most one](../properties/dim-at-most-one.md).
* $E$ has the cardinality of $T$ and agrees with $T$ on local
  finiteness, local countability, coherence, compactness, countable
  compactness and the Lindelöf property. Finiteness and torsion
  of the homeomorphism group pass from $T$ to $E$.

There is a [marking admitting a fixed-point-free motion of the marks](infinite-moving-marked-indiscrete-fibres.md)
with no isolated, closed or cut point marked. The homeomorphisms
preserving this marking commute and fix every unmarked point. The
unmarked set is finite if $g$ has finitely many fixed points.
If $T$ has a homeomorphism of infinite order, $E$ has one preserving
the marks.

## Proof

The covering, dimension and homotopy arguments for
[two branches](artinian-interchangeable-branches.md) apply to one
branch as well. In particular the finite part is locally finite and
coherent, and the dimension argument assigns the joining point at
most two cover labels. Any open neighbourhoods of the disjoint
closed sets $\{x\}$ and $T$ meet at $q$.

If $X=\{x\}$ then $q$ is generic. Otherwise $x$ has an isolated
generisation in $X$ distinct from $x$, since a closed isolated point
would disconnect $X$. Its singleton remains open in $E$ and its
closure meets the closure of the disjoint open singleton $\{q\}$
at $x$.

As in the two-branch case, $X$ is the set of points all of whose
specialisations have closed specialisations. It is invariant and
rigid. The point $q$ is the only point outside $X$ with a
specialisation in $X$. Hence every homeomorphism acts only on $T$,
and every homeomorphism of $T$ extends by the identity elsewhere.

Mark the points of $T$ moved by $g$. These include no closed points
of $E$. All have $q$ as a proper generisation, so none is isolated.
Removing any one leaves the connected old space, with $q$ joining
it to every remaining point of the branch. Hence no cut point is
marked. The fixed points of $g$ and the finitely many other unmarked
points are fixed by every homeomorphism, proving the remaining
assertions. $\blacksquare$
