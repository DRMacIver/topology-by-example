/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70

/-!
# Stability of weak m-C

Three members of a finite disjoint closed system allow one to reduce its cardinality by one.
Merge two closed sets and add the boundary of a neighborhood separating them to a third set.
Every disjoint open expansion of the resulting system lifts to a disjoint expansion with the
same union, by splitting the neighborhood of the merged set along this boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.CoverTests

open Opit2Ch57To70

variable {X : Type} [TopologicalSpace X]

/-- A disjoint open expansion of a family of sets. -/
def Expands (Φ : Set (Set X)) (O : Set X → Set X) : Prop :=
  (∀ F ∈ Φ, IsOpen (O F) ∧ F ⊆ O F) ∧ Φ.PairwiseDisjoint O

private theorem shorten_closed_row [NormalSpace X] {m : ℕ} (hm : 2 ≤ m)
    (Φ : Set (Set X)) (hc : ∀ F ∈ Φ, IsClosed F) (hd : Φ.PairwiseDisjoint id)
    (hf : Φ.Finite) (hn : Φ.ncard ≤ m + 1) :
    ∃ Ψ : Set (Set X), (∀ F ∈ Ψ, IsClosed F) ∧ Ψ.PairwiseDisjoint id ∧ Ψ.Finite ∧
      Ψ.ncard ≤ m ∧ (Φ.Nonempty ↔ Ψ.Nonempty) ∧
      ∀ O, Expands Ψ O → ∃ V, Expands Φ V ∧ (⋃ F ∈ Φ, V F) = ⋃ F ∈ Ψ, O F := by
  classical
  by_cases hsmall : Φ.ncard ≤ m
  · exact ⟨Φ, hc, hd, hf, hsmall, Iff.rfl, fun O hO ↦ ⟨O, hO, rfl⟩⟩
  have hbig : 2 < Φ.ncard := hm.trans_lt (lt_of_not_ge hsmall)
  obtain ⟨A, hA, B, hB, C, hC, hAB, hAC, hBC⟩ := (two_lt_ncard hf).mp hbig
  let D := ⋃₀ (Φ \ {A})
  have hDc : IsClosed D := (show (Φ \ {A}).Finite from hf.sdiff).isClosed_sUnion
    fun F hF ↦ hc F hF.1
  have hAD : A ⊆ Dᶜ := by
    intro x hx hxD
    obtain ⟨F, hF, hxF⟩ := mem_sUnion.mp hxD
    exact Set.disjoint_left.mp (hd hA hF.1 (fun e ↦ hF.2 (mem_singleton_iff.mpr e.symm))) hx hxF
  obtain ⟨U, hu, haU, hcl⟩ := normal_exists_closure_subset (hc A hA) hDc.isOpen_compl hAD
  have haway (F : Set X) (hF : F ∈ Φ) (hFA : F ≠ A) : F ⊆ (closure U)ᶜ := by
    intro x hx hxU
    exact hcl hxU (mem_sUnion.mpr ⟨F, ⟨hF, fun h ↦ hFA (mem_singleton_iff.mp h)⟩, hx⟩)
  have hfront (F : Set X) (hF : F ∈ Φ) : Disjoint (frontier U) F := by
    have hcut : frontier U = closure U \ U := by rw [frontier, hu.interior_eq]
    rw [hcut]
    refine Set.disjoint_left.mpr fun x hx hxF ↦ ?_
    by_cases he : F = A
    · exact hx.2 (haU (he ▸ hxF))
    · exact haway F hF he hxF hx.1
  let P := Φ \ {B}
  have hP : P.Finite := hf.sdiff
  have hAP : A ∈ P := ⟨hA, fun h ↦ hAB (mem_singleton_iff.mp h)⟩
  have hCP : C ∈ P := ⟨hC, fun h ↦ hBC (mem_singleton_iff.mp h).symm⟩
  let base (F : Set X) := if F = A then A ∪ B else F
  let r (F : Set X) := if F = C then C ∪ frontier U else base F
  have hrA : r A = A ∪ B := by simp [r, base, hAC]
  have hrC : r C = C ∪ frontier U := by simp [r]
  have hsub (F : Set X) : F ⊆ r F := by
    by_cases hFC : F = C
    · subst F
      rw [hrC]
      exact subset_union_left
    by_cases hFA : F = A
    · subst F
      rw [hrA]
      exact subset_union_left
    simp [r, base, hFC, hFA]
  have hbase (F K : Set X) (hF : F ∈ P) (hK : K ∈ P) (hne : F ≠ K) :
      Disjoint (base F) (base K) := by
    by_cases hFA : F = A
    · subst F
      have hBK : B ≠ K := fun e ↦ hK.2 (mem_singleton_iff.mpr e.symm)
      simpa [base, hne.symm] using (hd hA hK.1 hne).union_left (hd hB hK.1 hBK)
    by_cases hKA : K = A
    · subst K
      have hFB : F ≠ B := fun e ↦ hF.2 (mem_singleton_iff.mpr e)
      simpa [base, hFA] using (hd hF.1 hA hFA).union_right (hd hF.1 hB hFB)
    have h : Disjoint F K := hd hF.1 hK.1 hne
    simpa [base, hFA, hKA] using h
  have hfrontBase (F : Set X) (hF : F ∈ P) : Disjoint (frontier U) (base F) := by
    by_cases hFA : F = A
    · subst F
      simpa [base] using (hfront A hA).union_right (hfront B hB)
    simpa [base, hFA] using hfront F hF.1
  have hrdisj : P.PairwiseDisjoint r := by
    intro F hF K hK hne
    change Disjoint (r F) (r K)
    by_cases hFC : F = C
    · subst F
      have hCA : C ≠ A := hAC.symm
      have h := hbase C K hF hK hne
      rw [show base C = C by simp [base, hCA]] at h
      simpa [r, hne.symm] using h.union_left (hfrontBase K hK)
    by_cases hKC : K = C
    · subst K
      have h := hbase F C hF hK hne
      rw [show base C = C by simp [base, hAC.symm]] at h
      simpa [r, hFC] using h.union_right (hfrontBase F hF).symm
    simpa [r, hFC, hKC] using hbase F K hF hK hne
  have hri : InjOn r P := by
    intro F hF K hK he
    by_contra hne
    have h : Disjoint (r F) (r K) := hrdisj hF hK hne
    rw [he, disjoint_self] at h
    change r K = ∅ at h
    have hF' : F = ∅ := eq_empty_of_subset_empty (by rw [← h, ← he]; exact hsub F)
    have hK' : K = ∅ := eq_empty_of_subset_empty (by rw [← h]; exact hsub K)
    exact hne (hF'.trans hK'.symm)
  let Ψ := r '' P
  have hrc (F : Set X) (hF : F ∈ P) : IsClosed (r F) := by
    by_cases hFC : F = C
    · subst F
      rw [hrC]
      exact (hc C hC).union isClosed_frontier
    by_cases hFA : F = A
    · subst F
      rw [hrA]
      exact (hc A hA).union (hc B hB)
    simpa [r, base, hFC, hFA] using hc F hF.1
  have hnΨ : Ψ.ncard ≤ m := by
    apply (ncard_image_le hP).trans
    rw [show P = Φ \ {B} by rfl, ncard_sdiff_singleton_of_mem hB]
    omega
  refine ⟨Ψ, ?_, ?_, hP.image r, hnΨ,
    ⟨fun _ ↦ ⟨r A, mem_image_of_mem r hAP⟩, fun _ ↦ ⟨A, hA⟩⟩, ?_⟩
  · rintro _ ⟨F, hF, rfl⟩
    exact hrc F hF
  · rintro _ ⟨F, hF, rfl⟩ _ ⟨K, hK, rfl⟩ hne
    exact hrdisj hF hK (fun he ↦ hne (congrArg r he))
  · intro O hO
    let q (F : Set X) := if F = B then A else F
    let V (F : Set X) :=
      if F = A then O (r A) ∩ U else
      if F = B then O (r A) ∩ (closure U)ᶜ else O (r F)
    have hVA : V A = O (r A) ∩ U := by simp [V]
    have hVB : V B = O (r A) ∩ (closure U)ᶜ := by simp [V, hAB.symm]
    have hq (F : Set X) (hF : F ∈ Φ) : q F ∈ P := by
      by_cases he : F = B
      · simpa [q, he] using hAP
      · simpa [q, he] using (show F ∈ P from ⟨hF, fun h ↦ he (mem_singleton_iff.mp h)⟩)
    have hVo (F : Set X) (hF : F ∈ Φ) : IsOpen (O (r (q F))) :=
      (hO.1 _ (mem_image_of_mem r (hq F hF))).1
    have hOsub (F : Set X) (hF : F ∈ Φ) : r (q F) ⊆ O (r (q F)) :=
      (hO.1 _ (mem_image_of_mem r (hq F hF))).2
    have hVsub (F : Set X) : V F ⊆ O (r (q F)) := by
      by_cases hFA : F = A
      · subst F
        rw [hVA]
        simp [q]
      by_cases hFB : F = B
      · subst F
        rw [hVB]
        simp [q]
      · simp [V, q, hFA, hFB]
    have hsplit : Disjoint (V A) (V B) := by
      rw [hVA, hVB]
      exact (disjoint_compl_right_iff_subset.mpr (subset_closure : U ⊆ closure U)).mono
        inter_subset_right inter_subset_right
    have hVd : Φ.PairwiseDisjoint V := by
      intro F hF K hK hne
      by_cases he : q F = q K
      · by_cases hFB : F = B
        · subst F
          have hKB : K ≠ B := hne.symm
          have : A = K := by simpa [q, hKB] using he
          subst K
          exact hsplit.symm
        · have hKB : K = B := by
            by_contra hnKB
            exact hne (by simpa [q, hFB, hnKB] using he)
          subst K
          have : F = A := by simpa [q, hFB] using he
          subst F
          exact hsplit
      · have hne' : r (q F) ≠ r (q K) := fun h ↦ he (hri (hq F hF) (hq K hK) h)
        exact (hO.2 (mem_image_of_mem r (hq F hF)) (mem_image_of_mem r (hq K hK)) hne').mono
          (hVsub F) (hVsub K)
    refine ⟨V, ⟨?_, hVd⟩, le_antisymm ?_ ?_⟩
    · intro F hF
      by_cases hFA : F = A
      · subst F
        rw [hVA]
        refine ⟨((hO.1 _ (mem_image_of_mem r hAP)).1).inter hu, ?_⟩
        exact subset_inter ((hsub A).trans (hO.1 _ (mem_image_of_mem r hAP)).2) haU
      by_cases hFB : F = B
      · subst F
        rw [hVB]
        refine ⟨((hO.1 _ (mem_image_of_mem r hAP)).1).inter isClosed_closure.isOpen_compl, ?_⟩
        refine subset_inter (?_ : B ⊆ O (r A)) (haway B hB hAB.symm)
        calc
          B ⊆ A ∪ B := subset_union_right
          _ = r A := hrA.symm
          _ ⊆ O (r A) := (hO.1 _ (mem_image_of_mem r hAP)).2
      simpa [V, q, hFA, hFB] using
        (show IsOpen (O (r (q F))) ∧ F ⊆ O (r (q F)) from
          ⟨hVo F hF, (show F ⊆ r (q F) by simpa [q, hFB] using hsub F).trans (hOsub F hF)⟩)
    · intro x hx
      obtain ⟨F, hF, hxF⟩ := mem_iUnion₂.mp hx
      exact mem_iUnion₂.mpr ⟨r (q F), mem_image_of_mem r (hq F hF), hVsub F hxF⟩
    · intro x hx
      obtain ⟨_, ⟨F, hF, rfl⟩, hxF⟩ := mem_iUnion₂.mp hx
      by_cases hFA : F = A
      · subst F
        by_cases hxU : x ∈ U
        · exact mem_iUnion₂.mpr ⟨A, hA, hVA.symm ▸ And.intro hxF hxU⟩
        · have hxC : x ∉ closure U := by
            intro hxcl
            have hxFr : x ∈ frontier U := by rw [frontier, hu.interior_eq]; exact ⟨hxcl, hxU⟩
            have hxRC : x ∈ r C := hrC.symm ▸ Or.inr hxFr
            exact Set.disjoint_left.mp
              (hO.2 (mem_image_of_mem r hAP) (mem_image_of_mem r hCP)
                (fun he ↦ hAC (hri hAP hCP he))) hxF ((hO.1 _ (mem_image_of_mem r hCP)).2 hxRC)
          exact mem_iUnion₂.mpr ⟨B, hB, hVB.symm ▸ And.intro hxF hxC⟩
      · have hFB : F ≠ B := fun he ↦ hF.2 (mem_singleton_iff.mpr he)
        exact mem_iUnion₂.mpr ⟨F, hF.1, by simpa [V, hFA, hFB] using hxF⟩

/-- Expansion of sequences of closed systems of bounded size. The predicate on the
set of active rows allows both requiring every row to be nonempty and requiring
at least one nonempty row. -/
def ExpandsSystems (P : Set ℕ → Prop) (m : ℕ) (X : Type) [TopologicalSpace X] : Prop :=
  ∀ Φ : ℕ → Set (Set X),
    (∀ n, (∀ F ∈ Φ n, IsClosed F) ∧ (Φ n).PairwiseDisjoint id ∧
      (Φ n).Finite ∧ (Φ n).ncard ≤ m) → P {n | (Φ n).Nonempty} →
    ∃ O : ℕ → Set X → Set X,
      (∀ n, Expands (Φ n) (O n)) ∧ (⋃ n, ⋃ F ∈ Φ n, O n F) = univ

/-- Shortening the systems leaves the set of active rows unchanged and lifting
the expansions preserves the union in each row. -/
theorem expandsSystems_succ [NormalSpace X] {m : ℕ} (hm : 2 ≤ m) {P : Set ℕ → Prop}
    (hw : ExpandsSystems P m X) : ExpandsSystems P (m + 1) X := by
  intro Φ hΦ hne
  choose Ψ hc hd hf hn hactive hlift using fun n ↦
    shorten_closed_row hm (Φ n) (hΦ n).1 (hΦ n).2.1 (hΦ n).2.2.1 (hΦ n).2.2.2
  have he : {n | (Φ n).Nonempty} = {n | (Ψ n).Nonempty} := Set.ext hactive
  obtain ⟨O, hO, hcov⟩ := hw Ψ (fun n ↦ ⟨hc n, hd n, hf n, hn n⟩) (he ▸ hne)
  choose V hV hrow using fun n ↦ hlift n (O n) (hO n)
  exact ⟨V, hV, by simpa only [hrow] using hcov⟩

/-- TBE-OP-4023. The weak m-C property implies the weak (m+1)-C property. -/
theorem tbe_op_4023 : FedorchukCompactMetricWeakMCStability := by
  intro m hm X _ _ _ hw
  have h : ExpandsSystems Set.Nonempty m X := by
    intro Φ hΦ hne
    by_contra hn
    exact hw.2.2 Φ hΦ ⟨hne, hn⟩
  exact ⟨hw.1, hw.2.1, fun Φ hΦ hess ↦ hess.2 (expandsSystems_succ hm h Φ hΦ hess.1)⟩

end TopologyByExample.OpenProblems.CoverTests
