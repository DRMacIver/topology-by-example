# Measured validity from a single narrow bound

## Where to resume

This is item 3 of the [6BQ plan](../universe-principles/tr-cell6BQ-lean-plan.md).
Two preliminary lemmas have standalone proofs. The changes to the posets,
their definitions in models and the later arguments below are proposals.
No row is claimed from these modules.

```sh
cd lean
lake build --wfail TopologyByExample.Wip.NarrowValid.Prior TopologyByExample.Wip.NarrowValid.Budget
```

* [Prior](../../../lean/TopologyByExample/Wip/NarrowValid/Prior.lean) imports
  `Forcing.PointKept.Cuts`. Move it to `Forcing/PointKept/Prior.lean`.
  Its central theorem is `PointKept.eventually_encard_fixedAt_prior_le`.
* [Budget](../../../lean/TopologyByExample/Wip/NarrowValid/Budget.lean)
  uses a distinct name `CreatureQSet.Params.ValidAt` so the original
  `Params.Valid` is still available. The useful endpoint is
  `Params.ValidAt.of_narrow`, with arguments agreement on aleph1,
  `D.N = labels`, `Narrow D.sys.fix`, and
  `∀ w, Narrow w → Avoiding V w D.x`. If supplied only with an indexed
  family of rates, use `MeasuredQSet.narrowAt_iff` and
  `Avoiding.of_eventually`, or obtain the particular rate given by
  `D.narrow_guardWidth`.

## Why one scale suffices

At a node of length i in the final fusion the stage is n with L n ≤ i.
Run.light n i gives that y i is not heavy at (i,i). Consequently the active
list has no string at its last place. This is precisely where
PointKept.Fusion uses heavyList_actives in the proof that the external
indices are not fixed. The implementation counts lists of heavy strings
using `prior i R`, which replaces all test sets at positions j ≥ i by the
empty set. At the same time the actual choice of labels continues to use
the full R. This works because `encard_fixedAt_le` allows an arbitrary rule
D for choosing labels. There is no change to the pruning algorithm, to
the point and value tests, or to the original counting lemmas.

For a fixed c the read width w = readWidth c c is narrow. For all late
i and every j < i, w j ≤ C i. Indeed Num.prod_le_of_tower applied to w+1
bounds the product over j<i by C i. The finite factors before w becomes
small are absorbed automatically. Also C i ≤ patt i ≤ nodes i eventually.
We may therefore use the constant width upTo nodes i on prior i R,
which yields the existing fixedWidth nodes D.sys.fix i count. This
is independent of c, although the starting level still depends on c.
The existing arithmetical trimming in Threshold accommodates those
nonuniform starting levels.

In the ground model choose a primitive recursive function D.guardWidth
between min b s' and s', where

    b i = (i+1) * (D.W i + fixedWidth nodes D.sys.fix i).

For narrow b, maxWidth e eventually bounds b for a single e. Take its
minimum with s' and use s' on a finite initial segment. Otherwise s'
itself works. In either case (i+1)*D.W i ≤ D.guardWidth i everywhere, by
Params.mul_W_le. If fx is narrow then (i+1)*fixedWidth nodes fx i fits
eventually. When D.N=labels and fx is narrow, the entire budget is narrow,
so guardWidth can be chosen narrow. This choice is made once in the ground
model and its graph belongs to that model by primitive recursiveness.

## Integrating the core

1. Keep Params.lean untouched. Promote Prior.lean and Budget.lean above.
   For a smaller dependency graph extract the arithmetic declarations
   `maxWidth, le_maxWidth, narrow_maxWidth` from PointKept/System,
   `upTo, le_upTo, narrow_upTo, heavyWidth, narrow_heavyWidth` from
   PointKept/Lists and `fixedWidth, narrow_fixedWidth` from PointKept/Cuts
   into one `PointKept/Widths.lean` importing MeasuredQSet.Narrow. Retain
   their namespace, human and AI authorship and the local variables
   `{e m : ℕ}`. Import Widths in System, and in Budget in place of
   PointKept.Cuts. This rearrangement avoids importing the arithmetic of
   trees and countable models into Poset. The unextracted Budget already
   builds and does not create any import cycle.
2. Put Budget in `CreatureQSet/Budget.lean`. Replace the original
   structure in `CreatureQSet/Poset.lean` with this import and rename
   `ValidAt` to `Valid` throughout Budget. Parameterise `validOn_iff` by
   `{w : ℕ → ℕ}` with `Width M w σ`. Its right side becomes
   `D.Valid V w`. Replace the explicit `Num.s'` in the proof by `w`.
   In `CreatureQSet/Slaloms`, use `D.mul_W_le_guardWidth` at both
   applications of `D.mul_W_le` so the comparison and the diagonal
   argument have the same width.
