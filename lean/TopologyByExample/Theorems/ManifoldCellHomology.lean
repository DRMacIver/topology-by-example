/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWConnectedSumPositiveHomology
public import TopologyByExample.Theorems.ManifoldPunctured
import TopologyByExample.Theorems.MayerVietorisSplitting
import TopologyByExample.Spaces.CWManifoldBase
import Mathlib.LinearAlgebra.FiniteDimensional.Basic

/-!
# Removing a disk when top homology is nonzero

A punctured manifold loses its top homology. If the original top group
over a field was nonzero, the Mayer–Vietoris boundary for the puncture
therefore hits the entire local line. Removing the open disk preserves
all other positive homology groups.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.CWComplexes.CellAttach

open LocalModels CWManifolds CWConnectedSum

variable {X : Type} [TopologicalSpace X] {A : Set X} {d : ℕ}
  (a : CellAttach X A (d + 1)) (hd : 1 ≤ d)

private def punctureSphere :
    ContinuousMap.HomotopyEquiv ({a.center}ᶜ ∩ Aᶜ : Set X) (EuclSphere d) :=
  a.interHomeomorphPuncturedBall.toHomotopyEquiv.trans
    ((puncturedBallHomotopyEquivSphere d).trans (piSphereHomeomorphEuclSphere d).toHomotopyEquiv)

include hd in
private theorem inter_vanish (R : Type) [CommRing R] (j : ℕ) (hj : 1 ≤ j) (hn : j ≠ d) :
    Subsingleton (SingularHomology R ({a.center}ᶜ ∩ Aᶜ : Set X) j) := by
  have := singularHomology_euclSphere_subsingleton R d hd j (by omega) hn
  exact (homotopyEquivSingularHomologyEquiv R a.punctureSphere j).toEquiv.subsingleton

variable [T2Space X]

