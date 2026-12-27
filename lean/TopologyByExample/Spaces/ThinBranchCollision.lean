/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinBranchPairs

/-!
# A dense obstruction to small injections

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.ThinBranch

open RankedP

namespace Condition

variable {I A : Type}

theorem large_fibre {f : A → I} (hc : 𝔠 ≤ #I) (h : #I < #A) :
    ∃ i, 𝔠 < #{a | f a = i} := by
  by_contra! hn
  apply h.not_ge
  let F (i : I) := {a | f a = i}
  have hu : Set.univ ⊆ ⋃ i, F i := fun a _ ↦ mem_iUnion.mpr ⟨f a, rfl⟩
  rw [← mk_univ]
  exact (mk_le_mk_of_subset hu).trans ((mk_iUnion_le F).trans
    ((mul_le_mul' le_rfl ((ciSup_le' hn).trans hc)).trans_eq
      (mul_eq_self (aleph0_le_continuum.trans hc))))

variable (Z : Condition I → Set I → I → Prop)

/-- An assigned value is impossible for a particular mark. -/
def Failed (p : Condition I) : Prop :=
  ∃ b ∈ p.marks, ∀ q ≤ p, ∀ i, ¬ Z q b i

/-- Two distinct candidates are assigned the same value at weaker conditions. -/
def Collision (p : Condition I) : Prop :=
  ∃ b ∈ candidates I, ∃ c ∈ candidates I, b ≠ c ∧ ∃ i, ∃ q r, p ≤ q ∧ p ≤ r ∧
    Z q b i ∧ Z r c i

/-- Every potential assignment fails to be an injection on a dense set. -/
theorem dense (hc : 𝔠 ≤ #I) (hl : #I < #(candidates I)) (p : Condition I) :
    ∃ q ≤ p, Failed Z q ∨ Collision Z q := by
  by_cases h : ∃ q ≤ p, Failed Z q
  · obtain ⟨q, hq, hf⟩ := h
    exact ⟨q, hq, Or.inl hf⟩
  let A := candidates I \ parts p.letters
  have ha : #I < #A := by
    by_contra! hn
    apply hl.not_ge
    have ht : candidates I ⊆ A ∪ parts p.letters := subset_sdiff_union _ _
    exact (mk_le_mk_of_subset ht).trans ((mk_union_le _ _).trans
      ((add_le_add hn ((parts_le (countable_le p.count_letters)).trans hc)).trans_eq
        (add_eq_self (aleph0_le_continuum.trans hc))))
  have claim (a : A) : ∃ q ≤ p, a.val ∈ q.marks ∧ ∃ i, Z q a.val i := by
    obtain ⟨s, hs, hm⟩ := p.extra a.property.1 (fun h' ↦
      a.property.2 ⟨a.property.1.1, h'⟩)
    have : ¬ ∀ q ≤ s, ∀ i, ¬ Z q a.val i :=
      fun hn ↦ h ⟨s, hs, a.val, hm, hn⟩
    push Not at this
    obtain ⟨q, hq, i, hi⟩ := this
    exact ⟨q, hq.trans hs, hq.1 hm, i, hi⟩
  choose f hf hm g hg using claim
  obtain ⟨i, hi⟩ := large_fibre (f := g) hc ha
  let T := {a | g a = i}
  obtain ⟨a, b, hn, q, ha, hb⟩ :=
    pair (fun a : T ↦ f a.val) (fun a ↦ a.val.val)
      (Subtype.val_injective.comp Subtype.val_injective) (fun a ↦ hm a.val) hi
  refine ⟨q, ha.trans (hf a.val), Or.inr ⟨a.val, a.val.property.1, b.val,
    b.val.property.1, fun he ↦ hn (Subtype.ext (Subtype.ext he)), i,
    f a.val, f b.val, ha, hb, ?_, ?_⟩⟩
  · exact a.property ▸ hg a.val
  exact b.property ▸ hg b.val

end Condition

end TopologyByExample.ThinBranch
