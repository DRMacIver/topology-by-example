/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Attaching a four-cell to a two-sphere

Cover the space by the complement of the centre of the cell and the open cell.
The first set retracts onto the original sphere, and the intersection has the homotopy
type of a three-sphere. The Mayer–Vietoris sequence both computes the rational
homology and identifies the inclusion of the original sphere on second homology.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

public section

open Set Function TopologicalSpace TopologyByExample.CWComplexes

namespace TopologyByExample.ComplexPlane

variable {Y : Type} [TopologicalSpace Y]

private theorem mv_surjective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) [PathConnectedSpace (U ∩ V : Set Y)] (n : ℕ)
    (hn : n ≠ 0 → Subsingleton (SingularHomology ℚ (U ∩ V : Set Y) n)) :
    Surjective (mayerVietorisOut ℚ U V (n + 1)) := by
  intro z
  apply (mayerVietoris_exact_right ℚ hu hv hc n z).mp
  by_cases h : n = 0
  · subst n
    have hz := (mayerVietoris_exact_left ℚ hu hv hc 0
      (mayerVietorisBoundary ℚ hu hv hc 0 z)).mpr ⟨z, rfl⟩
    have hf := congrArg Prod.fst hz
    rw [mayerVietorisIn_apply, Prod.fst_zero] at hf
    have ha := congrArg (singularHomologyZeroAug ℚ U) hf
    simp only [singularHomologyZeroAug_naturality, map_zero] at ha
    apply (pathConnectedSingularHomologyZeroEquiv ℚ).injective
    rw [pathConnectedSingularHomologyZeroEquiv_apply, map_zero, ha]
  · have := hn h
    exact Subsingleton.elim _ _

private theorem mv_boundary_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology ℚ U n)] [Subsingleton (SingularHomology ℚ V n)]
    [Subsingleton (SingularHomology ℚ U (n + 1))] [Subsingleton (SingularHomology ℚ V (n + 1))] :
    Bijective (mayerVietorisBoundary ℚ hu hv hc n) := by
  constructor
  · rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨x, hx⟩ := (mayerVietoris_exact_right ℚ hu hv hc n z).mp hz
    rw [Subsingleton.elim x 0, map_zero] at hx
    exact hx.symm
  · exact fun z ↦ (mayerVietoris_exact_left ℚ hu hv hc n z).mp (Subsingleton.elim _ _)

private theorem mv_inclusion_bijective {U V : Set Y} (hu : IsOpen U) (hv : IsOpen V)
    (hc : U ∪ V = univ) (n : ℕ)
    [Subsingleton (SingularHomology ℚ V n)] [Subsingleton (SingularHomology ℚ (U ∩ V : Set Y) n)]
    (hs : Surjective (mayerVietorisOut ℚ U V n)) :
    Bijective (singularHomologyMap ℚ (mvInclUToX U) n) := by
  constructor
  · have hi : Injective (mayerVietorisOut ℚ U V n) := by
      rw [injective_iff_map_eq_zero]
      intro z hz
      obtain ⟨x, hx⟩ := (mayerVietoris_exact_mid ℚ hu hv hc n z).mp hz
      rw [Subsingleton.elim x 0, map_zero] at hx
      exact hx.symm
    intro x y hxy
    have h : mayerVietorisOut ℚ U V n (x, 0) = mayerVietorisOut ℚ U V n (y, 0) := by
      rw [mayerVietorisOut_apply, mayerVietorisOut_apply, hxy]
    exact congrArg Prod.fst (hi h)
  · intro z
    obtain ⟨⟨x, y⟩, hxy⟩ := hs z
    rw [mayerVietorisOut_apply, Subsingleton.elim y 0, map_zero, add_zero] at hxy
    exact ⟨x, hxy⟩

