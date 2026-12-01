# Misra's spaces: construction parcel

This parcel begins S25 (E₀ and its indicated Urysohn subspace), which is also infrastructure for S04 (the connected Hausdorff P-space Eω). S25 now has complete space records undergoing integration checks; S04 remains pending. Misra, Example 3.1, printed p. 352, was checked against the page image because the text extraction lost several subscripts.

## Source construction

There are two apex points a and b, two sheets of isolated points indexed by pairs (α, β) of countable ordinals, and one row point cα for each α. At cα, a neighbourhood contains cocountable parts of row α in both sheets. At a, a neighbourhood contains a cocountable part of each row α above some δ in the a-sheet; at b the condition is the same in the b-sheet. The countable set omitted may vary with the row. It is not a single countable set of cells omitted from the whole sheet.

`Spaces/MisraE0.lean` uses separate constructors for apex, row and cell points, and a Boolean sheet index. It uses the existing small type of countable ordinals `OmegaOne`. Its open-set condition expresses exactly the preceding rules. Independent countable exceptions in the two sheets at a row point are equivalent to a common countable exception set, by taking their union.

## Proved in the standalone module

- The open-set conditions form a topology; unions use monotonicity of cocountable row largeness and finite intersections use union of the exceptional sets and maximum of the two apex thresholds.
- Countable intersections of open sets are open. Countable unions of countable exceptional sets remain countable, and the countable set of apex thresholds has an upper bound below ω₁. This proves the P-space instance, including empty indexing families.
- Cells are isolated and every singleton is closed. Removing any singleton leaves every cell row cocountable; removal of a row point or apex point imposes no cell exception.
- Whole-row neighbourhoods and single-sheet apex tails are open. Distinct rows are separated by their whole-row neighbourhoods; an apex is separated from a row using a tail above that row; the two apex points use different sheets. Cells use their open singleton and its open complement. Thus E₀ is Hausdorff.
- Any row-large subset accumulates at the corresponding row point. Every neighbourhood of that row point contains a cocountable portion of the same sheet, and two cocountable subsets of an uncountable row meet.
- Every open neighbourhood of either apex has all sufficiently high row points in its closure. Consequently E₀ is not Urysohn: putative neighbourhoods of the two apex points with disjoint closures would both contain a row point above their two thresholds.

The proof and a separate mathematical check distinguish uncountability of each row from boundedness of countable sets of row indices. The former gives intersections of cocountable sets; the latter is used only for the countable-intersection topology argument. The source's Hausdorff and non-Urysohn claims are now backed by proofs, not imported as axioms.

## Second proof parcel: semiregularity and the subspace

E₀ is now proved semiregular. Every whole row with its row point is closed as well as open. Intersecting it with an open neighbourhood of that row point gives a clopen refinement: no other row or apex can enter its closure, and isolated cells cannot be added by closure. At an apex, retain the apex and the cells on its own sheet that lie in the given neighbourhood. This portion is open. The opposite apex is outside its closure. No row point can enter the interior of its closure, since the opposite-sheet cells are absent. Isolated cells enter the closure only when already in the set. Thus this portion is regular open and refines the original neighbourhood.

`Spaces/MisraSubspace.lean` defines the retained points by deleting exactly the true-sheet apex and cells. Its topology is induced from E₀. The retained set is closed: its complement is the true-sheet portion of the whole space. The subspace inherits the P-space and Hausdorff properties.

Every two retained points are separated by a clopen set. At least one is a non-apex point, which has clopen neighbourhood refinements in E₀. Apply that refinement to the complement of the other point, and take its trace. This proves total separation as well as Urysohn separation.

The subspace is not semiregular. For a row-large set on the retained sheet, its trace accumulates at the row point. A basic row neighbourhood obtained by deleting its countable exceptional indices lies in the relative closure: its cells already belong to the set, and its row point belongs to the closure. Thus the row point is interior to that closure. Every apex neighbourhood consequently has all sufficiently high row points in the interior of its closure. The open single-sheet apex neighbourhood that omits every row point therefore has no regular-open neighbourhood refinement.

