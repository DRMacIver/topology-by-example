/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklyUniformL.Answers

/-!
# The countable selection lemma

At a correct guess every point at or beyond the cut acquires an answer.
Consequently the neighbourhoods selected at earlier points already
cover the whole subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.WeaklyUniformL

open Set
open SpecialAronszajn DiamondMetaLindelof

namespace Rules

namespace Marks

variable {u : Rules} {v : Stage → ℕ} {a b : Stage} (m : u.Marks v) (Y : Set Stage)

/-- Gather the finitely many conflicts at the high labels, the labels
whose presence must be prescribed, and the current prohibitions. -/
theorem avoid {s d w : Set Label} (hs : s.Finite) (hd : d.Finite)
    (hw : w.Finite) (hlo : w ⊆ below a) (ha : (Iio a).Nonempty) (u : Rules) :
    ∃ j < a, w ⊆ through j ∧ ∀ p ∈ (u.guide a).extra, p ∉ through j →
      p ∉ d ∧ ∀ q ∈ s, a ≤ q.1 → p ∉ u.conflict a q := by
  let c := ⋃ q ∈ {q ∈ s | a ≤ q.1}, u.conflict a q
  have hc : c.Finite :=
    (hs.sep _).biUnion fun q hq ↦ u.conflict_finite a q hq.2
  have hf := hw.union ((hd.union hc).inter_of_left (below a))
  obtain ⟨j, hj, hj'⟩ := finite_bound hf (union_subset hlo inter_subset_right) ha
  refine ⟨j, hj, fun _ h ↦ hj' (Or.inl h), fun p hp hn ↦ ?_⟩
  have hne : p ∉ d ∪ c := fun h ↦
    hn (hj' (Or.inr ⟨h, (u.guide a).sparse.below_cut hp⟩))
  exact ⟨fun h ↦ hne (Or.inl h),
    fun q hq he hx ↦ hne (Or.inr (mem_iUnion₂.mpr ⟨q, ⟨hq, he⟩, hx⟩))⟩

theorem hit (ha : Represents (u.guide a) (m.answer Y)) (hab : a ≤ b) (hb : b ∈ Y) :
    u.Hit a (u.row b) := by
  let W : Packet := ⟨(m.pack b).val ∩ below a, (m.pack b).property.inter_of_left _⟩
  have hw : W.val ⊆ below a := inter_subset_right
  have hw' : W.val ⊆ u.initial b :=
    fun p hp ↦ u.earlier (m.inside b hp.1) (below_mono hab hp.2)
  obtain ⟨s, d, hs, hd, hws, hs', hvalid, go⟩ := u.opportunity hab W.property hw'
  let H : Packet := ⟨s ∩ below a, hs.inter_of_left _⟩
  obtain ⟨j, hj, hjw, hfree⟩ := avoid hs hd W.property hw ha.1 u
  have hfit : ((H, W), j) ∈ queries a := ⟨⟨inter_subset_right, hw⟩, hj⟩
  obtain ⟨i, hi, hji, hlisted, hex⟩ := ha.2.2 _ hfit
  have hiw := hjw.trans (through_mono hji)
  have hh : H.val ⊆ u.row b := inter_subset_left.trans (hs'.trans (u.initial_subset b))
  obtain ⟨z, ⟨_, hz, hlow⟩, he⟩ := m.found Y (m.witness Y hi hb hh (W := W) rfl hiw)
  change m.answer Y ((H, W), i) = m.pack z at he
  change (m.pack z).val ∩ through i = W.val at hlow
  change (m.answer Y ((H, W), i)).val ∈ (u.guide a).answers at hlisted
  change (m.answer Y ((H, W), i)).val \ through i ⊆ (u.guide a).extra at hex
  rw [he] at hlisted hex
  have hlo := (ha.2.1 _ hlisted).1
  have high (p) (hp : p ∈ (m.pack z).val \ s) : p ∉ through i :=
    fun h ↦ hp.2 (hws (hlow ▸ (show p ∈ (m.pack z).val ∩ through i from ⟨hp.1, h⟩)))
  have hnew : (m.pack z).val \ s ⊆ (u.guide a).extra :=
    fun p hp ↦ hex ⟨hp.1, high p hp⟩
  have ok (p) (hp : p ∈ (m.pack z).val \ s) :=
    hfree p (hnew hp) fun h ↦ high p hp (through_mono hji h)
  have hv := hvalid.join (m.valid z) (u.row_valid z) hz (m.inside z) hlo hnew
    (fun q hq h p hp ↦ (ok p hp).2 q hq h)
  exact go _ ⟨hlisted, ⟨_, m.mem z⟩, (m.pack z).property, hlo, hv, hnew⟩
    (Set.disjoint_left.mpr fun p hp ↦ (ok p hp).1)

end Marks
theorem select (u : Rules) (Y : Set Stage) (v : Stage → ℕ) :
    ∃ S ⊆ Y, S.Countable ∧ ∀ b ∈ Y, ∃ i ∈ S, (i, v i) ∈ u.row b := by
  obtain ⟨m⟩ := u.marks v
  obtain ⟨a, ha⟩ := u.correct (m.answer Y)
  refine ⟨Y ∩ Iio a, inter_subset_left, (countable_Iio a).mono inter_subset_right, ?_⟩
  intro b hb
  rcases lt_or_ge b a with h | h
  · exact ⟨b, ⟨hb, h⟩, u.own b rfl⟩
  exact m.covered Y ha (m.hit Y ha h hb)

end Rules

end TopologyByExample.WeaklyUniformL
