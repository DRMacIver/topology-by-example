/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecPart
public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CubeSegments
import TopologyByExample.Theorems.SparseTwin013
import Mathlib.Topology.MetricSpace.Thickening

/-!
# Cubes in the hyperconnected part with one extra point

For a cube based at a closed point, map each component of the
complement of the basepoint fibre into a radial segment in that
component, approaching the fibre at both ends of the homotopy.
The nodec condition gives continuity at the initial time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology Filter Metric unitInterval

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] {x : X} {n : ℕ}

private theorem cube_aux (p : GenLoop (Fin n) X x)
    (r : I × (Fin n → I) → X) (hc : Continuous r)
    (h1 : ∀ s, r (1, s) = x) (hf : ∀ z, p.val z.2 = x → r z = x)
    (hs : ∀ s V, IsOpen V → p.val s ∈ V → ∀ᶠ z in 𝓝 ((0 : I), s), z.1 ≠ 0 → r z ∈ V) :
    GenLoop.Homotopic p GenLoop.const := by
  let H (z : I × (Fin n → I)) := if z.1 = 0 then p.val z.2 else r z
  have hH : Continuous H := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases h : z.1 = 0
    · rcases z with ⟨t, s⟩
      change t = 0 at h
      subst t
      refine tendsto_nhds.mpr fun V ho hv ↦ ?_
      have hp : p.val s ∈ V := by simpa [H] using hv
      filter_upwards [hs s V ho hp, (p.val.continuous.comp continuous_snd).continuousAt.eventually
        (ho.mem_nhds hp)] with z hz hzp
      change H z ∈ V
      by_cases he : z.1 = 0
      · simpa [H, he] using (show p.val z.2 ∈ V from hzp)
      simpa [H, he] using hz he
    refine hc.continuousAt.congr ?_
    filter_upwards [continuous_fst.continuousAt.eventually (eventually_ne_nhds h)] with y hy
    have he : y.1 ≠ 0 := hy
    simp [H, he]
  change p.val.HomotopicRel (ContinuousMap.const _ x) (Cube.boundary (Fin n))
  refine ⟨{ toFun := H
            continuous_toFun := hH
            map_zero_left := by simp [H]
            map_one_left := by simp [H, h1]
            prop' := ?_ }⟩
  intro t s hs
  change H (t, s) = p.val s
  have hp := p.property s hs
  unfold H
  split
  · rfl
  exact (hf (t, s) hp).trans hp.symm

/-- A based cube of positive dimension in a nodec space contracts
relative to the boundary if the basepoint is closed and every other
value has a hyperconnected open neighbourhood. -/
theorem cube_null_of_closed (h : NodecSpace X) (hx : IsClosed ({x} : Set X))
    (hn : 0 < n) (p : GenLoop (Fin n) X x)
    (hp : ∀ t, p.val t ≠ x → p.val t ∈ hyperconnectedPart X) :
    GenLoop.Homotopic p GenLoop.const := by
  have : LocallyPathConnectedSpace I := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  let F := p.val ⁻¹' {x}
  have hc : IsClosed F := hx.preimage p.val.continuous
  have h0 : 0 ∈ F := p.property _ ⟨⟨0, hn⟩, .inl rfl⟩
  obtain ⟨g, hg, hd, hcont, hseg⟩ := CubeSegments.step hc h0
  have hr : Continuous (fun z ↦ p.val (g z)) := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hz : z.2 ∈ F
    · refine tendsto_nhds.mpr fun V ho hv ↦ ?_
      have he : p.val (g z) = x := hg z (.inr (.inr hz))
      change p.val (g z) ∈ V at hv
      rw [he] at hv
      obtain ⟨ε, hε, hsub⟩ := hc.isCompact.exists_thickening_subset_open
        (ho.preimage p.val.continuous) (show F ⊆ p.val ⁻¹' V by
          intro a ha
          change p.val a ∈ V
          rw [show p.val a = x from ha]
          exact hv)
      have hlt : infDist z.2 F < ε := (infDist_zero_of_mem hz).trans_lt hε
      filter_upwards [((continuous_infDist_pt F).comp continuous_snd).continuousAt.eventually
        (gt_mem_nhds hlt)] with y hy
      exact hsub ((mem_thickening_iff_infDist_lt ⟨_, h0⟩).mpr ((hd y).trans_lt hy))
    exact p.val.continuous.continuousAt.comp (hcont z hz)
  refine cube_aux p _ hr (fun s ↦ hg (1, s) (.inr (.inl rfl)))
    (fun z hz ↦ hg z (.inr (.inr hz))) ?_
  intro s V ho hv
  by_cases hs : s ∈ F
  · have he : p.val (g (0, s)) = p.val s := (show p.val (g (0, s)) = x from
      hg _ (.inl rfl)).trans (show p.val s = x from hs).symm
    filter_upwards [(hr.continuousAt (x := (0, s))).eventually
      (ho.mem_nhds (show p.val (g (0, s)) ∈ V by rw [he]; exact hv))]
      with z hz _ using hz
  have hnw : IsNowhereDense (frontier V) := by
    rw [← frontier_compl]
    exact isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier ho.isClosed_compl)
  have he := h _ (hnw.mono (sdiff_subset (t := {x})))
  have hx0 : p.val (g (0, s)) ∈ (frontier V \ {x})ᶜ := fun hu ↦ hu.2 (hg _ (.inl rfl))
  have ht : ∀ᶠ z : I × (Fin n → I) in 𝓝 (0, s), z.1 ≠ 1 :=
    continuous_fst.continuousAt.eventually (eventually_ne_nhds zero_ne_one)
  filter_upwards [ht, hr.continuousAt.eventually (he.isOpen_compl.mem_nhds hx0),
    continuous_snd.continuousAt.eventually (hc.isOpen_compl.mem_nhds hs),
    (p.val.continuous.comp continuous_snd).continuousAt.eventually (ho.mem_nhds hv)]
    with z hz hw hz' hv' hne
  have hmem := hseg z hne hz hz'
  have hk : p.val '' connectedComponentIn Fᶜ z.2 ⊆ hyperconnectedPart X := by
    rintro _ ⟨t, ht, rfl⟩
    exact hp t (connectedComponentIn_subset _ _ ht)
  have hm := subset_closure_of_part hk
    (isPreconnected_connectedComponentIn.image _ p.val.continuous.continuousOn)
    ho ⟨_, ⟨_, mem_connectedComponentIn hz', rfl⟩, hv'⟩
  by_contra hn'
  exact hw ⟨by rw [ho.frontier_eq]; exact ⟨hm ⟨_, hmem, rfl⟩, hn'⟩,
    connectedComponentIn_subset _ _ hmem⟩

