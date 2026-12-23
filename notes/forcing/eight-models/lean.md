# Lean checkpoint for the eight capture models

23 December 2026

The [assignment table](../universe-combinations.yaml) has 97 entries
with Lean theorems. The four entries still marked `argument` all require
Souslin's hypothesis. Their [mathematical arguments](README.md) and the
conditional results described below leave four full model proofs to do.

## Checked assignments

The declarations in [CaptureModels/Trees](../../../lean/TopologyByExample/Forcing/CaptureModels/Trees.lean)
are in the namespace `TopologyByExample.Forcing.UniverseProfile`.
Each proves `Realised` for the full thirteen-property profile.

| Assignment | Theorem | Construction |
|---|---|---|
| 2 power T | `realised_capture_power` | Prediction at large power |
| 2 plain T | `realised_capture_plain` | Closed power collapse over the preceding model |
| 2 Q T | `realised_capture_qset` | Prediction with coding of all subsets of a fixed family |
| 6 Q T | `realised_capture_random_qset` | [One random real](one-random.md) over 2 Q T |

For the first three follow `CaptureModels/Ready` and `CaptureSchedule/Realised`.
The fourth uses `CaptureSmall/Model`. The one-random-real argument here
uses a Souslin tree. It does not supply the last row of the next table.

## Exact remaining goals

Apply `UniverseProfile.Realised.{u}` to each of these profiles. The last
argument of `withQSet` selects Souslin's hypothesis. The first argument
of `withoutTree` selects large power.

| Assignment | Profile |
|---|---|
| 2 power S | `withoutTree true false true true false true false false` |
| 2 plain S | `withoutTree false false true true false true false false` |
| 2 Q S | `withQSet false true true false true false false true` |
| 6 Q S | `withQSet true true true false true false false true` |

Module paths below are relative to
[`lean/TopologyByExample/Forcing`](../../../lean/TopologyByExample/Forcing).
The two lines of work can proceed independently. The proposed steps are
plans wherever no completed theorem is identified.

## Large power and its collapse

The [mixed iteration](towers.md) has a horizontal chain adding reals
and vertical forcings that destroy trees. The following interfaces
are in place.

* `CaptureSingle/Preservation` proves `CaptureMixed.Layout.Guided.preserved`
  at every cut. Under the hypotheses in `CaptureTransition/Guides` the
  vertical forcing adds no countable subsets of old sets and preserves
  the countable chain condition of the remaining patterns.
* `CaptureAlignLimit/Last` proves `CaptureAlignLimit.chain_at`, giving
  the second uncountable chain condition under CH, small horizontal
  presentations and the preceding preservation assertions.
* `CaptureMarks.Sound.destroys` handles a single eligible tree.
  `CaptureSymmetry/Interface` specifies the missing preparation and
  the reallocation of unused coordinates for the [final cut](alignment.md).
* `CaptureJoint/{Pair,Cuts,Decompose}` supplies products with empty top,
  preservation of literal complete suborders, a quotient membership
  test, and passage between product and iterated generics.

### Construct a guided horizontal chain

1. At cut $i$ take the normalized product of the prediction iteration
   $P_i$ and the discrete pattern order below $i$. Start with
   `CaptureJoint.residual_iff` and the restrictions of both components.
   Show that quotient membership means both restrictions belong to
   the respective prefix generics. For compatibility use
   `Plan.Iter.meet_generic` for the real component and union of agreeing
   patterns for the discrete component. Map a quotient condition and a
   later tail to the union of their disjoint guides. This should prove
   `Guided.controls` in every further universe where the earlier tail
   is ccc. Compare `CaptureIteration/Tail` and `CapturePatterns/Commute`.
2. Use countable supports for continuity at long limits and CH for
   `CapturePairing.Small`. Obtain the elementary-model parameters
   from `Layout.context`. Prove the two pattern chain conditions and
   both no-new-countable-set assertions, using `noNew_after_ccc` for
   the passage through a prefix. The recipe is simultaneous marking.
3. Construct a `CaptureSymmetry.Source` over a CH model with large
   power. One approach is to prepare coherent assignments on two
   disjoint copies of $\kappa=\omega_2$ and add a distinct subset of
   $\omega_1$ as a token for each slot, using countably closed forcing.
   The real and discrete slots share one pattern order. Factor the
   preparation so that the real part is generic over the other part,
   with the initial data needed by `CaptureSchedule/Source`. Check
   cardinal preservation and the existence of single names for the
   two tables of orders. Pointwise choices of a schedule in each
   generic extension alone do not give these names.
4. Index the remaining patterns by tokens. Permute tokens and coherent
   assignments together so that a prescribed set of at most $\aleph_1$
   unused slots lands on fresh discrete slots. Show that the earlier
   pattern records remain literally equal and construct the map
   `Source.Discrete` into the new quotient. For the real records, bound
   the supports of the decisions of membership and comparison in
   $P_j$ by $f(j)<\kappa$. There are at most $\aleph_1$ possible
   conditions at a proper cut by CH and closure, and deciding antichains
   have size at most $\aleph_1$. At a long limit $a$ closed under $f$
   the records below $a$ are fixed. Use continuity to include $a$
   itself. These are the hypotheses of `Source.Symmetry.move`.

