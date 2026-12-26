/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.BlowProj
public import TopologyByExample.OpenProblems.Resolved.BlowMV

/-!
# The homology of complex projective spaces

By induction on the dimension, the homology of complex projective space with coefficients in
a commutative ring is the ring in the even degrees up to twice the dimension and vanishes in
the other degrees.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction
of Deklan Webster.
-/

public section

open Set Topology Metric Projectivization
open scoped LinearAlgebra.Projectivization

namespace TopologyByExample.OpenProblems.Resolved.BlowUp

/-- The affine chart meets the complement of its origin in a punctured coordinate space. -/
noncomputable def chartInter (m : ℕ) : (({origin (m + 1)}ᶜ ∩ affineSet 0 : Set (CP (m + 1)))) ≃ₜ
    ({0}ᶜ : Set (E (m + 1))) := by
  let h := affineHomeo (n := m + 1) 0
  have h0 (v : E (m + 1)) : (h v).val = origin (m + 1) ↔ v = 0 := by
    have e : insertOne 0 v = vec 1 v := by
      funext i
      cases i using Fin.cases <;> simp [insertOne]
    change mk ℂ (insertOne 0 v) _ = _ ↔ _
    rw [mk_eq_origin, e]
    rfl
  exact
    { toFun := fun y ↦ ⟨h.symm ⟨y.val, y.property.2⟩, fun e ↦ y.property.1 (by
        have := (h0 _).mpr e
        rwa [h.apply_symm_apply] at this)⟩
      invFun := fun v ↦ ⟨(h v.val).val, fun e ↦ v.property ((h0 _).mp e), (h v.val).property⟩
      left_inv := fun y ↦ by
        have e := congrArg Subtype.val (h.apply_symm_apply ⟨y.val, y.property.2⟩)
        exact Subtype.ext e
      right_inv := fun v ↦ Subtype.ext (h.symm_apply_apply _)
      continuous_toFun :=
        (h.symm.continuous.comp (continuous_subtypeVal.subtype_mk _)).subtype_mk _
      continuous_invFun := (continuous_subtypeVal.comp
        (h.continuous.comp continuous_subtypeVal)).subtype_mk _ }

/-- The intersection is a homotopy sphere. -/
noncomputable def interEquiv (m : ℕ) : ContinuousMap.HomotopyEquiv
    (({origin (m + 1)}ᶜ ∩ affineSet 0 : Set (CP (m + 1)))) (EuclSphere (2 * m + 1)) :=
  (chartInter m).toHomotopyEquiv.trans
    ((puncturedEquiv (m + 1)).trans (roundSphere m).toHomotopyEquiv)

theorem cover_projective (m : ℕ) :
    ({origin (m + 1)}ᶜ ∪ affineSet 0 : Set (CP (m + 1))) = univ := by
  refine eq_univ_of_forall fun y ↦ ?_
  by_cases h : y = origin (m + 1)
  · refine Or.inr (h.symm ▸ (mk_mem_affineSet _).mpr ?_)
    exact one_ne_zero
  · exact Or.inl h

instance contractible_affine (n : ℕ) (i : Fin (n + 1)) :
    ContractibleSpace (affineSet i : Set (CP n)) :=
  (affineHomeo i).symm.contractibleSpace

variable (R : Type) [CommRing R]

