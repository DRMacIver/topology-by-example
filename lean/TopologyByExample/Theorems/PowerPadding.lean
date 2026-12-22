/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.ZMod
public import TopologyByExample.Theorems.SparseTwin024
public import TopologyByExample.Theorems.SparseTwin003
public import TopologyByExample.Theorems.Consolidated.TbeOp0838
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.StandardPlank
import TopologyByExample.Cardinals.SparseTwin002
import TopologyByExample.Cardinals.TinyBundle008

/-!
# Prescribing a floor for the tightness of powers

Multiplying a nonempty space by a Boolean cube of uncountable weight raises tightness
to at least that weight and leaves larger values unchanged. This works simultaneously
for all nonempty powers indexed by sets of size at most the weight of the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology
open TopologyByExample.Cardinals TopologyByExample.Cardinals.Standard

namespace TopologyByExample.OpenProblems.Solutions.PowerPadding
open TbeOp0838

variable {X : Type} [TopologicalSpace X] {μ : Cardinal.{0}}

/-- The additive Boolean cube used to raise tightness. -/
abbrev Cube (μ : Cardinal.{0}) := Ix μ → ZMod 2

private theorem raw_of_large (h : ℵ₀ < tightness X) : topTightness X = tightness X :=
  (max_eq_right ((lt_max_iff.mp h).resolve_left (lt_irrefl _)).le).symm

private theorem lower {Y : Type} [TopologicalSpace Y] (f : X → Y) (g : Y → X)
    (hf : Continuous f) (hg : Continuous g) (h : Function.LeftInverse g f) :
    tightness X ≤ tightness Y :=
  tightness_le_of_isEmbedding (IsEmbedding.of_leftInverse h hg hf)

