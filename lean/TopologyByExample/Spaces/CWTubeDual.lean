/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualSplit

/-!
# Combinatorial Alexander duality for acyclicity

Taking complements, with a sign determined by the ambient vertex order, identifies
augmented integral chains of the dual complex with relative cochains of the simplex
modulo the original complex. Exactness of the latter follows by splitting over the
integers. In particular the argument needs no change of coefficients.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWTube.Dual

open OrderHomologyR

variable {V : Type} [LinearOrder V] [Fintype V]

private def weight (s : Finset V) : ℤ :=
  ∏ i ∈ s, sign ℤ Finset.univ i

private theorem weight_sq (s : Finset V) : weight s * weight s = 1 := by
  simp only [weight, ← Finset.prod_mul_distrib, sign_mul_self, Finset.prod_const_one]

private theorem sign_compl (s : Finset V) (x : V) :
    sign ℤ s x * sign ℤ sᶜ x = sign ℤ Finset.univ x := by
  unfold sign
  rw [← pow_add, ← Finset.card_union_of_disjoint, ← Finset.filter_union, Finset.union_compl]
  have sub := @Finset.filter_subset V (· < x) (fun a ↦ Classical.propDecidable (a < x))
  exact Disjoint.mono (sub s) (sub sᶜ) disjoint_compl_right

private theorem weight_erase {s : Finset V} {i : V} (hi : i ∈ s) :
    sign ℤ s i * weight (s.erase i) = sign ℤ (s.erase i)ᶜ i * weight s := by
  have h := sign_compl (s.erase i) i
  rw [erase_sign hi, ite_eq_right (lt_irrefl i)] at h
  have hw : weight s = sign ℤ Finset.univ i * weight (s.erase i) :=
    (Finset.mul_prod_erase s (fun j ↦ sign ℤ Finset.univ j) hi).symm
  rw [hw, ← h]
  calc
    _ = sign ℤ s i * (sign ℤ (s.erase i)ᶜ i * sign ℤ (s.erase i)ᶜ i) *
        weight (s.erase i) := by rw [sign_mul_self, mul_one]
    _ = _ := by ring

/-- Signed complement, viewed as a pairing of two copies of the full augmented chains. -/
private def pairing : C V →ₗ[ℤ] C V →ₗ[ℤ] ℤ :=
  (Finsupp.linearCombination ℤ
    (fun t : Finset V ↦ weight tᶜ • (Finsupp.lapply tᶜ : C V →ₗ[ℤ] ℤ))).flip

private theorem pairing_e (x : C V) (t : Finset V) : pairing x (e t) = weight tᶜ * x tᶜ := by
  simp only [pairing, LinearMap.flip_apply, e, Finsupp.linearCombination_single,
    one_smul, LinearMap.smul_apply, Finsupp.lapply_apply, smul_eq_mul]

