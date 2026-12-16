---
name: 'The Michael–Nagami theorem'
kind: implication
hypotheses: [metacompact, collectionwise-normal, regular]
conclusion: paracompact
status: lean
lean: TopologyByExample.Nagami.paracompact
cross_ids:
  pi-base: [T000686]
---
## Statement

Every regular metacompact collectionwise normal space is paracompact.

## Proof

Refine an arbitrary open cover by a point-finite open cover $\mathcal V$.
Write $M(x)$ for the members of $\mathcal V$ containing $x$. By induction on
$n$ we construct a locally finite family of open sets refining $\mathcal V$
and covering all points with $|M(x)|\le n$. For $n=0$ the empty family works.

Let $W$ be the union of the family already constructed. For each
$(n+1)$-element subfamily $s$ of $\mathcal V$, put
$$F_s=\{x\notin W:M(x)\subseteq s\}.$$
This is closed, since its complement is the union of $W$ and the members
outside $s$. On $F_s$ we have $M(x)=s$. The family of these closed sets is
discrete. Indeed, $W$ misses them all, and at a point outside $W$ the
intersection of the members of $M(x)$ can meet $F_s$ only if $M(x)=s$.

Collectionwise normality gives disjoint open expansions. By normality we
may intersect them with an open neighbourhood of the closed union of the
$F_s$ whose closure lies in the union of the expansions. The resulting
family is locally finite. Intersect each expansion with a member of $s$
and adjoin these sets to the previous family. This completes the induction.

The families together give a $\sigma$-locally finite open refinement
covering the space. Michael’s criterion now gives paracompactness.
$\blacksquare$
