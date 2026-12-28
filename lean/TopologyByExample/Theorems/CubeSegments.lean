/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.MetricSpace.HausdorffDistance
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
public import Mathlib.Topology.Connected.LocallyConnected

/-!
# Radial segments in a cube

For each component of the complement of a closed subset containing
the origin, choose a radial segment from the closed subset into that
component. The segments approach the closed subset uniformly.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter Metric unitInterval

namespace TopologyByExample.CubeSegments

variable {n : ℕ}

private theorem radial {F : Set (Fin n → I)} (hc : IsClosed F) (h0 : 0 ∈ F) (z : Fin n → I) :
    ∃ r : I → (Fin n → I), Continuous r ∧ r 0 ∈ F ∧
      (∀ t : I, infDist (r t) F ≤ (t : ℝ)) ∧
      (z ∉ F → ∀ t : I, 0 < t → r t ∈ connectedComponentIn Fᶜ z) := by
  let p (s : I) (i : Fin n) := s * z i
  have hp : Continuous p := continuous_pi fun i ↦ continuous_id.mul continuous_const
  have hp0 : p 0 = 0 := by funext i; simp [p]
  have hp1 : p 1 = z := by funext i; simp [p]
  let a := sSup (p ⁻¹' F)
  have ha : p a ∈ F := (hc.preimage hp).sSup_mem ⟨0, show p 0 ∈ F by rw [hp0]; exact h0⟩
  let s (t : I) : I := ⟨min 1 ((a : ℝ) + t),
    le_min zero_le_one (add_nonneg a.property.1 t.property.1), min_le_left _ _⟩
  have hs : Continuous s := Continuous.subtype_mk
    (continuous_const.min (continuous_const.add continuous_subtypeVal)) _
  have hs0 : s 0 = a := Subtype.ext (by
    change min 1 ((a : ℝ) + 0) = _
    rw [add_zero, min_eq_right a.property.2])
  refine ⟨p ∘ s, hp.comp hs, by simpa only [Function.comp_apply, hs0] using ha, ?_, ?_⟩
  · intro t
    apply (infDist_le_dist_of_mem (x := p (s t)) ha).trans
    refine (dist_pi_le_iff t.property.1).mpr fun i ↦ ?_
    rw [Subtype.dist_eq, Real.dist_eq]
    change |(s t : ℝ) * z i - (a : ℝ) * z i| ≤ t
    have hlo : (a : ℝ) ≤ s t := le_min a.property.2 (le_add_of_nonneg_right t.property.1)
    have hhi : (s t : ℝ) ≤ (a : ℝ) + t := min_le_right _ _
    rw [← sub_mul, abs_of_nonneg (mul_nonneg (sub_nonneg.mpr hlo) (z i).property.1)]
    refine (mul_le_of_le_one_right (sub_nonneg.mpr hlo) (z i).property.2).trans ?_
    exact sub_le_iff_le_add'.mpr hhi
  · intro hz t ht
    have ha1 : a < 1 := lt_of_le_of_ne le_top fun e ↦ hz (by
      rw [← hp1, ← e]
      exact ha)
    have ht' : a < s t :=
      show (a : ℝ) < min 1 ((a : ℝ) + t) from lt_min ha1 (lt_add_of_pos_right _ ht)
    have hz' : z ∈ p '' Ioi a := ⟨1, ha1, hp1⟩
    have hsub : p '' Ioi a ⊆ Fᶜ := by
      rintro _ ⟨u, hu, rfl⟩ h
      exact (show a < u from hu).not_ge (le_sSup (s := p ⁻¹' F) h)
    exact (isPreconnected_Ioi.image p hp.continuousOn).subset_connectedComponentIn
      hz' hsub (mem_image_of_mem p ht')

/-- Each point of the open complement moves along a radial segment in
its own component. The displacement from the closed set is bounded by
the distance of the original point from that set. -/
theorem step [LocallyConnectedSpace (Fin n → I)]
    {F : Set (Fin n → I)} (hc : IsClosed F) (h0 : 0 ∈ F) :
    ∃ g : I × (Fin n → I) → (Fin n → I),
      (∀ z, z.1 = 0 ∨ z.1 = 1 ∨ z.2 ∈ F → g z ∈ F) ∧
      (∀ z, infDist (g z) F ≤ infDist z.2 F) ∧
      (∀ z, z.2 ∉ F → ContinuousAt g z) ∧
      (∀ z, z.1 ≠ 0 → z.1 ≠ 1 → z.2 ∉ F → g z ∈ connectedComponentIn Fᶜ z.2) := by
  classical
  choose r hr hr0 hd hcomp using radial hc h0
  let pick (S : Set (Fin n → I)) := if h : S.Nonempty then h.choose else 0
  have hp (S : Set (Fin n → I)) (hs : S.Nonempty) : pick S ∈ S := by
    rw [show pick S = hs.choose from dite_eq_left hs]
    exact hs.choose_spec
  let u (z : Fin n → I) := pick (connectedComponentIn Fᶜ z)
  let d (z : I × (Fin n → I)) : I :=
    ⟨min (infDist z.2 F) (min (z.1 : ℝ) (1 - z.1)),
      le_min infDist_nonneg (le_min z.1.property.1 (sub_nonneg.mpr z.1.property.2)),
      (min_le_right _ _).trans ((min_le_left _ _).trans z.1.property.2)⟩
  have hdc : Continuous d := Continuous.subtype_mk
    (((continuous_infDist_pt F).comp continuous_snd).min
      ((continuous_subtypeVal.comp continuous_fst).min
        (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)))) _
  refine ⟨fun z ↦ r (u z.2) (d z), ?_, fun z ↦ (hd _ _).trans (min_le_left _ _), ?_, ?_⟩
  · intro z hz
    have hd0 : d z = 0 := by
      refine Subtype.ext (le_antisymm ?_ (d z).property.1)
      rcases hz with h | h | h
      · exact (min_le_right _ _).trans ((min_le_left _ _).trans_eq (by rw [h]))
      · exact (min_le_right _ _).trans ((min_le_right _ _).trans_eq (by simp [h]))
      exact (min_le_left _ _).trans_eq (infDist_zero_of_mem h)
    change r (u z.2) (d z) ∈ F
    rw [hd0]
    exact hr0 _
  · intro z hz
    have hm : z.2 ∈ connectedComponentIn Fᶜ z.2 := mem_connectedComponentIn hz
    refine ((hr (u z.2)).comp hdc).continuousAt.congr ?_
    filter_upwards [continuous_snd.continuousAt.eventually
      (hc.isOpen_compl.connectedComponentIn.mem_nhds hm)] with y hy
    exact congrArg (fun v ↦ r v (d y)) (congrArg pick (connectedComponentIn_eq hy))
  · intro z hz0 hz1 hz
    have hu : u z.2 ∈ connectedComponentIn Fᶜ z.2 :=
      hp _ (connectedComponentIn_nonempty_iff.mpr hz)
    have hpos : 0 < d z := lt_min
      ((hc.notMem_iff_infDist_pos ⟨_, h0⟩).mp hz)
      (lt_min (show (0 : ℝ) < z.1 from unitInterval.pos_iff_ne_zero.mpr hz0)
        (sub_pos.mpr (show (z.1 : ℝ) < 1 from unitInterval.lt_one_iff_ne_one.mpr hz1)))
    rw [connectedComponentIn_eq hu]
    exact hcomp _ (connectedComponentIn_subset _ _ hu) _ hpos

end TopologyByExample.CubeSegments
