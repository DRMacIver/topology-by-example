---
name: From simultaneous infinite intersections of compact-finite sets to σ-compactness
kind: general
concerns:
  properties: [k-menger, sigma-compact]
axioms: [pfa]
status: lean
lean: TopologyByExample.Bisequential.sigma_of_alpha
---
## Statement

Assume the [Proper Forcing Axiom](../axioms/pfa.md). Let $X$ be a
[$k$-Menger](../properties/k-menger.md) space. Call a subset
*compact-finite* if it meets each compact set in only finitely many
points. Suppose the following hold.

* Each compact-finite set is locally finite, meaning that every
  point has a neighbourhood meeting the set only finitely often.
* For every sequence of infinite compact-finite sets there is a
  compact-finite set meeting each of them infinitely often.

Then $X$ is [$\sigma$-compact](../properties/sigma-compact.md).

## Proof

Apply the [dichotomy for hereditary families](alpha-two-dichotomy.md)
to the family $\mathcal I$ of compact-finite sets. Each compact
subset of $X$ belongs to $\mathcal I^\perp$, so every member of
$\mathcal I^{\perp\perp}$ is compact-finite. By assumption it is
locally finite. The space is
[$k$-Lindelöf](k-menger-implies-k-lindelof.md), hence
[Lindelöf](k-lindelof-implies-lindelof.md), so a countable
subcover by neighbourhoods each meeting the set finitely shows
that it is countable.

Thus countably many members of $\mathcal I^\perp$ cover $X$.
It remains to show that each $C\in\mathcal I^\perp$ lies in
a compact set. Every countable subset of $C$ does, since otherwise
it would have an [infinite compact-finite subset](bisequential-escape.md).

If no compact set contained $C$, then for each compact $K$ some
open superset of $K$ would omit a point of $C$. Indeed, the
intersection of the open supersets of $K$ is compact, since a
finite union of open sets covering $K$ covers that intersection.
The open sets omitting a point of $C$ therefore form a $k$-cover.
Take a countable $k$-subcover and choose one omitted point of $C$
for each member. These countably many points cannot lie in a
compact set, a contradiction. $\blacksquare$