3. In `CreatureTower/Described`, give `treeOn_iff` and `treeDescribed`
   the graph of `D.guardWidth` from `D.exists_guardWidth`. Make the
   same change for `fullOn_iff` and `fullDescribed` in
   `CreatureModel/Instance`. One can keep the old `fullDescribed D hs`
   signature by factoring out `fullDescribedWith` and passing
   `D.exists_guardWidth.choose_spec` internally. For calls to
   `meagre`, `splits` and the proof in `TightnessModels/ClubSteps`,
   use `Valid.of_avoiding` for the old wide hypothesis.
4. Factor the localization proof in `AlphaModels/MeasuredAlternation`,
   `AlphaModels/QSetHitting`, `CreatureTower/Assembly` and
   `Capture/Iteration/Schedule/Covering` through
   `D.valid_of_localizes hMV h₁ hl`. Use `.for_trees` to weaken the
   result for the two AlphaModels callers. In Capture retain
   `D.Valid V Num.s'` explicitly throughout `Iteration/Wide/LocalCovering`,
   `Frame/Formula/Stage`, `Frame/Base/Q*`, `Signs/Choices/Extra` and
   `Signs/SignedGuides/Serve`. In particular `QObstacles.safe_bound`
   and `Extra.data` require this wider bound.
5. Build Poset and Slaloms first, then check the two formula
   interpreters, Capture, the AlphaModels callers and ClubSteps. Keep
   the existing model claims as regression tests.

## Remaining PointKept edits

* In Patch.lean publicly import PointKept.Prior. In FixedOf replace
  `HeavyList O R e i τ` by `HeavyList O (prior i R) e i τ` and leave
  both occurrences of `cut B O R e u τ` **unchanged**. In
  ReadsSeq.ar_fixedOf change the conclusion after
  `τ[j]? = some (some σ) →` to
  `j < p.2.1 ∧ H (p.1, p.2.1, j, σ)`. Add `heavy_prior_iff` to
  `simp only [HeavyList, hHh]`. The arithmetic proof already handles
  strict inequalities.
* In Fusion.lean in Run.exists_limit, use
  `heavyList_prior_actives (y := fun j ↦ seg x (l j)) (k := L 0)
  (R.light (k + 2) u.length hk3)` in place of heavyList_actives.
  Here hk3 is exactly L(k+2) ≤ u.length.
* In Fix.lean change `eventually_avoids` to consume only
  `(hc : ∀ᶠ j in atTop, (W j).encard ≤ D.guardWidth j)` after hW,
  replacing the old w, hw and hc. Use D.guardWidth in the internal hb,
  filter only on hc, and finish the image estimate by
  `exact (Set.encard_le_encard h3).trans ((Set.encard_image_le _ _).trans h1)`.
  The rest only uses `hv.avoiding.of_eventually` and `hv.aleph1`.
  Its only caller is in Threshold.
* In Threshold.lean make `smallWidth D j = D.guardWidth j / (j+1)`
  a noncomputable definition. Thread D through uses of smallWidth
  (including `Slim ... (smallWidth D)` and `s' := smallWidth D`).
  The primitive recursive proof is
  `Primrec.nat_div.comp D.primrec_guardWidth .succ`.
  Change encard_slalom_le to an eventual bound
  `∀ᶠ j in atTop, (slalom D T l c S F j).encard ≤ fixedWidth nodes D.sys.fix j`.
  Apply eventually_encard_fixedAt_prior_le with exactly the old
  `(h.readsSeq ...).reads` and `cut` arguments, inserting
  `(narrow_readWidth c c)` after the reads argument and dropping the
  final j. This is definitionally the new FixedOf.
  Prove eventually_small by filtering on this estimate and
  `D.eventually_fixed_le_guardWidth h.narrow`, using transitivity and
  `Nat.cast_le.mpr`. For eventually_avoids_slalom use this new estimate
  in the application of eventually_avoids and enlarge the bound by
  `Nat.div_le_self`. In exists_threshold the original
  `Nat.mul_div_le` proof works unchanged. The arithmetical trimming,
  the one diagonal application of Avoiding.exists_uniform and the final
  recursion for the threshold stay exactly as before.

Finally run targeted builds and catalogue.run_checks for the original
claim supplying validity from narrow avoidance and the existing measured
one-step preservation endpoints. No matrix coverage should be credited
until these feed a full checked forcing model.

This note was written by Codex (OpenAI's AI model) working under the
direction of David R. MacIver.