private theorem pairing_e_e (s t : Finset V) :
    pairing (e s) (e t) = if t = sᶜ then weight s else 0 := by
  rw [pairing_e]
  by_cases h : t = sᶜ
  · rw [ite_eq_left h, h, compl_compl, e, Finsupp.single_eq_same, mul_one]
  · have h' : tᶜ ≠ s := fun he ↦ h (by rw [← he, compl_compl])
    rw [ite_eq_right h, e, Finsupp.single_eq_of_ne h', mul_zero]

private theorem pairing_injective : Function.Injective (pairing (V := V)) := by
  intro x y h
  ext s
  have h' := DFunLike.congr_fun h (e sᶜ)
  rw [pairing_e, pairing_e, compl_compl] at h'
  have hz := congrArg (fun a ↦ weight s * a) h'
  simpa only [← mul_assoc, weight_sq, one_mul] using hz

private theorem pairing_surjective : Function.Surjective (pairing (V := V)) := by
  intro φ
  let x : C V := Finsupp.equivFunOnFinite.symm (fun s ↦ weight s * φ (e sᶜ))
  refine ⟨x, Finsupp.lhom_ext' fun t ↦ LinearMap.ext_ring ?_⟩
  change pairing x (e t) = φ (e t)
  rw [pairing_e]
  change weight tᶜ * (weight tᶜ * φ (e tᶜᶜ)) = φ (e t)
  rw [compl_compl, ← mul_assoc, weight_sq, one_mul]

private theorem erase_compl_iff {s t : Finset V} {i : V} (hs : i ∈ s) (ht : i ∈ t) :
    t = (s.erase i)ᶜ ↔ t.erase i = sᶜ := by
  constructor
  · intro h
    ext x
    by_cases hx : x = i
    · simp [hx, hs]
    · simp [h, hx]
  · intro h
    ext x
    by_cases hx : x = i
    · simp [hx, ht]
    · simpa [hx] using (Finset.ext_iff.mp h x)

private theorem pairing_d_single (s t : Finset V) :
    pairing (d (e s)) (e t) = pairing (e s) (d (e t)) := by
  simp only [d_e, map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, smul_eq_mul,
    pairing_e_e]
  have hl (i) (hi : i ∈ s) (hn : i ∉ s ∩ t) :
      sign ℤ s i * (if t = (s.erase i)ᶜ then weight (s.erase i) else 0) = 0 := by
    rw [ite_eq_right (fun h ↦ hn (Finset.mem_inter.mpr ⟨hi, by simp [h]⟩)), mul_zero]
  have hr (i) (hi : i ∈ t) (hn : i ∉ s ∩ t) :
      sign ℤ t i * (if t.erase i = sᶜ then weight s else 0) = 0 := by
    have hne : t.erase i ≠ sᶜ := by
      intro h
      have hs : i ∈ s := by
        by_contra his
        have hmem := Finset.mem_compl.mpr his
        rw [← h] at hmem
        exact Finset.notMem_erase _ _ hmem
      exact hn (Finset.mem_inter.mpr ⟨hs, hi⟩)
    rw [ite_eq_right hne, mul_zero]
  rw [← Finset.sum_subset (show s ∩ t ⊆ s from Finset.inter_subset_left) hl,
    ← Finset.sum_subset (show s ∩ t ⊆ t from Finset.inter_subset_right) hr]
  refine Finset.sum_congr rfl fun i hi ↦ ?_
  obtain ⟨hs, ht⟩ := Finset.mem_inter.mp hi
  by_cases h : t = (s.erase i)ᶜ
  · rw [ite_eq_left h, ite_eq_left ((erase_compl_iff hs ht).mp h), h, weight_erase hs]
  · rw [ite_eq_right h, ite_eq_right (mt (erase_compl_iff hs ht).mpr h), mul_zero, mul_zero]

private theorem pairing_d (x y : C V) : pairing (d x) y = pairing x (d y) := by
  rw [← sum_e x, ← sum_e y]
  simp only [map_sum, LinearMap.sum_apply, map_smul, LinearMap.smul_apply, pairing_d_single]

private theorem supported_dual_iff (K : Complex V) (x : C V) :
    x ∈ supported (simplices K.dual) ↔ ∀ y ∈ supported (simplices K), pairing x y = 0 := by
  constructor
  · intro hx y hy
    refine supported_ext (f := pairing x) (g := 0) ?_ hy
    intro t ht
    have hz : x tᶜ = 0 := by
      by_contra hne
      have hn := hx tᶜ hne
      change ¬K.face (↑tᶜ : Set V)ᶜ at hn
      rw [Finset.coe_compl, compl_compl] at hn
      exact hn ht
    rw [pairing_e, hz, mul_zero, LinearMap.zero_apply]
  · intro h s hs
    change ¬K.face (↑s : Set V)ᶜ
    intro hf
    have ht : simplices K sᶜ := by rw [simplices, Finset.coe_compl]; exact hf
    have hx := h (e sᶜ) (e_mem ht)
    rw [pairing_e, compl_compl] at hx
    apply hs
    simpa only [← mul_assoc, weight_sq, one_mul, mul_zero] using
      congrArg (fun a ↦ weight s * a) hx

omit [Fintype V] in
/-- An acyclic simplicial complex on a nonempty finite vertex set has acyclic Alexander dual. -/
theorem exact_dual [Finite V] [Nonempty V] (K : Complex V) (h : Exact (simplices K)) :
    Exact (simplices K.dual) := by
  let := Fintype.ofFinite V
  intro x hx hz
  have hφ (y) : pairing x (d y) = 0 := by rw [← pairing_d, hz, map_zero, LinearMap.zero_apply]
  obtain ⟨ψ, hp, hr⟩ := relative_primitive (lower_simplices K) h (pairing x) hφ
    ((supported_dual_iff K x).mp hx)
  obtain ⟨y, rfl⟩ := pairing_surjective ψ
  refine ⟨y, (supported_dual_iff K y).mpr hr, pairing_injective ?_⟩
  exact LinearMap.ext fun z ↦ (pairing_d y z).trans (hp z)

end TopologyByExample.CWTube.Dual
