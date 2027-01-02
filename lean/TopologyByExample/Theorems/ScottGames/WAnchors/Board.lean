/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Resources

/-!
# A packet grid from arbitrary closed families

The two finite colour channels can be imposed at the same time as
the ordinal cover condition. First choose the diagonal sequence making
membership and colours converge at the desired rates, then thin for
the bounds on the covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

open PacketScott ScottGame He

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources] {s : ℚ} {ι : Type}

theorem rank_bound {t r c D} (h : fits t r c D) :
    ∃ a : Level, ∀ e ∈ D, e.1 < a := by
  obtain ⟨e, he⟩ := (((thin h).image Prod.fst).insert (Classical.arbitrary _)).exists_eq_range
    (insert_nonempty _ _)
  obtain ⟨a, ha⟩ := level_later e
  refine ⟨a, fun b hb ↦ ?_⟩
  have hx : b.1 ∈ range e := he ▸ mem_insert_of_mem _ (mem_image_of_mem Prod.fst hb)
  obtain ⟨n, hn⟩ := hx
  exact hn ▸ ha n

/-- An ordinal support at each cell. -/
def project (E : Board Level) : SequentialScott.Tokens.Board OmegaOne :=
  {z | z.2 ∈ code '' row E z.1}

theorem select (f : Ultrafilter ι) (E : ι → Board Level)
    (hh : ∀ i, Above (E i) s) (h : ∀ i c, fits (CoverFamilies.high s) (p s) c (row (E i) c))
    (T : ℕ → ι → Prop) (ht : ∀ n, ∀ᶠ i in (f : Filter ι), T n i) :
    ∃ (e : ℕ → ι) (B : ℕ → Board Level), (∀ n, T n (e n)) ∧
      (∀ n, Above (B n) s) ∧ (∀ n c, fits (CoverFamilies.low s) (u s) c (row (B n) c)) ∧
      Antitone B ∧ (∀ n, E (e n) ⊆ B n) ∧ (∀ z, (∀ n, z ∈ B n) ↔ z ∈ limSet f E) := by
  classical
  have hl : (limSet f E).Countable :=
    countable_board (E := limSet f E) fun c ↦
      limit f (fun i ↦ row (E i) c) fun i ↦ h i c
  choose g hg he using fun c i ↦ (h i c).1
  let P (c : Cell) (i : ι) : Rule := ⟨g c i⟩
  let goal (v : Cell × ℕ × ℕ) (i : ι) :=
    (P v.1 i).g v.2.1 v.2.2 = (limitRule f (P v.1)).g v.2.1 v.2.2
  obtain ⟨a, ha, hm⟩ := CoverFamilies.both f E (fun i ↦ countable_board (h i)) hl
    (fun n i ↦ T n i ∧ ∀ v : Cell × ℕ × ℕ, cost s (index v.1 v.2.1 v.2.2) ≤ n → goal v i)
    (fun n ↦ (ht n).and ((eventually_all_finite (Rows.finite_budget s n)).mpr
      fun v _ ↦ entry f (P v.1) v.2.1 v.2.2))
  obtain ⟨r, hr, hw⟩ := CoverFamilies.widen_sequence (s := s) (H := Resources.system)
    (fun n ↦ project (E (a n))) (fun _ c ↦ (h _ c).2)
  let e n := a (r n)
  let B n := ⋃ i ≥ n, E (e i)
  refine ⟨e, B, fun n ↦ (ha n _ (hr n)).1, ?_, ?_, ?_,
    fun n _ hz ↦ mem_iUnion₂.mpr ⟨n, le_rfl, hz⟩, ?_⟩
  · intro n z hz
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp hz
    exact hh (e i) _ hi
  · intro n c
    refine ⟨⟨(coverRule s c f (P c) e n).g, cover_size f (P c) (hg c) e n, ?_⟩,
      (hw c).weaken le_rfl le_rfl ?_⟩
    · intro z hz j k
      obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (show (c, z) ∈ B n from hz)
      apply (he c (e i) z hi' j k).trans
      rcases le_or_gt (cost s (index c j k)) i with hk | hk
      · exact ((ha i _ (hr i)).2 (c, j, k) hk).le.trans Finset.subset_union_left
      exact fun _ hx ↦ Finset.mem_union_right _ (Finset.mem_biUnion.mpr
        ⟨i, Finset.mem_Ico.mpr ⟨hi, hk⟩, hx⟩)
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp (show (c, z) ∈ B n from hz)
    exact mem_iUnion.mpr ⟨i, z, hi, rfl⟩
  · intro n m hnm z hz
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp hz
    exact mem_iUnion₂.mpr ⟨i, hnm.trans hi, hi'⟩
  intro z
  obtain ⟨k, hk⟩ := eventually_atTop.mp (hm z)
  constructor
  · intro h
    obtain ⟨i, hi, hi'⟩ := mem_iUnion₂.mp (h k)
    exact (hk _ (hi.trans (hr i))).mp hi'
  intro h n
  exact mem_iUnion₂.mpr ⟨max k n, le_max_right _ _,
    (hk _ ((le_max_left k n).trans (hr _))).mpr h⟩

/-- The packet grid also satisfies the countable-support bound. -/
def grid : Grid Level where
  wf := wellFounded_lt
  later := level_later
  wide s := fits (CoverFamilies.low s) (u s)
  narrow s := fits (CoverFamilies.high s) (p s)
  few := few
  bound h := by
    obtain ⟨a, ha⟩ := rank_bound h
    exact ⟨a, fun b hb ↦ ha (b, 0, 0) (hb _)⟩
  one s c a := one_packet _ _ c a
  zero _ _ := ⟨Rows.empty _ _ _, by rw [image_empty]; exact Resources.system.empty _ _ _⟩
  widen := fun {s _ _} h ↦ fits_weaken h (CoverFamilies.lt_high s).le (p_lt s).le
  lower h ha := fits_weaken ha (CoverFamilies.lt_low h).le (gap h).le
  limit := limit
  select := select

instance : BoundEntries grid where
  strong := rank_bound

/-- The space to which the new points are adjoined. -/
abbrev Space := X grid

theorem countable_profile (x : Space) : x.E.Countable := countable_board x.bounds.1

theorem compact_wins {K : Set Space} (hk : IsCompact K) : WinsAround K := by
  refine (ScottGame.tests (X := Space) X.ht X.E open_height open_miss countable_profile ?_).wins hk
  intro V ho x hx
  obtain ⟨s, F, hw, hs⟩ := basis ho hx
  exact ⟨s, F, hw.1, hw.2, fun _ hy he ↦ hs ⟨hy, he⟩⟩

theorem w_space : WSpace Space := wSpace_iff.mpr fun _ ↦ compact_wins isCompact_singleton

end TopologyByExample.WAnchors