### Finish the final cut and compute the profiles

1. In `CaptureHull`, `Pane`, `Bridge` and `formula` provide the model,
   elementary map and forcing formula. Prove generic lifting for a
   model of size $\aleph_1$ closed under small sets. Use the chain
   condition to meet maximal antichains in the model. Transport truth
   along two filters agreeing on the model part of the order.
2. Choose the model with intersection $a$ with $\kappa$ as above.
   Lift the map through the two preparations and the horizontal chain.
   Induct on the vertical cuts to show that conditions in the model
   are fixed up to forcing equivalence. At limits compare their earlier
   projections using antichains of size at most $\aleph_1$. At successors
   lift again through the pattern order to compare the evaluated
   promises and the room tests. See [alignment](alignment.md).
3. Locate a putative final Souslin tree at the earlier cut. If the
   remaining pattern forcing keeps it Souslin, simultaneous marking
   destroys it. Otherwise cover the pattern supports of a witnessing
   product antichain by a ground set of size at most $\aleph_1$.
   Apply `Symmetry.move` and `Discrete` to transfer that failure of ccc
   to the rearranged quotient times the tree. Commuting the factors
   and lifting the map should contradict survival in the final model.
4. Transfer the characteristics from the horizontal model. For
   unbounded or splitting families of size $\aleph_1$, use no new
   reals and the chain condition to cover the family by an old family
   of that size. Retain the proof that the continuum is $\aleph_2$.
   Apply `realised_withoutTree_of_power` in `PowerCollapse/Realised`
   for 2 plain S once the cell and tree assertions for 2 power S hold.

## Both Q-set models with Souslin's hypothesis

The [individual tree steps](extensions.md) use an alphabet of countable
ordinals. The shared pattern, iteration and pure-decision code has a
`wide` parameter. `CaptureWide/Limit` deals with the limit chain condition.
`CaptureBranch/Requests` proves `no_tree` **assuming** every relevant code
was served in an earlier model. `CaptureLocate/Successors` gives
`fan_projects` and `tree_projects`. The current limit argument reaches
`CaptureProjection/Step` and `CaptureProjection/Maps`.

1. Prove simultaneous stabilization for the Borel projections in a
   fixed tail-pattern extension. Use induction on ordinary named
   events. For a countable union choose common supports and a sequence
   of cuts. Use `CaptureProjection.preserves` for the recurrence and
   record the successive increments in a ground table.
2. At each cut use the trace chain condition and `CaptureRank.Map.thin`
   on these increments with the restricted tail generic. Transfer
   thinness by `old_map`, `thin_up` and `thin_down`. Combine by
   `CaptureRank.union` and apply `CaptureRank.stop`. Adapt the
   soundness and discrepancy arguments of `CaptureBorel/Invariant`
   and `CaptureBorel/Failure` to the fixed tail.
3. Recover sections, the trace chain condition and the global list
   bound. Choose the local ultrafilters and the comparison book with
   sufficient absoluteness for the prefix construction. Schedule all
   speed, coding and tree requests. Discharge the premise of `no_tree`
   and assemble 2 Q S using the cardinal computations of
   `CaptureSchedule/Realised`.

### Additional transfer for 6 Q S

`CaptureSmall.Origin.prepare` gives the initial graded sign rows under
CH. `CaptureSmall/Serve` treats signed choices at both kinds of step.
`CaptureSmall/StationTransfer` proves the coefficient bounds and
evaluation statements through one ultrafilter level.

1. Extract the data for a single level from a signed guide, using
   `Rule.stamped_iff`. Define pure projections of individual variable
   labels along segments. Show they preserve and reflect equality,
   fix principal labels and compose across cuts. At countable limits
   use the stabilization argument above on domains where a projected
   label is already determined.
2. Project coefficients by rational cuts using `Walsh.ratioLimit`.
   Use `Heavy` and `VariableMaps` to select representatives of
   significant monomials. Prove canonicity and composition, then
   propagate a hypothetical error of fixed positive size until a
   finite rational polynomial with fixed variables gives a contradiction.
3. Complete the stationary marker argument and the [transfer through
   the iteration](transfer.md). Deduce that the designated family
   splits every infinite subset of the integers. Combine this with
   the common Q-set construction to obtain 6 Q S.

## Verification at the next checkpoint

Build the affected Lean endpoints with `lake build --wfail` from
`lean/`. For each finished profile check the exact theorem type
and its axioms with `tools/check_catalogue.lean`. Only then replace
its `argument` field by `lean` and remove the corresponding dagger
in the [table](../universe-combinations.md). Run
`uv run tools/universe_properties.py coverage` once for the updated
batch. It checks that the listed theorem statements match the
assignments. Kernel checking is a separate step. The final target
is 101 Lean theorems and zero informal-only assignments.

This note was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
