/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DiamondRowsThinning

/-!
# Matching prescribed values on a disjoint family of columns

Select an uncountable subfamily with fixed values on the common rows
and the same matrix of bits on its own column tuple. For a late row
petal outside the countable exception, prescribe exactly the bits
of that late tuple on a selected earlier tuple.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal

namespace TopologyByExample.DiamondRows

open Tsaban

variable {K : Type} [Finite K] {X : Set Cantor} {T : Set Ω} {m : ℕ}

/-- Recurrence of patterns on all disjoint families of column tuples. -/
def Matching (X : Set Cantor) : Prop :=
  ∀ {K : Type} [Finite K] {T : Set Ω} {m : ℕ}, ¬ T.Countable →
    ∀ z : Ω → K → Cantor, (∀ a i, z a i ∈ X) →
    ∀ v : Ω → Fin m → Ω, (∀ a ∈ T, Function.Injective (v a)) →
    (T.Pairwise fun a b ↦ Disjoint (range (v a)) (range (v b))) →
    ∃ a ∈ T, ∃ b ∈ T, a < b ∧ ∀ i j, z b i (v a j) = z a i (v a j)

/-- A later list of rows agrees with an earlier one on the earlier tuple of
columns. Take the Δ-system of row values before selecting columns. -/
theorem Simultaneous.matching (h : Simultaneous X) (ht : ¬ T.Countable)
    (z : Ω → K → Cantor) (hz : ∀ a i, z a i ∈ X)
    (v : Ω → Fin m → Ω) (hi : ∀ a ∈ T, Function.Injective (v a))
    (hd : T.Pairwise fun a b ↦ Disjoint (range (v a)) (range (v b))) :
    ∃ a ∈ T, ∃ b ∈ T, a < b ∧ ∀ i j, z b i (v a j) = z a i (v a j) := by
  classical
  have := Fintype.ofFinite K
  let V (a : Ω) := Finset.univ.image (z a)
  obtain ⟨U, hU, hu, R, hr⟩ := delta ht V
  let tag (a : Ω) := ((fun i : K ↦ {y : R | z a i = y.val}), fun i j ↦ z a i (v a j))
  obtain ⟨B, hB, hb, he⟩ := thin hu tag
  have hsub := hB.trans hU
  by_cases hm : 0 < m
  · have hinj : InjOn v B := by
      intro a ha b hb hab
      by_contra hn
      exact disjoint_left.mp (hd (hsub ha) (hsub hb) hn) (mem_range_self ⟨0, hm⟩)
        (by rw [← hab]; exact mem_range_self _)
    have hlarge : ¬ (v '' B).Countable := fun hc ↦ hb
      (MapsTo.countable_of_injOn (mapsTo_image v B) hinj hc)
    have hdisj : PairwiseDisjointTuples (v '' B) := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩ hn
      exact hd (hsub ha) (hsub hb) (ne_of_apply_ne _ hn)
    obtain ⟨E, hE, G, hG, hc, hp⟩ :=
      h hm _ hlarge (by rintro _ ⟨a, ha, rfl⟩; exact hi a (hsub ha)) hdisj
    choose r hmem hv using fun s : G ↦ hG s.property
    have : Countable G := hc.to_subtype
    obtain ⟨d, hd⟩ := OmegaOne.bddAbove_of_countable (countable_range r)
    obtain ⟨b, hbt, hdb, hmiss⟩ :=
      late_petal hb (fun a ↦ V a \ R) (hr.mono hB) hE d
    have hs : ↑(V b \ R) ⊆ X \ E := by
      intro y hy
      obtain ⟨i, -, rfl⟩ := Finset.mem_image.mp (Finset.mem_sdiff.mp hy).1
      exact ⟨hz _ _, hmiss _ hy⟩
    obtain ⟨s, hsg, hs'⟩ := hp _ hs (Finset.finite_toSet _) (fun y j ↦ y (v b j))
    let a := r ⟨s, hsg⟩
    have hat : a ∈ B := hmem _
    have hev : v a = s := hv _
    refine ⟨a, hsub hat, b, hsub hbt, (hd (mem_range_self _)).trans_lt hdb, ?_⟩
    intro i j
    have eq := he b hbt a hat
    by_cases hR : z b i ∈ R
    · have htag := congrFun (congrArg Prod.fst eq) i
      have hh : z a i = z b i :=
        (Set.ext_iff.mp htag (⟨z b i, hR⟩ : R)).mp rfl
      rw [hh]
    have hy : z b i ∈ V b \ R := Finset.mem_sdiff.mpr
      ⟨Finset.mem_image.mpr ⟨i, Finset.mem_univ _, rfl⟩, hR⟩
    exact (show z b i (v a j) = z b i (v b j) by rw [hev]; exact hs' _ hy j).trans
      (congrFun (congrFun (congrArg Prod.snd eq) i) j)
  obtain ⟨a, ha⟩ : B.Nonempty := ne_empty_iff_nonempty.mp (fun h ↦ hb (h ▸ countable_empty))
  obtain ⟨b, hb', hba⟩ := not_subset.mp (fun h ↦ hb ((OmegaOne.countable_Iic a).mono h))
  exact ⟨a, hsub ha, b, hsub hb', lt_of_not_ge hba, fun _ j ↦ (hm (Nat.zero_lt_of_lt
    j.isLt)).elim⟩

end TopologyByExample.DiamondRows
