/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.DefinitionsExt
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Tactic.Linarith
import Mathlib.Topology.Order.IntermediateValue

/-!
# Star neighbourhoods of a ramification point

A frame at a point `v` of a space consists of finitely many legs of length four which begin at `v`
and of continuous heights, which measure the position on the legs. The points outside of the legs
have the height four in one of the branches. A subcontinuum contains, with two points of
different heights in a branch, the points of the leg between them. We define the retraction to a
branch and the maps which cut off a part of a branch.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology

namespace TopologyByExample.StarFrames

open OpenProblems

/-- A star neighbourhood of a point with legs of length four, and the heights in the branches. -/
structure Frame (L X : Type*) [TopologicalSpace X] where
  /-- The legs. -/
  leg : L → ℝ → X
  /-- The heights in the branches. -/
  ht : L → X → ℝ
  /-- The ramification point. -/
  vertex : X
  continuous_leg : ∀ i, Continuous (leg i)
  continuous_ht : ∀ i, Continuous (ht i)
  ht_nonneg : ∀ i p, 0 ≤ ht i p
  ht_le : ∀ i p, ht i p ≤ 4
  leg_zero : ∀ i, leg i 0 = vertex
  ht_leg : ∀ i, ∀ s, 0 ≤ s → s ≤ 4 → ht i (leg i s) = s
  leg_ht : ∀ i p, 0 < ht i p → ht i p < 4 → leg i (ht i p) = p
  eq_vertex : ∀ p, (∀ i, ht i p = 0) → p = vertex
  disj : ∀ i j p, i ≠ j → 0 < ht i p → ht j p = 0

variable {L X : Type*} [TopologicalSpace X] (F : Frame L X)

namespace Frame

theorem ht_vertex (i : L) : F.ht i F.vertex = 0 := by
  rw [← F.leg_zero i, F.ht_leg i 0 le_rfl (by norm_num)]

