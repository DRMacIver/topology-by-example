/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.RudinPart03

/-!
# Points of cofinality `ω₁` in the realcompactification of Rudin's Dowker space

Let `S` be the space of all functions `x` on the natural numbers such that `x n` is an ordinal of
uncountable cofinality at most `ω_{n+1}`, with the topology given by products of half-open
intervals, and let `D` be the subspace of those `x` for which all `x n` have cofinality `ω₁`. If a
point `p` of `S` is in the closure of each of countably many subsets of `D`, then every
neighbourhood of `p` contains a point of `D` that is in all these closures. It is the limit of a
sequence of length `ω₁` that visits each of the sets cofinally often.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal Ordinal

namespace TopologyByExample.OpenProblems.Resolved.RudinFusion

open RudinDowker RudinRealcompactification

/-- The points all of whose coordinates have cofinality `ω₁`. -/
def smallPoints : Set RudinRealcompactification.Space :=
  {x | ∀ n, (ordinal (x.coord n)).cof = Cardinal.aleph ((0 : ℕ) + 1)}

/-- Membership in the set of points of cofinality `ω₁`. -/
theorem mem_smallPoints {x : RudinRealcompactification.Space} :
    x ∈ smallPoints ↔ ∀ n, (ordinal (x.coord n)).cof = Cardinal.aleph ((0 : ℕ) + 1) := Iff.rfl

/-- The points of cofinality `ω₁` belong to Rudin's space. -/
theorem smallPoints_subset_range : smallPoints ⊆ range inclusion := by
  intro x hx
  refine ⟨⟨x.coord, 2, fun n => ⟨x.cofinalities n, ?_⟩⟩, rfl⟩
  rw [hx n]
  exact Cardinal.aleph.strictMono (by norm_num)

/-- The recursion step. -/
private theorem step (F : ℕ → Set RudinRealcompactification.Space)
    (p : RudinRealcompactification.Space) (hp : ∀ n, p ∈ closure (F n)) (g : Ambient)
    (hg : ∀ k, g k < p.coord k) (m : ℕ) (a : Index 0)
    (h : ∀ b : Index 0, b < a → RudinRealcompactification.Space) :
    ∃ q, q ∈ F m ∧ q ∈ RudinRealcompactification.box g p.coord ∧ ∀ b (hb : b < a) (k : ℕ),
      ((h b hb).coord k < p.coord k → (h b hb).coord k < q.coord k) ∧
      ((ordinal (p.coord k)).cof = Cardinal.aleph ((0 : ℕ) + 1) →
        coordinateSequence p.coord k 0 b < ordinal (q.coord k)) := by
  classical
  let s (b : Iio a) (k : ℕ) : Coordinate k :=
    if hk : (ordinal (p.coord k)).cof = Cardinal.aleph ((0 : ℕ) + 1) then
      coordinate k (coordinateSequence p.coord k 0 b)
        ((coordinateSequence_lt p.coord k 0 hk b).le.trans (ordinal_le _))
    else zero k
  let t (b : Iio a) (k : ℕ) : Coordinate k :=
    if (h b b.property).coord k < p.coord k then (h b b.property).coord k else zero k
  have hs (b : Iio a) (k : ℕ) : s b k < p.coord k := by
    unfold s
    split_ifs with hk
    · rw [← ordinal_lt_ordinal, ordinal_coordinate]
      exact coordinateSequence_lt p.coord k 0 hk b
    · exact RudinRealcompactification.zero_lt_coord p k
  have ht (b : Iio a) (k : ℕ) : t b k < p.coord k := by
    unfold t
    split_ifs with hk
    · exact hk
    · exact RudinRealcompactification.zero_lt_coord p k
  obtain ⟨e, he⟩ := exists_surjective_nat (Option (Iio a))
  let lower (i : ℕ) : Ambient := fun k =>
    match e i with
    | none => g k
    | some b => max (s b k) (t b k)
  obtain ⟨l, hl, hle⟩ := RudinRealcompactification.exists_upper_bound_below p lower (by
    intro i k
    change (match e i with
      | none => g k
      | some b => max (s b k) (t b k)) < p.coord k
    cases e i with
    | none => exact hg k
    | some b => exact max_lt (hs b k) (ht b k))
  obtain ⟨q, hq, hqF⟩ := mem_closure_iff.mp (hp m) _
    (RudinRealcompactification.isOpen_box l p.coord) fun k => ⟨hl k, le_rfl⟩
  refine ⟨q, hqF, fun k => ⟨?_, (hq k).2⟩, fun b hb k => ?_⟩
  · obtain ⟨i, hi⟩ := he none
    have := hle i k
    simp only [lower, hi] at this
    exact this.trans_lt (hq k).1
  · obtain ⟨i, hi⟩ := he (some ⟨b, hb⟩)
    have h1 := hle i k
    simp only [lower, hi] at h1
    constructor
    · intro h2
      refine ((le_max_right _ _).trans h1).trans_lt (hq k).1 |>.trans_le' ?_
      simp only [t, ite_eq_left h2, le_refl]
    · intro h2
      have h3 := ((le_max_left _ _).trans h1).trans_lt (hq k).1
      simp only [s, dite_eq_left h2] at h3
      rwa [← ordinal_lt_ordinal, ordinal_coordinate] at h3

