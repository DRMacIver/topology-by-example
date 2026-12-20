/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ParticleTopology
public import TopologyByExample.Theorems.CWComplexProperties
import Mathlib.Tactic.Linarith

/-!
# Multiplication of configurations

Put the first input in the even positions and the second in the odd positions.
The two matchings then combine on disjoint domains. Switching each embedding
back to the original positions gives the two unit homotopies, both stationary
at the empty configuration.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Particles

private def Apart (x y : Space) : Prop :=
  ∀ p ∈ x.all, ∀ q ∈ y.all, dist p.pos q.pos = 1

private def combine (x y : Space) (h : Apart x y) : Space where
  all := x.all ∪ y.all
  live := x.live ∪ y.live
  sub := union_subset_union x.sub y.sub
  sep := by
    rintro p (hp | hp) q (hq | hq) hn
    · exact x.sep hp hq hn
    · exact h p hp q hq
    · exact (dist_comm ..).trans (h q hq p hp)
    exact y.sep hp hq hn

private theorem combine_ball {x y u v : Space} {ε : ℝ} (h : Apart x y) (k : Apart u v)
    (hu : u ∈ Ball x ε) (hv : v ∈ Ball y ε) :
    combine u v k ∈ Ball (combine x y h) ε := by
  classical
  obtain ⟨r, hr, he, f, hf⟩ := hu
  obtain ⟨s, _, he', g, hg⟩ := hv
  let m (p : Pt) := if p ∈ x.all then f p else g p
  have left (p) (hp : p ∈ x.all) : m p = f p := ite_eq_left hp
  have right (p) (hp : p ∈ y.all) : m p = g p := by
    refine ite_eq_right fun hx ↦ ?_
    exact zero_ne_one ((dist_self p.pos).symm.trans (h p hx p hp))
  refine ⟨max r s, hr.trans (le_max_left ..), max_lt he he', m, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro p (hp | hp)
    · rw [left _ hp]
      exact Or.inl (hf.maps hp)
    rw [right _ hp]
    exact Or.inr (hg.maps hp)
  · rintro p (hp | hp)
    · obtain ⟨q, hq, rfl⟩ := hf.live hp
      exact ⟨q, Or.inl hq, left _ (x.sub hq)⟩
    obtain ⟨q, hq, rfl⟩ := hg.live hp
    exact ⟨q, Or.inr hq, right _ (y.sub hq)⟩
  · rintro p (hp | hp)
    · rw [left _ hp]
      exact (hf.pos _ hp).trans (le_max_left ..)
    rw [right _ hp]
    exact (hg.pos _ hp).trans (le_max_right ..)
  · rintro p (hp | hp)
    · rw [left _ hp]
      exact (hf.val _ hp).trans (le_max_left ..)
    rw [right _ hp]
    exact (hg.val _ hp).trans (le_max_right ..)
  · rintro p (hp | hp) hn
    · rw [left _ hp]
      exact hf.fixed p hp (fun hx ↦ hn (Or.inl hx))
    rw [right _ hp]
    exact hg.fixed p hp (fun hy ↦ hn (Or.inr hy))
  refine (hf.fin.union hg.fin).subset ?_
  rintro p ⟨hp | hp, hn⟩
  · exact Or.inl ⟨hp, by rwa [left _ hp] at hn⟩
  exact Or.inr ⟨hp, by rwa [right _ hp] at hn⟩

private def move (b : Bool) (t : unitInterval) (p : Pt) : Pt :=
  ⟨switch t (side b p.pos) p.pos, p.val⟩

private theorem move_sep (b : Bool) (t : unitInterval) {x : Space} {p q : Pt}
    (hp : p ∈ x.all) (hq : q ∈ x.all) (hn : p ≠ q) :
    dist (move b t p).pos (move b t q).pos = 1 :=
  switch_compatible t ((side_dist b _ _).trans (x.sep hp hq hn)) (x.sep hp hq hn)

private def motion (b : Bool) (t : unitInterval) (x : Space) : Space where
  all := move b t '' x.all
  live := move b t '' x.live
  sub := image_mono x.sub
  sep := by
    rintro _ ⟨p, hp, rfl⟩ _ ⟨q, hq, rfl⟩ hn
    exact move_sep b t hp hq (ne_of_apply_ne _ hn)

