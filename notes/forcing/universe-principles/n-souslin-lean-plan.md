# Lean plan: N with a Q-set and a Souslin tree (cells 9 and 4)

23 December 2026. Mathematics: `perfect-normality-15.md` section 2, with the repairs R1-R3 of `perfect-normality-check-18.md` and the
shorter 2.3 of `perfect-normality-check-31.md`. All files named without a path are in `lean/TopologyByExample/Wip/PointFamilies3/`.

## 1. The route
* **No points in the poset.** The poset depends only on the family 𝓗 of the sets C of finite sets with acc(C)∈𝓖. Five properties of 𝓗
  suffice (`Merging` in `Family.lean`: supersets, finite partitions, tails, merging, choice). So the forcing part is separate from the topology.
* **No forcing 𝒵.** Under CH there are only ℵ₁ sets C and ℵ₁ sets U_a. A descending sequence E_ξ (ξ<ω₁) in 𝒵, chosen in the ground model of the stage,
  which decides every C and leaves every U_a, gives 𝓗={C : E_ξ⊆acc(C) for some ξ}. The poset then consists of reals and has size ℵ₁.
* **No transfer lemma.** The choice property may be applied to sets C which are not in the countable submodel.
* **T-names of a poset over the tree: not needed.** 2.5(e) is proved directly (`Souslin.lean`); the names would add an iteration step and a proof that the
  tree is not destroyed by the quotient.

## 2. Built (`lake build --wfail`, no sorry)
| File | Content |
|---|---|
| `Family.lean` | `Merging`, `IsCond`, `Merging.near` (2.3, without ranks) |
| `Fusion.lean` | `Combining.exists_blocks` (sparse choice), `Plan.Good.isCond`, `Plan.Good.exists_state` (2.4) |
| `Poset.lean` | `poset hH`, `exists_fusion` (general form, the rule may depend on a lower bound: for (b), (c)) |
| `Submodel.lean` | `exists_fusion_model` (for (d), (e)), `ev_pick_cond`, `poset_isProper` |
| `Souslin.lean` | `poset_souslin` (2.5(e)) |
| `Points.lean` | `HasPoints`, `HasPoints.merging`: a family given by points is merging |

All of this is for a given family; that the family of section 1 exists is step 6 below. The properties are not contradictory: the family of all C with members
beyond every number has them (one point, whose neighbourhoods are the final segments; on paper).

## 3. To do (line numbers are guesses)
1. `Real.lean` (200): the union B of the stems is infinite; B is almost contained in A if {u∈C : u⊆A}∈𝓗 for each C∈𝓗 (2.2).
2. `Bounding.lean` (250): `AlmostBounding`, from `exists_fusion`; the state must also carry the number of the step, so that g is fixed before the set A.
3. `Laver.lean` (350): `LocalizesIn`. `exists_fusion` returns one state for each depth; here the whole chain of states below a node is needed, so
   `Plan.Good.exists_state` has to be stated for chains (`of_ext` gives them).
4. `Rows.lean` (250): `RowPreservingOn`, from `Combining` and `exists_fusion`.
5. `Principle.lean` (500): sequential families with points (sets v_a⊆ω, points as t⊆ω×ω, conditions 1 and 2 of R1); the principle "each such family has an infinite B
   with B\v_a finite for all a" gives N. Template: `Theorems/SequentialFamilies/Principle.lean`. `SequentialFamiliesFilled` itself cannot be used, it refutes b=ℵ₁.
6. `Tower.lean` (450): under CH the sequence E_ξ of section 1 in the model, and `HasPoints` for its family.
7. `Step.lean` (600): the poset at guessed stages, copies on small codes, the isomorphism condition (`exists_copy_of_size`, `powerset_inject_small` in `Wip/PointFamilies2`),
   reflection and guessing after `Forcing/FilterLaver/Step*.lean` (`exists_stationary_book`).
8. `Rows9.lean`, `Rows4.lean` (300): partners `IsPartner` (9) and `IsCompanion` (4), after `Forcing/FilterLaver/StepRows.lean`.

1-4 depend only on what is built and can go in parallel; 5 and 6 are independent of 1-4; 7 needs 5 and 6; 8 needs all.

## 4. What carries over from `Wip/PointFamilies2`
Copies of posets of small size, the pattern `NamedOrder.Choice`, the bookkeeping with the value ∅ at the free stages, and the lemmas about the partners. Not `IsFreeing`:
its poset is not known to keep a Souslin tree. If 1-4 are done, a structure like `IsFreeing` with the fields pic, Souslin, localization, rows, almost bounding and
"destroys the guessed family" is the interface between 7 and 8.

This plan was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver.
