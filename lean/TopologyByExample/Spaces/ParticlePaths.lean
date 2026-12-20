/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticleTopology
public import Mathlib.Topology.Connected.LocallyPathConnected
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Paths of configurations

Switch the positions of matched particles and interpolate their labels at the
same time, preserving the status of each particle. A specialization then
freezes particles and inserts the remaining ones. This gives a path within
the original neighbourhood. Freezing also joins every configuration to the
empty configuration via two specializations.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.Particles

variable {x y : Space} {r : ℝ} {f : Pt → Pt}

private def interpolate (f : Pt → Pt) (t : unitInterval) (p : Pt) : Pt :=
  ⟨switch t p.pos (f p).pos, p.val + t.val * ((f p).val - p.val)⟩

private theorem interpolate_zero (f : Pt → Pt) : interpolate f 0 = id := by
  funext p
  exact Pt.ext (switch_zero _ _) (by simp [interpolate])

private theorem interpolate_one (f : Pt → Pt) : interpolate f 1 = f := by
  funext p
  exact Pt.ext (switch_one _ _) (by simp [interpolate])

private theorem interpolate_fixed (t : unitInterval) {p : Pt} (hp : (f p).val = p.val) :
    (interpolate f t p).val = p.val := by simp [interpolate, hp]

private theorem interpolate_dist (f : Pt → Pt) (s t : unitInterval) (p : Pt) :
    dist (interpolate f s p).val (interpolate f t p).val = dist s t * dist p.val (f p).val := by
  change dist _ _ = dist s.val t.val * _
  rw [dist_comm p.val, Real.dist_eq, Real.dist_eq, Real.dist_eq, ← abs_mul]
  congr 1
  dsimp [interpolate]
  ring

private theorem interpolate_sep (h : Match x y r f) (hr : r < 1 / 2) (t : unitInterval)
    {p q : Pt} (hp : p ∈ x.all) (hq : q ∈ x.all) (hpq : p ≠ q) :
    dist (interpolate f t p).pos (interpolate f t q).pos = 1 :=
  switch_compatible t (x.sep hp hq hpq)
    (y.sep (h.maps hp) (h.maps hq) (fun he ↦ hpq (h.inj hr hp hq he)))

private def track (h : Match x y r f) (hr : r < 1 / 2) (t : unitInterval) : Space where
  all := interpolate f t '' x.all
  live := interpolate f t '' x.live
  sub := image_mono x.sub
  sep := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ he
    exact interpolate_sep h hr t hp hq (fun h ↦ he (congrArg _ h))

private theorem track_start (h : Match x y r f) (hr : r < 1 / 2) :
    track h hr 0 = x := by
  apply Space.ext <;> simp [track, interpolate_zero]

private theorem track_end (h : Match x y r f) (hr : r < 1 / 2) :
    y ⤳ track h hr 1 := by
  apply (specializes _ _).mpr
  simp only [track, interpolate_one]
  exact ⟨image_subset_iff.mpr h.maps, h.live⟩

private theorem track_bound (h : Match x y r f) (hr : r < 1 / 2) (t : unitInterval) :
    Match x (track h hr t) r (interpolate f t) where
  maps := mapsTo_image _ _
  live := Subset.rfl
  pos p hp := (dist_switch_left_le t _ _).trans (h.pos p hp)
  val p hp := by
    have ht : dist (0 : unitInterval) t ≤ 1 := by
      change dist (0 : ℝ) t.val ≤ 1
      simpa [Real.dist_eq, abs_of_nonneg t.property.1] using t.property.2
    have he := interpolate_dist f 0 t p
    rw [interpolate_zero, id_eq] at he
    rw [he]
    exact (mul_le_of_le_one_left dist_nonneg ht).trans (h.val p hp)
  fixed p hp hl := interpolate_fixed t (h.fixed p hp hl)
  fin := h.fin.subset (fun p hp ↦ ⟨hp.1, fun he ↦ hp.2 (interpolate_fixed t he)⟩)

