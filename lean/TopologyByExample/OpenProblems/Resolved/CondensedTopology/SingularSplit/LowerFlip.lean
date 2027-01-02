/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.ZeroLower
public import TopologyByExample.OpenProblems.Resolved.CondensedTopology.SingularSplit.LocalCut
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Lifting the action on a fresh Cohen column

For the row indexed by k, take column zero at k. The earlier supports omit
this index. The colouring and the table of factors in the row therefore
satisfy the hypotheses of the lower bound at each nonzero stage.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower

open Forcing Forcing.TransitiveModel

variable {M : CTM.{u}}

open SplitCopy SplitCopy.Supported SplitOrder.Embed

variable {D : Memory M.carrier} {k : ZFSet.{u}} (hk : k ∈ D.I)

include hk in
/-- Column zero of the new index in the row. -/
theorem column_mem : ZFSet.pair k ∅ ∈ M.carrier :=
  pair_mem (trans D.memI hk) (empty_mem _)

/-- Change the successive digits of the chosen column. -/
abbrev flips :=
  Zero.column (own_mem hk) (D.active_mem hk) (column_mem hk)

variable {hk} (J : MainSystem D) (K : SmallSystem hk)
  (hfull : ∀ α, ∀ hα : α ∈ insert (fullFrame D).L (fullFrame D).L,
    Full ((cutFrame hk).poset K.book K.mem K.func α hα) (System.stage J hα))

include J hfull in
/-- Each order has a common lower bound for any code and its late images. -/
theorem step : Step (cutFrame hk) K.mem K.func (flips hk) := by
  intro β hβ A ha G hg
  dsimp only
  intro w hw
  by_cases hn : β = ∅
  · change ∃ z ∈ (cutFrame hk).W, ZFSet.pair z w ∈ K.order hβ G ∧
      ∀ᶠ n in Filter.atTop, ZFSet.pair z ((flips hk n).fn w) ∈ K.order hβ G
    rw [K.zero hβ hn hg]
    exact Zero.tail _ _ (column_mem hk) hw
  obtain ⟨C, hc, hθ, T, ht, hT, B, hb, hv⟩ := K.product hβ hn hg
  have hf : Iter.FullAt (iter K) (iter J) β := fun _ h ↦ hfull _ h
  obtain ⟨hs, hground, hold⟩ :=
    System.lower_colors J K hβ hf (empty_mem _) ha hg hc hθ
  have H := Zero.motions K (own_subset hk) active_subset (column_mem hk)
  exact absorb_stage hg hc hs hground aleph1In_mem isOrdinal_aleph1In
    (D.active_mem hk) hold ht hT B hb hv (cutFrame hk).W_mem hw
    (fun n ↦ ((H.acts n).carrier w).mpr hw)
    (Zero.movesValue K (own_subset hk) active_subset (column_mem hk) hβ ha hg ht hT.func hw)

include J hfull in
/-- The single-bit flips are symmetries of the entire row. -/
theorem symmetries : ∃ A : Symmetries K.vertical.final, Realizes (flips hk) A :=
  (Zero.motions K (own_subset hk) active_subset (column_mem hk)).lift
    (step J K hfull) _ (ZFSet.mem_insert _ _)

assert_standard_axioms symmetries

end TopologyByExample.OpenProblems.CondensedTopology.SplitModel.Lower
