/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PengWuPowers.Parameters

/-!
# Uniform approximation for cofinal row families

Use condensation in the parameter space and a countable thinning of the return-time
bounds in the uniform Kronecker theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology Filter TopologicalSpace
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.PengWuPowers

variable {n k : ℕ}

/-- Every final segment contains a whole tuple from the family. -/
def CofinalTuples (A : Set (Fin k → Ω)) : Prop :=
  ∀ γ, ∃ a ∈ A, ∀ i, γ < a i

/-- Condensation for parameters with values in an arbitrary second-countable space. -/
theorem condensation {Y : Type} [TopologicalSpace Y] [SecondCountableTopology Y]
    {A : Set (Fin k → Ω)} (ha : CofinalTuples A) (p : (Fin k → Ω) → Y) :
    ∃ a ∈ A, ∀ V ∈ 𝓝 (p a), ∀ γ, ∃ u ∈ A, p u ∈ V ∧ ∀ i, γ < u i := by
  unfold CofinalTuples at ha
  choose f hf hg using ha
  by_contra! h
  have hx (ξ : Ω) : ∃ V ∈ countableBasis Y, p (f ξ) ∈ V ∧
      ∃ γ, ∀ u ∈ A, p u ∈ V → ∃ i, u i ≤ γ := by
    obtain ⟨U, hu, γ, hγ⟩ := h _ (hf ξ)
    obtain ⟨V, hv, hx, hvu⟩ := (isBasis_countableBasis _).mem_nhds_iff.mp hu
    exact ⟨V, hv, hx, γ, fun u h' hu' ↦ hγ u h' (hvu hu')⟩
  choose V hv hV γ hγ using hx
  obtain ⟨_, _, hS⟩ := exists_not_bddAbove_fiber_of_mapsTo
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ)
    (f := V) (countable_countableBasis _) (fun ξ _ ↦ hv ξ)
  obtain ⟨ξ, hξ⟩ := nonempty_of_not_bddAbove hS
  obtain ⟨η, hη, hη'⟩ := not_bddAbove_iff.mp hS (γ ξ)
  have he : V ξ = V η := Eq.trans hξ.2 (Eq.symm hη.2)
  obtain ⟨i, hi⟩ := hγ ξ _ (hf η) (he.symm ▸ hV η)
  exact (hη'.trans (hg η i)).not_ge hi

private theorem kronecker {ι : Type} [Finite ι] {z : ι → UnitAddCircle}
    (hz : LinearIndependent ℤ z) {U : Set (ι → UnitAddCircle)} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ N : ℕ, ∀ u : ι → UnitAddCircle, ∃ m ≤ N, u + m • z ∈ U := by
  let := Fintype.ofFinite ι
  let e := Fintype.equivFin ι
  let W := (fun x : Fin (Fintype.card ι) → UnitAddCircle ↦ x ∘ e) ⁻¹' U
  have hw : IsOpen W := ho.preimage (Pi.continuous_precomp e)
  obtain ⟨x, hx⟩ := hu
  have hne : W.Nonempty := ⟨x ∘ e.symm, by simpa [W, Function.comp_def] using hx⟩
  obtain ⟨N, hN⟩ := uniformKronecker _ _ (hz.comp e.symm e.symm.injective) W hw hne
  refine ⟨N, fun u ↦ ?_⟩
  obtain ⟨m, hm, ht⟩ := hN (u ∘ e.symm)
  refine ⟨m, hm, ?_⟩
  have eq : (u ∘ e.symm + m • (z ∘ e.symm)) ∘ e = u + m • z := by
    funext i
    simp [Function.comp_def]
  exact eq ▸ (show (u ∘ e.symm + m • (z ∘ e.symm)) ∘ e ∈ U from ht)

/-- The orbit has a uniform bound on a cofinal subfamily. -/
theorem bounded_orbit {A : Set (Fin k → Ω)} (ha : CofinalTuples A)
    (hm : ∀ a ∈ A, StrictMono a) {U : Set (Fin k × Fin n → UnitAddCircle)} (ho : IsOpen U)
    (hu : U.Nonempty) :
    ∃ N : ℕ, ∃ A' ⊆ A, CofinalTuples A' ∧
      ∀ a ∈ A', ∀ u : Fin k × Fin n → UnitAddCircle, ∃ m ≤ N,
        u + m • (fun i ↦ (freq n (a i.1) i.2 : UnitAddCircle)) ∈ U := by
  unfold CofinalTuples at ha
  choose f hf hg using ha
  choose N hN using fun ξ ↦ kronecker (freq_independent (hm _ (hf ξ)).injective) ho hu
  obtain ⟨m, hs⟩ := exists_not_bddAbove_fiber
    (show ¬BddAbove (univ : Set Ω) from not_bddAbove_univ) N
  refine ⟨m, f '' (univ ∩ N ⁻¹' {m}), image_subset_iff.mpr (fun ξ _ ↦ hf ξ), ?_, ?_⟩
  · intro γ
    obtain ⟨ξ, hξ, hh⟩ := not_bddAbove_iff.mp hs γ
    exact ⟨f ξ, mem_image_of_mem _ hξ, fun i ↦ hh.trans (hg ξ i)⟩
  · rintro _ ⟨ξ, hξ, rfl⟩
    rw [← show N ξ = m from hξ.2]
    exact hN ξ

end TopologyByExample.PengWuPowers
