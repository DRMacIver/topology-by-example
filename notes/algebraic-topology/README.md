# Algebraic topology in Topology by Example

The quickest way into the algebraic topology here is to ask what a
map can see. A path sees a path component. The source of a
singular simplex is compact and metrizable. A self-homotopy has
the whole space as a parameter, and can detect much more. These
distinctions explain why several invariants coincide on finite
complexes and come apart among the other examples.

* [Library guide](library.md) follows the definitions through the
  comparison theorems, calculation tools and their dependencies.
  It also covers related mathematics outside the main library.
* [Triangulations and motion](pl-topology.md) gives the recognition
  and isotopy theorems and the reusable parts of their proofs.
* [Worked examples and classification](examples.md) connects
  the constructions to particular implications and to the study
  of compact connected CW-complexes.
* [Questions](questions.md) separates the answers in this change,
  the uses of existing answers and the remaining questions.
* [Inventory and verification](verification.md) explains how to
  reproduce the catalogues, interpret the evidence and check a claim.

## Three entry points

**What can one recover from convergent sequences with their limits?** The answer
includes the [homotopy groups](../../content/theorems/sequential-equivalence-homotopy-groups.md)
and [singular homology](../../content/theorems/sequential-equivalence-singular-homology.md).
For a concrete test take the product of a circle and a three-sphere.
Retain just the empty set and the open sets with countable complement.
In the [resulting space](../../content/spaces/global-cocountable-sphere-product/index.md)
every real-valued continuous function is constant, yet the fundamental
group is infinite and the higher homotopy groups do not all vanish.
The point of the hypothesis on the source is visible in the
[criterion for jointly continuous families](../../content/theorems/global-cocountable-coarsening-continuous-families.md).

**When does a contraction exist?** The most elementary obstruction is
a map from a sphere which is essential. The
[finite support extension](../../content/operators/finite-support-extension.md)
provides a different obstruction. On infinite compact totally separated inputs
[every sphere map is nullhomotopic](../../content/theorems/totally-separated-finite-support-extension-weakly-contractible.md),
but a contraction of the whole extension would require one finite
set of vertices to serve infinitely many points. Conversely the
[tree of pointed lines](../../content/spaces/tree-of-pointed-lines/index.md)
contracts even though its points have uncountable π-character.
Continuity can be checked along the branches, without a countable
neighbourhood basis.

**Which fixed points can homology detect?** The distinction between
endomorphisms and automorphisms matters even on a one-dimensional rational
homology group. For a compact CW-complex a homeomorphism preserves the image of
integral homology, so on a rank-one rational group it acts by a sign.
In positive degrees a constant self-map acts by zero. That distinction is useful
when trying to force fixed points for homeomorphisms while allowing
a fixed-point-free continuous self-map. See the
[examples guide](examples.md) for the exact parity hypothesis,
the attachment constructions and their limits.

## What the classifications say

| Study | Properties | Candidates | Realised in ZFC | Unresolved |
|---|---:|---:|---:|---:|
| [Local homotopy and paths](../../content/slices/local-homotopy.md) | 20 | 6,384 | 6,384 | 0 |
| [Homology and networks](../../content/slices/homology-and-networks.md) | 20 | 9,408 | 9,408 | 0 |
| [Compact connected CW-complexes](../../content/slices/compact-connected-cw-complexes.md) | 19 | 391 | 390 | 1 |
| [Polish spaces](../../content/slices/polish-spaces.md) | 31 | 2,317 | 1,177 | 1,140 |

A candidate is a simultaneous assignment of signs remaining after
the recorded implications and exclusions. A witness realises all
the signs in the study. A space can be a witness even when many of
its properties outside the study are unknown. The first two studies
are complete for the stated lists. Enlarging a list can separate
examples that were formerly interchangeable.

The CW study has gained 70 distinct assignments over the 320 in
version 0.9.0. They include the
[small cover](../../content/spaces/rationally-acyclic-small-cover/index.md) answering the
[aspherical manifold question](../../content/problems/aspherical-rationally-acyclic-manifold.md).
The [Euler criterion for isotopies](../../content/theorems/cw-topological-manifold-euler-isotopy.md)
and [manifold charts from homogeneity](../../content/theorems/cw-compact-homogeneous-implies-manifold.md)
exclude the 21 remaining assignments with homeomorphism fixed points
and vanishing Euler characteristic. The one undecided assignment
asks for a homogeneous [homotopy torus](../../content/theorems/cw-abelian-aspherical-torus.md)
with no compatible topological group law.

In the Polish study the [orbit obstruction for compact curves](../../content/theorems/nondegenerate-contractible-compact-metrizable-dim-one-not-open-orbits.md)
first reduced the number of candidates from 2,327 to 2,325. The
[recognition theorem for the line](../../content/theorems/homogeneous-contractible-dimension-one-line-characterisation.md)
then excluded eight more. It also accounts for the two compact cases
on its own. The two studies illustrate the two ways the bounds improve.

The [initial questions](research.md) and [briefs](parcels/) are
historical. Use the guides above for the current hypotheses, proofs,
credit and outstanding problems.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
