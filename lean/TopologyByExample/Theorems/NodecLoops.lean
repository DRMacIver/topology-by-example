/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import Mathlib.Topology.MetricSpace.Thickening
import Mathlib.Tactic.TypeStar

/-!
# Small loops in nodec spaces

For a loop through a closed point, move every excursion off that point
towards its initial time. Although the new times need not converge to the
original times, continuity of the homotopy follows from the behaviour of
open sets on the hyperconnected part and the nodec hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter Metric unitInterval

namespace TopologyByExample.NodecSpace

private theorem step {F : Set I} (hc : IsClosed F) (h0 : 0 ∈ F) (h1 : 1 ∈ F) :
    ∃ g : I × I → I,
      (∀ z, z.1 = 0 ∨ z.1 = 1 ∨ z.2 ∈ F → g z ∈ F) ∧
      (∀ z, infDist (g z) F ≤ infDist z.2 F) ∧
      (∀ z, z.2 ∉ F → ContinuousAt g z) ∧
      (∀ z, z.1 ≠ 0 → z.1 ≠ 1 → z.2 ∉ F →
        g z ≤ z.2 ∧ Icc (g z) z.2 ⊆ Fᶜ) := by
  let a (s : I) := sSup (F ∩ Iic s)
  let b (s : I) := sInf (F ∩ Ici s)
  have ha (s : I) : a s ∈ F ∩ Iic s :=
    (hc.inter isClosed_Iic).sSup_mem ⟨0, h0, show (0 : I) ≤ s from bot_le⟩
  have hb (s : I) : b s ∈ F ∩ Ici s :=
    (hc.inter isClosed_Ici).sInf_mem ⟨1, h1, show s ≤ (1 : I) from le_top⟩
  have he (s : I) (hs : s ∉ F) : ∀ᶠ r in 𝓝 s, a r = a s := by
    have hlt : a s < s := lt_of_le_of_ne (ha s).2 fun h ↦ hs (h ▸ (ha s).1)
    have hgt : s < b s := lt_of_le_of_ne (hb s).2 fun h ↦ hs (h.symm ▸ (hb s).1)
    filter_upwards [Ioo_mem_nhds hlt hgt] with r hr
    apply le_antisymm
    · by_cases h : a r ≤ s
      · exact le_sSup (s := F ∩ Iic s) ⟨(ha r).1, h⟩
      have hbr : b s ≤ a r := sInf_le (s := F ∩ Ici s) ⟨(ha r).1, le_of_not_ge h⟩
      exact (hr.2.not_ge (hbr.trans (ha r).2)).elim
    exact le_sSup (s := F ∩ Iic r) ⟨(ha s).1, hr.1.le⟩
  let d (z : I × I) := min (infDist z.2 F) (min (z.1 : ℝ) (1 - z.1))
  have hd (z : I × I) : 0 ≤ d z :=
    le_min infDist_nonneg (le_min z.1.property.1 (sub_nonneg.mpr z.1.property.2))
  have hu (z : I × I) : (a z.2 : ℝ) + d z ≤ z.2 := by
    have h := infDist_le_dist_of_mem (x := z.2) (ha z.2).1
    rw [Subtype.dist_eq, Real.dist_eq, abs_of_nonneg (sub_nonneg.mpr
      (show (a z.2 : ℝ) ≤ z.2 from (ha z.2).2))] at h
    rw [add_comm]
    exact add_le_of_le_sub_right ((min_le_left _ _).trans h)
  let g (z : I × I) : I := ⟨(a z.2 : ℝ) + d z,
    add_nonneg (a z.2).property.1 (hd z), (hu z).trans z.2.property.2⟩
  refine ⟨g, ?_, ?_, ?_, ?_⟩
  · intro z hz
    have hd0 : d z = 0 := by
      refine le_antisymm ?_ (hd z)
      rcases hz with h | h | h
      · exact (min_le_right _ _).trans ((min_le_left _ _).trans_eq (by rw [h]; rfl))
      · exact (min_le_right _ _).trans ((min_le_right _ _).trans_eq (by simp [h]))
      exact (min_le_left _ _).trans_eq (infDist_zero_of_mem h)
    have hg : g z = a z.2 := Subtype.ext (by change _ + d z = _; rw [hd0, add_zero])
    exact hg.symm ▸ (ha z.2).1
  · intro z
    apply (infDist_le_dist_of_mem (x := g z) (ha z.2).1).trans
    rw [Subtype.dist_eq, Real.dist_eq]
    change |(a z.2 : ℝ) + d z - a z.2| ≤ _
    rw [add_sub_cancel_left, abs_of_nonneg (hd z)]
    exact min_le_left _ _
  · intro z hz
    have hcont : ContinuousAt (fun y : I × I ↦ (a y.2 : ℝ)) z := by
      refine (show ContinuousAt (fun _ ↦ (a z.2 : ℝ)) z from continuousAt_const).congr ?_
      filter_upwards [continuous_snd.continuousAt.eventually (he z.2 hz)] with y hy using
        congrArg Subtype.val hy.symm
    have hdcont : Continuous d := ((continuous_infDist_pt F).comp continuous_snd).min
      ((continuous_subtypeVal.comp continuous_fst).min
        (continuous_const.sub (continuous_subtypeVal.comp continuous_fst)))
    exact (hcont.add hdcont.continuousAt).codRestrict _
  · intro z hz0 hz1 hz
    have hpos : 0 < d z := lt_min
      ((hc.notMem_iff_infDist_pos ⟨_, h0⟩).mp hz)
      (lt_min (show (0 : ℝ) < z.1 from (show (0 : I) < z.1 from lt_of_le_of_ne bot_le hz0.symm))
        (sub_pos.mpr (show (z.1 : ℝ) < 1 from (show z.1 < (1 : I) from lt_of_le_of_ne le_top hz1))))
    have hg : a z.2 < g z := show (a z.2 : ℝ) < _ from lt_add_of_pos_right _ hpos
    refine ⟨hu z, fun s hs hsf ↦ ?_⟩
    exact (hg.trans_le hs.1).not_ge (le_sSup (s := F ∩ Iic z.2) ⟨hsf, hs.2⟩)

