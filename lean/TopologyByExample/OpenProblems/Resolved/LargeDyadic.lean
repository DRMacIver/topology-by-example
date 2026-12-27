/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Axioms.Independence.DiamondStatGch
import all TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import Mathlib.Tactic.TypeStar

/-!
# Nonseparable dyadic compacta are large

A dyadic compactum of weight at most the continuum is separable. If the weight is larger, the
argument of Efimov, Gerlits and Hagler, which the library uses to find a copy of `βℕ`, gives an
injection of a Cantor cube with more than continuum many coordinates. So such a compactum has at
least `2 ^ 𝔠⁺` points, and under the generalized continuum hypothesis this is more than `2 ^ 𝔠`.

The proof of `exists_large_cube` is taken from the proof of
`dyadic_not_weightAtMostContinuum_containsBetaNat` in `CompactHausdorffRadialCorsonTheorems`, by
David R. MacIver, which was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function Order
open TopologyByExample.CompactHausdorff TopologyByExample.CardinalFunctions.SuccessorStages

namespace TopologyByExample.OpenProblems.Resolved.LargeDyadic

universe u

/-- A dyadic compactum of weight above the continuum contains the points of a Cantor cube with more
than continuum many coordinates. -/
private theorem exists_large_cube {X : Type u} [TopologicalSpace X]
    [hD : DyadicSpace X] (hw : ¬ WeightAtMostContinuum X) :
    ∃ B : Set (Stage (𝔠 : Cardinal.{u})), ¬ #B ≤ 𝔠 ∧
      ∃ g : (B → Bool) → X, Injective g := by
  classical
  rcases hD.out with ⟨hK, hT2, hEmpty | ⟨ι, f, hf, hsurj⟩⟩
  · exfalso
    have : Finite X := inferInstance
    have : DiscreteTopology X := inferInstance
    have : SecondCountableTopology X := inferInstance
    exact hw secondCountable_weightAtMostContinuum
  · obtain ⟨F, u, v, hdata⟩ := exists_stageC_separated_cylinders hw hf hsurj
    have huniv_gt : ¬ #(Set.univ : Set (Stage (𝔠 : Cardinal.{u}))) ≤ 𝔠 := by
      rw [Cardinal.mk_univ, cardinal_stage]
      exact (lt_succ (𝔠 : Cardinal.{u})).not_ge
    obtain ⟨A, R, -, hAgt, hAinter⟩ := delta_system_gt_continuum Set.univ huniv_gt F
    have hAne : A.Nonempty := by
      by_contra h
      rw [not_nonempty_iff_eq_empty.1 h] at hAgt
      exact hAgt (by simp only [mk_eq_zero, zero_le])
    let α₀ : Stage (𝔠 : Cardinal.{u}) := wellFounded_lt.min A hAne
    have hα₀A : α₀ ∈ A := wellFounded_lt.min_mem A hAne
    let A' : Set (Stage (𝔠 : Cardinal.{u})) := A \ {α₀}
    have hA'gt : ¬ #A' ≤ 𝔠 := fun hle ↦ by
      have hsub : A ⊆ insert α₀ A' := fun α hα ↦ by
        by_cases h : α = α₀
        · exact Or.inl h
        · exact Or.inr ⟨hα, h⟩
      have hAle : #A ≤ 𝔠 := by
        calc
          #A ≤ #(insert α₀ A' : Set (Stage (𝔠 : Cardinal.{u}))) :=
            Cardinal.mk_le_mk_of_subset hsub
          _ ≤ #A' + 1 := Cardinal.mk_insert_le
          _ ≤ 𝔠 + 𝔠 :=
            add_le_add hle (one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)
          _ = 𝔠 := Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le
      exact hAgt hAle
    have hA'uv : ∀ α ∈ A', ∀ i ∈ R, u α i = v α i := by
      intro α ⟨hαA, hαne⟩ i hiR
      have hα₀lt : α₀ < α := lt_of_le_of_ne
        (le_of_not_gt fun h ↦ wellFounded_lt.not_lt_min A hαA h) (Ne.symm hαne)
      have hiF₀ : i ∈ F α₀ := by
        have hEq : F α ∩ F α₀ = R := hAinter α hαA α₀ hα₀A hαne
        rw [← hEq] at hiR
        exact (Finset.mem_inter.1 hiR).2
      exact (hdata α).1 α₀ hα₀lt i hiF₀
    let res : Stage (𝔠 : Cardinal.{u}) → (R → ULift.{u} Bool) := fun α i ↦ ULift.up (u α i.val)
    have hRfin : #(R → ULift.{u} Bool) ≤ 𝔠 := by
      have : Finite (R → ULift.{u} Bool) := inferInstance
      have : Countable (R → ULift.{u} Bool) := inferInstance
      exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
    have hex_r : ∃ r : R → ULift.{u} Bool, ¬ #{α ∈ A' | res α = r} ≤ 𝔠 := by
      by_contra h
      push Not at h
      have hcov : A' ⊆ ⋃ r : R → ULift.{u} Bool, {α ∈ A' | res α = r} := fun α hα ↦
        mem_iUnion.2 ⟨res α, hα, rfl⟩
      have hle : #A' ≤ 𝔠 := by
        calc
          #A' ≤ #(⋃ r : R → ULift.{u} Bool, {α ∈ A' | res α = r}) :=
            Cardinal.mk_le_mk_of_subset hcov
          _ ≤ Cardinal.sum (fun r : R → ULift.{u} Bool ↦ #{α ∈ A' | res α = r}) :=
            Cardinal.mk_iUnion_le_sum_mk
          _ ≤ Cardinal.sum (fun _ : R → ULift.{u} Bool ↦ (𝔠 : Cardinal.{u})) :=
            Cardinal.sum_le_sum _ _ h
          _ = #(R → ULift.{u} Bool) * 𝔠 := by simp only [sum_const, lift_eq_id, mk_fintype,
              Fintype.card_pi, Finset.univ_eq_attach, Fintype.card_ulift, Fintype.card_bool,
              Finset.prod_const, Finset.card_attach, Nat.cast_pow, Nat.cast_ofNat, id_eq]
          _ ≤ 𝔠 * 𝔠 := mul_le_mul' hRfin le_rfl
          _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le
      exact hA'gt hle
    rcases hex_r with ⟨r, hr⟩
    let B : Set (Stage (𝔠 : Cardinal.{u})) := {α ∈ A' | res α = r}
    have hB_disj : ∀ b₁ b₂ : B, b₁ ≠ b₂ → Disjoint (F b₁.val \ R) (F b₂.val \ R) := by
      intro b₁ b₂ hne
      rw [Finset.disjoint_left]
      intro i hi₁ hi₂
      rcases Finset.mem_sdiff.1 hi₁ with ⟨hiF₁, hiR⟩
      rcases Finset.mem_sdiff.1 hi₂ with ⟨hiF₂, _⟩
      have hEq : F b₁.val ∩ F b₂.val = R :=
        hAinter b₁.val b₁.property.1.1 b₂.val b₂.property.1.1 (Subtype.coe_ne_coe.2 hne)
      exact hiR (hEq ▸ Finset.mem_inter.2 ⟨hiF₁, hiF₂⟩)
    let φ : (B → Bool) → (ι → Bool) := fun t i ↦
      if hiR : i ∈ R then (r ⟨i, hiR⟩).down
      else if hP : ∃ b : B, i ∈ F b.val then
        let b := Classical.choose hP
        if t b then u b.val i else v b.val i
      else false
    have hφ_cont : Continuous φ := by
      refine continuous_pi fun i ↦ ?_
      dsimp only [φ]
      by_cases hiR : i ∈ R
      · simp only [dite_eq_left_of_eq_true (eq_true hiR)]
        exact continuous_const
      · simp only [dite_eq_right_of_eq_false (eq_false hiR)]
        by_cases hP : ∃ b : B, i ∈ F b.val
        · simp only [dite_eq_left_of_eq_true (eq_true hP)]
          let b := Classical.choose hP
          exact (continuous_of_discreteTopology
            (f := fun c : Bool ↦ if c then u b.val i else v b.val i)).comp (continuous_apply b)
        · simp only [dite_eq_right_of_eq_false (eq_false hP)]
          exact continuous_const
    have hφ_agree : ∀ (t : B → Bool) (b : B) (i : ι), i ∈ F b.val →
        φ t i = if t b then u b.val i else v b.val i := by
      intro t b i hiF
      dsimp only [φ]
      by_cases hiR : i ∈ R
      · rw [dite_eq_left_of_eq_true (eq_true hiR)]
        have hu : u b.val i = (r ⟨i, hiR⟩).down :=
          congrArg ULift.down (congrFun b.property.2 ⟨i, hiR⟩)
        have hv : v b.val i = (r ⟨i, hiR⟩).down := (hA'uv b.val b.property.1 i hiR).symm.trans hu
        cases t b <;> simp [hu, hv]
      · have hP : ∃ b' : B, i ∈ F b'.val := ⟨b, hiF⟩
        rw [dite_eq_right_of_eq_false (eq_false hiR), dite_eq_left_of_eq_true (eq_true hP)]
        have hb_eq : Classical.choose hP = b := by
          by_contra hne
          exact (Finset.disjoint_left.1 (hB_disj _ _ hne))
            (Finset.mem_sdiff.2 ⟨Classical.choose_spec hP, hiR⟩)
            (Finset.mem_sdiff.2 ⟨hiF, hiR⟩)
        rw [hb_eq]
    have hinj : Injective (f ∘ φ) := by
      intro t₁ t₂ hEq
      change f (φ t₁) = f (φ t₂) at hEq
      funext b
      by_contra hne
      have hdisj := (hdata b.val).2
      rcases Bool.eq_false_or_eq_true (t₁ b) with h1 | h1 <;>
        rcases Bool.eq_false_or_eq_true (t₂ b) with h2 | h2
      · exact hne (h1.trans h2.symm)
      · have hm₁ : f (φ t₁) ∈ f '' {z | ∀ i ∈ F b.val, z i = u b.val i} :=
          ⟨φ t₁, fun i hi ↦ by simpa only [h1, ↓reduceIte] using hφ_agree t₁ b i hi, rfl⟩
        have hm₂ : f (φ t₂) ∈ f '' {z | ∀ i ∈ F b.val, z i = v b.val i} :=
          ⟨φ t₂, fun i hi ↦ by simpa [h2] using hφ_agree t₂ b i hi, rfl⟩
        rw [hEq] at hm₁
        exact (disjoint_left.1 hdisj) hm₁ hm₂
      · have hm₁ : f (φ t₁) ∈ f '' {z | ∀ i ∈ F b.val, z i = v b.val i} :=
          ⟨φ t₁, fun i hi ↦ by simpa [h1] using hφ_agree t₁ b i hi, rfl⟩
        have hm₂ : f (φ t₂) ∈ f '' {z | ∀ i ∈ F b.val, z i = u b.val i} :=
          ⟨φ t₂, fun i hi ↦ by simpa only [h2, ↓reduceIte] using hφ_agree t₂ b i hi, rfl⟩
        rw [hEq] at hm₁
        exact (disjoint_left.1 hdisj) hm₂ hm₁
      · exact hne (h1.trans h2.symm)
    exact ⟨B, hr, f ∘ φ, hinj⟩

/-- Under the generalized continuum hypothesis every dyadic compactum with at most `2 ^ 𝔠` points is
separable. -/
public theorem op10826_not_of_gch (h : Cardinals.GCH.{0}) :
    ¬ FrontierMined.Curated100Frontier10826 := by
  rintro ⟨X, _, hX, hd, hs⟩
  by_cases hw : WeightAtMostContinuum X
  · exact hs dyadic_weightAtMostContinuum_separable
  obtain ⟨B, hB, g, hg⟩ := exists_large_cube hw
  have h1 : (2 : Cardinal.{0}) ^ #B ≤ 2 ^ (𝔠 : Cardinal.{0}) := by
    refine le_trans ?_ ((mk_le_of_injective hg).trans hX)
    rw [mk_arrow, lift_id, lift_id, mk_bool]
  have h2 : succ (𝔠 : Cardinal.{0}) ≤ #B := succ_le_of_lt (not_le.mp hB)
  have h3 : (2 : Cardinal.{0}) ^ (𝔠 : Cardinal.{0}) = succ 𝔠 := h _ aleph0_le_continuum
  exact absurd (h1.trans (h3.le.trans h2)) (not_le.mpr (cantor _))

end TopologyByExample.OpenProblems.Resolved.LargeDyadic