include a hd in
/-- Deleting an open cell of dimension at least two preserves surjectivity
on positive homology in every degree other than the cell dimension. -/
theorem surjective_of_ne (R : Type) [CommRing R] (j : ℕ) (hj : 1 ≤ j) (hn : j ≠ d + 1) :
    Surjective (singularHomologyMap R (mvInclUToX A) j) := by
  have := a.openCell_contractible
  have hs : Subsingleton (SingularHomology R (Aᶜ : Set X) j) :=
    contractible_singularHomology_subsingleton R hj
  have hu : IsOpen ({a.center}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hv := a.isClosed_A.isOpen_compl
  have h : Surjective (mayerVietorisOut R ({a.center}ᶜ : Set X) Aᶜ j) := by
    obtain _ | j := j
    · omega
    cases j with
    | zero =>
      have : PathConnectedSpace (EuclSphere d) := by
        obtain _ | d := d
        · omega
        · exact euclSphere_pathConnected d
      have := pathConnectedSpace_of_homotopyEquiv a.punctureSphere
      exact mayerVietorisOut_one_surjective_of_pathConnected_inter R hu hv (cover_cell a)
    | succ j =>
      have := a.inter_vanish hd R (j + 1) (by omega) (by omega)
      exact mayerVietorisOut_surjective_of_subsingleton_inter R hu hv (cover_cell a) _
  let e := a.puncturedHomotopyEquiv.symm
  change Surjective (singularHomologyMap R ((mvInclUToX {a.center}ᶜ).comp e.toFun) j)
  rw [singularHomologyMap_comp]
  intro z
  obtain ⟨⟨u, v⟩, rfl⟩ := h z
  obtain ⟨w, rfl⟩ := (homotopyEquivSingularHomologyEquiv R e j).surjective u
  refine ⟨w, ?_⟩
  rw [mayerVietorisOut_apply, hs.elim v 0, map_zero, add_zero]
  rfl

variable [PreconnectedSpace X] (F : Type) [Field F]
  (h : ∀ x : X, At x (Fin (d + 1) → ℝ))

include a hd h in
/-- The disk exterior has zero top homology. -/
theorem exterior_top : Subsingleton (SingularHomology F A (d + 1)) := by
  have := Fundamental.punctured_top F hd h a.center
  exact (homotopyEquivSingularHomologyEquiv F a.puncturedHomotopyEquiv.symm
    (d + 1)).toEquiv.subsingleton

variable [Nontrivial (SingularHomology F X (d + 1))]

include hd h in
private theorem boundary_onto (j : ℕ) (hj : 1 ≤ j) :
    Surjective (mayerVietorisBoundary F isClosed_singleton.isOpen_compl
      a.isClosed_A.isOpen_compl (cover_cell a) j) := by
  by_cases hn : j = d
  · subst j
    have hu : IsOpen ({a.center}ᶜ : Set X) := isClosed_singleton.isOpen_compl
    have hv := a.isClosed_A.isOpen_compl
    have := a.openCell_contractible
    have : Subsingleton (SingularHomology F (Aᶜ : Set X) (d + 1)) :=
      contractible_singularHomology_subsingleton F d.succ_pos
    have := Fundamental.punctured_top F hd h a.center
    let e := (homotopyEquivSingularHomologyEquiv F a.punctureSphere d).trans
      (singularHomologyEuclSphereTopEquiv F d hd)
    refine surjective_of_ne_zero_of_finrank_eq_one (e.finrank_eq.trans (Module.finrank_self F)) ?_
    intro he
    obtain ⟨z, hz⟩ := exists_ne (0 : SingularHomology F X (d + 1))
    obtain ⟨w, rfl⟩ := (mayerVietoris_exact_right F hu hv (cover_cell a) d z).mp
      (by rw [he]; rfl)
    exact hz (by rw [Subsingleton.elim w 0, map_zero])
  · have := a.inter_vanish hd F j hj hn
    exact fun y ↦ ⟨0, Subsingleton.elim _ _⟩

include a hd h in
/-- Nonzero manifold top homology implies that the disk exterior
injects on all positive homology groups. -/
theorem injective_of_top (j : ℕ) (hj : 1 ≤ j) :
    Injective (singularHomologyMap F (mvInclUToX A) j) := by
  have hu : IsOpen ({a.center}ᶜ : Set X) := isClosed_singleton.isOpen_compl
  have hv := a.isClosed_A.isOpen_compl
  have hi : Injective (mayerVietorisOut F ({a.center}ᶜ : Set X) Aᶜ j) := by
    rw [injective_iff_map_eq_zero]
    intro z hz
    obtain ⟨u, rfl⟩ := (mayerVietoris_exact_mid F hu hv (cover_cell a) j z).mp hz
    exact (mayerVietoris_exact_left F hu hv (cover_cell a) j u).mpr
      (a.boundary_onto hd F h j hj u)
  let e := a.puncturedHomotopyEquiv.symm
  change Injective (singularHomologyMap F ((mvInclUToX {a.center}ᶜ).comp e.toFun) j)
  rw [singularHomologyMap_comp]
  intro x y he
  let f := homotopyEquivSingularHomologyEquiv F e j
  refine f.injective (congrArg Prod.fst (hi (a₁ := (f x, 0)) (a₂ := (f y, 0)) ?_))
  rw [mayerVietorisOut_apply, mayerVietorisOut_apply, map_zero, add_zero, add_zero]
  exact he

include a hd h in
/-- Inclusion of the exterior splits on positive homology over the field. -/
theorem splits_of_top : SplitsPositiveHomology F A := by
  intro j
  let f := (singularHomologyMap F (mvInclUToX A) (j + 1)).hom
  obtain ⟨r, hr⟩ := f.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.mpr (a.injective_of_top hd F h (j + 1) j.succ_pos))
  exact ⟨r, fun x ↦ DFunLike.congr_fun hr x⟩

end TopologyByExample.CWComplexes.CellAttach
