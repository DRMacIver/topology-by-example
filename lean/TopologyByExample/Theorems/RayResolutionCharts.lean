/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RayResolution
import Mathlib.Topology.Piecewise

/-!
# Embedded intervals in the rays of a poset

Each individual ray is embedded. A higher ray together with a single point
on a lower ray is an embedded closed half-line. Two incomparable rays with
a chosen point below both of them give an embedded line, with signed height
as inverse coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.RayResolution

open Space

variable {P : Type*} [PartialOrder P]

private theorem embedding_of_coordinate {A : Type*} [TopologicalSpace A]
    {f : A → Space P} (hf : Continuous f) {S : Set (Space P)} (hs : ∀ a, f a ∈ S)
    {g : Space P → ℝ} (hg : ContinuousOn g S) (he : IsEmbedding (g ∘ f)) :
    IsEmbedding f := by
  have hr : IsEmbedding (S.codRestrict f hs) :=
    IsEmbedding.of_comp (hf.codRestrict hs) hg.domRestrict he
  exact IsEmbedding.subtypeVal.comp hr

/-- The positive ray indexed by `p`. -/
def ray (p : P) (t : Ioi (0 : ℝ)) : Space P := ⟨p, t, t.property⟩

/-- Each individual ray has the ordinary real topology. -/
theorem isEmbedding_ray (p : P) : IsEmbedding (ray p) := by
  have hc : Continuous (ray p) := by
    rw [continuous_iff_continuousAt]
    intro t
    rw [ContinuousAt, tendsto_nhds]
    intro U hu ht
    obtain ⟨V, d, hv, hm, -, hs⟩ := isOpen_iff.mp hu _ ht
    filter_upwards [(hv.preimage continuous_subtypeVal).mem_nhds
      (x := t) hm] with s h
    exact hs (.inl ⟨rfl, h⟩)
  apply embedding_of_coordinate hc (fun _ ↦ le_rfl) (continuousOn_coord p)
  have he : coord p ∘ ray p = Subtype.val := by ext t; simp [coord, ray]
  rw [he]
  exact IsEmbedding.subtypeVal

/-- Start at `x` for nonpositive arguments, then move out on ray `q`. -/
noncomputable def rise (x : Space P) (q : P) (t : ℝ) : Space P :=
  if h : 0 < t then ⟨q, t, h⟩ else x

/-- An initial segment on a higher ray approaches every point on a lower ray. -/
theorem continuous_rise {x : Space P} {q : P} (h : x.label < q) :
    Continuous (rise x q) := by
  rw [continuous_iff_continuousAt]
  intro t
  rw [ContinuousAt, tendsto_nhds]
  intro U hu ht
  by_cases hn : 0 < t
  · rw [rise, dite_eq_left hn] at ht
    obtain ⟨V, d, hv, hm, -, hs⟩ := isOpen_iff.mp hu _ ht
    filter_upwards [hv.mem_nhds (x := t) hm, lt_mem_nhds hn] with s hsV hs'
    change rise x q s ∈ U
    rw [rise, dite_eq_left hs']
    exact hs (.inl ⟨rfl, hsV⟩)
  rw [rise, dite_eq_right hn] at ht
  obtain ⟨V, d, -, -, hd, hs⟩ := isOpen_iff.mp hu _ ht
  filter_upwards [gt_mem_nhds ((not_lt.mp hn).trans_lt hd)] with s hs'
  change rise x q s ∈ U
  unfold rise
  split
  · exact hs (.inr ⟨h, hs'⟩)
  exact ht

/-- A single lower point supplies the endpoint of the closed half-line on `q`. -/
theorem isEmbedding_rise {x : Space P} {q : P} (h : x.label < q) :
    IsEmbedding (fun t : Ici (0 : ℝ) ↦ rise x q t) := by
  refine embedding_of_coordinate ((continuous_rise h).comp continuous_subtypeVal)
    ?_ (continuousOn_coord q) ?_
  · intro t
    change (rise x q t).label ≤ q
    unfold rise
    split
    · exact le_rfl
    exact h.le
  have he : coord q ∘ (fun t : Ici (0 : ℝ) ↦ rise x q t) = Subtype.val := by
    funext t
    rcases eq_or_lt_of_le (show 0 ≤ (t : ℝ) from t.property) with ht | ht
    · simp [rise, ← ht, coord, h.ne]
    simp [rise, ht, coord]
  exact he.symm ▸ (IsEmbedding.subtypeVal (p := fun t : ℝ ↦ t ∈ Ici (0 : ℝ)))

/-- The line passing through the common lower point `x` from ray `p` to ray `q`. -/
noncomputable def fork (x : Space P) (p q : P) (t : ℝ) : Space P :=
  if t ≤ 0 then rise x p (-t) else rise x q t

/-- Two incomparable rays form an embedded line when joined by a single point
on a lower ray. -/
theorem isEmbedding_fork {x : Space P} {p q : P} (hp : x.label < p) (hq : x.label < q)
    (hpq : ¬ p ≤ q) (hqp : ¬ q ≤ p) : IsEmbedding (fork x p q) := by
  have hc : Continuous (fork x p q) := by
    refine Continuous.if ?_ ((continuous_rise hp).comp continuous_neg) (continuous_rise hq)
    intro t ht
    change t ∈ frontier (Iic (0 : ℝ)) at ht
    rw [frontier_Iic, mem_singleton_iff] at ht
    simp [ht, rise]
  let S : Set (Space P) := {z | z.label ≤ p} ∪ {z | z.label ≤ q}
  let g (z : Space P) := coord q z - coord p z
  have hgp : ContinuousOn (coord p) S :=
    continuousOn_coord_of_maximal p fun _ hz h ↦
      hz.elim h.not_ge fun he ↦ hpq (h.le.trans he)
  have hgq : ContinuousOn (coord q) S :=
    continuousOn_coord_of_maximal q fun _ hz h ↦
      hz.elim (fun he ↦ hqp (h.le.trans he)) h.not_ge
  have hg : ContinuousOn g S := hgq.sub hgp
  refine embedding_of_coordinate hc ?_ hg ?_
  · intro t
    unfold fork rise
    split_ifs
    · exact .inl le_rfl
    · exact .inl hp.le
    · exact .inr le_rfl
    exact .inr hq.le
  have he : g ∘ fork x p q = id := by
    funext t
    rcases lt_trichotomy t 0 with ht | rfl | ht
    · simp [g, fork, ht.le, rise, neg_pos.mpr ht, coord, ne_of_not_le hpq]
    · simp [g, fork, rise, coord, hp.ne, hq.ne]
    simp [g, fork, not_le.mpr ht, rise, ht, coord, ne_of_not_le hqp]
  rw [he]
  exact IsEmbedding.id

end TopologyByExample.RayResolution
