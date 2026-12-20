/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PowerPadding
public import TopologyByExample.Cardinals.SparseTwin002
import TopologyByExample.Cardinals.StandardOrdinals
import TopologyByExample.Cardinals.StandardPlank
import TopologyByExample.Cardinals.TinyBundle008

/-!
# Uniform padding and monotonicity for mixed products

We extend the cube argument of PowerPadding to products with different factors.
Insertion of basepoints handles zero multiplicities in the monotonicity theorem.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Topology
open TopologyByExample.Cardinals TopologyByExample.Cardinals.Standard

namespace TopologyByExample.MixedPowers
open OpenProblems OpenProblems.Solutions.TbeOp0838 OpenProblems.Solutions.PowerPadding

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)]

private theorem lower {Y Z : Type} [TopologicalSpace Y] [TopologicalSpace Z]
    (f : Y → Z) (g : Z → Y) (hf : Continuous f) (hg : Continuous g)
    (h : Function.LeftInverse g f) : tightness Y ≤ tightness Z :=
  tightness_le_of_isEmbedding (IsEmbedding.of_leftInverse h hg hf)

/-- The mixed products form an increasing family under insertion of basepoints. -/
theorem mixed_mono (X : I → Type) [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)]
    {a b : I → ℕ} (hab : a ≤ b) :
    tightness ((i : I) → Fin (a i) → X i) ≤ tightness ((i : I) → Fin (b i) → X i) := by
  let f (x : (i : I) → Fin (a i) → X i) (i : I) (t : Fin (b i)) : X i :=
    if h : t.val < a i then x i ⟨t.val, h⟩ else Classical.arbitrary (X i)
  refine lower f (fun y i t ↦ y i (Fin.castLE (hab i) t))
    (continuous_pi fun i ↦ continuous_pi fun t ↦ ?_)
    (continuous_pi fun i ↦ continuous_pi fun t ↦
      (continuous_apply _).comp (continuous_apply i)) ?_
  · by_cases h : t.val < a i
    · simp only [f, dite_eq_left h]
      exact (continuous_apply _).comp (continuous_apply i)
    · simp only [f, dite_eq_right h]
      exact continuous_const
  · intro x
    funext i t
    exact dite_eq_left t.isLt

/-- Above any infinite cardinal, raw tightness inherits monotonicity. -/
theorem upper_locus (X : I → Type) [∀ i, TopologicalSpace (X i)] [∀ i, Nonempty (X i)]
    {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) :
    IsUpperSet {a : I → ℕ | κ < topTightness ((i : I) → Fin (a i) → X i)} := by
  intro a b hab ha
  change κ < topTightness ((i : I) → Fin (a i) → X i) at ha
  have ht := (ha.trans_le (le_max_right ℵ₀ _)).trans_le (mixed_mono X hab)
  exact (lt_max_iff.mp ht).resolve_left hκ.not_gt

/-- A cube of uncountable weight imposes the same floor on the tightness of
every nonempty finite mixed product. -/
theorem padded_tightness [Finite I] {μ : Cardinal.{0}} (hμ : ℵ₀ < μ)
    {a : I → ℕ} (ha : a ≠ 0) :
    topTightness ((i : I) → Fin (a i) → X i × Cube μ) =
      max μ (topTightness ((i : I) → Fin (a i) → X i)) := by
  obtain ⟨i, hi⟩ := Function.ne_iff.mp ha
  let t : Fin (a i) := ⟨0, Nat.pos_of_ne_zero hi⟩
  let x (j : I) := Classical.arbitrary (X j)
  have hm : μ ≤ tightness ((j : I) → Fin (a j) → X j × Cube μ) :=
    (mk_ix μ).symm.le.trans ((mk_le_tightness_power (Ix μ) (ZMod 2)).trans
      (lower (fun v j _ ↦ (x j, v)) (fun w ↦ (w i t).2)
        (continuous_pi fun _ ↦ continuous_pi fun _ ↦ continuous_const.prodMk continuous_id)
        ((continuous_apply t).comp (continuous_apply i)).snd fun _ ↦ rfl))
  have hraw {Y : Type} [TopologicalSpace Y] (h : ℵ₀ < tightness Y) :
      topTightness Y = tightness Y :=
    (max_eq_right ((lt_max_iff.mp h).resolve_left (lt_irrefl _)).le).symm
  rw [hraw (hμ.trans_le hm)]
  refine le_antisymm ?_ (max_le hm ((le_max_right ℵ₀ _).trans
    (lower (fun f j s ↦ (f j s, 0)) (fun w j s ↦ (w j s).1)
      (continuous_pi fun j ↦ continuous_pi fun s ↦
        ((continuous_apply s).comp (continuous_apply j)).prodMk continuous_const)
      (continuous_pi fun j ↦ continuous_pi fun s ↦
        ((continuous_apply s).comp (continuous_apply j)).fst) fun _ ↦ rfl)))
  let J := Σ j, Fin (a j)
  have hw : weight (J → Cube μ) ≤ μ :=
    weight_power_le (mk_le_aleph0.trans hμ.le) (weight_power_le (mk_ix μ).le
      ((weight_eq_aleph0_iff.mpr inferInstance).le.trans hμ.le))
  let f (w : (i : I) → Fin (a i) → X i × Cube μ) :=
    ((fun i t ↦ (w i t).1), (fun j : J ↦ (w j.1 j.2).2))
  have hg (j : I) (s : Fin (a j)) :
      Continuous fun p : ((i : I) → Fin (a i) → X i) × (J → Cube μ) ↦ p.1 j s := by
    have h : Continuous fun w : (i : I) → Fin (a i) → X i ↦ w j s :=
      (continuous_apply s).comp (continuous_apply j)
    exact h.comp continuous_fst
  refine (lower f (fun p i t ↦ (p.1 i t, p.2 ⟨i, t⟩))
    ((continuous_pi fun j ↦ continuous_pi fun s ↦
      ((continuous_apply s).comp (continuous_apply j)).fst).prodMk
      (continuous_pi fun j ↦ ((continuous_apply j.2).comp (continuous_apply j.1)).snd))
    (continuous_pi fun j ↦ continuous_pi fun s ↦
      (hg j s).prodMk
        ((continuous_apply (⟨j, s⟩ : J)).comp continuous_snd)) fun _ ↦ rfl).trans ?_
  exact tightness_prod_le (max_le (hμ.le.trans (le_max_left _ _)) (le_max_right _ _))
    ((character_le_weight _).trans (hw.trans (le_max_left _ _)))

end TopologyByExample.MixedPowers
