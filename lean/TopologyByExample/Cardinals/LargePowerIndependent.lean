/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.SpacesCore
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Independent sets in cubes of power-set width

In the binary cube on 2^κ coordinates, choose a set of the same size as the
whole cube on which every assignment of bits to at most κ points is read
off by one coordinate. For any κ indices, at most κ pairwise comparisons
suffice to distinguish all their traces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.Cardinals

namespace IndependentCube

/-- A coordinate specifies a list of tests and a labelled list of possible traces. -/
private abbrev Code (I J : Type) :=
  (I × I → J) × (I → I × I → Bool) × (I → Bool)

private theorem mk_code {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    #(Code κ.out J) = #J := by
  have hμ := hκ.trans (Cardinal.cantor κ).le
  simp only [Code, mk_prod, mk_arrow, lift_id, mk_bool, mk_out, hJ, ← Cardinal.power_mul,
    Cardinal.mul_eq_self hκ, Cardinal.mul_eq_self hμ]

variable {I J : Type}

/-- Test membership of the given trace in the list of positively labelled traces. -/
private def row (e : J ≃ Code I J) (b : J → Bool) (j : J) : Bool := by
  classical
  exact decide (∃ i : I, (e j).2.2 i = true ∧ b ∘ (e j).1 = (e j).2.1 i)

/-- A single coordinate reads any assignment on at most `#I` rows. -/
private theorem prescribe [Nonempty J] (e : J ≃ Code I J) {S : Set (J → Bool)}
    (hS : #S ≤ #I) (f : S → Bool) :
    ∃ j : J, ∀ b : S, row e b.val j = f b := by
  classical
  by_cases h : Nonempty S
  · obtain ⟨a⟩ := Cardinal.lift_mk_le.{0, 0}.mp (Cardinal.lift_le.mpr hS)
    let d := invFun a
    have hd : Surjective d := invFun_surjective a.injective
    have test (p : I × I) : ∃ j : J, (d p.1).val j = (d p.2).val j → d p.1 = d p.2 := by
      by_cases hne : d p.1 = d p.2
      · exact ⟨Classical.arbitrary _, fun _ ↦ hne⟩
      have hne' : (d p.1).val ≠ (d p.2).val := fun h ↦ hne (Subtype.ext h)
      obtain ⟨j, hj⟩ := Function.ne_iff.mp hne'
      exact ⟨j, fun he ↦ (hj he).elim⟩
    choose g hg using test
    let u (i : I) := (d i).val ∘ g
    obtain ⟨j, hj⟩ := e.surjective (g, u, f ∘ d)
    refine ⟨j, fun b ↦ ?_⟩
    obtain ⟨i, rfl⟩ := hd b
    apply Bool.eq_iff_iff.mpr
    simp only [row, hj, decide_eq_true_eq, Function.comp_apply]
    constructor
    · rintro ⟨k, hk, he⟩
      rwa [hg (i, k) (congrFun he (i, k))]
    · exact fun hi ↦ ⟨i, hi, rfl⟩
  · exact ⟨Classical.arbitrary _, fun b ↦ (h ⟨b⟩).elim⟩

/-- Every assignment of bits on at most κ points of this full-size family is a
coordinate projection. -/
theorem exists_set {κ : Cardinal.{0}} (hκ : ℵ₀ ≤ κ) {J : Type} (hJ : #J = 2 ^ κ) :
    ∃ A : Set (J → Bool), #A = 2 ^ #J ∧
      ∀ S ⊆ A, #S ≤ κ → ∀ f : S → Bool, ∃ j : J, ∀ s : S, s.val j = f s := by
  classical
  have : Infinite J := Cardinal.aleph0_le_mk_iff.mp (hJ.symm ▸ hκ.trans (Cardinal.cantor κ).le)
  obtain ⟨e⟩ := Cardinal.eq.mp (mk_code hκ hJ).symm
  have hinj : Injective (row e) := by
    intro b c he
    let S : Set (J → Bool) := {b, c}
    have hS : #S ≤ #κ.out := by
      rw [mk_out]
      exact (lt_aleph0_of_finite S).le.trans hκ
    obtain ⟨j, hj⟩ := prescribe e hS (fun a ↦ decide (a.val = b))
    have hb := hj ⟨b, by simp [S]⟩
    have hc := hj ⟨c, by simp [S]⟩
    rw [he] at hb
    exact (show c = b from by simpa using hc.symm.trans hb).symm
  refine ⟨range (row e), ?_, ?_⟩
  · rw [mk_range_eq _ hinj, mk_arrow, lift_id, lift_id, mk_bool]
  · intro S hS hs f
    let B := row e ⁻¹' S
    have hB : #B ≤ #κ.out := by
      rw [mk_out]
      exact (mk_preimage_of_injective _ _ hinj).trans hs
    obtain ⟨j, hj⟩ := prescribe e hB (fun b ↦ f ⟨_, b.property⟩)
    refine ⟨j, ?_⟩
    rintro ⟨s, hs⟩
    obtain ⟨b, rfl⟩ := hS hs
    exact hj ⟨b, hs⟩

assert_standard_axioms exists_set

end IndependentCube

end TopologyByExample.Cardinals
