---
name: Attaching branches without closed points to an Artinian space
kind: general
concerns:
  properties: [artinian, t0, hereditarily-connected, has-cut-point, has-closed-point, connected,
    fixed-point-property, h-space, contractible, pointed-contractions, compact,
    countably-compact, lindelof, coherent, locally-finite, locally-countable, rigid,
    homeomorphism-fixed-point-property, nontrivial-point-stabilizers, finite-homeomorphism-group,
    countable-homeomorphism-group, abelian-homeomorphism-group, torsion-homeomorphism-group]
status: lean
lean: TopologyByExample.Branches.agreement
---
## Statement

Let $X$ be an infinite connected [Artinian](../properties/artinian.md)
T₀ space without [closed points](../properties/has-closed-point.md)
or [cut points](../properties/has-cut-point.md). Suppose some two
points of $X$ are incomparable in the order $x\le y$ defined by
$y\in\overline{\{x\}}$. Mark finitely many pairwise incomparable
points $a_i$ forming an invariant set under all homeomorphisms.

Let $T$ be a nonempty [hereditarily connected](../properties/hereditarily-connected.md)
Artinian T₀ space without closed points, with $|T|\le |X|$. Suppose
that each of local finiteness, local countability, countable compactness
and the Lindelöf property holds for $T$ whenever it holds for $X$.

Form $E$ from $X$, disjoint copies $T_i$ of $T$ and distinct new
points $c_i$. A set is open if it has open traces on $X$ and on
each $T_i$, and contains $c_i$ whenever it contains $a_i$ or meets
$T_i$. Call $T_i\cup\{c_i\}$ a branch and $c_i$ its joining point.

Then $E$ is Artinian and T₀, has the cardinality of $X$ and agrees
with $X$ on all the [invariants preserved by finite chain attachments](artinian-chain-attachment-invariants.md).
In particular $X$ is a retract of $E$ by a homotopy equivalence and
their homeomorphism groups are isomorphic.

## Proof

The original space and each $T_i$ are closed, and each $c_i$ is
isolated with $c_i\le a_i$ and $c_i\le t$ for every $t\in T_i$.
These observations give the T₀ property. A descending sequence of
open sets stabilises on each of the finitely many pieces and thus
stabilises on $E$. The size assertion follows from $|T|\le |X|$.

A subset is compact precisely when its traces on $X$ and on each
$T_i$ are compact, since the remaining points are finite in number.
The same argument applies to countable compactness and the Lindelöf
property. A neighbourhood in any piece gives a neighbourhood in $E$
after adjoining all the $c_i$, proving the local claims. To check
[coherence](../properties/coherent.md), restrict two compact saturated
sets to the closed pieces. Their intersections there are compact if
$X$ is coherent, since saturated subsets of $T$ are linearly ordered
by inclusion. Conversely, compact saturated sets of $X$ remain
compact and saturated after adjoining all the $c_i$, and we can
restrict their intersection back to $X$.

The [branch contraction](branch-pointed-contractions.md) gives the
homotopy equivalence and the assertion on pointed contractions.
Hence the spaces agree on connectedness, path connectedness,
contractibility, the [algebraic properties](artinian-finite-algebraic-retract.md)
and the [existence of a homotopy unit](artinian-h-space-homotopy-invariant.md).
Neither space has a closed point, so both fail the
[fixed-point property](fixed-point-property-implies-has-closed-point.md).

Every $c_i$ is a cut point. Indeed, $E$ is connected since each
branch is connected and its closure meets $X$. Deleting $c_i$
leaves $T_i$ clopen. Deleting any original point leaves a connected
space, since $X$ stays connected and each $a_i$ has a distinct
specialisation in $X$, so every branch still meets the remaining
space in its closure. Consequently any homeomorphic image of $X$
under an automorphism of $E$ misses all joining points. Being
connected it lies in $X$ or in a single $T_i$. Its incomparable
pair rules out the latter. Applying the same argument to the
inverse proves that $X$ is invariant.

The image of $a_i$ now determines the image of $c_i$, the only
new point below $a_i$, and hence determines the image of $T_i$.
Each copy is a well-ordered chain in the specialisation order,
so there is only one order isomorphism to the target copy. Every
automorphism of $X$ extends by the resulting permutation of the
branches. Restriction is therefore a group isomorphism. Every new
point has the stabiliser of its mark, so nontriviality of all
stabilisers and the homeomorphism fixed-point property also agree.
