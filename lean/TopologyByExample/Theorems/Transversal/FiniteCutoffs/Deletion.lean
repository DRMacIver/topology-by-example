/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.FiniteCutoffs.Capture
import all TopologyByExample.Theorems.Transversal.Tests

/-!
# Finitely many deletions in each row

When capture fails, the centres at each assignment lie on countably
many coordinate fibres. Induction on the number of free coordinates
gives countably many tests that suffice to prevent every partial hit.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha.Transversal.FiniteCutoffs

open Paths

namespace Tests

variable {I Y C : Type} [Finite I] {T : Tests I Y} {s : ℕ → Set Y} {χ : Path → C} {c : C}

private theorem fewer_free {a : Set (I × Path)} {i : I} (hi : i ∈ free a) (w : Path) :
    (free (insert (i, w) a)).ncard < (free a).ncard := by
  refine ncard_lt_ncard ?_ (toFinite _)
  refine ⟨fun _ hj v hv ↦ hj v (mem_insert_of_mem _ hv), ?_⟩
  exact fun h ↦ h hi w (mem_insert _ _)

private def Detects (T : Tests I Y) (s : ℕ → Set Y) (a : Set (I × Path))
    (E : Set (Set Y)) : Prop :=
  E.Countable ∧ (∀ B ∈ E, ¬Large s B) ∧
    ∀ z, Matches a z → ∀ A, T.Passes A → ∀ x : ℕ → Y, (∀ n, x n ∈ A) →
      Tendsto (T.label ∘ x) atTop (𝓝 z) → ∃ B ∈ E, ∀ᶠ n in atTop, x n ∈ B

private theorem collect (hχ : Rich χ) (hc : T.Safe χ s c) (hs : ∀ r, T.Passes (s r))
    (hn : ¬∃ A, T.Passes A ∧ Large s A) (n : ℕ) :
    ∀ a : Set (I × Path), (free a).ncard = n → ∃ E, Detects T s a E := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    intro a ha
    obtain ⟨P, hp, hm⟩ := cover hχ hc hs hn a
    have : Countable P := hp.to_subtype
    choose F hF using fun (i : free a) (p : P) ↦
      ih _ ((fewer_free i.property p.val).trans_eq ha) (insert (i.val, p.val) a) rfl
    let W := {B ∈ ⋃ k, range fun z ↦ T.test a z k | ¬Large s B}
    have hw : W.Countable := countable_tests.mono fun _ h ↦ h.1
    refine ⟨W ∪ ⋃ i, ⋃ p, F i p, hw.union (countable_iUnion fun i ↦
      countable_iUnion fun p ↦ (hF i p).1), ?_, ?_⟩
    · rintro B (hB | hB)
      · exact hB.2
      obtain ⟨i, p, hp⟩ := mem_iUnion₂.mp hB
      exact (hF i p).2.1 B hp
    intro z hz A hA x hx ht
    by_cases h : z ∈ T.centres s a
    · obtain ⟨i, hi, hp⟩ := hm z h
      have hm' : Matches (insert (i, z i) a) z := by
        intro j w hw
        rcases mem_insert_iff.mp hw with he | he
        · obtain ⟨rfl, rfl⟩ := Prod.mk.inj he
          rfl
        exact hz j w he
      obtain ⟨B, hb, hev⟩ := (hF ⟨i, hi⟩ ⟨z i, hp⟩).2.2 z hm' A hA x hx ht
      exact ⟨B, .inr (mem_iUnion₂.mpr ⟨⟨i, hi⟩, ⟨z i, hp⟩, hb⟩), hev⟩
    have : ¬∀ k, Large s (T.test a z k) := fun he ↦ h ⟨hz, he⟩
    obtain ⟨k, hk⟩ := not_forall.mp this
    exact ⟨_, .inl ⟨mem_iUnion.mpr ⟨k, mem_range_self z⟩, hk⟩, hA.eventually_test hx ht hz k⟩

/-- Keep almost all of each row while avoiding each test on a tail
of the rows. -/
private theorem trim_tests {E : Set (Set Y)} (he : E.Countable) (hl : ∀ B ∈ E, ¬Large s B) :
    ∃ t : ℕ → Set Y, (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ B ∈ E, ∀ᶠ r in atTop, Disjoint (t r) B := by
  have : Countable E := he.to_subtype
  obtain ⟨e, hi⟩ := Countable.exists_injective_nat E
  let R (r : ℕ) := {B : E | e B ≤ r ∧ (s r ∩ B.val).Finite}
  let t (r : ℕ) := s r \ ⋃ B ∈ R r, B.val
  refine ⟨t, fun r ↦ ⟨sdiff_subset, ?_⟩, ?_⟩
  · have hf : (R r).Finite := ((finite_Iic r).preimage hi.injOn).subset fun _ h ↦ h.1
    refine (hf.biUnion (t := fun B ↦ s r ∩ B.val) fun _ h ↦ h.2).subset ?_
    intro y hy
    have : y ∈ ⋃ B ∈ R r, B.val := by_contra fun h ↦ hy.2 ⟨hy.1, h⟩
    obtain ⟨B, hb, h⟩ := mem_iUnion₂.mp this
    exact mem_iUnion₂.mpr ⟨B, hb, hy.1, h⟩
  intro B hb
  have hf : {r | (s r ∩ B).Infinite}.Finite := not_infinite.mp (hl B hb)
  obtain ⟨k, hk⟩ := hf.bddAbove
  filter_upwards [eventually_gt_atTop k, eventually_ge_atTop (e ⟨B, hb⟩)] with r hr he
  have h : (s r ∩ B).Finite := not_infinite.mp fun hin ↦ hr.not_ge (hk hin)
  exact disjoint_left.mpr fun _ hy hB ↦ hy.2 (mem_iUnion₂.mpr ⟨⟨B, hb⟩, ⟨he, h⟩, hB⟩)

/-- Without capture, finite deletions block every partial hit. Rows
can overlap and some rows can be finite. -/
theorem thin (hχ : Rich χ) (hc : T.Safe χ s c) (hs : ∀ r, T.Passes (s r))
    (hn : ¬∃ A, T.Passes A ∧ Large s A) :
    ∃ t : ℕ → Set Y, (∀ r, t r ⊆ s r ∧ (s r \ t r).Finite) ∧
      ∀ A, T.Passes A → {r | (t r ∩ A).Nonempty}.Finite := by
  obtain ⟨E, he, hl, hd⟩ := collect hχ hc hs hn _ ∅ rfl
  obtain ⟨t, ht, hm⟩ := trim_tests he hl
  refine ⟨t, ht, fun A ha ↦ not_infinite.mp fun hh ↦ ?_⟩
  choose r hr hgt using fun n ↦ hh.exists_gt n
  choose p hp using fun n ↦ (show (t (r n) ∩ A).Nonempty from hr n)
  obtain ⟨z, φ, hφ, hc⟩ := CompactSpace.tendsto_subseq (T.label ∘ p)
  obtain ⟨B, hb, hev⟩ := hd z (fun i w h ↦ (notMem_empty (i, w) h).elim)
    A ha (p ∘ φ) (fun n ↦ (hp (φ n)).2) hc
  have hr' : Tendsto r atTop atTop := tendsto_atTop_mono (fun n ↦ (hgt n).le) tendsto_id
  obtain ⟨n, hn, hd⟩ := (hev.and ((hr'.comp hφ.tendsto_atTop).eventually (hm B hb))).exists
  exact disjoint_left.mp hd (hp (φ n)).1 hn

end Tests

end TopologyByExample.Alpha.Transversal.FiniteCutoffs