private theorem cube_null_in_part (h : NodecSpace X) (hn : 0 < n)
    (p : GenLoop (Fin n) X x) (hp : ∀ t, p.val t ∈ hyperconnectedPart X) :
    GenLoop.Homotopic p GenLoop.const := by
  by_cases hc : IsClosed ({x} : Set X)
  · exact h.cube_null_of_closed hc hn p fun t _ ↦ hp t
  have hx : x ∈ interior (closure ({x} : Set X)) := by
    rw [mem_interior_iff_mem_nhds]
    by_contra he
    exact hc (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by rintro _ rfl; exact he)))
  have hk := subset_closure_of_part (range_subset_iff.mpr hp)
    (isPreconnected_range p.val.continuous) isOpen_interior
    ⟨x, ⟨0, p.property _ ⟨⟨0, hn⟩, .inl rfl⟩⟩, hx⟩
  have hs := hk.trans (closure_minimal interior_subset isClosed_closure)
  refine cube_aux p (fun _ ↦ x) continuous_const (fun _ ↦ rfl)
    (fun _ _ ↦ rfl) fun s V ho hv ↦ ?_
  exact Eventually.of_forall fun _ _ ↦
    (specializes_iff_mem_closure.mpr (hs (mem_range_self s))).mem_open ho hv

/-- When at most one point lacks a hyperconnected open neighbourhood,
every positive homotopy group of a nodec space vanishes. -/
theorem homotopy_of_one_exception (h : NodecSpace X)
    (hs : (hyperconnectedPart X)ᶜ.Subsingleton) (x : X) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n X x) := by
  have suffices_null (y : X) (ht : ∀ p : GenLoop (Fin n) X y,
      GenLoop.Homotopic p GenLoop.const) : Subsingleton (HomotopyGroup.Pi n X y) :=
    ⟨fun a b ↦ Quotient.inductionOn₂ a b fun p q ↦
      Quotient.sound ((ht p).trans (ht q).symm)⟩
  by_cases he : ∃ y, y ∉ hyperconnectedPart X ∧ Joined y x
  · obtain ⟨y, hy, hj⟩ := he
    have := suffices_null y fun p ↦ h.cube_null_of_closed (h.singleton_closed hy) hn p
      fun t ht ↦ Classical.byContradiction fun he ↦ ht (hs he hy)
    obtain ⟨e⟩ := nonempty_homotopyGroup_equiv_of_joined (N := Fin n) hj
    exact e.symm.injective.subsingleton
  have : PathConnectedSpace I := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected (Set.nonempty_Icc.mpr zero_le_one))
  refine suffices_null x fun p ↦ h.cube_null_in_part hn p fun t ↦ ?_
  by_contra ht
  have hj := (PathConnectedSpace.joined t 0).map p.val.continuous
  rw [show p.val 0 = x from p.property _ ⟨⟨0, hn⟩, .inl rfl⟩] at hj
  exact he ⟨_, ht, hj⟩

end TopologyByExample.NodecSpace