private theorem track_step (h : Match x y r f) (hr : r < 1 / 2) (s t : unitInterval) :
    ∃ g, Match (track h hr s) (track h hr t) (dist s t) g := by
  let _ : Nonempty Pt := ⟨⟨Classical.arbitrary Pos, 0⟩⟩
  have hi : InjOn (interpolate f s) x.all := by
    intro p hp q hq he
    by_contra hn
    have hd := interpolate_sep h hr s hp hq hn
    rw [he, dist_self] at hd
    exact zero_ne_one hd
  let g := interpolate f t ∘ Function.invFunOn (interpolate f s) x.all
  have hg (p : Pt) (hp : p ∈ x.all) : g (interpolate f s p) = interpolate f t p :=
    congrArg (interpolate f t) (hi.leftInvOn_invFunOn hp)
  refine ⟨g, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨p, hp, (hg p hp).symm⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨_, mem_image_of_mem (interpolate f s) hp, hg p (x.sub hp)⟩
  · rintro _ ⟨p, hp, rfl⟩
    rw [hg p hp]
    exact dist_switch_time_le s t _ _
  · rintro _ ⟨p, hp, rfl⟩
    rw [hg p hp, interpolate_dist]
    exact mul_le_of_le_one_right dist_nonneg ((h.val p hp).trans (by linarith))
  · rintro _ ⟨p, hp, rfl⟩ hn
    have hf := h.fixed p hp (fun h ↦ hn (mem_image_of_mem (interpolate f s) h))
    rw [hg p hp, interpolate_fixed t hf, interpolate_fixed s hf]
  · apply (h.fin.image (interpolate f s)).subset
    rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
    refine ⟨p, ⟨hp, fun he ↦ hn ?_⟩, rfl⟩
    rw [hg p hp, interpolate_fixed t he, interpolate_fixed s he]

private theorem track_continuous (h : Match x y r f) (hr : r < 1 / 2) :
    Continuous (track h hr) := by
  apply continuous_iff_continuousAt.mpr
  intro s
  refine (ball_basis _).tendsto_right_iff.mpr fun ε hε ↦ ?_
  exact Metric.eventually_nhds_iff.mpr ⟨ε, hε.1, fun t ht ↦
    ⟨dist s t, dist_nonneg, (dist_comm s t).trans_lt ht, track_step h hr s t⟩⟩

/-- A small neighbourhood is path connected by matching to its centre. -/
theorem ball_pathConnected (x : Space) {ε : ℝ} (hε : 0 < ε ∧ ε < 1 / 4) :
    IsPathConnected (Ball x ε) := by
  refine ⟨x, mem_ball x hε.1, fun y hy ↦ ?_⟩
  obtain ⟨r, hr, he, f, h⟩ := hy
  have hr' : r < 1 / 2 := by linarith [hε.2]
  have hm (t) : track h hr' t ∈ Ball x ε :=
    ⟨r, hr, he, interpolate f t, track_bound h hr' t⟩
  have hj : JoinedIn (Ball x ε) x (track h hr' 1) :=
    ⟨⟨⟨track h hr', track_continuous h hr'⟩, track_start h hr', rfl⟩, hm⟩
  exact hj.trans ((track_end h hr').joinedIn (F := Ball x ε) ⟨r, hr, he, f, h⟩ (hm 1)).symm

/-- Small matching balls form path connected neighbourhoods. -/
instance : LocallyPathConnectedSpace Space :=
  LocallyPathConnectedSpace.of_bases ball_basis (fun x _ ↦ ball_pathConnected x)

/-- Freezing gives a path through a configuration also joined to the empty one. -/
theorem joined_empty (x : Space) : Joined x empty := by
  let z : Space := ⟨x.all, ∅, empty_subset _, x.sep⟩
  have hx : z ⤳ x := (specializes _ _).mpr ⟨Subset.rfl, empty_subset _⟩
  have he : z ⤳ empty := (specializes _ _).mpr ⟨empty_subset _, empty_subset _⟩
  exact ((hx.joinedIn (mem_univ z) (mem_univ x)).symm.trans
    (he.joinedIn (mem_univ z) (mem_univ empty))).joined

/-- Any two configurations are joined via the empty one. -/
instance : PathConnectedSpace Space :=
  ⟨⟨empty⟩, fun x y ↦ (joined_empty x).trans (joined_empty y).symm⟩

end TopologyByExample.Particles
