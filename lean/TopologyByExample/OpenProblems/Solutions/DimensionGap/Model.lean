/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.DimensionGap.ClopenLimit
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Giving a label the discrete topology over an open set

For each open set we record a label and a vector supported at that label.
The vector has positive length precisely over the open set and vanishes
continuously on its frontier. Labels there belong to a distinguished set,
disjoint from the labels used inside. This makes each individual sheet
over the open set clopen.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.DimensionGap

/-- Open sets with a continuous detecting function. A later set stays away
from the frontiers of all earlier sets. -/
structure Supports (X : Type) [TopologicalSpace X] where
  /-- The sets where the corresponding label is discrete. -/
  U : ℕ → Set X
  /-- Each support is open. -/
  op : ∀ n, IsOpen (U n)
  /-- Later supports avoid earlier frontiers even after taking closures. -/
  sep : ∀ i j, i < j → Disjoint (frontier (U i)) (closure (U j))
  /-- Continuous size of the auxiliary vector. -/
  d : ℕ → X → ℝ
  /-- Each size depends continuously on the base point. -/
  cont : ∀ n, Continuous (d n)
  /-- The vector is nonzero exactly on the specified open set. -/
  nz : ∀ n x, d n x ≠ 0 ↔ x ∈ U n

namespace Supports

variable {X C : Type} [TopologicalSpace X]

private theorem detector [MetrizableSpace X] {U : Set X} (ho : IsOpen U) :
    ∃ f : X → ℝ, Continuous f ∧ ∀ x, f x ≠ 0 ↔ x ∈ U := by
  let := metrizableSpaceMetric X
  rcases Uᶜ.eq_empty_or_nonempty with h | h
  · rw [compl_empty_iff.mp h]
    exact ⟨fun _ ↦ 1, continuous_const, by simp⟩
  refine ⟨fun x ↦ Metric.infDist x Uᶜ, Metric.continuous_infDist_pt _, fun x ↦ ?_⟩
  rw [Ne, ← ho.isClosed_compl.mem_iff_infDist_zero h, mem_compl_iff, not_not]

/-- Supply defining functions for a sequence of open sets. -/
theorem of_open [MetrizableSpace X] (U : ℕ → Set X) (ho : ∀ n, IsOpen (U n))
    (hd : ∀ i j, i < j → Disjoint (frontier (U i)) (closure (U j))) :
    ∃ s : Supports X, s.U = U := by
  choose d hc hn using fun n ↦ detector (ho n)
  exact ⟨⟨U, ho, hd, d, hc, hn⟩, rfl⟩

/-- The vector component for one label. -/
abbrev Spine (C : Type) := lp (fun _ : C ↦ ℝ) 1

/-- The ambient space records all labels in their original topology as well. -/
abbrev Ambient (X C : Type) := X × (ℕ → C) × (ℕ → Spine C)

variable (s : Supports X) (B : Set C)

open scoped Classical in
/-- Embed a labeled point using the recording vectors. -/
noncomputable def point (x : X) (z : ℕ → C) : Ambient X C :=
  (x, z, fun n ↦ lp.single 1 (z n) (s.d n x))

/-- Inside a support the label must lie outside the distinguished set.
On the frontier it must belong to that set. Elsewhere it is unrestricted. -/
def Allowed (x : X) (z : ℕ → C) : Prop :=
  ∀ n, (x ∈ s.U n → z n ∉ B) ∧ (x ∈ frontier (s.U n) → z n ∈ B)

/-- The labeled extension. -/
def model : Set (Ambient X C) :=
  {a | s.Allowed B a.1 a.2.1 ∧ a = s.point a.1 a.2.1}

/-- The projection back to the original space. -/
def base (u : s.model B) : X := u.val.1

/-- The label attached at index `n`. -/
def label (n : ℕ) (u : s.model B) : C := u.val.2.1 n

variable [TopologicalSpace C]

/-- The base projection is continuous. -/
theorem continuous_base : Continuous (s.base B) :=
  continuous_fst.comp continuous_subtypeVal

/-- Each label in its original topology is a continuous coordinate. -/
theorem continuous_label (n : ℕ) : Continuous (s.label B n) :=
  (continuous_apply n).comp (continuous_subtypeVal.snd.fst)

/-- Every fixed sequence of labels gives a continuous ambient section. -/
theorem continuous_point (z : ℕ → C) : Continuous (fun x ↦ s.point x z) := by
  classical
  exact continuous_id.prodMk (continuous_const.prodMk (continuous_pi fun n ↦
    (lp.isometry_single (E := fun _ : C ↦ ℝ) (p := 1) (z n)).continuous.comp (s.cont n)))

omit [TopologicalSpace C] in
open scoped Classical in
/-- On the model the recorded vector is determined by the labels and the base. -/
theorem vector_eq (n : ℕ) (u : s.model B) :
    u.val.2.2 n = lp.single 1 (s.label B n u) (s.d n (s.base B u)) :=
  congrArg (fun a : Ambient X C ↦ a.2.2 n) u.property.2

/-- A single label over an open support defines a clopen sheet. -/
theorem sheet_clopen [T1Space C] (n : ℕ) {c : C} (hc : c ∉ B) :
    IsClopen {u : s.model B | s.base B u ∈ s.U n ∧ s.label B n u = c} := by
  classical
  constructor
  swap
  · let g (u : s.model B) : ℝ := u.val.2.2 n c
    have hg : Continuous g := (lp.evalCLM ℝ (fun _ : C ↦ ℝ) 1 c).continuous.comp
      ((continuous_apply n).comp continuous_subtypeVal.snd.snd)
    have he : {u : s.model B | s.base B u ∈ s.U n ∧ s.label B n u = c} = g ⁻¹' {0}ᶜ := by
      ext u
      change _ ∧ _ ↔ u.val.2.2 n c ≠ 0
      rw [s.vector_eq B n u]
      by_cases h : s.label B n u = c
      · rw [h, lp.single_apply_self, s.nz, eq_self, and_true]
      · rw [lp.single_apply_ne _ _ _ (Ne.symm h)]
        simp [h]
    rw [he]
    exact isClosed_singleton.isOpen_compl.preimage hg
  · have he : {u : s.model B | s.base B u ∈ s.U n ∧ s.label B n u = c} =
        s.base B ⁻¹' closure (s.U n) ∩ s.label B n ⁻¹' {c} := by
      ext u
      refine ⟨fun h ↦ ⟨subset_closure h.1, h.2⟩, fun h ↦ ⟨?_, h.2⟩⟩
      by_contra hne
      have hu : s.base B u ∈ frontier (s.U n) := by
        rw [(s.op n).frontier_eq]
        exact ⟨h.1, hne⟩
      have heq : s.label B n u = c := h.2
      exact hc (heq ▸ (show s.label B n u ∈ B from (u.property.1 n).2 hu))
    rw [he]
    exact (isClosed_closure.preimage (s.continuous_base B)).inter
      (isClosed_singleton.preimage (s.continuous_label B n))

end Supports

end TopologyByExample.OpenProblems.DimensionGap
