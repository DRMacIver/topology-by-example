/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.LabelProjection
public import TopologyByExample.Forcing.CaptureSmall.SignedStages

/-!
# Signed-guide stage helpers for tree, prediction, and column steps

We package the three stage-existence theorems from
`CaptureSmall.SignedStages` (`Levels.tree_at`, `Levels.prediction`,
`Levels.columns`) together with their unpacked `SignedLevel.LevelData`
certificates (via `extract_signed`) and level-restriction agreement
(`Levels.signed_level`).

These helpers cover:
- Case 1 (`CaptureBranch` tree stages): `exists_signed_tree_stage`.
- Prediction stages (speed/column-free fans on `{∅}`):
  `exists_signed_prediction_stage`.
- Case 2 (`CaptureBorelStep` coding stages `C_l ↾ B`):
  `exists_signed_columns_stage`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace
open CaptureSmall CaptureSmall.Rule CaptureSmall.Program CaptureSmall.Levels
open CaptureGuides CaptureVertices CaptureFrame CaptureTraces

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {M : Set ZFSet.{u}} [TransitiveModel M]
  {S X Ω π w q J : ZFSet.{u}} {N : Device.{u}}

/-- A certified signed tree stage at level `α ∈ Ω` selecting node `{k}`,
together with its unpacked single-level certificate `LevelData`. -/
structure SignedTreeStage (V : Set ZFSet.{u}) [TransitiveModel V]
    (M : Set ZFSet.{u}) [TransitiveModel M]
    (N : Device.{u}) (S X Ω π w q J α k : ZFSet.{u}) where
  /-- The raw signed guide graph carrying its certificate at `aleph1In V`. -/
  R : ZFSet.{u}
  /-- `R` belongs to `V`. -/
  mem : R ∈ V
  /-- The restricted graph forms a guide family on `Ω`. -/
  family : Family V S (tests V X S) Ω π inhabited (restrict R Ω)
  /-- The restricted graph carries all required lists from `M`. -/
  lists : HasLists M V S (tests V X S) Ω (restrict R Ω)
  /-- Level `α` selects the prescribed node `{k}`. -/
  node : ({k} : ZFSet.{u}) ∈ apply R α
  /-- Agreement between the raw graph and its restriction at `α`. -/
  level_eq : apply (restrict R Ω) α = apply R α
  /-- The raw graph satisfies `Rule.Signed`. -/
  signed : Signed N S (tests V X S) (aleph1In V) Ω π w q J R
  /-- Unpacked single-level certificate extracted via `Rule.stamped_iff`. -/
  level : LevelData V N S (tests V X S) Ω π w q J (restrict R Ω)

