/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import TopologyByExample.Theorems.CpInterpolation
import TopologyByExample.OpenProblems.Resolved.CpRealSupport

/-!
# Making the image of a cover dense in a power of the line

Choose one distinguished point and two further coordinates per cover member.
On the hyperplane where the distinguished value vanishes, the image records
just the cozero functions of the cover. Off it, use one auxiliary coordinate
to switch off each cozero function and the other to prescribe any output.
Only finitely many switches and prescribed values are needed at a time.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Resolved.CpImage

variable {X : Type} [TopologicalSpace X]

/-- Allocate a distinguished point and two disjoint families of test points. -/
public theorem coordinates (X : Type) [Infinite X] : Nonempty (Option (X ⊕ X) ≃ X) := by
  have h : ℵ₀ ≤ #X := aleph0_le_mk X
  apply Cardinal.eq.mp
  rw [mk_option, mk_sum, lift_id, add_eq_self h, add_one_eq h]

variable (e : Option (X ⊕ X) ≃ X) (w : X → C(CpSpace X, ℝ))

/-- The extra output records the value at the distinguished point. -/
def encode (f : CpSpace X) : Option X → ℝ
  | none => f.val (e none)
  | some i =>
    (1 - f.val (e none) * f.val (e (some (.inl i)))) * w i f +
    f.val (e none) * f.val (e (some (.inr i)))

private theorem cont : Continuous (encode e w) := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  have ev (x : X) : Continuous (fun f : CpSpace X ↦ f.val x) :=
    (continuous_apply x).comp hi.continuous
  refine continuous_pi fun j ↦ ?_
  cases j with
  | none => exact ev _
  | some i =>
    exact ((continuous_const.sub ((ev _).mul (ev _))).mul (w i).continuous).add
      ((ev _).mul (ev _))

private theorem dense [T35Space X] : DenseRange (encode e w) := by
  classical
  intro z
  refine mem_closure_iff.mpr fun U ho hu ↦ ?_
  obtain ⟨F, V, hV, hsub⟩ := isOpen_pi_iff.mp ho z hu
  have hn : ∃ t : ℝ, t ≠ 0 ∧ (none ∈ F → t ∈ V none) := by
    by_cases h : none ∈ F
    · obtain ⟨hv, hz⟩ := hV none h
      obtain ⟨t, ht, htV⟩ := (dense_compl_singleton (0 : ℝ)).exists_mem_open hv ⟨_, hz⟩
      exact ⟨t, ht, fun _ ↦ htV⟩
    exact ⟨1, one_ne_zero, fun h' ↦ (h h').elim⟩
  obtain ⟨t, ht, h0⟩ := hn
  let D := some ⁻¹' (F : Set (Option X))
  have hd : D.Finite := F.finite_toSet.preimage (Option.some_injective X).injOn
  let S := insert none ((fun i : X ↦ some (Sum.inl i : X ⊕ X)) '' D ∪
    (fun i : X ↦ some (Sum.inr i : X ⊕ X)) '' D)
  have hs : S.Finite := ((hd.image _).union (hd.image _)).insert _
  let values : Option (X ⊕ X) → ℝ
    | none => t
    | some (.inl _) => t⁻¹
    | some (.inr i) => z (some i) / t
  obtain ⟨g, hg, -⟩ := PointwiseFunctionSpace.exists_interpolant_on
    (hs.image e) (values ∘ e.symm) 0 isOpen_univ (subset_univ _)
  let f : CpSpace X := ⟨g.toFun, g.toContinuousMap.continuous⟩
  have hf (j : Option (X ⊕ X)) (hj : j ∈ S) : f.val (e j) = values j := by
    exact (hg _ (mem_image_of_mem e hj)).trans (by rw [Function.comp_apply, e.symm_apply_apply])
  have he : f.val (e none) = t := hf _ (mem_insert _ _)
  refine ⟨encode e w f, hsub ?_, mem_range_self f⟩
  rintro (_ | i) hi
  · rw [encode, he]
    exact h0 hi
  · have hl : f.val (e (some (.inl i))) = t⁻¹ :=
      hf _ (.inr (.inl ⟨i, hi, rfl⟩))
    have hr : f.val (e (some (.inr i))) = z (some i) / t :=
      hf _ (.inr (.inr ⟨i, hi, rfl⟩))
    rw [encode, he, hl, hr, mul_inv_cancel₀ ht, sub_self, zero_mul, zero_add,
      mul_div_cancel₀ _ ht]
    exact (hV _ hi).2

/-- Recording a cover without a countable subcover produces a continuous
Tychonoff image which fails to be realcompact. -/
public theorem obstruction [T35Space X]
    (hw : ∀ f : CpSpace X, f.val (e none) = 0 → ∃ i, w i f ≠ 0)
    (miss : ∀ D : Set X, D.Countable → ∃ f : CpSpace X, f.val (e none) = 0 ∧
      ∀ i ∈ D, w i f = 0)
    (hall : ∀ (Y : Type) [TopologicalSpace Y] (f : CpSpace X → Y),
      T35Space Y → Continuous f → Function.Surjective f → RealcompactSpace Y) : False := by
  let Y := range (encode e w)
  have : RealcompactSpace Y := hall Y (rangeFactorization (encode e w))
    inferInstance (cont e w).rangeFactorization rangeFactorization_surjective
  let J (_ : Option X) : Set ℝ := univ
  let p (v : ∀ j, J j) (j : Option X) := (v j).val
  let i (y : Y) (j : Option X) : J j := ⟨y.val j, trivial⟩
  have hp : IsEmbedding p := IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal
  have hi : IsDenseInducing i := by
    refine ⟨hp.isInducing.of_comp_iff.mp IsInducing.subtypeVal, fun v ↦ ?_⟩
    rw [hp.isInducing.closure_eq_preimage_closure_image, ← range_comp]
    exact (dense e w).denseRange_subtypeVal (p v)
  obtain ⟨y, hy⟩ := CpReal.interpolate hi (fun _ ↦ ⟨0, trivial⟩) fun D hD ↦ by
    obtain ⟨f, hf, hzero⟩ := miss _ (hD.preimage (Option.some_injective X))
    refine ⟨⟨encode e w f, mem_range_self f⟩, fun j hj ↦ Subtype.ext ?_⟩
    change encode e w f j = 0
    cases j with
    | none => exact hf
    | some x => simp [encode, hf, hzero x hj]
  obtain ⟨y, f, rfl⟩ := y
  have hzero (j : Option X) : encode e w f j = 0 := congrFun (congrArg p hy) j
  have ht : f.val (e none) = 0 := hzero none
  obtain ⟨x, hx⟩ := hw f ht
  exact hx (by simpa only [encode, ht, zero_mul, sub_zero, one_mul, add_zero] using hzero (some x))

end TopologyByExample.OpenProblems.Resolved.CpImage