/-- A sequence of length `ω₁` that visits each of the sets cofinally often. -/
private theorem exists_sequence (F : ℕ → Set RudinRealcompactification.Space)
    (p : RudinRealcompactification.Space) (hp : ∀ n, p ∈ closure (F n)) (g : Ambient)
    (hg : ∀ k, g k < p.coord k) (m : Index 0 → ℕ) :
    ∃ h : Index 0 → RudinRealcompactification.Space, ∀ a, h a ∈ F (m a) ∧
      h a ∈ RudinRealcompactification.box g p.coord ∧ ∀ b, b < a → ∀ k : ℕ,
      ((h b).coord k < p.coord k → (h b).coord k < (h a).coord k) ∧
      ((ordinal (p.coord k)).cof = Cardinal.aleph ((0 : ℕ) + 1) →
        coordinateSequence p.coord k 0 b < ordinal ((h a).coord k)) := by
  have hwf : WellFounded fun a b : Index 0 => a < b := wellFounded_lt
  let h : Index 0 → RudinRealcompactification.Space :=
    hwf.fix fun a prev => (step F p hp g hg (m a) a prev).choose
  refine ⟨h, fun a => ?_⟩
  have h1 : h a = (step F p hp g hg (m a) a fun b _ => h b).choose := hwf.fix_eq _ a
  rw [h1]
  exact (step F p hp g hg (m a) a fun b _ => h b).choose_spec

