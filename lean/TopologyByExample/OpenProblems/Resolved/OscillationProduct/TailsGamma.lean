/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.OscillationProduct.ReflectedTests
public import TopologyByExample.Theorems.CpSum

/-!
# γ-selection on each shifted side

For an open ω-cover one can cover a finite tuple together with all points
having matching projections on a single initial segment, uniform over the
tuples of that size. An enumeration of representatives for a common projection
therefore suffices for γ-selection.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.OscillationProduct

open TopologicalSpace

open Order Solutions.MooreLSpace SelectionPrinciples

variable {n : ℕ} {d : Circle}

/-- One cover member works for the entire initial projection class of every entry. -/
private def Satisfies (U : Set (Set (Side d))) (η : Ω) (x : Fin n → Side d) : Prop :=
  ∃ V ∈ U, ∀ j, ∀ y : Side d, (∀ ξ < η, y.val ξ = (x j).val ξ) → y ∈ V

private theorem around {x : Side d} {V : Set (Side d)} (ho : IsOpen V) (hx : x ∈ V) :
    ∃ (S : Finset Ω) (W : Ω → Patch),
      (∀ ξ, x.val ξ ∈ (W ξ).val) ∧ ∀ y : Side d, (∀ ξ ∈ S, y.val ξ ∈ (W ξ).val) → y ∈ V := by
  classical
  obtain ⟨T, ht, he⟩ := isOpen_induced_iff.mp ho
  have hx' : x.val ∈ T := show x ∈ Subtype.val ⁻¹' T from he.symm ▸ hx
  obtain ⟨S, V', hV, hsub⟩ := exists_basic_nhds ht hx'
  let W : Ω → Patch := fun ξ ↦ if h : ξ ∈ S then ⟨V' ξ, .inr (hV ξ h).1⟩ else ⟨univ, .inl rfl⟩
  refine ⟨S, W, fun ξ ↦ ?_, fun y hy ↦ ?_⟩
  · by_cases h : ξ ∈ S
    · simpa only [W, dite_eq_left h] using (hV ξ h).2
    simp [W, h]
  rw [← he]
  apply hsub
  intro ξ h
  simpa only [W, dite_eq_left h] using hy ξ h

private theorem cover_tests {U : Set (Set (Side d))} (hu : U ∈ omegaCovers (Side d)) :
    LocalTest (Satisfies (n := n) U) := by
  classical
  intro x
  obtain ⟨V, hv, hs⟩ := hu.2.finite_subset (Finset.univ.image x)
  choose S W hw ht using fun j ↦ around (x := x j) (hu.1.isOpen _ hv)
    (hs (Finset.mem_image_of_mem _ (Finset.mem_univ j)))
  refine ⟨Finset.univ.biUnion S, fun ξ j ↦ W j ξ, fun ξ _ j ↦ hw j ξ, ?_⟩
  intro η hη y hy
  refine ⟨V, hv, fun j w he ↦ ht j w fun ξ hξ ↦ ?_⟩
  have hmem := Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _, hξ⟩
  rw [he ξ (hη ξ hmem)]
  exact hy ξ hmem j

private theorem cover_bound {U : Set (Set (Side d))} (hu : U ∈ omegaCovers (Side d)) (n : ℕ) :
    ∃ δ, ∀ x : Fin n → Side d, Satisfies U δ x := by
  apply uniform_test (cover_tests hu)
  rintro x η τ h ⟨V, hv, hs⟩
  exact ⟨V, hv, fun j y hy ↦ hs j y fun ξ hξ ↦ hy ξ (hξ.trans_le h)⟩

private theorem representatives (d : Circle) (δ : Ω) :
    ∃ f : ℕ → Side d, ∀ x : Side d, ∃ i, proj δ x = proj δ (f i) := by
  obtain ⟨γ, hγ⟩ := exists_gt (⊥ : Ω)
  have hn : (range (proj (d := d) δ)).Nonempty := ⟨_, mem_range_self (pt d γ γ hγ le_rfl)⟩
  obtain ⟨g, hg⟩ := (countable_proj d δ).exists_eq_range hn
  have h (i) : g i ∈ range (proj (d := d) δ) := by rw [hg]; exact mem_range_self _
  choose f hf using h
  refine ⟨f, fun x ↦ ?_⟩
  obtain ⟨i, hi⟩ : proj δ x ∈ range g := by rw [← hg]; exact mem_range_self _
  exact ⟨i, hi.symm.trans (hf i).symm⟩

/-- The Gerlits–Nagy property for every fixed shift. -/
theorem gamma (d : Circle) : GerlitsNagy (Side d) := by
  intro U hu
  choose δ hδ using fun n ↦ cover_bound (hu n) n
  obtain ⟨τ, hτ⟩ := OmegaOne.bddAbove_of_countable (countable_range δ)
  obtain ⟨f, hf⟩ := representatives d τ
  choose V hv hs using fun n ↦ hδ n (fun i ↦ f i.val)
  refine ⟨V, hv, range_mem_gammaCovers_of_eventually V (fun n ↦ (hu n).1.isOpen _ (hv n))
    (fun n hn ↦ (hu n).1.not_univ (hn ▸ hv n)) ?_⟩
  intro x
  obtain ⟨i, hi⟩ := hf x
  filter_upwards [eventually_gt_atTop i] with n hn
  refine hs n ⟨i, hn⟩ x fun ξ hξ ↦ ?_
  exact congrFun hi ⟨ξ, hξ.le.trans (hτ (mem_range_self n))⟩

end TopologyByExample.OpenProblems.Resolved.OscillationProduct
