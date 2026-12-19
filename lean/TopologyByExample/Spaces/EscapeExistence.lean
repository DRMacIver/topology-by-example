/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapeBase
public import TopologyByExample.Spaces.EscapeDiamond

/-!
# Global properties of the auxiliary space

At the appropriate closure points, all uncountable inputs are cofinal
below the stage. For a countable closed set one can request a hit above
its bound. For the selection property we close the stage under both the
codes of the witnesses and the indices bounding their exceptional sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open Set Order

namespace TopologyByExample.Escaping

open OrdinalCombinatorics

/-- The least countable ordinal serves as the empty supremum. -/
local instance : OrderBot I := WellFoundedLT.toOrderBot I

private theorem next_point {B : Set I} (h : ¬B.Countable) (b : I) : ∃ c ∈ B, b < c := by
  obtain ⟨b', hb⟩ := exists_gt b
  obtain ⟨c, hc, hbc⟩ := isCofinal_of_uncountable h b'
  exact ⟨c, hc, hb.trans_le hbc⟩

variable {o : Oracle} (l : Layout o)

private theorem free_trace {B : Set I} {a : I} (hl : IsSuccLimit a)
    (hc : ∀ b < a, ∃ c ∈ B, b < c ∧ c < a) : Free l.D l.E a (B ∩ Iio a) := by
  intro F hf
  have h : F.sup id < a := (Finset.sup_lt_iff hl.bot_lt).mpr hf
  obtain ⟨c, hB, hlt, ha⟩ := hc _ h
  exact ⟨c, ⟨hB, ha⟩, fun i hi hm ↦ hlt.not_ge
    ((show c ≤ i from l.below i hm).trans (Finset.le_sup (f := id) hi))⟩

private theorem bound_codes (code : ℕ → Finset I → I) (P : ℕ → Finset I → Finset I) (b : I) :
    ∃ c : I, ∀ m (F : Finset I), (↑F : Set I) ⊆ Iic b →
      code m F < c ∧ ∀ i ∈ P m F, i < c := by
  have hb : (Iic b).Countable := by
    rw [← insert_Iio]
    exact (to_countable (Iio b)).insert b
  let G := {F : Finset I | (↑F : Set I) ⊆ Iic b}
  have hg : G.Countable := by
    refine ((countable_ofPred_finite_subset hb).preimage
      (f := fun F : Finset I ↦ (↑F : Set I)) Finset.coe_injective).mono ?_
    exact fun F hF ↦ ⟨F.finite_toSet, hF⟩
  have : Countable G := hg.to_subtype
  let C := ⋃ m, ⋃ F : G, insert (code m F.val) (P m F.val : Set I)
  have hc : C.Countable := countable_iUnion fun m ↦ countable_iUnion fun F ↦
    (P m F.val).countable_toSet.insert _
  obtain ⟨c, h⟩ := exists_bound_of_countable hc
  refine ⟨c, fun m F hF ↦ ⟨h (mem_iUnion₂.mpr ⟨m, ⟨F, hF⟩, mem_insert _ _⟩),
    fun i hi ↦ h (mem_iUnion₂.mpr ⟨m, ⟨F, hF⟩, Or.inr hi⟩)⟩⟩

