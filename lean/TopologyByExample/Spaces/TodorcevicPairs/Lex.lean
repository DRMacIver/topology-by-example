/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TodorcevicPairs.Thin
public import Mathlib.SetTheory.Cardinal.Cofinality.Club
public import TopologyByExample.Theorems.TodorcevicPart02

/-!
# Two orientations of the coherent tree on the countable ordinals

Compare two coherent functions at their first disagreement on their common domain.
An unbounded family of them contains increasing and decreasing pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Cardinal Order Ordinal
open TopologyByExample.TodorcevicStrongS

namespace TopologyByExample.TodorcevicPairs.Lex

open OmegaOne

local notation "Ω" => OmegaOne

theorem regular : IsRegularCardinalOrder Ω := by
  constructor
  change typeLT (ω₁ : Ordinal.{0}).ToType ≤ (Order.cof (ω₁ : Ordinal.{0}).ToType).ord
  rw [Ordinal.type_toType, Ordinal.cof_toType, Cardinal.cof_omega_one]
  simp

attribute [local instance] regular

theorem uncountable_cof : ℵ₀ < Order.cof Ω := by
  rw [cof_eq_cardinalMk, aleph0_lt_mk_iff]
  infer_instance

/-- Strict comparison at a first disagreement in the common domain. -/
def Before (a b : Ω) : Prop :=
  ∃ z, z < a ∧ z < b ∧ (∀ y < z, coherentSeq a y = coherentSeq b y) ∧
    coherentSeq a z < coherentSeq b z

variable {a b c : Ω}

theorem Before.trans (h : Before a b) (g : Before b c) : Before a c := by
  obtain ⟨y, ha, _, he, hl⟩ := h
  obtain ⟨z, _, hc, hf, hm⟩ := g
  rcases lt_trichotomy y z with hy | rfl | hz
  · exact ⟨y, ha, hy.trans hc, fun w hw ↦ (he w hw).trans (hf w (hw.trans hy)),
      hl.trans_eq (hf y hy)⟩
  · exact ⟨y, ha, hc, fun w hw ↦ (he w hw).trans (hf w hw), hl.trans hm⟩
  · exact ⟨z, hz.trans ha, hc, fun w hw ↦ (he w (hw.trans hz)).trans (hf w hw),
      (he z hz).trans_lt hm⟩

theorem Before.ne (h : Before a b) : a ≠ b := by
  rintro rfl
  obtain ⟨z, _, _, _, hz⟩ := h
  exact lt_irrefl _ hz

/-- The reflexive partial order, with the option of reversing it. -/
def Rel (d : Bool) (a b : Ω) : Prop :=
  a = b ∨ (if d then Before b a else Before a b)

theorem refl (d : Bool) (a : Ω) : Rel d a a := .inl rfl

theorem trans (d : Bool) (h : Rel d a b) (g : Rel d b c) : Rel d a c := by
  rcases h with rfl | h
  · exact g
  rcases g with rfl | g
  · exact .inr h
  right
  cases d
  · exact Before.trans h g
  · exact Before.trans g h

theorem antisymm (h : Rel false a b) (g : Rel true a b) : a = b := by
  rcases h with h | h
  · exact h
  rcases g with g | g
  · exact g
  exact absurd rfl (((show Before a b from h).trans g).ne)