private theorem motion_ball (b : Bool) {s t : unitInterval} {x y : Space} {ε : ℝ}
    (ht : dist s t < ε / 3) (hy : y ∈ Ball x (ε / 3)) :
    motion b t y ∈ Ball (motion b s x) ε := by
  obtain ⟨r, hr, he, f, hf⟩ := hy
  let u (p : x.all) := move b s p
  have hu : Injective u := by
    intro p q h
    refine Subtype.ext (by_contra fun hn ↦ ?_)
    have hsep := move_sep b s p.property q.property hn
    change move b s p = move b s q at h
    rw [h, dist_self] at hsep
    exact zero_ne_one hsep
  let v (p : x.all) := move b t (f p)
  let g := extend u v id
  have hg (p : Pt) (hp : p ∈ x.all) : g (move b s p) = move b t (f p) :=
    hu.extend_apply v id ⟨p, hp⟩
  have hd : 0 ≤ dist s t := dist_nonneg
  refine ⟨2 * r + dist s t, by linarith, by linarith, g, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨f p, hf.maps hp, (hg p hp).symm⟩
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨q, hq, rfl⟩ := hf.live hp
    exact ⟨move b s q, mem_image_of_mem _ hq, hg q (x.sub hq)⟩
  · rintro _ ⟨p, hp, rfl⟩
    rw [hg p hp]
    exact dist_switch_le s t _ _ _ _ ((side_dist b _ _).trans_le (hf.pos p hp)) (hf.pos p hp)
  · rintro _ ⟨p, hp, rfl⟩
    rw [hg p hp]
    exact (hf.val p hp).trans (by linarith)
  · rintro _ ⟨p, hp, rfl⟩ hn
    rw [hg p hp]
    exact hf.fixed p hp (fun h ↦ hn (mem_image_of_mem _ h))
  refine (hf.fin.image (move b s)).subset ?_
  rintro _ ⟨⟨p, hp, rfl⟩, hn⟩
  rw [hg p hp] at hn
  exact ⟨p, ⟨hp, hn⟩, rfl⟩

private theorem continuous_motion (b : Bool) : Continuous (uncurry (motion b)) := by
  refine continuous_iff_continuousAt.mpr fun p ↦
    (ball_basis _).tendsto_right_iff.mpr fun ε he ↦ ?_
  have h : 0 < ε / 3 := by linarith [he.1]
  filter_upwards [continuousAt_fst (Metric.ball_mem_nhds p.1 h),
    continuousAt_snd (ball_mem p.2 h)] with q ht hy
  apply motion_ball b _ hy
  rw [dist_comm]
  exact ht

private theorem motion_empty (b : Bool) (t : unitInterval) : motion b t empty = empty := by
  apply Space.ext <;> simp [motion, empty]

private theorem motion_one (b : Bool) (x : Space) : motion b 1 x = x := by
  have he : move b 1 = id := by
    funext p
    exact Pt.ext (switch_one _ _) rfl
  apply Space.ext <;> simp only [motion, he, image_id]

private theorem motion_apart (x y : Space) : Apart (motion false 0 x) (motion true 0 y) := by
  rintro _ ⟨p, _, rfl⟩ _ ⟨q, _, rfl⟩
  change dist (switch 0 _ _) (switch 0 _ _) = 1
  rw [switch_zero, switch_zero]
  exact side_apart (by decide) _ _

/-- Superpose two configurations after sending them to the even and odd positions. -/
private def mul (x y : Space) : Space := combine _ _ (motion_apart x y)

/-- The two input matchings combine with the larger of their bounds. -/
private theorem continuous_mul : Continuous (uncurry mul) := by
  have h₁ : Continuous (fun p : Space × Space ↦ motion false 0 p.1) :=
    (continuous_motion false).comp (continuous_const.prodMk continuous_fst)
  have h₂ : Continuous (fun p : Space × Space ↦ motion true 0 p.2) :=
    (continuous_motion true).comp (continuous_const.prodMk continuous_snd)
  refine continuous_iff_continuousAt.mpr fun p ↦
    (ball_basis _).tendsto_right_iff.mpr fun ε he ↦ ?_
  filter_upwards [h₁.continuousAt (ball_mem _ he.1), h₂.continuousAt (ball_mem _ he.1)]
    with q hq₁ hq₂
  exact combine_ball (motion_apart _ _) (motion_apart _ _) hq₁ hq₂

private theorem empty_mul (x : Space) : mul empty x = motion true 0 x := by
  apply Space.ext <;> simp [mul, combine, motion, empty]

private theorem mul_empty (x : Space) : mul x empty = motion false 0 x := by
  apply Space.ext <;> simp [mul, combine, motion, empty]

/-- The empty configuration is a unit up to homotopies fixing it. -/
theorem hSpace : AdmitsHSpaceStructure Space := by
  have he := (empty_mul empty).trans (motion_empty true 0)
  refine ⟨⟨{
    hmul := ⟨uncurry mul, continuous_mul⟩
    e := empty
    hmul_e_e := he
    eHmul := ?_
    hmulE := ?_ }⟩⟩
  · exact {
      toContinuousMap := ⟨uncurry (motion true), continuous_motion true⟩
      map_zero_left := fun x ↦ (empty_mul x).symm
      map_one_left := motion_one true
      prop' := by rintro t _ rfl; exact (motion_empty true t).trans he.symm }
  exact {
    toContinuousMap := ⟨uncurry (motion false), continuous_motion false⟩
    map_zero_left := fun x ↦ (mul_empty x).symm
    map_one_left := motion_one false
    prop' := by rintro t _ rfl; exact (motion_empty false t).trans he.symm }

end TopologyByExample.Particles
