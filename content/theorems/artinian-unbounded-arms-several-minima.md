---
name: Isolated cuts without closed points over a product with several minima
kind: general
concerns:
  properties: [finite, artinian, t0, connected, has-closed-point, has-isolated-point,
    has-cut-point, homeomorphism-fixed-point-property, ultraconnected, collectionwise-hausdorff,
    pseudonormal, normal, extremally-disconnected, dim-at-most-one, nontrivial-point-stabilizers,
    countably-compact, locally-countable, locally-finite, lindelof]
status: lean
lean: TopologyByExample.MultiMarks.branch_choice
---
## Statement

Let $W=F\times Y$ satisfy the hypotheses of the
[finite chain construction](artinian-terminal-arms-several-minima.md)
and suppose $F$ is connected. There is an Artinian T₀ space $E$
of cardinality $|W|$ agreeing with $W$ on the
[invariants of branch attachments](artinian-branches.md) and on
[dimension at most one](../properties/dim-at-most-one.md).

The space $E$ has [cut points](../properties/has-cut-point.md),
all isolated, and no closed points. Every point is
[controlled](commuting-marked-indiscrete-fibres.md).
It is [collectionwise Hausdorff](../properties/collectionwise-hausdorff.md)
and is neither normal nor extremally disconnected.

* If every nonempty closed subset of $Y$ is uncountable, we can
  choose $E$ to be [pseudonormal](../properties/pseudonormal.md).
* If $W$ fails to be countably compact, we can choose $E$ to fail
  pseudonormality.

## Proof

Use the same marks $(c,b)$ as in the finite chain construction.
The product is connected, with neither closed nor cut points,
and has two incomparable marks on each closed vertical line.
The [branch construction](artinian-branches.md) therefore applies.
Attach a copy of a lower ordinal $T$ without a last point at each
mark, with a new isolated point joining the mark to the copy.
Choose $T$ as in the [ordinal choice for pseudonormality](artinian-cut-point-pseudonormal-choice.md).
Use $\omega$ for the negative choice, and $\omega_1$ or
$\omega_1\cdot\omega$ for the positive choice according as $W$
fails or satisfies the Lindelöf property. The size and covering
requirements follow from the same calculation in each case.

Every joining point is a cut point. No point is closed, so
[all cut points are isolated](cuts-without-closed-points.md), and
there is no nonempty closed discrete subset. A branch copy and
the old product are disjoint closed sets whose neighbourhoods
meet at the joining point. Thus normality fails. Joining points
on a common closed vertical line have intersecting closures,
excluding extremal disconnectedness as before. The
[dimension argument](artinian-attachments-vertical-dimension.md)
applies since $T$ is ultraconnected. Each new point has the
stabiliser of its mark, as each homeomorphism permutes the
branches according to the marks and the ordinal is rigid. Hence
the controlling points in the product still suffice.

Finally, when $T=\omega$ a branch copy is countable, so the same
obstruction to normality rules out pseudonormality. For the positive
choice every nonempty closed subset of each copy of $T$ is
uncountable. A closed set meeting the old product has nonempty closed
trace on some vertical line and is likewise uncountable. A closed set
containing a joining point contains its mark. Thus the only countable
closed subset is empty, giving pseudonormality.
