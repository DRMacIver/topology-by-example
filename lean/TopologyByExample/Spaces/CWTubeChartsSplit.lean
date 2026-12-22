/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EuclideanCharts

/-!
# Charts from three independent translations

Suppose that three functions on a finite real coordinate space change by the
respective translation constants when we translate three blocks of coordinates
independently. The simultaneous zero set then has coordinates given by the
differences from one chosen entry in each block. This also gives charts for any
space which agrees locally with that zero set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWTube

open Function Set Topology

variable {V : Type}

/-- Inverse maps between the source and target open sets give a local model. -/
private theorem chart_of_inverse {W : Type} [TopologicalSpace W]
    {A U : Set (V → ℝ)} (x : A) (hu : IsOpen U) (hx : x.val ∈ U)
    (f : (V → ℝ) → W) (g : W → V → ℝ) (hf : Continuous f) (hg : Continuous g)
    (hl : ∀ y ∈ U, y ∈ A → g (f y) = y) (hr : ∀ w, f (g w) = w)
    (ha : ∀ w, g w ∈ U → g w ∈ A) : LocalModels.At x W := by
  let S : Set A := Subtype.val ⁻¹' U
  let T := g ⁻¹' U
  have hs : IsOpen S := hu.preimage continuous_subtypeVal
  have ht : IsOpen T := hu.preimage hg
  let e : S ≃ₜ T :=
    { toFun y := ⟨f y.val.val, show g (f y.val.val) ∈ U by
        rw [hl _ y.property y.val.property]
        exact y.property⟩
      invFun w := ⟨⟨g w.val, ha _ w.property⟩, w.property⟩
      left_inv y := Subtype.ext (Subtype.ext (hl _ y.property y.val.property))
      right_inv w := Subtype.ext (hr w.val)
      continuous_toFun := (hf.comp
        (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _
      continuous_invFun := ((hg.comp continuous_subtypeVal).subtype_mk _).subtype_mk _ }
  let p : S := ⟨x, hx⟩
  have h : LocalModels.At (e p) W :=
    LocalModels.At.pull ht.isOpenEmbedding_subtypeVal (LocalModels.self (e p).val)
  have hp : LocalModels.At p W := by simpa only [e.symm_apply_apply] using h.map e.symm
  exact hp.push hs.isOpenEmbedding_subtypeVal

/-- Local coordinates for a zero set with three independent block translations. -/
public theorem chart_of_blocks [Fintype V] {A U : Set (V → ℝ)}
    (x : A) (hu : IsOpen U) (hx : x.val ∈ U)
    (b : V → Fin 3) (hb : Surjective b) (s : (V → ℝ) → Fin 3 → ℝ)
    (hs : Continuous s)
    (shift : ∀ (y : V → ℝ) (t : Fin 3 → ℝ), s (fun i ↦ y i + t (b i)) = s y + t)
    (slice : ∀ y ∈ U, y ∈ A ↔ s y = 0) :
    LocalModels.At x (Fin (Fintype.card V - 3) → ℝ) := by
  classical
  obtain ⟨a, ha⟩ := hb.hasRightInverse
  let R := (range a)ᶜ
  have hR : Fintype.card R = Fintype.card V - 3 := by
    rw [Fintype.card_compl_set, Set.card_range_of_injective ha.injective, Fintype.card_fin]
  let e : R ≃ Fin (Fintype.card V - 3) := Fintype.equivFinOfCardEq hR
  let f := fun (y : V → ℝ) (i : R) ↦ y i.val - y (a (b i.val))
  let ext := fun (w : R → ℝ) (i : V) ↦ if h : i ∈ R then w ⟨i, h⟩ else 0
  let g := fun (w : R → ℝ) (i : V) ↦ ext w i + (-s (ext w)) (b i)
  have hf : Continuous f := continuous_pi fun _ ↦
    (continuous_apply _).sub (continuous_apply _)
  have he : Continuous ext := by
    refine continuous_pi fun i ↦ ?_
    by_cases h : i ∈ R
    · simp only [ext, dite_eq_left h]
      exact continuous_apply _
    · simp only [ext, dite_eq_right h]
      exact continuous_const
  have hg : Continuous g := continuous_pi fun i ↦
    ((continuous_apply i).comp he).add ((continuous_apply (b i)).comp (hs.comp he).neg)
  have hz (w : R → ℝ) (j : Fin 3) : ext w (a j) = 0 :=
    dite_eq_right (show a j ∉ R from fun h ↦ h (mem_range_self j))
  have hxt (y : V → ℝ) (i : V) : ext (f y) i = y i - y (a (b i)) := by
    by_cases hi : i ∈ range a
    · obtain ⟨j, rfl⟩ := hi
      rw [hz, ha j, sub_self]
    · exact dite_eq_left (show i ∈ R from hi)
  refine LocalModels.At.change (chart_of_inverse x hu hx f g hf hg ?_ ?_ ?_)
    (_root_.Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) e)
  · intro y hy hyA
    have hr : ext (f y) = fun i ↦ y i + (fun j ↦ -y (a j)) (b i) := by
      funext i
      rw [hxt, sub_eq_add_neg]
    have hsy : s (ext (f y)) = fun j ↦ -y (a j) := by
      rw [hr, shift y (fun j ↦ -y (a j)), (slice y hy).mp hyA, zero_add]
    funext i
    simp only [g, Pi.neg_apply, hsy, neg_neg, hxt, sub_add_cancel]
  · intro w
    funext i
    change ext w i + (-s (ext w)) (b i) -
      (ext w (a (b i)) + (-s (ext w)) (b (a (b i)))) = w i
    rw [hz, ha, zero_add, add_sub_cancel_right]
    exact dite_eq_left i.property
  · intro w hw
    apply (slice _ hw).mpr
    exact (shift (ext w) (-s (ext w))).trans (add_neg_cancel _)

end TopologyByExample.CWTube
