/-
Copyright (c) 2026 Deklan Webster and David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster, David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.Jakovlev.RankedAvoid

/-!
# Adding one point to the ranked space

Use the one-point construction in Deklan Webster's ranked system proof,
with the neighbourhoods chosen to escape all earlier columns. Countability
of first neighbourhoods is now part of the induction.

The original proof was written by Claude Opus 5.6 (Anthropic's AI model) working
under the direction of Deklan Webster. This adaptation was written by
Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.LongRanked

open RankedSystem

variable {S : Stage → Set Stage} {N : Stage → Data} {c : Cuts} {x : Stage}

/-- At a new point, either use the discrete neighbourhood or add a limit of
the chosen sequence of blocks. -/
theorem exists_step (hr : S x = ∅ ∨ Reaches (col x) (S x))
    (h : ∀ y < x, Good S N y) (ha : ∀ y < x, Escapes c y (N y))
    (hc : ∀ y < x, ((N y).1 0).Countable) :
    ∃ e : Data, Step (S x) x (fun y ↦ N y.val) e ∧ Escapes c x e ∧ (e.1 0).Countable := by
  classical
  by_cases hT : S x ⊆ Iio x ∧ (S x).Infinite ∧
      (∃ n, ∀ y : Iio x, y.val ∈ S x → (N y.val).2 ≤ n) ∧
      ∀ y : Iio x, ∃ j, ((N y.val).1 j ∩ S x).Finite
  swap
  · refine ⟨(fun _ ↦ {x}, 0), ⟨fun _ _ _ ↦ subset_rfl, fun _ ↦ mem_singleton x,
      fun _ hy hyx ↦ (hyx hy).elim, fun _ y hy ↦ ((mem_Iio.mp y.property).ne hy).elim,
      fun y ↦ ⟨0, ?_⟩, fun _ y _ ↦ ⟨0, ?_⟩, fun _ ↦ ⟨∅, finite_empty, subset_union_left⟩,
      fun h1 h2 h3 ↦ .inl ?_⟩, fun n ↦ ⟨0, ?_⟩, countable_singleton x⟩
    · exact disjoint_singleton_left.mpr fun h1 ↦
        ((h y.val y.property).le h1).not_gt y.property
    · exact disjoint_singleton_right.mpr fun h1 ↦
        ((h y.val y.property).le h1).not_gt y.property
    · by_contra! h4
      exact hT ⟨h1, h2, h3, fun y ↦ let ⟨j, hj⟩ := h4 y; ⟨j, hj⟩⟩
    · rintro _ (rfl : _ = x) hn
      exact lt_irrefl _ (mem_Iio.mp (c.below _ _ hn))
  obtain ⟨hTx, hTi, ⟨n, hn⟩, hTf⟩ := hT
  have ht := hr.resolve_left hTi.nonempty.ne_empty
  obtain ⟨s, j, hsT, hj, hcuts⟩ := choose_blocks ht hTx h ha hTf
  have hsx (k : ℕ) : s k < x := hTx (hsT k)
  let V (k : ℕ) : Set Stage := (N (s k)).1 (j k)
  have hV (k : ℕ) : V k ⊆ (N (s k)).1 0 := (h _ (hsx k)).sub _
  have hVx {k : ℕ} {z : Stage} (hz : z ∈ V k) : z < x :=
    ((h _ (hsx k)).le (hV k hz)).trans_lt (hsx k)
  let M (m : ℕ) : Set Stage := insert x (⋃ k ≥ m, V k)
  have hMV {m : ℕ} {z : Stage} (hz : z ∈ M m) (hzx : z ≠ x) : ∃ k ≥ m, z ∈ V k := by
    obtain ⟨k, hk, hw⟩ := mem_iUnion₂.mp (hz.resolve_left hzx)
    exact ⟨k, hk, hw⟩
  have hxN (z : Iio x) : x ∉ (N z.val).1 0 := fun h1 ↦
    ((h z.val z.property).le h1).not_gt z.property
  refine ⟨(M, n + 1), ⟨fun a b hab ↦ insert_subset_insert (iUnion₂_subset fun k hk ↦
    subset_iUnion₂ (s := fun k (_ : k ≥ a) ↦ V k) k (hab.trans hk)), fun m ↦ mem_insert _ _,
    fun z hz hzx ↦ ?_, fun m z hz ↦ ?_, fun z ↦ ?_, fun m z hz ↦ ?_, fun m ↦ ?_,
    fun _ _ _ ↦ .inr fun m hf ↦ ?_⟩, fun d ↦ ?_, ?_⟩
  · obtain ⟨k, -, hk⟩ := hMV hz hzx
    refine ⟨hVx hk, Nat.lt_succ_of_le (show (N z).2 ≤ n from ?_)⟩
    have h1 : (N (s k)).2 ≤ n := hn ⟨s k, hsx k⟩ (hsT k)
    by_cases hzs : z = s k
    · rw [hzs]
      exact h1
    · exact ((h _ (hsx k)).lt (hV k hk) hzs).2.le.trans h1
  · obtain ⟨k, hk, hzk⟩ := hMV hz (mem_Iio.mp z.property).ne
    obtain ⟨i, hi⟩ := (h _ (hsx k)).exists_subset hzk
    exact ⟨i, hi.trans fun w hw ↦ .inr (mem_iUnion₂.mpr ⟨k, hk, hw⟩)⟩
  · obtain ⟨i, hi⟩ := hj z
    refine ⟨i, disjoint_left.mpr fun w hw hwz ↦ ?_⟩
    rcases hw with rfl | hw
    · exact hxN z hwz
    · obtain ⟨k, hk, hwk⟩ := mem_iUnion₂.mp hw
      exact disjoint_left.mp (hi k hk) hwk hwz
  · obtain ⟨i, hi⟩ := hj z
    have h1 (k : ℕ) : ∃ l, m ≤ k → Disjoint ((N z.val).1 l) (V k) := by
      by_cases hk : m ≤ k
      · have h2 : z.val ∉ V k := fun h3 ↦ hz (.inr (mem_iUnion₂.mpr ⟨k, hk, h3⟩))
        obtain ⟨l, hl⟩ := (h _ (hsx k)).exists_disjoint (h _ z.property) h2
        exact ⟨l, fun _ ↦ hl⟩
      · exact ⟨0, fun h ↦ (hk h).elim⟩
    choose l hl using h1
    refine ⟨(Finset.range i).sup l, disjoint_left.mpr fun w hw hwM ↦ ?_⟩
    have hw0 := (h _ z.property).sub _ hw
    rcases hwM with rfl | hwM
    · exact hxN z hw0
    · obtain ⟨k, hk, hwk⟩ := mem_iUnion₂.mp hwM
      by_cases hki : k < i
      · exact disjoint_left.mp (hl k hk) ((h _ z.property).anti
          (Finset.le_sup (Finset.mem_range.mpr hki)) hw) hwk
      · exact disjoint_left.mp (hi k (not_lt.mp hki)) hwk hw0
  · refine ⟨(fun k ↦ ⟨s k, hsx k⟩) '' Iio m, (finite_Iio m).image _, ?_⟩
    rintro w (rfl | hw)
    · exact .inl (.inl rfl)
    · obtain ⟨k, -, hwk⟩ := mem_iUnion₂.mp hw
      by_cases hk : m ≤ k
      · exact .inl (.inr (mem_iUnion₂.mpr ⟨k, hk, hwk⟩))
      · exact .inr (mem_iUnion₂.mpr ⟨_, ⟨k, not_le.mp hk, rfl⟩, hV k hwk⟩)
  · choose i hi using fun w : ↥(M m ∩ S x) ↦ hj ⟨w.val, hTx w.property.2⟩
    have := hf.to_subtype
    obtain ⟨b, hb⟩ := (finite_range i).bddAbove
    let k := max m b
    have hk : s k ∈ M m ∩ S x := ⟨.inr (mem_iUnion₂.mpr
      ⟨k, le_max_left _ _, (h _ (hsx k)).self _⟩), hsT k⟩
    have h1 : i ⟨_, hk⟩ ≤ k := (hb (mem_range_self _)).trans (le_max_right _ _)
    exact disjoint_left.mp (hi ⟨_, hk⟩ k h1) ((h _ (hsx k)).self _) ((h _ (hsx k)).self _)
  · obtain ⟨i, hi⟩ := hcuts d
    refine ⟨i, fun z hz hzc ↦ ?_⟩
    rcases hz with rfl | hz
    · exact lt_irrefl _ (mem_Iio.mp (c.below _ _ hzc))
    · obtain ⟨k, hk, hw⟩ := mem_iUnion₂.mp hz
      exact hi k hk _ hw hzc
  · exact (countable_iUnion fun k ↦ countable_iUnion fun _ ↦
      (hc _ (hsx k)).mono (hV k)).insert _

end TopologyByExample.OpenProblems.Resolved.LongRanked
