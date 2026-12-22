---
name: Moving marked cut points without closed points
kind: general
concerns:
  properties: [artinian, t0, finite, connected, has-isolated-point, has-closed-point,
    has-cut-point, collectionwise-hausdorff, normal, extremally-disconnected, pseudonormal,
    countably-compact, dim-at-most-one, ultraconnected, abelian-homeomorphism-group,
    torsion-homeomorphism-group, homeomorphism-fixed-point-property]
  operators: [product]
status: lean
lean: TopologyByExample.MarkedFibres.Moving.branch_product
---
## Statement

Take a [product with moving marked points](product-moving-marked-points.md)
$W=F\times R$, where $F$ is connected and has a marked closed
point, and $R$ has no closed point. Write $g$ for the chosen
homeomorphism of $R$.

We can [attach branches to prescribe pseudonormality](artinian-cut-point-pseudonormal-choice.md)
while retaining all the conclusions of that construction. In
particular the resulting space $E$ has no closed points. We may
choose it to be pseudonormal if every nonempty closed subset of
$R$ is uncountable, or to fail pseudonormality if $W$ is not
countably compact.

The marking extends to a proper subset of $E$ with the following
properties.

* There is a marked isolated cut point. A homeomorphism of $E$
  preserves the marking and moves every marked point.
* The unmarked set is finite exactly when $g$ has finitely many
  fixed points and every closed point of $F$ is marked.
* If $W$ has a homeomorphism of infinite order preserving the
  marking, so does $E$. If the homeomorphisms preserving the marking
  commute with one another and fix each unmarked point in $W$,
  the same is true in $E$.
* If $E$ fails pseudonormality, two points sharing a generisation
  have disjoint closures, one countable and entirely marked.
  Thus the [indiscrete fibre construction](infinite-moving-marked-indiscrete-fibres.md)
  still fails pseudonormality for arbitrarily large fibres over
  the unmarked points.

## Proof

Let $b$ be the least point of $R$ in the specialisation order,
so $b$ is fixed by $g$. At $(c,b)$ for each closed point $c$ of
$F$ attach a [branch](artinian-branches.md) with the ordinal
chosen for the desired pseudonormality test. Mark the whole branch,
including its joining point, exactly when $c$ is marked. Some $c$
is marked by assumption, and its joining point is an isolated cut.
The old unmarked set remains unmarked. It is finite exactly when
$g$ has finitely many fixed points. Any unmarked branch contributes
infinitely many more points.

Every homeomorphism restricts to one of $W$, and each homeomorphism
of $W$ extends uniquely by permuting branches as it permutes their
attachment points. Thus it preserves the marking on $E$ exactly
when it does on $W$. Each new point is fixed exactly when its
attachment point is fixed, proving all the assertions about
homeomorphisms.

For failure of pseudonormality take the countable branch $\omega$.
At a marked $(c,b)$ choose any point on its copy of $\omega$.
The copy and $W$ are disjoint closed sets, and the joining point
specialises to both chosen points. The closure of the point in
the copy is countable and entirely marked, as required.