/-- If a point is in the closure of each of countably many sets of points of cofinality `ω₁`, then
every neighbourhood of it contains a point of cofinality `ω₁` in all these closures. -/
theorem exists_mem_iInter_closure (F : ℕ → Set RudinRealcompactification.Space)
    (hF : ∀ n, F n ⊆ smallPoints) (p : RudinRealcompactification.Space)
    (hp : ∀ n, p ∈ closure (F n)) (U : Set RudinRealcompactification.Space) (hU : IsOpen U)
    (hpU : p ∈ U) : ∃ r ∈ U, r ∈ smallPoints ∧ ∀ n, r ∈ closure (F n) := by
  classical
  obtain ⟨g, hg, hgU⟩ := RudinRealcompactification.exists_box_self_subset hU hpU
  obtain ⟨m, hm⟩ := exists_recurrent_index_map 0 ℕ (by simp)
  obtain ⟨h, hh⟩ := exists_sequence F p hp g (fun k => (hg k).1) m
  let J (k : ℕ) : Prop := (ordinal (p.coord k)).cof = Cardinal.aleph ((0 : ℕ) + 1)
  have hlt (a : Index 0) (k : ℕ) (hk : ¬ J k) : (h a).coord k < p.coord k := by
    refine lt_of_le_of_ne ((hh a).2.1 k).2 fun h1 => hk ?_
    have h2 := hF _ (hh a).1 k
    rwa [h1] at h2
  have hmono (k : ℕ) (hk : ¬ J k) : StrictMono fun a => ordinal ((h a).coord k) :=
    fun b a hab => ordinal_lt_ordinal.mpr (((hh a).2.2 b hab k).1 (hlt b k hk))
  let s (k : ℕ) : Ordinal := ⨆ a, ordinal ((h a).coord k)
  have hs (k : ℕ) : s k ≤ ordinal (p.coord k) :=
    Ordinal.iSup_le fun a => ordinal_le_ordinal.mpr ((hh a).2.1 k).2
  let f : Ambient := fun k =>
    if J k then p.coord k else coordinate k (s k) ((hs k).trans (ordinal_le _))
  have hf1 (k : ℕ) (hk : J k) : f k = p.coord k := ite_eq_left hk
  have hf2 (k : ℕ) (hk : ¬ J k) : ordinal (f k) = s k := by
    have : f k = _ := ite_eq_right hk
    rw [this, ordinal_coordinate]
  have hf (k : ℕ) : (ordinal (f k)).cof = Cardinal.aleph ((0 : ℕ) + 1) := by
    by_cases hk : J k
    · rw [hf1 k hk]
      exact hk
    · rw [hf2 k hk]
      exact cof_iSup_index (hmono k hk)
  have hhf (a : Index 0) (k : ℕ) : (h a).coord k ≤ f k := by
    by_cases hk : J k
    · rw [hf1 k hk]
      exact ((hh a).2.1 k).2
    · rw [← ordinal_le_ordinal, hf2 k hk]
      exact Ordinal.le_iSup (fun a => ordinal ((h a).coord k)) a
  let r : RudinRealcompactification.Space := ⟨f, fun k => by
    rw [hf k]
    exact Cardinal.aleph0_lt_aleph.2 (by positivity)⟩
  obtain ⟨a₀⟩ : Nonempty (Index 0) := inferInstance
  refine ⟨r, hgU fun k => ⟨((hh a₀).2.1 k).1.trans_le (hhf a₀ k), ?_⟩, hf, fun n => ?_⟩
  · by_cases hk : J k
    · exact (hf1 k hk).le
    · rw [← ordinal_le_ordinal]
      exact (hf2 k hk).trans_le (hs k)
  · refine mem_closure_iff.mpr fun V hV hrV => ?_
    obtain ⟨l, hl, hlV⟩ := RudinRealcompactification.exists_box_self_subset hV hrV
    have hstage (k : ℕ) : ∃ b, ∀ a, b < a → l k < (h a).coord k := by
      by_cases hk : J k
      · have h1 : l k < f k := (hl k).1
        rw [hf1 k hk] at h1
        obtain ⟨b, hb⟩ := exists_lt_coordinateSequence p.coord k 0 hk (ordinal_lt_ordinal.mpr h1)
        exact ⟨b, fun a ha => ordinal_lt_ordinal.mp (hb.trans (((hh a).2.2 b ha k).2 hk))⟩
      · have h1 : ordinal (l k) < s k := by
          rw [← hf2 k hk]
          exact ordinal_lt_ordinal.mpr (hl k).1
        obtain ⟨b, hb⟩ := Ordinal.lt_iSup_iff.mp h1
        exact ⟨b, fun a ha => ordinal_lt_ordinal.mp (hb.trans (hmono k hk ha))⟩
    choose b hb using hstage
    obtain ⟨c, hc⟩ := countable_stages_bounded b
    obtain ⟨a, hca, ha⟩ := hm c n
    refine ⟨h a, hlV fun k => ⟨hb k a ((hc k).trans hca), hhf a k⟩, ?_⟩
    rw [← ha]
    exact (hh a).1

end TopologyByExample.OpenProblems.Resolved.RudinFusion
