/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Lex

/-!
# Common first disagreements for finite families

Pressing down and thinning place one and the same first disagreement in every varying
coordinate of an uncountable family of tuples of countable ordinals.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order
open TopologyByExample.TodorcevicStrongS

namespace TopologyByExample.TodorcevicPairs.Lex

open OmegaOne

local notation "Ω" => OmegaOne
attribute [local instance] regular

variable {I : Type} [Finite I] {s : Set Ω}

private theorem simultaneous_bound (u : I → Ω → Ω) (hu : ∀ i μ, μ ≤ u i μ)
    (μ : Ω) (hμ : ⊥ < μ) :
    ∃ κ < μ, ∀ i z, κ < z → z < μ → coherentSeq (u i μ) z = coherentSeq μ z := by
  let D (i : I) := {z | z < μ ∧ coherentSeq (u i μ) z ≠ coherentSeq μ z}
  have hd (i : I) : (D i).Finite := by
    rcases (hu i μ).eq_or_lt with h | h
    · simp [D, ← h]
    · exact finite_coherentSeq_ne h
  obtain ⟨κ, hκ, hk⟩ := exists_lt_forall_le_of_finite hμ (finite_iUnion hd) (by
    intro z hz
    obtain ⟨_, h⟩ := mem_iUnion.mp hz
    exact h.1)
  exact ⟨κ, hκ, fun i z hz hzm ↦ by_contra fun h ↦
    hz.not_ge (hk z (mem_iUnion.mpr ⟨i, hzm, h⟩))⟩

private theorem thin_prefixes (hs : IsCofinal s) (η : Ω) (u : I → Ω → Ω)
    (hu : ∀ i μ, μ ≤ u i μ) :
    ∃ t ⊆ s, IsCofinal t ∧ ∀ a ∈ t, ∀ b ∈ t, ∀ i z, z < η →
      coherentSeq (u i a) z = coherentSeq (u i b) z := by
  let p (a : Ω) (i : I) := coherentRestriction η (u i a)
  have hc : (p '' {a ∈ s | η < a}).Countable := by
    apply (countable_pi (fun _ : I ↦ countable_coherentRestrictions η)).mono
    rintro _ ⟨a, ha, rfl⟩ i
    exact ⟨⟨_, ha.2.le.trans (hu i a)⟩, rfl⟩
  obtain ⟨t, ht, ht', _, hf⟩ := stabilize_image uncountable_cof (tail hs η) p hc
  exact ⟨t, fun _ hx ↦ (ht hx).1, ht', fun a ha b hb i z hz ↦
    congrFun (congrFun ((hf a ha).trans (hf b hb).symm) i) ⟨z, hz⟩⟩

private theorem align (hs : IsClub s) (u : I → Ω → Ω) (hu : ∀ i μ, μ ≤ u i μ) :
    ∃ t ⊆ s, IsCofinal t ∧ ∀ a ∈ t, ∀ b ∈ t, Before a b → ∀ i, Before (u i a) (u i b) := by
  classical
  choose! κ hκ hk using simultaneous_bound u hu
  obtain ⟨k, h⟩ := exists_isStationary_preimage_singleton (f := κ) uncountable_cof.ne'
    ((hs.inter_Ioi ⊥).isStationary uncountable_cof.ne') (fun μ hμ ↦ hκ μ hμ.2)
  obtain ⟨v, hv, hv', hv''⟩ := thin_prefixes h.isCofinal (succ k) (fun _ : Unit ↦ id)
    (fun _ _ ↦ le_rfl)
  obtain ⟨t, ht, ht', ht''⟩ := thin_prefixes hv' (succ k) u hu
  have he (a : Ω) (ha : a ∈ t) (i : I) (z : Ω) (hz : k < z) (hza : z < a) :
      coherentSeq (u i a) z = coherentSeq a z :=
    hk a (hv (ht ha)).1.2 i z (lt_of_eq_of_lt (hv (ht ha)).2 hz) hza
  refine ⟨t, fun _ hx ↦ (hv (ht hx)).1.1, ht', fun a ha b hb hab i ↦ ?_⟩
  obtain ⟨z, hza, hzb, hprev, hlt⟩ := hab
  have hz : k < z := by
    by_contra! hle
    exact hlt.ne (hv'' a (ht ha) b (ht hb) () z (hle.trans_lt (lt_succ _)))
  refine ⟨z, hza.trans_le (hu i a), hzb.trans_le (hu i b), fun y hy ↦ ?_, ?_⟩
  · rcases le_or_gt y k with h | h
    · exact ht'' a ha b hb i y (h.trans_lt (lt_succ _))
    · rw [he a ha i y h (hy.trans hza), he b hb i y h (hy.trans hzb), hprev y hy]
  · rw [he a ha i z hz hza, he b hb i z hz hzb]
    exact hlt

private theorem select_rows (hs : IsCofinal s) (x : I → Ω → Ω) (μ : Ω) :
    ∃ a ∈ s, μ < a ∧ ∀ i, Grows s (x i) → μ < x i a := by
  classical
  have hc (i : I) : ∃ b, Grows s (x i) → ∀ a ∈ s, b ≤ a → μ < x i a := by
    by_cases h : Grows s (x i)
    · obtain ⟨b, hb⟩ := h μ
      exact ⟨b, fun _ ↦ hb⟩
    · exact ⟨μ, fun hh ↦ (h hh).elim⟩
  choose b hb using hc
  obtain ⟨c, hc⟩ := bound (mk_le_aleph0.trans_lt uncountable_cof) b
  obtain ⟨a, ⟨ha, hμ⟩, hca⟩ := tail hs μ c
  exact ⟨a, ha, hμ, fun i hi ↦ hb i hi a ha ((hc i).le.trans hca)⟩

/-- There is a pair comparable in a prescribed direction in every coordinate at once. -/
theorem compare_rows (hs : IsCofinal s) (x : Ω → I → Ω) (d : Bool) :
    ∃ a ∈ s, ∃ b ∈ s, a < b ∧ ∀ i, Rel d (x a i) (x b i) := by
  classical
  obtain ⟨t, hts, ht, ht'⟩ := thin hs (fun i a ↦ x a i)
  choose a ha hμ hg using select_rows ht (fun i b ↦ x b i)
  let u (i : I) (μ : Ω) := if Grows t (fun b ↦ x b i) then x (a μ) i else μ
  have hu (i : I) (μ : Ω) : μ ≤ u i μ := by
    unfold u
    split
    · exact (hg μ i ‹_›).le
    · exact le_rfl
  have hc : IsClub {ν | ∀ μ < ν, a μ < ν} :=
    IsClub.diag uncountable_cof.ne' fun μ ↦ isClub_Ioi (a μ)
  obtain ⟨v, hv, hv', hv''⟩ := align hc u hu
  obtain ⟨μ, h₁, ν, h₂, hmn, h⟩ := compare_pair hv' d
  refine ⟨a μ, hts (ha μ), a ν, hts (ha ν), (hv h₂ μ hmn).trans (hμ ν), fun i ↦ ?_⟩
  rcases ht' i with ⟨c, he⟩ | hi
  · exact .inl ((he _ (ha μ)).trans (he _ (ha ν)).symm)
  have he (γ : Ω) : u i γ = x (a γ) i := ite_eq_left hi
  rw [← he μ, ← he ν]
  rcases h with h | h
  · exact absurd h hmn.ne
  right
  cases d
  · exact hv'' μ h₁ ν h₂ h i
  · exact hv'' ν h₂ μ h₁ h i

end TopologyByExample.TodorcevicPairs.Lex
