/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticleTopology
public import TopologyByExample.Spaces.ParticleIntegral

/-!
# The increment of a path of configurations

The sum of the changes of the labels adds under small successive
matchings. The sum need not be continuous. Its local addition rule
nevertheless defines a covering and detects a loop.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Particles

open scoped unitInterval

variable {x y z : Space} {r s : ℝ} {f g : Pt → Pt}

private def step (x y : Space) : ℝ := by
  classical
  exact if h : ∃ r : ℝ, r < 1 / 2 ∧ ∃ f, Match x y r f then
    let hf := h.choose_spec.2.choose_spec
    ∑ p ∈ hf.fin.toFinset, ((h.choose_spec.2.choose p).val - p.val)
  else 0

private theorem step_eq (h : Match x y r f) (hr : r < 1 / 2)
    (F : Finset Pt) (hs : ↑F ⊆ x.all)
    (hc : ∀ p ∈ x.all, p ∉ F → (f p).val = p.val) :
    step x y = ∑ p ∈ F, ((f p).val - p.val) := by
  classical
  have he : ∃ s : ℝ, s < 1 / 2 ∧ ∃ g, Match x y s g := ⟨r, hr, f, h⟩
  have hu := he.choose_spec.2.choose_spec.unique h (by linarith [he.choose_spec.1])
  unfold step
  rw [dite_eq_left he]
  change (∑ p ∈ he.choose_spec.2.choose_spec.fin.toFinset,
    ((he.choose_spec.2.choose p).val - p.val)) = _
  trans ∑ p ∈ F, ((he.choose_spec.2.choose p).val - p.val)
  · apply Finset.sum_subset
    · intro p hp
      obtain ⟨hp', hn⟩ := (Set.Finite.mem_toFinset _).mp hp
      by_contra hm
      exact hn (by rw [hu hp', hc p hp' hm])
    · intro p hp hn
      rw [Set.Finite.mem_toFinset] at hn
      exact sub_eq_zero.mpr (by_contra fun h' ↦ hn ⟨hs hp, h'⟩)
  · exact Finset.sum_congr rfl fun p hp ↦ by rw [hu (hs hp)]

private theorem step_add (h : Match x y r f) (k : Match y z s g)
    (hr : r < 1 / 4) (hs : s < 1 / 4) : step x z = step x y + step y z := by
  classical
  have h' := h.trans k (by linarith)
  let F := h.fin.toFinset ∪ h'.fin.toFinset
  have hm : ↑F ⊆ x.all := by
    intro p hp
    change p ∈ F at hp
    simp only [F, Finset.mem_union, Set.Finite.mem_toFinset, mem_ofPred_eq] at hp
    exact hp.elim And.left And.left
  have keep (p : Pt) (hp : p ∈ x.all) (hn : p ∉ F) :
      (f p).val = p.val ∧ (g (f p)).val = p.val := by
    simp only [F, Finset.mem_union, Set.Finite.mem_toFinset, mem_ofPred_eq, hp,
      true_and, Function.comp_apply, not_or, not_not] at hn
    exact hn
  have hm' : ↑(F.image f) ⊆ y.all := by
    rw [Finset.coe_image]
    exact image_subset_iff.mpr fun _ hp ↦ h.maps (hm hp)
  have keep' (q : Pt) (hq : q ∈ y.all) (hn : q ∉ F.image f) : (g q).val = q.val := by
    by_cases hl : q ∈ y.live
    · obtain ⟨p, hp, rfl⟩ := h.live hl
      have he := keep p (x.sub hp) (fun hu ↦ hn (Finset.mem_image_of_mem f hu))
      exact he.2.trans he.1.symm
    exact k.fixed _ hq hl
  rw [step_eq h' (by linarith) F hm (fun p hp hn ↦ (keep p hp hn).2),
    step_eq h (by linarith) F hm (fun p hp hn ↦ (keep p hp hn).1),
    step_eq k (by linarith) _ hm' keep', Finset.sum_image ((h.inj (by linarith)).mono hm),
    ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun p _ ↦ by simp

private theorem step_local (x : Space) :
    ∀ᶠ y in 𝓝 x, ∀ᶠ z in 𝓝 y, step x z = step x y + step y z := by
  filter_upwards [ball_mem x (show (0 : ℝ) < 1 / 4 by norm_num)] with y hy
  filter_upwards [ball_mem y (show (0 : ℝ) < 1 / 4 by norm_num)] with z hz
  obtain ⟨_, _, hr, _, h⟩ := hy
  obtain ⟨_, _, hs, _, k⟩ := hz
  exact step_add h k hr hs

private theorem step_zero (x y : Space) (h : y ⤳ x) : step x y = 0 := by
  obtain ⟨ha, hl⟩ := (specializes _ _).mp h
  rw [step_eq (match_id ha hl) (by norm_num) ∅ (by simp) (by simp), Finset.sum_empty]

private def mark (a : Pos) (t : I) : Pt := ⟨a, t⟩

private def singleLive (a : Pos) (t : I) : Space :=
  ⟨{mark a t}, {mark a t}, Subset.rfl, by simp⟩

private theorem single_match (a : Pos) (t u : I) :
    Match (singleLive a t) (singleLive a u) (dist t u) (fun _ ↦ mark a u) where
  maps := by simp [MapsTo, singleLive]
  live := by simp [singleLive]
  pos := by simp [singleLive, mark, dist_nonneg]
  val := by
    rintro _ (rfl : _ = mark a t)
    exact le_rfl
  fixed := by simp [singleLive]
  fin := (finite_singleton _).subset fun _ hp ↦ hp.1

private theorem single_continuous (a : Pos) : Continuous (singleLive a) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  refine (ball_basis _).tendsto_right_iff.mpr fun ε hε ↦ ?_
  exact Metric.eventually_nhds_iff.mpr ⟨ε, hε.1, fun t ht ↦
    ⟨dist s t, dist_nonneg, (dist_comm s t).trans_lt ht, _, single_match a s t⟩⟩

/-- Moving the label of one live particle and returning through frozen
configurations gives a loop with nonzero increment. -/
theorem not_simple : ¬ SimplyConnectedSpace Space := by
  let a := Classical.arbitrary Pos
  refine not_simplyConnected_of_increments step step_local step_zero empty ?_
    (singleLive a) (single_continuous a) (fun t ↦ t.val) (by simp) ?_
  · intro x
    let z : Space := ⟨x.all, ∅, empty_subset _, x.sep⟩
    exact ⟨z, (specializes _ _).mpr ⟨Subset.rfl, empty_subset _⟩,
      (specializes _ _).mpr ⟨empty_subset _, empty_subset _⟩⟩
  intro t
  refine Metric.eventually_nhds_iff.mpr ⟨1 / 2, by norm_num, ?_⟩
  intro u hu
  classical
  rw [step_eq (single_match a t u) ((dist_comm t u).trans_lt hu) {mark a t}
    (by simp [singleLive]) (by simp [singleLive]), Finset.sum_singleton]
  rfl

end TopologyByExample.Particles
