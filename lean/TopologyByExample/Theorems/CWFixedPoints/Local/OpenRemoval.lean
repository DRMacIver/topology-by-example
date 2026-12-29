/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Local.Region
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Deleting a compact fixed set in a connected open part of a chart

Concentrate the fixed set, then compare the Lefschetz number with the
contribution from the complement. The coordinate chart may be much larger
than the region where changes are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Metric Topology Filter

namespace TopologyByExample.FixedPointIndex

open Lefschetz

variable {X : Type} [TopologicalSpace X] [T2Space X] [CompactSpace X] [CWComplexSpace X]
  {m : ℕ}

local notation "V" => Fin m → ℝ

/-- Eliminate every fixed point in the region if the exterior accounts
for the full Lefschetz number. -/
theorem remove_in_open (hm : 2 ≤ m) {e : V → X} (he : IsOpenEmbedding e)
    {W : Set X} (ho : IsOpen W) (hc : IsConnected W) (hW : W ⊆ range e)
    (f : C(X, X)) (hf : MapsTo f W (range e))
    (hk : IsCompact {x | x ∈ W ∧ f x = x})
    (hL : ∀ J : Index X, J.eval Wᶜ f = number f) :
    ∃ g : C(X, X), MapsTo g W (range e) ∧
      (∀ y ∉ W, g =ᶠ[𝓝 y] f) ∧ ∀ y ∈ W, g y ≠ y := by
  obtain _ | m := m
  · omega
  obtain ⟨z, hz⟩ := hc.nonempty
  obtain ⟨a, ha, hR, hs⟩ := shrink_chart he ho ⟨z, hz, hW hz⟩
  let B := a '' ball 0 1
  have hB : B ⊆ W := (image_mono ball_subset_closedBall).trans hs
  have hb : (W ∩ B).Nonempty := by
    have h : a 0 ∈ B := ⟨0, mem_ball_self one_pos, rfl⟩
    exact ⟨_, hB h, h⟩
  obtain ⟨p, hp, ha', hr⟩ := concentrate he ho hc hW (ha.isOpenMap _ isOpen_ball) hb f hf hk
  obtain ⟨H, -⟩ := region_homotopy he ho hf hp ha'
  have hn (J : Index X) : J.eval Bᶜ p = number p := by
    have hsub : Bᶜ = Wᶜ ∪ W \ B := by
      ext y
      by_cases hy : y ∈ W
      · simp [hy]
      have hn : y ∉ B := fun h ↦ hy (hB h)
      simp [hy, hn]
    have hd : Disjoint Wᶜ (W \ B) := disjoint_compl_left.mono_right sdiff_subset
    have hq : J.eval Wᶜ p = J.eval Wᶜ f := J.congr fun y hy ↦ Or.inr (ha' y hy)
    rw [hsub, J.union _ hd, hq, hL, J.zero (U := W \ B)
      (fun y hy h ↦ hy.2 (hr _ hy.1 h)), add_zero, number_homotopic (f := f) (g := p) ⟨H⟩]
  have hp' : MapsTo p (a '' closedBall 0 1) (range a) := by
    rw [hR]
    exact hp.mono_left hs
  obtain ⟨F, hF⟩ := coordinates_ball ha hp'
  have hn' (x : Fin (m + 1) → ℝ) (hx : ‖x‖ = 1) : F x ≠ x := by
    intro h
    have h' := hr (a x) (hs ⟨x, mem_closedBall_zero_iff.mpr hx.le, rfl⟩)
      ((hF x hx.le).trans (congrArg a h))
    exact hx.not_lt (mem_ball_zero_iff.mp (ha.injective.mem_set_image.mp h'))
  obtain ⟨g, -, hg, hg', hfree⟩ :=
    remove_fixed_set_relative (by omega) ha p F hF hn' hn
  rw [hR] at hg'
  refine ⟨g, ?_, ?_, ?_⟩
  · intro y hy
    by_cases h : y ∈ B
    · exact hg' h
    exact (hg y h).symm ▸ hp hy
  · intro y hy
    apply EventuallyEq.trans _ (ha' y hy)
    have hcl := ((isCompact_closedBall (0 : Fin (m + 1) → ℝ) 1).image ha.continuous).isClosed
    have hny : y ∉ a '' closedBall 0 1 := fun h ↦ hy (hs h)
    filter_upwards [hcl.isOpen_compl.mem_nhds hny] with x hx
    exact hg _ (fun h ↦ hx (image_mono ball_subset_closedBall h))
  · intro y hy
    by_cases h : y ∈ B
    · exact hfree _ h
    exact (hg y h).trans_ne fun h' ↦ h (hr _ hy h')

assert_standard_axioms remove_in_open

end TopologyByExample.FixedPointIndex