variable {X : Type*} [TopologicalSpace X] {x : X}

private theorem null_of_aux (p : Path x x) (r : I × I → X) (hc : Continuous r)
    (h1 : ∀ s, r (1, s) = x) (hf : ∀ z, p z.2 = x → r z = x)
    (hs : ∀ s V, IsOpen V → p s ∈ V → ∀ᶠ z in 𝓝 ((0 : I), s), z.1 ≠ 0 → r z ∈ V) :
    p.Homotopic (Path.refl x) := by
  let H (z : I × I) := if z.1 = 0 then p z.2 else r z
  have hH : Continuous H := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases h : z.1 = 0
    · rcases z with ⟨t, s⟩
      change t = 0 at h
      subst t
      refine tendsto_nhds.mpr fun V ho hv ↦ ?_
      have hp : p s ∈ V := by simpa [H] using hv
      filter_upwards [hs s V ho hp, (p.continuous.comp continuous_snd).continuousAt.eventually
        (ho.mem_nhds hp)] with z hz hzp
      change H z ∈ V
      by_cases he : z.1 = 0
      · simpa [H, he] using (show p z.2 ∈ V from hzp)
      simpa [H, he] using hz he
    refine hc.continuousAt.congr ?_
    filter_upwards [continuous_fst.continuousAt.eventually (eventually_ne_nhds h)]
      with y hy
    have he : y.1 ≠ 0 := hy
    simp [H, he]
  refine ⟨{ toFun := H
            continuous_toFun := hH
            map_zero_left := by simp [H]
            map_one_left := by simp [H, h1]
            prop' := ?_ }⟩
  intro t s hs
  have hp : p s = x := by
    rcases hs with rfl | hs
    · exact p.source
    rw [mem_singleton_iff] at hs
    exact hs.symm ▸ p.target
  change H (t, s) = p s
  simp [H, hp, hf (t, s) hp]

/-- A loop through a closed point contracts if every other point of its
image has a hyperconnected open neighbourhood. -/
theorem null_of_closed (h : NodecSpace X) (hx : IsClosed ({x} : Set X))
    (p : Path x x) (hp : ∀ t, p t ≠ x → p t ∈ hyperconnectedPart X) :
    p.Homotopic (Path.refl x) := by
  let F := p ⁻¹' {x}
  have hc : IsClosed F := hx.preimage p.continuous
  have h0 : 0 ∈ F := p.source
  have h1 : 1 ∈ F := p.target
  obtain ⟨g, hg, hd, hcont, hseg⟩ := step hc h0 h1
  have hr : Continuous (fun z ↦ p (g z)) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hz : z.2 ∈ F
    · refine tendsto_nhds.mpr fun V ho hv ↦ ?_
      have he : p (g z) = x := hg z (.inr (.inr hz))
      change p (g z) ∈ V at hv
      rw [he] at hv
      obtain ⟨ε, hε, hsub⟩ := hc.isCompact.exists_thickening_subset_open
        (ho.preimage p.continuous) (show F ⊆ p ⁻¹' V by
          intro a ha
          change p a ∈ V
          rw [show p a = x from ha]
          exact hv)
      have hlt : infDist z.2 F < ε := (infDist_zero_of_mem hz).trans_lt hε
      filter_upwards [((continuous_infDist_pt F).comp continuous_snd).continuousAt.eventually
        (gt_mem_nhds hlt)] with y hy
      exact hsub ((mem_thickening_iff_infDist_lt ⟨_, h0⟩).mpr ((hd y).trans_lt hy))
    exact p.continuous.continuousAt.comp (hcont z hz)
  refine null_of_aux p _ hr (fun s ↦ hg (1, s) (.inr (.inl rfl)))
    (fun z hz ↦ hg z (.inr (.inr hz))) ?_
  intro s V ho hv
  by_cases hs : s ∈ F
  · have he : p (g (0, s)) = p s := (show p (g (0, s)) = x from
      hg _ (.inl rfl)).trans (show p s = x from hs).symm
    filter_upwards [(hr.continuousAt (x := (0, s))).eventually
      (ho.mem_nhds (show p (g (0, s)) ∈ V by rw [he]; exact hv))]
      with z hz _ using hz
  have hn : IsNowhereDense (frontier V) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier ho.isClosed_compl)
  have he := h _ (hn.mono (sdiff_subset (t := {x})))
  have hx0 : p (g (0, s)) ∈ (frontier V \ {x})ᶜ := fun hu ↦ hu.2 (hg _ (.inl rfl))
  have ht : ∀ᶠ z : I × I in 𝓝 (0, s), z.1 ≠ 1 :=
    continuous_fst.continuousAt.eventually (eventually_ne_nhds zero_ne_one)
  filter_upwards [ht, hr.continuousAt.eventually (he.isOpen_compl.mem_nhds hx0),
    continuous_snd.continuousAt.eventually (hc.isOpen_compl.mem_nhds hs),
    (p.continuous.comp continuous_snd).continuousAt.eventually (ho.mem_nhds hv)]
    with z hz hw hz' hv' hne
  obtain ⟨hle, hsub⟩ := hseg z hne hz hz'
  have hk : p '' Icc (g z) z.2 ⊆ hyperconnectedPart X := by
    rintro _ ⟨t, ht, rfl⟩
    exact hp t (hsub ht)
  have hm := subset_closure_of_part hk (isPreconnected_Icc.image _ p.continuous.continuousOn)
    ho ⟨_, ⟨_, right_mem_Icc.mpr hle, rfl⟩, hv'⟩
  by_contra hn'
  have hleft := left_mem_Icc.mpr hle
  exact hw ⟨by rw [ho.frontier_eq]; exact ⟨hm ⟨_, hleft, rfl⟩, hn'⟩, hsub hleft⟩

/-- Every nodec space is semilocally simply connected. -/
theorem semiSimple (h : NodecSpace X) : LocalHomotopy.SemiSimple X := by
  intro x
  by_cases hx : IsClosed ({x} : Set X)
  · obtain ⟨U, hu, hs⟩ := h.small_connected x
    refine ⟨U, hu, fun p hp ↦ null_of_closed h hx p fun t ht ↦ ?_⟩
    exact hs _ (isCompact_range p.continuous) (range_subset_iff.mpr hp) ⟨0, p.source⟩
      (isPreconnected_range p.continuous) _ (mem_range_self t) ht
  have hu : closure ({x} : Set X) ∈ 𝓝 x := by
    by_contra hn
    exact hx (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by rintro _ rfl; exact hn)))
  refine ⟨_, hu, fun p hp ↦ null_of_aux p (fun _ ↦ x) continuous_const
    (fun _ ↦ rfl) (fun _ _ ↦ rfl) fun s V ho hv ↦ ?_⟩
  exact Eventually.of_forall fun _ _ ↦ (specializes_iff_mem_closure.mpr (hp s)).mem_open ho hv

end TopologyByExample.NodecSpace
