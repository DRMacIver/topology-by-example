/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.PermTopology.Zariski
public import Mathlib.Analysis.Real.Cardinality

/-!
# Simultaneously realizing Zariski closures in abelian groups

Dikranjan and Shakhmatov's Problem 44 in *Open Problems in Topology II* asks whether one
precompact Hausdorff group topology can realize the algebraic closures of every member of
a family of size less than the cardinality of the power set of the group. In the additive
group of the reals every infinite subset is Zariski dense. Taking all subsets of a fixed
countable infinite set gives a family small enough for the question but too large for
any Hausdorff topology to realize the required closures.

This formalization was developed with OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Function TopologyByExample.GroupTopologies
open scoped Cardinal
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.AbelianZariski

/-- Every word with one variable over a commutative group has the form `c * x ^ n`. -/
theorem exists_const_mul_zpow {G : Type*} [CommGroup G] (w : List (G ⊕ Bool)) :
    ∃ (c : G) (n : ℤ), ∀ x, evalWord w x = c * x ^ n := by
  induction w with
  | nil => exact ⟨1, 0, by simp⟩
  | cons l w ih =>
    obtain ⟨c, n, h⟩ := ih
    cases l with
    | inl a => exact ⟨a * c, n, by simp [h, mul_assoc]⟩
    | inr b =>
      cases b
      · refine ⟨c, n + (-1), fun x => ?_⟩
        simp only [evalWord_cons, wordLetter_inr_false, h, zpow_add, zpow_neg_one]
        ac_rfl
      · refine ⟨c, n + 1, fun x => ?_⟩
        simp only [evalWord_cons, wordLetter_inr_true, h, zpow_add, zpow_one]
        ac_rfl

/-- If every proper word zero set meets an infinite set in finitely many points, that set
is Zariski dense. -/
theorem algebraic_eq_univ_of_finite_inter {G : Type} [Group G] {A : Set G} (hA : A.Infinite)
    (h : ∀ w : List (G ⊕ Bool), elementarySet w = univ ∨ (A ∩ elementarySet w).Finite)
    {F : Set G} (hAF : A ⊆ F) (hF : IsAlgebraicSet F) : F = univ := by
  classical
  obtain ⟨𝓕, rfl⟩ := hF
  change A ⊆ ⋂ S ∈ 𝓕, ⋃ w ∈ S, elementarySet w at hAF
  change (⋂ S ∈ 𝓕, ⋃ w ∈ S, elementarySet w) = univ
  apply eq_univ_of_forall
  intro x
  simp only [mem_iInter, mem_iUnion]
  intro S hS
  by_contra! hn
  have hfin : (⋃ w ∈ (↑S : Set _), A ∩ elementarySet w).Finite := by
    apply S.finite_toSet.biUnion
    intro w hw
    exact (h w).resolve_left fun he => hn w hw (he ▸ mem_univ x)
  apply hA
  apply hfin.subset
  intro y hy
  obtain ⟨w, hw, hwy⟩ := mem_iUnion₂.mp (mem_iInter₂.mp (hAF hy) S hS)
  exact mem_iUnion₂.mpr ⟨w, hw, hy, hwy⟩

private abbrev R := Multiplicative ℝ

private theorem algebraic_eq_univ {A F : Set R} (hA : A.Infinite) (hAF : A ⊆ F)
    (hF : IsAlgebraicSet F) : F = univ := by
  apply algebraic_eq_univ_of_finite_inter hA _ hAF hF
  intro w
  obtain ⟨c, n, h⟩ := exists_const_mul_zpow w
  by_cases hn : n = 0
  · by_cases hc : c = 1
    · left
      exact eq_univ_of_forall fun x => by simpa [elementarySet, h, hn] using hc
    · right
      have hz : elementarySet w = ∅ := by ext x; simp [elementarySet, h, hn, hc]
      simp [hz]
  · right
    apply Set.Subsingleton.finite
    intro x hx y hy
    have hx' : c * x ^ n = 1 := (h x).symm.trans hx.2
    have hy' : c * y ^ n = 1 := (h y).symm.trans hy.2
    have he := mul_left_cancel (hx'.trans hy'.symm)
    change (n • x.toAdd : ℝ) = n • y.toAdd at he
    simpa [zsmul_eq_mul, (Int.cast_ne_zero.mpr hn : (n : ℝ) ≠ 0)] using he

/-- No Hausdorff topology can make the images of all infinite subsets of a single injection
from the natural numbers dense in a nontrivial space. -/
private theorem not_all_dense {X : Type} [TopologicalSpace X] [T2Space X]
    (e : ℕ → X) (he : Injective e)
    (h : ∀ B : Set ℕ, B.Infinite → closure (e '' B) = univ) : False := by
  obtain ⟨U, V, hU, hV, hu, hv, hdis⟩ := t2_separation (he.ne (by decide : 0 ≠ 1))
  have hf (W : Set X) (hW : IsOpen W) (hw : W.Nonempty) : {n | e n ∉ W}.Finite := by
    by_contra hinf
    have hsub : e '' {n | e n ∉ W} ⊆ Wᶜ := by rintro _ ⟨n, hn, rfl⟩; exact hn
    have hc := closure_minimal hsub hW.isClosed_compl
    rw [h _ hinf] at hc
    exact (hc (mem_univ hw.choose)) hw.choose_spec
  apply infinite_univ (α := ℕ)
  apply ((hf U hU ⟨_, hu⟩).union (hf V hV ⟨_, hv⟩)).subset
  intro n _
  by_cases hn : e n ∈ U
  · exact Or.inr fun hn' => Set.disjoint_left.mp hdis hn hn'
  · exact Or.inl hn

/-- Dikranjan–Shakhmatov Problem 44 (TBE-OP-3574) has a negative answer. -/
theorem not_realising_abelian_zariski_closures_large_family :
    ¬ DikranjanShakhmatovRealisingAbelianZariskiClosuresLargeFamily := by
  intro h
  let e : ℕ → R := fun n => Multiplicative.ofAdd (n : ℝ)
  have he : Injective e := by
    intro m n hmn
    exact Nat.cast_injective (R := ℝ) hmn
  let f : Set ℕ → Set R := (e '' ·)
  have hR : #R = 𝔠 := Cardinal.mk_real
  obtain ⟨t, _, ht, hcl⟩ := h R (hR ▸ (Cardinal.cantor 𝔠).le) (range f) (by
    rw [hR]
    exact (Cardinal.mk_range_le.trans_eq Cardinal.mk_set_nat).trans_lt (Cardinal.cantor 𝔠))
  let := t
  let := ht
  apply not_all_dense e he
  intro B hB
  rw [hcl _ ⟨B, rfl⟩]
  apply eq_univ_of_forall
  intro x F hF
  exact algebraic_eq_univ (hB.image he.injOn) hF.1 hF.2 ▸ mem_univ x

end TopologyByExample.OpenProblems.Solutions.AbelianZariski