/-- Multiplication by a cube sets the same floor on tightness in every small nonempty power. -/
theorem padded_tightness [Nonempty X] (hμ : ℵ₀ < μ) {I : Type} [Nonempty I] (hi : #I ≤ μ) :
    topTightness (I → X × Cube μ) = max μ (topTightness (I → X)) := by
  let i : I := Classical.arbitrary _
  let x : X := Classical.arbitrary _
  have hm : μ ≤ tightness (I → X × Cube μ) :=
    (mk_ix μ).symm.le.trans ((mk_le_tightness_power (Ix μ) (ZMod 2)).trans
      (lower (fun v _ ↦ (x, v)) (fun w ↦ (w i).2)
        (continuous_pi fun _ ↦ continuous_const.prodMk continuous_id)
        (continuous_apply i).snd fun _ ↦ rfl))
  rw [raw_of_large (hμ.trans_le hm)]
  refine le_antisymm ?_ (max_le hm ((le_max_right ℵ₀ (topTightness (I → X))).trans
    (lower (fun f j ↦ (f j, 0)) (fun w j ↦ (w j).1)
      (continuous_pi fun j ↦ (continuous_apply j).prodMk continuous_const)
      (continuous_pi fun j ↦ (continuous_apply j).fst) fun _ ↦ rfl)))
  have hw : weight (I → Cube μ) ≤ μ :=
    weight_power_le hi (weight_power_le (mk_ix μ).le
      ((weight_eq_aleph0_iff.mpr inferInstance).le.trans hμ.le))
  refine (lower (fun f : I → X × Cube μ ↦ (fun j ↦ (f j).1, fun j ↦ (f j).2))
    (fun p j ↦ (p.1 j, p.2 j))
    ((continuous_pi fun j ↦ (continuous_apply j).fst).prodMk
      (continuous_pi fun j ↦ (continuous_apply j).snd))
    (continuous_pi fun j ↦ ((continuous_apply j).comp continuous_fst).prodMk
      ((continuous_apply j).comp continuous_snd)) fun _ ↦ rfl).trans ?_
  exact tightness_prod_le (max_le (hμ.le.trans (le_max_left _ _)) (le_max_right _ _))
    ((character_le_weight _).trans (hw.trans (le_max_left _ _)))

/-- Multiplication by a cube preserves compactness of countable closures. -/
theorem padded_omegaBounded (h : ∀ A : Set X, A.Countable → IsCompact (closure A))
    (A : Set (X × Cube μ)) (ha : A.Countable) : IsCompact (closure A) := by
  refine ((h _ (ha.image Prod.fst)).prod (isCompact_univ (X := Cube μ))).of_isClosed_subset
    isClosed_closure ?_
  exact closure_minimal (fun p hp ↦ ⟨subset_closure (mem_image_of_mem _ hp), mem_univ _⟩)
    (isClosed_closure.prod isClosed_univ)

private theorem lower_power {n k : ℕ} [NeZero n] (hnk : n ≤ k) (X : Type)
    [TopologicalSpace X] : tightness (Fin n → X) ≤ tightness (Fin k → X) := by
  let e := Fin.castLEEmb hnk
  refine lower (fun f j ↦ f (Function.invFun e j)) (fun g i ↦ g (e i))
    (continuous_pi fun _ ↦ continuous_apply _) (continuous_pi fun _ ↦ continuous_apply _) ?_
  intro f
  exact funext fun i ↦ congrArg f (Function.leftInverse_invFun e.injective i)

/-- A strict jump above μ in power n becomes an exact threshold after multiplying by a cube,
provided the powers have tightness at most the successor of μ. -/
theorem threshold [Nonempty X] {n : ℕ} (hn : 0 < n) (hμ : ℵ₀ < μ)
    (upper : ∀ k : ℕ, k < n → topTightness (Fin k → X) ≤ μ)
    (large : μ < topTightness (Fin n → X))
    (bound : ∀ k : ℕ, topTightness (Fin k → X) ≤ Order.succ μ)
    (k : ℕ) (hk : 0 < k) :
    topTightness (Fin k → X × Cube μ) = if k < n then μ else Order.succ μ := by
  have : NeZero k := ⟨hk.ne'⟩
  have : NeZero n := ⟨hn.ne'⟩
  rw [padded_tightness hμ (mk_le_aleph0.trans hμ.le)]
  split
  · exact max_eq_left (upper k ‹_›)
  · have ht := (large.trans_le (le_max_right ℵ₀ _)).trans_le
      (lower_power (le_of_not_gt ‹_›) X)
    rw [raw_of_large (hμ.trans ht), max_eq_right ht.le]
    exact le_antisymm (max_le ((hμ.trans (Order.lt_succ _)).le) (bound _))
      (Order.succ_le_iff.mpr ht)

private theorem transfer {Y : Type} [TopologicalSpace Y] (e : X ≃ₜ Y) (hμ : ℵ₀ < μ)
    (ht : topTightness X = μ) : topTightness Y = μ := by
  have h : tightness Y = μ :=
    (tightness_homeomorph e).symm.trans (show max ℵ₀ (topTightness X) = μ by
      rw [ht, max_eq_right hμ.le])
  exact (raw_of_large (hμ.trans_eq h.symm)).trans h

private theorem triple_le (Y : Type) [TopologicalSpace Y] :
    tightness (Fin 3 → Y) ≤ tightness (Y × Y × Y) := by
  let g (p : Y × Y × Y) (i : Fin 3) := if i = 0 then p.1 else if i = 1 then p.2.1 else p.2.2
  refine lower (fun f ↦ (f 0, f 1, f 2)) g ((continuous_apply 0).prodMk
    ((continuous_apply 1).prodMk (continuous_apply 2))) (continuous_pi fun i ↦ ?_) ?_
  · fin_cases i
    · exact continuous_fst
    · exact continuous_snd.fst
    · exact continuous_snd.snd
  · intro f
    funext i
    fin_cases i <;> rfl

/-- The prescribed tightness jump in the binary product notation. -/
theorem cubeJump {Y : Type} [TopologicalSpace Y] (hμ : ℵ₀ < μ)
    (h : ∀ k : ℕ, 0 < k → topTightness (Fin k → Y) = if k < 3 then μ else Order.succ μ) :
    topTightness (Y × Y) = topTightness Y ∧ topTightness Y < topTightness (Y × Y × Y) := by
  have h₁ := transfer (Homeomorph.piUnique fun _ : Fin 1 ↦ Y) hμ (h 1 (by decide))
  have h₂ := transfer Homeomorph.finTwoArrow hμ (h 2 (by decide))
  refine ⟨h₂.trans h₁.symm, h₁.trans_lt ?_⟩
  have h₃ : μ < topTightness (Fin 3 → Y) := (Order.lt_succ μ).trans_eq (h 3 (by decide)).symm
  have ht := (h₃.trans_le (le_max_right ℵ₀ _)).trans_le (triple_le Y)
  exact ht.trans_eq (raw_of_large (hμ.trans ht)).symm

end TopologyByExample.OpenProblems.Solutions.PowerPadding