/-- Case 1 (`CaptureBranch`) signed-guide existence helper for tree stages. -/
theorem exists_signed_tree_stage
    (h : Base V X S) (F : Frame V S X (tests V X S))
    (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
    (hmv : M ⊆ V) (hl : Localizes M V S (tests V X S))
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    (ht : CaptureGuides.Levels V Ω π) {α k : ZFSet.{u}}
    (hα : α ∈ Ω) (hk : k ∈ ZFSet.omega) :
    Nonempty (SignedTreeStage V M N S X Ω π w q J α k) := by
  obtain ⟨R, hR, hfam, hL, hnode, hsig⟩ :=
    Levels.tree_at h F hs hcc hmv hl hq hn hJ hw hw' ht hα hk
  obtain ⟨lvl⟩ := extract_signed hR hs.tests hn hsig
  exact ⟨⟨R, hR, hfam, hL, hnode, signed_level hsig hα, hsig, lvl⟩⟩

/-- A certified signed prediction stage on `{∅}` with `flat` levels, together
with its unpacked single-level certificate `LevelData`. -/
structure SignedPredictionStage (V : Set ZFSet.{u}) [TransitiveModel V]
    (M : Set ZFSet.{u}) [TransitiveModel M]
    (N : Device.{u}) (S X w q J C e f : ZFSet.{u}) where
  /-- The raw signed guide graph carrying its certificate at `aleph1In V`. -/
  R : ZFSet.{u}
  /-- `R` belongs to `V`. -/
  mem : R ∈ V
  /-- The level filter at `∅` is a `NodeFilter` with lists from `M`. -/
  nodeFilter : NodeFilter M V S (tests V X S) (apply R ∅)
  /-- The filter satisfies the prediction requirement for `(e, f, ran C)`. -/
  predicting : Predicting (apply R ∅) e f (ran C)
  /-- Agreement between the raw graph and its restriction at `∅`. -/
  level_eq : apply (restrict R {∅}) ∅ = apply R ∅
  /-- The raw graph satisfies `Rule.Signed`. -/
  signed : Signed N S (tests V X S) (aleph1In V) {∅} flat w q J R
  /-- Unpacked single-level certificate extracted via `Rule.stamped_iff`. -/
  level : LevelData V N S (tests V X S) {∅} flat w q J (restrict R {∅})

/-- Signed-guide existence helper for prediction stages on `{∅}`. -/
theorem exists_signed_prediction_stage
    (h : Base V X S) (F : Frame V S X (tests V X S))
    (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
    (hmv : M ⊆ V) (hl : Localizes M V S (tests V X S))
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    {C e f : ZFSet.{u}} (hc : Capture.Recoding V X C) (he : e ∈ V)
    (hi : IsInjection (finSeqs ZFSet.omega) ZFSet.omega e) (hf : f ∈ omegaFunsIn V) :
    Nonempty (SignedPredictionStage V M N S X w q J C e f) := by
  obtain ⟨R, hR, hnf, hpred, hsig⟩ :=
    Levels.prediction h F hs hcc hmv hl hq hn hJ hw hw' hc he hi hf
  obtain ⟨lvl⟩ := extract_signed hR hs.tests hn hsig
  have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact ⟨⟨R, hR, hnf, hpred, signed_level hsig hz, hsig, lvl⟩⟩

/-- A certified signed column-coding stage (`CaptureBorelStep`, `C_l ↾ B`) on
`{∅}` with `flat` levels, together with its unpacked `LevelData`. -/
structure SignedColumnsStage (V : Set ZFSet.{u}) [TransitiveModel V]
    (M : Set ZFSet.{u}) [TransitiveModel M]
    (N : Device.{u}) (S X w q J L x Y : ZFSet.{u}) where
  /-- The raw signed guide graph carrying its certificate at `aleph1In V`. -/
  R : ZFSet.{u}
  /-- `R` belongs to `V`. -/
  mem : R ∈ V
  /-- The level filter at `∅` is a `NodeFilter` with lists from `M`. -/
  nodeFilter : NodeFilter M V S (tests V X S) (apply R ∅)
  /-- The filter codes the Borel column data `(L, x, Y)`. -/
  codes : CaptureSmall.Codes V L x Y (apply R ∅)
  /-- Agreement between the raw graph and its restriction at `∅`. -/
  level_eq : apply (restrict R {∅}) ∅ = apply R ∅
  /-- The raw graph satisfies `Rule.Signed`. -/
  signed : Signed N S (tests V X S) (aleph1In V) {∅} flat w q J R
  /-- Unpacked single-level certificate extracted via `Rule.stamped_iff`. -/
  level : LevelData V N S (tests V X S) {∅} flat w q J (restrict R {∅})

/-- Case 2 (`CaptureBorelStep`) signed-guide existence helper for `C_l ↾ B` coding stages. -/
theorem exists_signed_columns_stage
    (h : Base V X S) (F : Frame V S X (tests V X S))
    (hs : Stored V S (tests V X S)) (hcc : TraceCCC V X)
    (hmv : M ⊆ V) (hl : Localizes M V S (tests V X S))
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V)
    (hw : w ∈ V) (hw' : IsInjection (aleph1In V) X w)
    {L x Y : ZFSet.{u}} (hd : CaptureSmall.Data V L x Y) :
    Nonempty (SignedColumnsStage V M N S X w q J L x Y) := by
  obtain ⟨R, hR, hnf, hcod, hsig⟩ :=
    Levels.columns h F hs hcc hmv hl hq hn hJ hw hw' hd
  obtain ⟨lvl⟩ := extract_signed hR hs.tests hn hsig
  have hz : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
  exact ⟨⟨R, hR, hnf, hcod, signed_level hsig hz, hsig, lvl⟩⟩

/-- Direct extraction of club-indexed `AtRow` commitments from any `Rule.Signed` record. -/
theorem signed_stage_atRow_eventually {B R : ZFSet.{u}}
    (hR : R ∈ V) (hB : B ∈ V) (hn : N.Correct q)
    (hsig : Signed N S B (aleph1In V) Ω π w q J R) :
    ∃ lvl : LevelData V N S B Ω π w q J (restrict R Ω),
      ∀ᶠ δ in CaptureSmall.clubs V,
        AtRow N S B (indices S B Ω) lvl.r lvl.s w q J (restrict R Ω) lvl.E lvl.Q lvl.c δ := by
  obtain ⟨lvl⟩ := extract_signed hR hB hn hsig
  exact ⟨lvl, lvl.atRow_eventually⟩

end TopologyByExample.Forcing.CaptureSmallTransfer