/-- A four-cell attached to a two-sphere preserves second homology by inclusion
and adds a single generator in degree four. -/
theorem attach_homology [T2Space Y] {A : Set Y} (a : CellAttach Y A 4) (e : A ≃ₜ EuclSphere 2) :
    Bijective (singularHomologyMap ℚ (mvInclUToX A) 2) ∧
      Module.finrank ℚ (SingularHomology ℚ Y 2) = 1 ∧
      Module.finrank ℚ (SingularHomology ℚ Y 4) = 1 ∧
      ∀ n : ℕ, n ≠ 0 → n ≠ 2 → n ≠ 4 → Subsingleton (SingularHomology ℚ Y n) := by
  let U : Set Y := {a.center}ᶜ
  let V : Set Y := Aᶜ
  have hu : IsOpen U := isClosed_singleton.isOpen_compl
  have hv : IsOpen V := a.isClosed_A.isOpen_compl
  have hc : U ∪ V = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases h : x = a.center
    · exact Or.inr (h.symm ▸ a.center_mem_compl)
    · exact Or.inl h
  let eu := a.puncturedHomotopyEquiv.trans e.toHomotopyEquiv
  let ei : ContinuousMap.HomotopyEquiv (U ∩ V : Set Y) (EuclSphere 3) :=
    a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
      ((puncturedBallHomotopyEquivSphere 3).trans (piSphereHomeomorphEuclSphere 3).toHomotopyEquiv)
  have := euclSphere_pathConnected 2
  have := pathConnectedSpace_of_homotopyEquiv ei
  have : ContractibleSpace V := a.openCell_contractible
  have hzU (n : ℕ) (h0 : n ≠ 0) (h2 : n ≠ 2) : Subsingleton (SingularHomology ℚ U n) := by
    have := singularHomology_euclSphere_subsingleton ℚ 2 (by decide) n h0 h2
    exact (homotopyEquivSingularHomologyEquiv ℚ eu n).toEquiv.subsingleton
  have hzV (n : ℕ) : Subsingleton (SingularHomology ℚ V (n + 1)) :=
    contractible_singularHomology_subsingleton ℚ (Nat.succ_pos n)
  have hzI (n : ℕ) (h0 : n ≠ 0) (h3 : n ≠ 3) :
      Subsingleton (SingularHomology ℚ (U ∩ V : Set Y) n) := by
    have := singularHomology_euclSphere_subsingleton ℚ 3 (by decide) n h0 h3
    exact (homotopyEquivSingularHomologyEquiv ℚ ei n).toEquiv.subsingleton
  have hs (n : ℕ) (h3 : n ≠ 3) : Surjective (mayerVietorisOut ℚ U V (n + 1)) :=
    mv_surjective hu hv hc n fun h0 ↦ hzI n h0 h3
  have hb : Bijective (singularHomologyMap ℚ (mvInclUToX A) 2) := by
    have := hzI 2 (by decide) (by decide)
    have := hzV 1
    have h := mv_inclusion_bijective hu hv hc 2 (hs 1 (by decide))
    have he : mvInclUToX A = (mvInclUToX U).comp a.puncturedHomotopyEquiv.invFun := by
      ext x
      rfl
    rw [he, singularHomologyMap_comp]
    exact h.comp (homotopyEquivSingularHomologyEquiv ℚ a.puncturedHomotopyEquiv 2).symm.bijective
  refine ⟨hb, ?_, ?_, ?_⟩
  · let f := LinearEquiv.ofBijective (singularHomologyMap ℚ (mvInclUToX A) 2).hom hb
    rw [← f.finrank_eq, (Homeomorph.singularHomologyEquiv ℚ e 2).finrank_eq,
      (singularHomologyEuclSphereTopEquiv ℚ 2 (by decide)).finrank_eq, Module.finrank_self]
  · have := hzU 3 (by decide) (by decide)
    have := hzU 4 (by decide) (by decide)
    have := hzV 2
    have := hzV 3
    let f := LinearEquiv.ofBijective _ (mv_boundary_bijective hu hv hc 3)
    rw [f.finrank_eq, (homotopyEquivSingularHomologyEquiv ℚ ei 3).finrank_eq,
      (singularHomologyEuclSphereTopEquiv ℚ 3 (by decide)).finrank_eq, Module.finrank_self]
  · rintro (_ | n) h0 h2 h4
    · exact (h0 rfl).elim
    have := hzU (n + 1) h0 h2
    have := hzV n
    exact (hs n (by omega)).subsingleton

end TopologyByExample.ComplexPlane
