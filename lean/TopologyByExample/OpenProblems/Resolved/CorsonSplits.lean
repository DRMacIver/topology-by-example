/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.CorsonRegular
public import TopologyByExample.OpenProblems.Resolved.CorsonSingular
public import TopologyByExample.OpenProblems.QagtPartQ2

/-!
# Compacta which split over the Corson compacta are Corson compact

Let `X` be a compact Hausdorff space such that for every `A ⊆ X` there is a continuous map `f` of
`X` to a Corson compact space with `f ⁻¹' (f '' A) = A`. Then `X` is Corson compact. This is
Problem 6 of the survey of V. V. Tkachuk in Questions and Answers in General Topology 35 (2017); the
statement was known under `V = L` (D. Jardón and V. V. Tkachuk, Splittability over some classes of
Corson compact spaces). The proof is by induction on the density of `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology Cardinal Function TopologyByExample.OpenProblems.QagtPartQ2

namespace TopologyByExample.OpenProblems.Resolved.CorsonGluing

open Models CorsonSplitting

/-- A compact Hausdorff space which splits over the Corson compacta has a point-countable
separating family. -/
theorem hasFamily_of_splits (κ : Cardinal.{0}) : ∀ (X : Type) [TopologicalSpace X] [CompactSpace X]
    [T2Space X], Splits X → ∀ A : Set X, #A = κ → Dense A → HasFamily (univ : Set X) := by
  induction κ using WellFoundedLT.induction with
  | ind κ ih =>
    intro X _ _ _ h A hAκ hA
    have IH (B : Set X) (hB : #B < κ) : HasFamily (closure B) := by
      have hBc : CompactSpace (closure B) := isCompact_iff_compactSpace.1 isClosed_closure.isCompact
      refine hasFamily_of_corsonCompactSpace isClosed_closure (corsonCompactSpace_of_hasFamily ?_)
      let B' : Set (closure B) := Subtype.val ⁻¹' B
      have hB' : #B' ≤ #B := mk_preimage_of_injective _ _ Subtype.val_injective
      refine ih _ (hB'.trans_lt hB) _ (h.subtype _) B' rfl fun x ↦ ?_
      rw [closure_subtype, Subtype.image_preimage_coe, inter_eq_right.2 subset_closure]
      exact x.property
    by_cases hω : ℵ₀ < κ
    · let Λ := κ.ord.ToType
      have hΛ : #Λ = κ := by simp [Λ]
      obtain ⟨φ⟩ : Nonempty (Λ ≃ A) := Cardinal.eq.1 (hΛ.trans hAκ.symm)
      have hd : DenseRange fun i ↦ (φ i).val := by
        have h1 : range (fun i ↦ (φ i).val) = A := by
          rw [range_comp' Subtype.val φ, φ.surjective.range_eq, image_univ, Subtype.range_coe]
        rw [DenseRange, h1]
        exact hA
      have hI (i : Λ) : #(Iio i) < #Λ := by
        rw [hΛ]
        simpa [Λ] using mk_Iio_lt i (by simp [Λ])
      rw [← hΛ] at hω IH
      by_cases hbd : ∀ S : Set Λ, #S < #Λ → ∃ b, ∀ s ∈ S, s < b
      · exact hasFamily_of_regular h hω hI hbd _ hd IH
      · push Not at hbd
        obtain ⟨S, hS, hcof⟩ := hbd
        exact hasFamily_of_singular h hω hI hS hcof _ hd IH
    · obtain ⟨G, hGc, hG⟩ := h.exists_separating A
      have hGω : G.Countable :=
        le_aleph0_iff_set_countable.1 (hGc.trans (max_le (hAκ.trans_le (not_lt.1 hω)) le_rfl))
      have := hGω.to_subtype
      exact ⟨G, fun g ↦ g.val, fun g ↦ g.val.continuous, fun x _ ↦ to_countable _,
        fun x _ y _ hxy ↦ hG x (hA x) y (hA y) fun g hg ↦ hxy ⟨g, hg⟩⟩

/-- A compact Hausdorff space which splits over the Corson compacta is Corson compact. -/
theorem corsonCompactSpace_of_splits {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    (h : Splits X) : CorsonCompactSpace X :=
  corsonCompactSpace_of_hasFamily (hasFamily_of_splits _ X h univ rfl dense_univ)

/-- A compact Hausdorff space which splits over the class of Corson compacta is Corson compact. -/
theorem op2200 : TkachukCompactSplitsOverCorsonIsCorson := by
  intro X _ _ _ h
  refine corsonCompactSpace_of_splits fun A ↦ ?_
  obtain ⟨Y, _, f, -, -, hY, hf, hA⟩ := h A
  obtain ⟨-, -, Γ, e, he, hc⟩ := hY.out
  refine ⟨Γ, fun γ x ↦ e (f x) γ, fun γ ↦ (continuous_apply γ).comp (he.continuous.comp hf),
    fun x ↦ hc (f x), fun x hx y hy ↦ ?_⟩
  by_contra hcon
  push Not at hcon
  have h1 : f x = f y := he.injective (funext hcon)
  rw [← hA] at hy
  exact hy ⟨x, hx, h1⟩

end TopologyByExample.OpenProblems.Resolved.CorsonGluing

end