private theorem selections (U : ℕ → Set (Set I))
    (h : ∀ (m : ℕ) (F : Finset I), ∃ C ∈ U m,
      (∃ P : Finset I, C ⊆ ⋃ i ∈ P, l.D i) ∧ ∀ i ∈ F, Disjoint C (l.D i ∪ l.E i)) :
    ∃ S : ℕ → Set I, (∀ m, S m ∈ U m) ∧
      ∀ (F : Finset I) (n : ℕ), ∃ m ≥ n, ∀ i ∈ F, Disjoint (S m) (l.D i ∪ l.E i) := by
  choose C hu hP hd using h
  choose P hp using hP
  have count (m) : ∀ s ∈ range (C m), s.Countable := by
    rintro _ ⟨F, rfl⟩
    exact ((P m F).countable_toSet.biUnion fun i _ ↦ l.cnt i).mono (hp m F)
  choose f hf using bound_codes (fun m F ↦ o.code m (C m F)) P
  obtain ⟨a, V, hl, hcl, hg, hv, hcode⟩ := o.covers (fun m ↦ range (C m)) count f
  have fit (m : ℕ) (F : Finset I) (he : ∀ i ∈ F, i < a) :
      ∃ s ∈ V m, (∃ P : Finset I, (∀ i ∈ P, i < a) ∧ s ⊆ ⋃ i ∈ P, l.D i) ∧
        ∀ i ∈ F, Disjoint s (l.D i ∪ l.E i) := by
    have hba : F.sup id < a := (Finset.sup_lt_iff hl.bot_lt).mpr he
    obtain ⟨hc, hb⟩ := hf (F.sup id) m F fun i hi ↦ Finset.le_sup (f := id) hi
    exact ⟨C m F, hcode m _ (mem_range_self F) (hc.trans (hcl _ hba)),
      ⟨P m F, fun i hi ↦ (hb i hi).trans (hcl _ hba), hp m F⟩, hd m F⟩
  obtain ⟨S, hs, hw⟩ := l.pick a V hg fit
  refine ⟨S, fun m ↦ ?_, hw⟩
  obtain ⟨F, he⟩ := hv m (hs m)
  exact he ▸ hu m F

/-- Correct guesses give all four global requirements. -/
theorem Layout.toBase {q : Oracle} (l : Layout q) : Nonempty Base := by
  let t := l.t
  refine ⟨⟨l.toLocalData, ?_, ?_, ?_, selections l⟩⟩
  · intro B hn
    choose f hf hh using next_point hn
    obtain ⟨a, hl, hc, hg⟩ := q.escape B f
    have hfree := free_trace l (B := B) hl fun b hb ↦ ⟨_, hf b, hh b, hc b hb⟩
    obtain ⟨he, hi⟩ := l.escape _ _ hg inter_subset_right hfree
    exact ⟨a, he.trans inter_subset_left, hi⟩
  · intro B hb hcount
    obtain ⟨b, hs⟩ := exists_bound_of_countable hcount
    obtain ⟨a, hl, hc, hg⟩ := q.hit B (fun _ ↦ b)
    have ha : B ⊆ Iio a := hs.trans (Iio_subset_Iio (hc ⊥ hl.bot_lt).le)
    rw [inter_eq_left.mpr ha] at hg
    by_contra hn
    have free : Free l.D l.E a B := by
      intro F _
      obtain ⟨x, hx, h⟩ := not_subset.mp (show ¬B ⊆ ⋃ i ∈ F, l.D i ∪ l.E i from
        fun h ↦ hn ⟨F, h⟩)
      exact ⟨x, hx, fun i hi hxi ↦ h (mem_iUnion₂.mpr ⟨i, hi, hxi⟩)⟩
    have hm := l.hit _ _ hg ha free
    exact (lt_irrefl a) (ha (show a ∈ B from hb.closure_eq ▸ hm))
  · intro h B hn j
    choose p hp hlt using fun b n ↦ next_point (hn n) b
    choose f hf using fun b ↦ exists_bound_of_countable (countable_range (p b))
    obtain ⟨a, hl, hc, hg⟩ := q.height h B (fun b ↦ max j (f b))
    have hfree (n) : Free l.D l.E a (B n ∩ Iio a) := by
      refine free_trace l hl fun b hb ↦ ⟨p b n, hp b n, hlt b n, ?_⟩
      exact (show p b n < f b from hf b (mem_range_self n)).trans
        (max_lt_iff.mp (hc b hb)).2
    obtain ⟨he, hm⟩ := l.height _ _ _ hg (fun _ ↦ inter_subset_right) hfree
    exact ⟨a, (max_lt_iff.mp (hc ⊥ hl.bot_lt)).1, he,
      fun n ↦ closure_mono inter_subset_left (hm n)⟩

end TopologyByExample.Escaping
