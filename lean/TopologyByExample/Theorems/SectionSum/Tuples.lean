/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SectionSum.Symmetry
public import TopologyByExample.Theorems.SectionSum.Closed

/-!
# Interpolation of finite tuples by homeomorphisms of marked sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SectionSum

noncomputable section

variable {K : Type} [TopologicalSpace K] {p : Ultrafilter ℕ} {a : ℕ → K}

variable [T2Space K] [ZeroDimensionalSpace K] [HomogeneousSpace K]

theorem strongly_local (hp : (p : Filter ℕ) ≤ cofinite) :
    StronglyLocallyHomogeneousSpace (Space p a) :=
  ⟨fun _ W hW hx ↦ ⟨W, hW, hx, Subset.rfl,
    fun _ hu _ hv ↦ move hp (open_iff.mp hW).1 hu hv⟩⟩

/-- The same argument works for arbitrarily long finite tuples. -/
theorem interpolate (hp : (p : Filter ℕ) ≤ cofinite) {ι : Type} [Finite ι]
    {x y : ι → Space p a} (hx : Function.Injective x) (hy : Function.Injective y) :
    ∃ e : Space p a ≃ₜ Space p a, ∀ i, e (x i) = y i := by
  classical
  suffices h : ∀ A : Set ι, A.Finite →
      ∃ e : Space p a ≃ₜ Space p a, ∀ i ∈ A, e (x i) = y i by
    obtain ⟨e, he⟩ := h univ (finite_univ)
    exact ⟨e, fun i ↦ he i trivial⟩
  intro A hA
  induction A, hA using Set.Finite.induction_on with
  | empty => exact ⟨Homeomorph.refl _, by simp⟩
  | @insert i A hi ha ih =>
    obtain ⟨e, he⟩ := ih
    have ho : IsOpen (put p a ⁻¹' (y '' A)ᶜ) := by
      rw [preimage_compl, preimage_eq]
      exact ((ha.image y).image val).isClosed.isOpen_compl
    have h₁ : e (x i) ∈ (y '' A)ᶜ := by
      rintro ⟨j, hj, hj'⟩
      exact hi ((hx (e.injective ((he j hj).trans hj'))) ▸ hj)
    have h₂ : y i ∈ (y '' A)ᶜ := by
      rintro ⟨j, hj, hj'⟩
      exact hi ((hy hj') ▸ hj)
    obtain ⟨g, hg, hg'⟩ := move hp ho h₁ h₂
    refine ⟨e.trans g, fun j hj ↦ ?_⟩
    rcases hj with rfl | hj
    · exact hg
    rw [Homeomorph.trans_apply, he _ hj]
    exact hg' _ (fun h ↦ h (mem_image_of_mem _ hj))

/-- Homeomorphisms match finite tuples of distinct points, and those supported in an open set
act transitively on it. -/
theorem transitive (hp : (p : Filter ℕ) ≤ cofinite) :
    (∀ (n : ℕ) (x y : Fin n → Space p a), Function.Injective x → Function.Injective y →
      ∃ e : Space p a ≃ₜ Space p a, ∀ i, e (x i) = y i) ∧
    ∀ W : Set (Space p a), IsOpen W → ∀ x ∈ W, ∀ y ∈ W,
      ∃ e : Space p a ≃ₜ Space p a, e x = y ∧ ∀ z, z ∉ W → e z = z :=
  ⟨fun _ _ _ hx hy ↦ interpolate hp hx hy,
    fun _ hW _ hx _ hy ↦ move hp (open_iff.mp hW).1 hx hy⟩

theorem strongly_two (hp : (p : Filter ℕ) ≤ cofinite) :
    StronglyTwoHomogeneousSpace (Space p a) := by
  refine ⟨fun r s t u hrs htu ↦ ?_⟩
  let pair (x y : Space p a) (i : Bool) := if i then y else x
  have hi {x y : Space p a} (hne : x ≠ y) : Function.Injective (pair x y) := by
    rintro (_ | _) (_ | _) <;> simp [pair, hne, Ne.symm hne]
  obtain ⟨e, he⟩ := interpolate hp (hi hrs) (hi htu)
  exact ⟨e, he false, he true⟩

end

end TopologyByExample.SectionSum
