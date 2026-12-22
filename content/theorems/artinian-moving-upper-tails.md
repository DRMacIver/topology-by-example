---
name: Moving marks along tails above closed points
kind: general
concerns:
  properties: [artinian, t0, finite, connected, hereditarily-connected,
    has-closed-point, has-isolated-point, has-cut-point, coherent, compact,
    countably-compact, lindelof, locally-countable, locally-finite, pseudonormal,
    normal, extremally-disconnected, dim-at-most-one, h-space, finite-homeomorphism-group,
    abelian-homeomorphism-group, homeomorphism-fixed-point-property]
status: lean
lean: TopologyByExample.UpperTails.extend
---
## Statement

Let $X$ be a disconnected finite T₀ space marked as in the
[finite moving marks construction](moving-marked-indiscrete-fibres.md),
including the commutativity and fixation hypotheses for doubletons.
Choose a homeomorphism $f$ preserving the marks and moving every marked
point. Select a nonempty $f$-invariant set $S$ of marked closed points.
Among the marked closed points outside $S$, suppose either there are
none or two of them share a generisation.

Let $T$ be an infinite [hereditarily connected](../properties/hereditarily-connected.md),
[coherent](../properties/coherent.md) [Artinian](../properties/artinian.md)
T₀ space without closed points. Form $W$ by placing a two-point chain
and a singleton, incomparable with one another, below $T$ in
[specialisation order](artinian-ordinal-sum-properties.md). Thus each
of the three new points specialises to every point of $T$.

Place a copy $W_s$ above each $s\in S$. An open set in the resulting
space $E$ has open traces on $X$ and each $W_s$, and contains $s$
whenever it meets $W_s$.

* $E$ is Artinian and T₀ with finite homeomorphism group. It agrees
  with $X$ on connectedness, path connectedness, the homotopy group
  and homology properties, vanishing Euler characteristic, existence
  of an H-space structure and [dimension at most one](../properties/dim-at-most-one.md).
  Normality and extremal disconnectedness of $E$ each imply the
  corresponding property of $X$.
* $E$ is coherent, has the cardinality of $T$ and agrees with $T$
  on local finiteness, local countability, compactness, countable
  compactness and the Lindelöf property.
* If all closed points are selected and every nonempty closed subset of
  $T$ is uncountable, $E$ is [pseudonormal](../properties/pseudonormal.md).
  If two distinct closed points of $X$ have a common generisation and
  at least one is unselected, $E$ fails pseudonormality.

Keep the old marking and mark all the added points. The conditions of
the [infinite moving marks construction](infinite-moving-marked-indiscrete-fibres.md)
hold, including those for doubletons, with finitely many unmarked
points. The isolated points are unchanged. The closed points are the
old closed points outside $S$, so all closed points are marked exactly
when they were before. The space is disconnected and has no cut point.

## Proof

The specialisation order on $T$ is linear. The
[ordinal sum](artinian-infinite-chain-above-finite-space.md) defining $W$ is
rigid since the two finite components below the chain are rigid and
have different sizes. It has the same size and covering properties
as $T$, and is ultraconnected. The two incomparable parts at the start
have a further use. No point of $W$ has two incomparable specialisations.

The old space is open, each tail is closed and each attachment point
specialises to its whole tail. Thus $E$ is T₀. A descending sequence
of opens stabilises on each of finitely many Artinian pieces.
Size and covering properties reduce to the tails since the remainder
is finite, and any open subset of a tail becomes open in $E$ on
adjoining $X$. In particular a subset is compact exactly when its
trace on each tail is compact. Restricting compact saturated sets
to the tails now gives coherence.

Every old point has a closed specialisation in $X$. If that
specialisation was selected, the original point has two incomparable
specialisations in $E$. Otherwise it has a closed specialisation in
$E$. No new point has either property. Every symmetry therefore
preserves $X$. Each $W_s$ is distinguished by the greatest old point
below it, namely $s$. Rigidity of $W$ makes restriction to $X$ injective.
Conversely $f$ extends by sending each copy to the copy over its image,
moving all new points. Restriction shows that mark-preserving symmetries
commute and fix all unmarked points.

Collapse each tail to its attachment point. This continuous retraction
followed by inclusion is pointwise below the identity, hence homotopic
to it. This homotopy equivalence preserves the algebraic invariants
and [homotopy units](artinian-h-space-homotopy-invariant.md).
To transfer a dimension bound to $E$, restrict a finite open cover to
$X$. Remove $s$ from each trace whose original member does not contain
the whole of $W_s$. The traces remain open because only finitely many
closed points were removed. They still cover since ultraconnectedness
places each tail in a single cover member. Pulling a refinement back
along the retraction gives a refinement with the same multiplicity
bound. The reverse direction follows by pulling covers back to $E$
and restricting refinements to $X$.

Normality passes to the retract, and extremal disconnectedness to the
open subspace. If all closed points were selected, every nonempty
closed set meets a tail. When the nonempty closed sets in $T$ are
uncountable, this rules out nonempty countable closed sets in $E$.
Finally, for the conflicting pair in the statement, take the singleton
of the unselected point and the inverse image under the retraction of
the other singleton. Their open neighbourhoods always contain the common
generisation. $\blacksquare$