A separate mathematical check compared the predicates and proof statements: the subspace retains all row points and only one apex; relative closures are proved directly using retained cells, rather than inferred from ambient closure membership; the change from closure to interior of closure uses the removal of the opposite sheet and is not asserted for E₀. Both standalone modules build without warnings.

## Third proof parcel: isolated points and covering properties

`Spaces/MisraProperties.lean` proves both spaces scattered and metacompact, and proves failure of the countable chain condition and pseudocompactness. Its standalone build passed. These are Wip proofs; no new public pages or complete property profiles are claimed.

A separate mathematical check gives the following arguments. A nonempty preperfect subset cannot contain any isolated cell. Row and apex neighbourhoods then isolate any remaining point in that subset, which is impossible. For metacompactness, choose one cover member at each point, restrict each row-point member to its own row, and use singletons at cells. Leave the two apex members unrestricted. A point belongs to at most these two apex members, its row member, and its singleton. This is a point-finite open refinement. The deleted-sheet subspace inherits metacompactness because it is closed; scatteredness is hereditary.

For each space, the cells in one fixed row give an uncountable disjoint family of open singletons. A countably infinite subset of these cells is closed by the T₁ P-space theorem. Its singletons are open, so assigning unbounded integer values there and zero on its complement gives a continuous unbounded real-valued function. This argument does not require regularity. The Lean proof uses the existing closed-isolated-set obstruction with precisely these hypotheses.

## Fourth proof parcel: cardinality and countable paracompactness

`Spaces/MisraCardinality.lean` proves that both carriers have cardinality ℵ₁. E₀ injects into two ordinal coordinates and a finite tag set, while its row points give an injection of ω₁ in the other direction. The subspace injects into E₀ and still contains all row points. The existing `OrdinalCardinalities` lemmas therefore give both continuum comparisons under CH and its negation, and the unconditional upper chart bound.

`Spaces/MisraCountableParacompactness.lean` proves that neither space is countably paracompact. It also proves an abstract obstruction for an injectively indexed family of row points: every subset of rows is closed, and every open set containing uncountably many rows accumulates at a fixed point.

The separate mathematical check is as follows. A bijection between ω₁ and ℕ × ω₁ partitions the row indices into countably many uncountable sets. The union of the parts numbered at least n gives decreasing closed row sets Fₙ with empty intersection. Every open enlargement of Fₙ contains uncountably many row points. Any apex neighbourhood contains cocountable cell sets on all rows above a threshold. Uncountably many row indices cannot lie below that threshold, since initial segments of ω₁ are countable. At one higher row, the open enlargement and apex neighbourhood meet in a cell, so the apex belongs to the closure of every enlargement. This contradicts the existing necessary condition for countable paracompactness: decreasing closed sets with empty intersection have open enlargements whose closures have empty intersection. The subspace argument uses retained-sheet cells and relative open sets directly; it does not infer non-countable-paracompactness merely from being closed in E₀.

Both new standalone modules build successfully without reported warnings. They remain outside the published library and database pending integration. All seven main properties without source predictions now have proofs or the existing conditional consequences of the proved cardinality.

## Integration and remaining requirements

Both spaces now have complete records in `content/spaces/misra-e0/` and `content/spaces/misra-subspace/`. Their direct values derive all 57 main properties, including the CH-dependent cardinality comparisons. Each full signature differs from every previous space under both CH and its negation. There are no new source disagreements. The subspace's failure of extremal disconnectedness is proved by splitting a retained row into two uncountable cell sets whose closures meet at its row point.

The five modules have moved to `Spaces/`. The real generator ran on a scratch content copy containing both new records, and that generated Lean check compiled successfully. The separate statement and exposition audit is in [misra-check.md](misra-check.md). Clean warning-free build, lint, content checks, both generator checks, all 658 Python tests and strict site verification passed. S25 is verified in the worktree; no merge or public deployment is claimed.

The connected Eω construction is a separate remaining requirement, S04. Its iterated construction and connectedness proof have not been implemented by this parcel. All other outstanding entries of the full research shortlist remain in scope.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver, who reviews it and is responsible for it.
