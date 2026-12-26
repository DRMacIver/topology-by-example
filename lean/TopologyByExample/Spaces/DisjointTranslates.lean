/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DenseSections
public import TopologyByExample.Theorems.Submetrizable
public import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.Algebra.Group.Basic

/-!
# Disjoint translates over a P-space

Let X be a P-space and A a dense nonmeagre set of reals, both smaller
than the continuum. Give each point x of X a different translate of A
as its fibre in X × ℝ, taking care that the fibres are pairwise disjoint.
Projection to ℝ witnesses submetrizability. Projection to X reflects
the failure of countable metacompactness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

open Set Cardinal TopologicalSpace Topology

namespace TopologyByExample

/-- Fewer than continuum many disjoint translates of a fixed small set
of reals can be chosen by recursion along a well-order. -/
public theorem exists_disjoint_translates {X : Type} {A : Set ℝ}
    (hc : #(X × A × A) < 𝔠) :
    ∃ f : X → ℝ, ∀ x y a b, a ∈ A → b ∈ A → f x + a = f y + b → x = y := by
  classical
  rw [← mk_real] at hc
  let forbidden (x : X) (p : ∀ y : X, WellOrderingRel y x → ℝ) (z : X × A × A) :=
    (if h : WellOrderingRel z.1 x then p z.1 h else 0) + z.2.1.val - z.2.2.val
  have fresh x p : ∃ r : ℝ, r ∉ range (forbidden x p) := by
    by_contra! hn
    have hs : Function.Surjective (forbidden x p) := fun r ↦ hn r
    exact hc.not_ge (mk_le_of_surjective hs)
  let step (x : X) (p : ∀ y : X, WellOrderingRel y x → ℝ) := (fresh x p).choose
  let f : X → ℝ := WellOrderingRel.isWellOrder.wf.fix step
  have hf (x) : f x = step x (fun y _ ↦ f y) := WellFounded.fix_eq _ _ _
  have avoid {x y : X} (hy : WellOrderingRel y x) {a b : ℝ} (ha : a ∈ A) (hb : b ∈ A)
      (he : f x + a = f y + b) : False := by
    have hq : step x (fun y _ ↦ f y) ∉ range (forbidden x (fun y _ ↦ f y)) :=
      (fresh x (fun y _ ↦ f y)).choose_spec
    rw [← hf] at hq
    apply hq
    refine ⟨(y, ⟨b, hb⟩, ⟨a, ha⟩), ?_⟩
    simp only [forbidden, dite_eq_left hy]
    exact sub_eq_iff_eq_add.mpr he.symm
  refine ⟨f, fun x y a b ha hb he ↦ ?_⟩
  rcases trichotomous_of WellOrderingRel x y with h | h | h
  · exact (avoid h hb ha he.symm).elim
  · exact h
  · exact (avoid h ha hb he).elim

/-- From a completely regular P-space failing countable metacompactness
and a dense nonmeagre subset of ℝ construct a submetrizable example of the
same failure within the same infinite cardinal bound below the continuum. -/
public theorem exists_submetrizable_not_countablyMetacompact_of_pSpace
    {X : Type} [TopologicalSpace X] [PSpace X] [CompletelyRegularSpace X]
    (hn : ¬ CountablyMetacompactSpace X) {κ : Cardinal} (hi : ℵ₀ ≤ κ) (hc : κ < 𝔠)
    (hx : #X ≤ κ) {A : Set ℝ} (ha : #A ≤ κ) (hd : Dense A) (hm : ¬ IsMeagre A) :
    ∃ (Z : Type) (_ : TopologicalSpace Z), #Z ≤ κ ∧ SubmetrizableSpace Z ∧
      CompletelyRegularSpace Z ∧ ¬ CountablyMetacompactSpace Z := by
  have hs : #(X × A × A) ≤ κ := by
    simp only [mk_prod, lift_id]
    exact mul_le_of_le hi hx (mul_le_of_le hi ha ha)
  obtain ⟨f, hf⟩ := exists_disjoint_translates (hs.trans_lt hc)
  let g (p : X × A) := (p.1, f p.1 + p.2.val)
  let Z := range g
  have he (x : X) : Prod.mk x ⁻¹' Z = (Homeomorph.addLeft (f x)) '' A := by
    ext y
    constructor
    · rintro ⟨⟨w, a⟩, h⟩
      obtain ⟨rfl, h'⟩ := Prod.mk.inj h
      exact ⟨a.val, a.property, h'⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨(x, ⟨a, ha⟩), rfl⟩
  refine ⟨Z, inferInstance, mk_range_le.trans ?_, ?_, inferInstance, fun _ ↦ hn ?_⟩
  · rw [mk_prod, lift_id, lift_id]
    exact mul_le_of_le hi hx ha
  · let π (p : Z) := p.val.2
    have hπ : Continuous π := continuous_snd.comp continuous_subtypeVal
    have hi : Function.Injective π := by
      rintro ⟨_, ⟨x, a⟩, rfl⟩ ⟨_, ⟨y, b⟩, rfl⟩ h
      exact Subtype.ext (Prod.ext (hf x y _ _ a.property b.property h) h)
    refine ⟨_, continuous_iff_le_induced.mp hπ, ?_⟩
    let : TopologicalSpace Z := induced π inferInstance
    exact (IsEmbedding.induced hi).metrizableSpace
  · refine countablyMetacompactSpace_of_dense_sections Z (fun x ↦ ?_) (fun x ↦ ?_)
    · rw [he]
      exact (Homeomorph.addLeft (f x)).surjective.denseRange.dense_image
        (Homeomorph.addLeft (f x)).continuous hd
    · rw [he]
      intro h
      have h' := (Homeomorph.addLeft (f x)).symm.isEmbedding.isInducing.isMeagre_image h
      exact hm (by simpa only [Set.image_image, Homeomorph.symm_apply_apply, image_id'] using h')

end TopologyByExample
