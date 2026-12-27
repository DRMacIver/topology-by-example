/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermCapture

/-!
# Tightness from sizes of supports

For any infinite cardinal κ, tightness is at most κ precisely when
each permutation moves at most κ points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Cardinal Cardinals

namespace Data

variable (d : Data)

theorem tightness_iff {κ : Cardinal.{0}} (hk : ℵ₀ ≤ κ) :
    tightness d.Space ≤ κ ↔ ∀ g : d.Space, #(moved (d.act g)) ≤ κ := by
  classical
  refine ⟨fun h g ↦ (d.tight_lower g).trans h, ?_⟩
  intro h
  apply (tightness_le_iff hk).mpr
  intro A g hg
  have pick (F : Finset d.I) : ∃ f ∈ A, f ∈ d.cyl g F := by
    obtain ⟨f, hf, hf'⟩ := mem_closure_iff_nhds.mp hg _ (d.cyl_mem g F)
    exact ⟨f, hf', hf⟩
  choose f hf ha using pick
  obtain ⟨B, hb, hc, hs⟩ :=
    capture hk (h g) (fun F ↦ moved (d.act (f F))) fun F ↦ h (f F)
  let T := {F : Finset d.I | (F : Set d.I) ⊆ B}
  refine ⟨f '' T, image_subset_iff.mpr (fun F _ ↦ hf F),
    mk_image_le.trans (finite_subsets hk hc), ?_⟩
  apply mem_closure_iff_nhds.mpr
  intro U hu
  obtain ⟨F, hF⟩ := d.refine hu
  let D := F.filter (· ∈ B)
  have hd : (D : Set d.I) ⊆ B := fun _ hx ↦ (Finset.mem_filter.mp hx).2
  refine ⟨f D, hF ?_, mem_image_of_mem f hd⟩
  intro x hx
  by_cases hxb : x ∈ B
  · exact ha D x (Finset.mem_filter.mpr ⟨hx, hxb⟩)
  have h1 : d.act (f D) x = x := not_not.mp fun hn ↦ hxb (hs _ hd hn)
  have h2 : d.act g x = x := not_not.mp fun hn ↦ hxb (hb hn)
  exact h1.trans h2.symm

theorem countable_iff : CountablyTightSpace d.Space ↔ d.Supported := by
  rw [← tightness_eq_aleph0_iff, le_antisymm_iff, and_iff_left (aleph0_le_tightness _),
    d.tightness_iff le_rfl]
  simp only [le_aleph0_iff_set_countable, Supported]

end Data

end TopologyByExample.PointwisePerm