private theorem between {z : Ω} (ha : z < a) (hb : z < b) (hc : z < c)
    (he : ∀ y ≤ z, coherentSeq a y = coherentSeq c y)
    (hne : coherentSeq a z ≠ coherentSeq b z) :
    (Before a b ∧ Before c b) ∨ (Before b a ∧ Before b c) := by
  let D := {y | coherentSeq a y ≠ coherentSeq b y}
  have hn : D.Nonempty := ⟨z, hne⟩
  let y := wellFounded_lt.min D hn
  have hy : y ≤ z := le_of_not_gt (wellFounded_lt.not_lt_min D hne)
  have hd : coherentSeq a y ≠ coherentSeq b y := wellFounded_lt.min_mem D hn
  have h₁ (w : Ω) (hw : w < y) : coherentSeq a w = coherentSeq b w :=
    by_contra fun hh ↦ wellFounded_lt.not_lt_min D hh hw
  have h₂ (w : Ω) (hw : w < y) : coherentSeq c w = coherentSeq b w :=
    (he w (hw.le.trans hy)).symm.trans (h₁ w hw)
  rcases lt_or_gt_of_ne hd with h | h
  · exact .inl ⟨⟨y, hy.trans_lt ha, hy.trans_lt hb, h₁, h⟩,
      ⟨y, hy.trans_lt hc, hy.trans_lt hb, h₂, (he y hy).symm.trans_lt h⟩⟩
  · exact .inr ⟨⟨y, hy.trans_lt hb, hy.trans_lt ha, fun w hw ↦ (h₁ w hw).symm, h⟩,
      ⟨y, hy.trans_lt hb, hy.trans_lt hc, fun w hw ↦ (h₂ w hw).symm,
        h.trans_eq (he y hy)⟩⟩

variable {s : Set Ω}

private theorem stabilize_values (hs : IsCofinal s) (d : Bool)
    (h : ∀ a ∈ s, ∀ b ∈ s, a < b → ¬ Rel d a b) (z : Ω) :
    ∃ n : ℕ, ∃ a, z < a ∧ ∀ b ∈ s, a < b → coherentSeq b z = n := by
  obtain ⟨η, hz⟩ := exists_gt z
  have hc : (coherentRestriction η '' {a ∈ s | η < a}).Countable := by
    apply (countable_coherentRestrictions η).mono
    rintro _ ⟨a, ha, rfl⟩
    exact ⟨⟨a, ha.2.le⟩, rfl⟩
  obtain ⟨t, ht, ht', f, hf⟩ :=
    stabilize_image uncountable_cof (tail hs η) (coherentRestriction η) hc
  obtain ⟨a, ha, _⟩ := ht' η
  have hza : z < a := hz.trans (ht ha).2
  refine ⟨coherentSeq a z, a, hza, fun b hb hab ↦ ?_⟩
  obtain ⟨c, ⟨hc, hbc⟩, _⟩ := tail ht' b b
  have h₁ := h a (ht ha).1 b hb hab
  have h₂ := h b hb c (ht hc).1 hbc
  by_contra hne
  have he (y : Ω) (hy : y ≤ z) : coherentSeq a y = coherentSeq c y :=
    congrFun ((hf a ha).trans (hf c hc).symm) ⟨y, hy.trans_lt hz⟩
  rcases between hza (hza.trans hab) (hza.trans (hab.trans hbc)) he (Ne.symm hne)
    with ⟨hab', hcb'⟩ | ⟨hba', hbc'⟩
  · cases d
    · exact h₁ (.inr hab')
    · exact h₂ (.inr hcb')
  · cases d
    · exact h₂ (.inr hbc')
    · exact h₁ (.inr hba')

/-- Neither orientation admits a cofinal set with all increasing ordinal pairs excluded. -/
theorem compare_pair (hs : IsCofinal s) (d : Bool) :
    ∃ a ∈ s, ∃ b ∈ s, a < b ∧ Rel d a b := by
  by_contra! h
  choose n a ha hn using stabilize_values hs d h
  obtain ⟨t, _, ht, m, hm⟩ := stabilize uncountable_cof IsCofinal.univ n
  have hi : t.Infinite := fun hf ↦
    uncountable_cof.not_ge ((cof_le ht).trans hf.countable.le_aleph0)
  obtain ⟨u, hut, hu, hui⟩ := hi.exists_subset_countable_infinite
  obtain ⟨c, hc⟩ := OmegaOne.bddAbove_of_countable (hu.image a)
  obtain ⟨b, ⟨hb, hcb⟩, _⟩ := tail hs c c
  apply hui
  refine (finite_coherentSeq_le b m).subset fun z hz ↦ ?_
  have hab := (hc (mem_image_of_mem a hz)).trans_lt hcb
  exact ⟨(ha z).trans hab, ((hn z b hb hab).trans (hm z (hut hz))).le⟩

end TopologyByExample.TodorcevicPairs.Lex
