/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanFinite

/-!
# Decisions with a common finite support

Suppose that a decision about a finite Cohen condition depends on a parameter, and that every
parameter and condition can be extended to a decision. Then the parameter can be extended so that,
for one finite set `B` of bits, every condition with at most `N` bits in `B` is compatible with
a decision contained in `B`, all with a common value. This is a form of the endowment
lemma for Cohen forcing of A. Dow, F. D. Tall and W. A. R. Weiss.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.FiniteControl

open FanReflection

variable {β ρ V : Type*} [DecidableEq β] {A : β → Prop} {neg : β → β} [Preorder ρ]
  [SemilatticeSup V] {D : ρ → Finset β → V → Prop}

private theorem support_above (hb : Bits A neg) (hd : Decides A neg D) (N : ℕ) :
    ∀ (u : Finset β) (r : ρ), Cond A neg u → ∃ r' ≤ r, ∃ (v : V) (B : Finset β),
      (∀ z ∈ B, A z) ∧ ∀ t, Cond A neg t → u ⊆ t → ((t \ u) ∩ B).card ≤ N →
        ∃ t' ⊆ B, Cond A neg (t ∪ t') ∧ D r' t' v := by
  induction N with
  | zero =>
    intro u r hu
    obtain ⟨r', hr, t', hut, ht', v, hv⟩ := hd.dense r u hu
    refine ⟨r', hr, v, t' ∪ t'.image neg, fun z hz ↦ ?_, fun t ht hs hc ↦
      ⟨t', Finset.subset_union_left, ?_, hv⟩⟩
    · rcases Finset.mem_union.mp hz with hz | hz
      · exact ht'.1 z hz
      · obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
        exact hb.closed w (ht'.1 w hw)
    · by_contra hn
      obtain ⟨z, hz, hzt⟩ := exists_neg_mem hb ht ht' hn
      have hzu : neg z ∉ u := fun h ↦ ht'.2 z hz (hut h)
      have : neg z ∈ (t \ u) ∩ (t' ∪ t'.image neg) := Finset.mem_inter.mpr
        ⟨Finset.mem_sdiff.mpr ⟨hzt, hzu⟩,
          Finset.mem_union_right _ (Finset.mem_image_of_mem _ hz)⟩
      rw [Nat.le_zero, Finset.card_eq_zero] at hc
      exact Finset.notMem_empty _ (hc ▸ this)
  | succ N ih =>
    intro u r hu
    obtain ⟨r₀, hr, t₀, hut, ht₀, v₀, hv₀⟩ := hd.dense r u hu
    have key : ∀ T ⊆ t₀ \ u, ∃ r' ≤ r₀, ∃ (v : V) (B : Finset β), (∀ z ∈ B, A z) ∧
        ∀ z ∈ T, ∀ t, Cond A neg t → insert (neg z) u ⊆ t →
          ((t \ insert (neg z) u) ∩ B).card ≤ N →
            ∃ t' ⊆ B, Cond A neg (t ∪ t') ∧ D r' t' v := by
      intro T
      induction T using Finset.induction_on with
      | empty => exact fun _ ↦ ⟨r₀, le_rfl, v₀, ∅, by simp, by simp⟩
      | insert z T _ hi =>
        intro hT
        obtain ⟨r₁, h₁, v₁, B₁, hB₁, hs₁⟩ := hi ((Finset.subset_insert _ _).trans hT)
        have hz := Finset.mem_sdiff.mp (hT (Finset.mem_insert_self z T))
        obtain ⟨r₂, h₂, v₂, B₂, hB₂, hs₂⟩ :=
          ih _ r₁ (hu.insert_neg hb (ht₀.1 z hz.1) hz.2)
        refine ⟨r₂, h₂.trans h₁, v₁ ⊔ v₂, B₁ ∪ B₂, fun w hw ↦
          (Finset.mem_union.mp hw).elim (hB₁ w) (hB₂ w), fun w hw t ht hs hc ↦ ?_⟩
        rcases Finset.mem_insert.mp hw with rfl | hw
        · obtain ⟨t', h, h', h''⟩ := hs₂ t ht hs ((Finset.card_le_card
            (Finset.inter_subset_inter_left Finset.subset_union_right)).trans hc)
          exact ⟨t', h.trans Finset.subset_union_right, h', hd.mono h'' le_rfl le_sup_right⟩
        · obtain ⟨t', h, h', h''⟩ := hs₁ w hw t ht hs ((Finset.card_le_card
            (Finset.inter_subset_inter_left Finset.subset_union_left)).trans hc)
          exact ⟨t', h.trans Finset.subset_union_left, h', hd.mono h'' h₂ le_sup_left⟩
    obtain ⟨r', hr', v, B, hB, h⟩ := key _ subset_rfl
    refine ⟨r', hr'.trans hr, v₀ ⊔ v, t₀ ∪ t₀.image neg ∪ B, fun z hz ↦ ?_,
      fun t ht hs hc ↦ ?_⟩
    · rcases Finset.mem_union.mp hz with hz | hz
      · rcases Finset.mem_union.mp hz with hz | hz
        · exact ht₀.1 z hz
        · obtain ⟨w, hw, rfl⟩ := Finset.mem_image.mp hz
          exact hb.closed w (ht₀.1 w hw)
      · exact hB z hz
    by_cases hcomp : Cond A neg (t ∪ t₀)
    · exact ⟨t₀, Finset.subset_union_left.trans Finset.subset_union_left, hcomp,
        hd.mono hv₀ hr' le_sup_left⟩
    obtain ⟨z, hz, hzt⟩ := exists_neg_mem hb ht ht₀ hcomp
    have hzu : z ∉ u := fun hzu ↦ ht.2 z (hs hzu) hzt
    have hnu : neg z ∉ u := fun hn ↦ ht₀.2 z hz (hut hn)
    obtain ⟨t', h₁, h₂, h₃⟩ := h z (Finset.mem_sdiff.mpr ⟨hz, hzu⟩) t ht
      (Finset.insert_subset hzt hs) (by
        have : (t \ insert (neg z) u) ∩ B ⊂ (t \ u) ∩ (t₀ ∪ t₀.image neg ∪ B) := by
          refine Finset.ssubset_iff_subset_ne.mpr ⟨Finset.inter_subset_inter
            (Finset.sdiff_subset_sdiff subset_rfl (Finset.subset_insert _ _))
              Finset.subset_union_right, fun he ↦ ?_⟩
          have hm : neg z ∈ (t \ u) ∩ (t₀ ∪ t₀.image neg ∪ B) := Finset.mem_inter.mpr
            ⟨Finset.mem_sdiff.mpr ⟨hzt, hnu⟩, Finset.mem_union_left _
              (Finset.mem_union_right _ (Finset.mem_image_of_mem _ hz))⟩
          exact (Finset.mem_sdiff.mp (Finset.mem_inter.mp (he.symm ▸ hm)).1).2
            (Finset.mem_insert_self _ _)
        have := Finset.card_lt_card this
        omega)
    exact ⟨t', h₁.trans Finset.subset_union_right, h₂, hd.mono h₃ le_rfl le_sup_right⟩

/-- After an extension of the parameter there is a finite set `B` of bits such that every
condition with at most `N` bits in `B` is compatible with a decision contained in `B` with one
common value. -/
theorem exists_support (hb : Bits A neg) (hd : Decides A neg D) (N : ℕ) (r : ρ) :
    ∃ r' ≤ r, ∃ (v : V) (B : Finset β), (∀ z ∈ B, A z) ∧
      ∀ t, Cond A neg t → (t ∩ B).card ≤ N → ∃ t' ⊆ B, Cond A neg (t ∪ t') ∧ D r' t' v := by
  obtain ⟨r', hr, v, B, hB, h⟩ := support_above hb hd N ∅ r cond_empty
  exact ⟨r', hr, v, B, hB, fun t ht hc ↦ h t ht (Finset.empty_subset t) (by simpa using hc)⟩

end TopologyByExample.OpenProblems.Resolved.FiniteControl