theorem ht_leg_of_ne {i j : L} (h : i ≠ j) {s : ℝ} (hs : 0 ≤ s) (hs' : s ≤ 4) :
    F.ht j (F.leg i s) = 0 := by
  rcases hs.eq_or_lt with rfl | hs
  · rw [F.leg_zero, F.ht_vertex]
  · exact F.disj i j _ h (by rwa [F.ht_leg i s hs.le hs'])

/-- A point of small height is on the leg, if the other heights are zero. -/
theorem leg_ht' {i : L} {p : X} (h : F.ht i p < 4) (h' : ∀ j, j ≠ i → F.ht j p = 0) :
    F.leg i (F.ht i p) = p := by
  rcases (F.ht_nonneg i p).eq_or_lt with h1 | h1
  · rw [← h1, F.leg_zero]
    refine (F.eq_vertex p fun j ↦ ?_).symm
    by_cases hj : j = i
    · rw [hj, h1]
    · exact h' j hj
  · exact F.leg_ht i p h1 h

theorem inj {i j : L} {s t : ℝ} (hs : s ∈ Icc (0 : ℝ) 4) (ht : t ∈ Icc (0 : ℝ) 4)
    (h : F.leg i s = F.leg j t) : s = t ∧ (i = j ∨ s = 0) := by
  by_cases hij : i = j
  · subst hij
    refine ⟨?_, .inl rfl⟩
    rw [← F.ht_leg i s hs.1 hs.2, h, F.ht_leg i t ht.1 ht.2]
  · have h1 : s = 0 := by
      rw [← F.ht_leg i s hs.1 hs.2, h, F.ht_leg_of_ne (Ne.symm hij) ht.1 ht.2]
    have h2 : t = 0 := by
      rw [← F.ht_leg j t ht.1 ht.2, ← h, F.ht_leg_of_ne hij hs.1 hs.2]
    exact ⟨h1.trans h2.symm, .inr h1⟩

/-- The points of a leg with small heights. -/
theorem mem_star_iff [Nonempty L] {c : ℝ} (hc : 0 < c) (hc4 : c ≤ 4) {p : X} :
    p ∈ ⋃ i, F.leg i '' Ico 0 c ↔ ∀ i, F.ht i p < c := by
  constructor
  · intro h i
    obtain ⟨j, s, hs, rfl⟩ := mem_iUnion.mp h
    by_cases hij : j = i
    · subst hij
      rw [F.ht_leg j s hs.1 (hs.2.le.trans hc4)]
      exact hs.2
    · rw [F.ht_leg_of_ne hij hs.1 (hs.2.le.trans hc4)]
      exact hc
  · intro h
    by_cases h1 : ∃ i, 0 < F.ht i p
    · obtain ⟨i, hi⟩ := h1
      exact mem_iUnion.mpr ⟨i, F.ht i p, ⟨hi.le, h i⟩, F.leg_ht i p hi ((h i).trans_le hc4)⟩
    · push Not at h1
      obtain ⟨i⟩ := ‹Nonempty L›
      refine mem_iUnion.mpr ⟨i, 0, ⟨le_rfl, hc⟩, ?_⟩
      rw [F.leg_zero, F.eq_vertex p fun i ↦ le_antisymm (h1 i) (F.ht_nonneg i p)]

/-- The points of the legs of length one. -/
theorem mem_star_iff' [Nonempty L] {p : X} :
    p ∈ ⋃ i, F.leg i '' Icc 0 1 ↔ ∀ i, F.ht i p ≤ 1 := by
  constructor
  · intro h i
    obtain ⟨j, s, hs, rfl⟩ := mem_iUnion.mp h
    by_cases hij : j = i
    · subst hij
      rw [F.ht_leg j s hs.1 (by linarith [hs.2])]
      exact hs.2
    · rw [F.ht_leg_of_ne hij hs.1 (by linarith [hs.2])]
      exact zero_le_one
  · intro h
    have h1 := (F.mem_star_iff (c := 2) (by norm_num) (by norm_num) (p := p)).mpr
      fun i ↦ (h i).trans_lt (by norm_num)
    obtain ⟨j, s, hs, rfl⟩ := mem_iUnion.mp h1
    refine mem_iUnion.mpr ⟨j, s, ⟨hs.1, ?_⟩, rfl⟩
    have h2 := h j
    rwa [F.ht_leg j s hs.1 (by linarith [hs.2])] at h2

theorem isOpen_star [Finite L] [Nonempty L] : IsOpen (⋃ i, F.leg i '' Ico 0 1) := by
  have h1 : ⋃ i, F.leg i '' Ico 0 1 = ⋂ i, {p | F.ht i p < 1} := by
    ext p
    rw [F.mem_star_iff one_pos (by norm_num), mem_iInter]
    rfl
  rw [h1]
  exact isOpen_iInter_of_finite fun i ↦ isOpen_lt (F.continuous_ht i) continuous_const

/-- A closed connected set contains the points of a leg between two of its points. -/
theorem leg_mem {K : Set X} (hKc : IsClosed K) (hK : IsPreconnected K) {i : L} {p q : X}
    (hp : p ∈ K) (hq : q ∈ K) {s : ℝ} (hs : 0 ≤ s) (hps : F.ht i p ≤ s) (hsq : s ≤ F.ht i q)
    (hpq : F.ht i p < F.ht i q) (hs4 : s < 4) : F.leg i s ∈ K := by
  have h1 {t : ℝ} (ht : 0 < t) (ht' : t < 4) (h1 : F.ht i p ≤ t) (h2 : t ≤ F.ht i q) :
      F.leg i t ∈ K := by
    obtain ⟨z, hz, rfl⟩ := hK.intermediate_value hp hq (F.continuous_ht i).continuousOn ⟨h1, h2⟩
    rwa [F.leg_ht i z ht ht']
  rcases hs.eq_or_lt with rfl | hs
  · have h2 : Ioo 0 (F.ht i q) ⊆ F.leg i ⁻¹' K := fun t ht ↦
      h1 ht.1 (ht.2.trans_le (F.ht_le i q)) (hps.trans ht.1.le) ht.2.le
    have h3 := closure_minimal h2 (hKc.preimage (F.continuous_leg i))
    have hlt : 0 < F.ht i q := (F.ht_nonneg i p).trans_lt hpq
    rw [closure_Ioo hlt.ne] at h3
    exact h3 ⟨le_rfl, hlt.le⟩
  · exact h1 hs hs4 hps hsq

open scoped Classical in
/-- The retraction to a branch. -/
noncomputable def ret (i : L) (p : X) : X := if 0 < F.ht i p then p else F.vertex

theorem ret_of_pos {i : L} {p : X} (h : 0 < F.ht i p) : F.ret i p = p := by
  unfold ret
  exact ite_eq_left h

theorem ret_of_eq_zero {i : L} {p : X} (h : F.ht i p = 0) : F.ret i p = F.vertex := by
  unfold ret
  exact ite_eq_right (by rw [h]; exact lt_irrefl _)

theorem ht_ret (i : L) (p : X) : F.ht i (F.ret i p) = F.ht i p := by
  rcases (F.ht_nonneg i p).eq_or_lt with h | h
  · rw [F.ret_of_eq_zero h.symm, F.ht_vertex, h]
  · rw [F.ret_of_pos h]

theorem ht_ret_of_ne {i j : L} (hij : i ≠ j) (p : X) : F.ht j (F.ret i p) = 0 := by
  rcases (F.ht_nonneg i p).eq_or_lt with h | h
  · rw [F.ret_of_eq_zero h.symm, F.ht_vertex]
  · rw [F.ret_of_pos h, F.disj i j p hij h]

/-- The retraction fixes the points of the branch. -/
theorem ret_eq_self {i : L} {p : X} (h : ∀ j, j ≠ i → F.ht j p = 0) : F.ret i p = p := by
  rcases (F.ht_nonneg i p).eq_or_lt with h1 | h1
  · rw [F.ret_of_eq_zero h1.symm]
    refine (F.eq_vertex p fun j ↦ ?_).symm
    by_cases hj : j = i
    · rw [hj, h1]
    · exact h j hj
  · exact F.ret_of_pos h1

theorem continuous_ret (i : L) : Continuous (F.ret i) := by
  classical
  have h1 : Continuous fun p ↦ if 0 < F.ht i p then p else F.vertex := by
    refine Continuous.if (fun p hp ↦ ?_) continuous_id continuous_const
    have ho : IsOpen {p | 0 < F.ht i p} := isOpen_lt continuous_const (F.continuous_ht i)
    have h2 : ¬ 0 < F.ht i p := fun h ↦ hp.2 (ho.interior_eq.symm ▸ h)
    refine F.eq_vertex p fun j ↦ ?_
    by_cases hj : j = i
    · subst hj
      exact le_antisymm (not_lt.mp h2) (F.ht_nonneg j p)
    · have h3 : {p | 0 < F.ht i p} ⊆ {p | F.ht j p = 0} := fun q hq ↦ F.disj i j q (Ne.symm hj) hq
      exact closure_minimal h3 (isClosed_eq (F.continuous_ht j) continuous_const) hp.1
  exact h1.congr fun p ↦ by unfold ret; congr

/-- The part of a branch from a given height on. -/
@[expose] noncomputable def cut (i : L) (t : ℝ) (p : X) : X :=
  if t ≤ F.ht i p then F.ret i p else F.leg i t

/-- The complement of the part of a branch beyond a given height. -/
@[expose] noncomputable def cap (i : L) (t : ℝ) (p : X) : X :=
  if F.ht i p ≤ t then p else F.leg i t

theorem continuous_cut (i : L) {f : ℝ → ℝ} (hf : Continuous f) (hf0 : ∀ t, 0 ≤ f t)
    (hf4 : ∀ t, f t < 4) : Continuous fun q : ℝ × X ↦ F.cut i (f q.1) q.2 := by
  unfold cut
  refine Continuous.if_le ((F.continuous_ret i).comp continuous_snd)
    ((F.continuous_leg i).comp (hf.comp continuous_fst)) (hf.comp continuous_fst)
    ((F.continuous_ht i).comp continuous_snd) fun q hq ↦ ?_
  rcases (hf0 q.1).eq_or_lt with h | h
  · rw [F.ret_of_eq_zero (hq.symm.trans h.symm), ← h, F.leg_zero]
  · rw [F.ret_of_pos (hq ▸ h), hq, F.leg_ht i _ (hq ▸ h) (hq ▸ hf4 q.1)]

theorem continuous_cap (i : L) {f : ℝ → ℝ} (hf : Continuous f) (hf0 : ∀ t, 0 < f t)
    (hf4 : ∀ t, f t < 4) : Continuous fun q : ℝ × X ↦ F.cap i (f q.1) q.2 := by
  unfold cap
  refine Continuous.if_le continuous_snd
    ((F.continuous_leg i).comp (hf.comp continuous_fst)) ((F.continuous_ht i).comp continuous_snd)
    (hf.comp continuous_fst) fun q hq ↦ ?_
  rw [← hq, F.leg_ht i _ (hq ▸ hf0 q.1) (hq ▸ hf4 q.1)]

end Frame

/-- The first point of a subcontinuum, seen from a point in the branch `r`: this point has the
largest height in the branch `r` and the smallest height in the other branches. -/
structure First (r : L) (s₀ : SubcontinuumHyperspace X → X) : Prop where
  continuous : Continuous s₀
  mem : ∀ K, s₀ K ∈ K.val.val
  root : ∀ K, ∀ p ∈ K.val.val, F.ht r p ≤ F.ht r (s₀ K)
  branch : ∀ K, ∀ j, j ≠ r → ∀ p ∈ K.val.val, F.ht j (s₀ K) ≤ F.ht j p

end TopologyByExample.StarFrames