/-- The homology of projective space in the degrees where it vanishes and where it does not. -/
theorem homology_projective (n : ℕ) :
    (∀ j, 1 ≤ j → (Odd j ∨ 2 * n < j) → Subsingleton (SingularHomology R (CP n) j)) ∧
      ∀ i, 1 ≤ i → i ≤ n → Nonempty (SingularHomology R (CP n) (2 * i) ≃ₗ[R] R) := by
  induction n with
  | zero =>
    refine ⟨fun j hj _ ↦ ?_, fun i h1 h2 ↦ by omega⟩
    have : Subsingleton (CP 0) := by
      refine ⟨fun x y ↦ ?_⟩
      induction x using Projectivization.ind with
      | h v hv =>
      induction y using Projectivization.ind with
      | h w hw =>
      have hw0 : w 0 ≠ 0 := fun h ↦ hw (funext fun i ↦ by
        rw [Subsingleton.elim (α := Fin 1) i 0, h]; rfl)
      refine (mk_eq_mk_iff' ℂ _ _ _ _).mpr ⟨v 0 / w 0, funext fun i ↦ ?_⟩
      rw [Subsingleton.elim (α := Fin 1) i 0, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hw0]
    exact totallyDisconnected_singularHomology_subsingleton R hj
  | succ m ih =>
    have hu : IsOpen ({origin (m + 1)}ᶜ : Set (CP (m + 1))) :=
      isClosed_singleton.isOpen_compl
    have hv : IsOpen (affineSet 0 : Set (CP (m + 1))) := isOpen_affineSet 0
    have hc := cover_projective m
    have hV (j : ℕ) (hj : 1 ≤ j) :
        Subsingleton (SingularHomology R (affineSet 0 : Set (CP (m + 1))) j) :=
      contractible_singularHomology_subsingleton R hj
    let eU (j : ℕ) := homotopyEquivSingularHomologyEquiv R (hyperplaneEquiv m) j
    have hU (j : ℕ) (hj : 1 ≤ j) (h : Odd j ∨ 2 * m < j) :
        Subsingleton (SingularHomology R ({origin (m + 1)}ᶜ : Set (CP (m + 1))) j) := by
      have := ih.1 j hj h
      exact (eU j).toEquiv.subsingleton
    let eI (j : ℕ) := homotopyEquivSingularHomologyEquiv R (interEquiv m) j
    have hI (j : ℕ) (hj : 1 ≤ j) (h : j ≠ 2 * m + 1) : Subsingleton (SingularHomology R
        ({origin (m + 1)}ᶜ ∩ affineSet 0 : Set (CP (m + 1))) j) := by
      have := singularHomology_euclSphere_subsingleton R (2 * m + 1) (by omega) j (by omega) h
      exact (eI j).toEquiv.subsingleton
    have : PathConnectedSpace ({origin (m + 1)}ᶜ ∩ affineSet 0 : Set (CP (m + 1))) := by
      have := euclSphere_pathConnected (2 * m)
      exact pathConnectedSpace_of_homotopyEquiv (interEquiv m)
    have hin (j : ℕ) (h : j ≠ 2 * m + 1) : Function.Injective
        (mayerVietorisIn R ({origin (m + 1)}ᶜ : Set (CP (m + 1))) (affineSet 0) j) := by
      rcases Nat.eq_zero_or_pos j with rfl | hj
      · exact in_injective_of_connected R
      · have := hI j hj h
        exact in_injective_of_subsingleton R j
    have sum (j : ℕ) (h1 : j ≠ 2 * m + 1) (h2 : j + 1 ≠ 2 * m + 1) :
        Nonempty (SingularHomology R (CP m) (j + 1) ≃ₗ[R]
          SingularHomology R (CP (m + 1)) (j + 1)) := by
      have := hI (j + 1) (by omega) h2
      have := hV (j + 1) (by omega)
      let e := outEquiv R hu hv hc j (hin j h1)
      let : Unique (SingularHomology R (affineSet 0 : Set (CP (m + 1))) (j + 1)) :=
        ⟨⟨0⟩, fun _ ↦ Subsingleton.elim _ _⟩
      exact ⟨((eU (j + 1)).symm.trans (LinearEquiv.prodUnique
        (M₂ := SingularHomology R (affineSet 0 : Set (CP (m + 1))) (j + 1))).symm).trans e⟩
    have top : Nonempty (SingularHomology R (CP (m + 1)) (2 * m + 1 + 1) ≃ₗ[R] R) := by
      have a1 := hU (2 * m + 1) (by omega) (Or.inr (by omega))
      have a2 := hU (2 * m + 1 + 1) (by omega) (Or.inr (by omega))
      have a3 := hV (2 * m + 1) (by omega)
      have a4 := hV (2 * m + 1 + 1) (by omega)
      let bd := mayerVietorisBoundary R hu hv hc (2 * m + 1)
      have h1 : Function.Bijective bd := by
        constructor
        · rw [injective_iff_map_eq_zero]
          intro z hz
          obtain ⟨x, hx⟩ := (mayerVietoris_exact_right R hu hv hc _ z).mp hz
          rw [Subsingleton.elim x 0, map_zero] at hx
          exact hx.symm
        · exact fun z ↦ (mayerVietoris_exact_left R hu hv hc _ z).mp (Subsingleton.elim _ _)
      exact ⟨((LinearEquiv.ofBijective bd h1).trans (eI _)).trans
        (singularHomologyEuclSphereTopEquiv R (2 * m + 1) (by omega))⟩
    constructor
    · intro j hj h
      obtain ⟨j, rfl⟩ := Nat.exists_eq_add_of_le' hj
      by_cases h1 : j + 1 = 2 * m + 1
      · have a1 := hU (j + 1) hj (Or.inl ⟨m, h1⟩)
        have a2 := hV (j + 1) hj
        exact (out_surjective R hu hv hc j (hin j (by omega))).subsingleton
      · have h2 : j ≠ 2 * m + 1 := by
          rintro rfl
          rcases h with ⟨k, hk⟩ | h
          · omega
          · omega
        obtain ⟨e⟩ := sum j h2 h1
        have := ih.1 (j + 1) hj (h.imp_right (by omega))
        exact e.symm.toEquiv.subsingleton
    · intro i h1 h2
      rcases h2.lt_or_eq with h | rfl
      · obtain ⟨e⟩ := sum (2 * i - 1) (by omega) (by omega)
        obtain ⟨e'⟩ := ih.2 i h1 (by omega)
        rw [show 2 * i = 2 * i - 1 + 1 by omega] at e' ⊢
        exact ⟨e.symm.trans e'⟩
      · exact top

end TopologyByExample.OpenProblems.Resolved.BlowUp
