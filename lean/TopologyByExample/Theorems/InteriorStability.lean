/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MovingFrontiers

/-!
# Joint continuity from stable interior points

For a compact set and its frontier, it is enough to have upper
semicontinuity of the set, lower semicontinuity of the frontier and
persistence of each interior point under simultaneous perturbations
of the point and the parameter. The tube lemma handles all the
points of the limiting compact set at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A stable interior upgrades the two one-sided conditions to
continuity for both compact sets. -/
theorem continuousAt_nonemptyCompacts_of_stable_interior [T2Space Y]
    {A B : X → NonemptyCompacts Y} {x : X}
    (hf : ∀ y, (A y : Set Y) = frontier (B y : Set Y))
    (ha : ∀ U : Set Y, IsOpen U → (↑(A x) ∩ U).Nonempty → ∀ᶠ y in 𝓝 x, (↑(A y) ∩ U).Nonempty)
    (hb : ∀ U : Set Y, IsOpen U → ↑(B x) ⊆ U → ∀ᶠ y in 𝓝 x, (B y : Set Y) ⊆ U)
    (hi : ∀ z ∈ interior (B x : Set Y), (x, z) ∈ interior {p : X × Y | p.2 ∈ B p.1}) :
    ContinuousAt A x ∧ ContinuousAt B x := by
  let S := {p : X × Y | p.2 ∈ B p.1}
  have hsub (y : X) : (A y : Set Y) ⊆ B y := by
    rw [hf]
    exact (B y).isCompact.isClosed.frontier_subset
  have hd (z : Y) (hz : z ∈ B x) : (x, z) ∈ interior S ∨ z ∈ A x := by
    rw [← SetLike.mem_coe, hf]
    by_cases hm : z ∈ interior (B x : Set Y)
    · exact Or.inl (hi z hm)
    exact Or.inr ⟨subset_closure hz, hm⟩
  constructor
  · refine tendsto_nonemptyCompacts_iff.mpr ⟨?_, ha⟩
    intro U ho hU
    have hs : ({x} : Set X) ×ˢ (B x : Set Y) ⊆ interior S ∪ Prod.snd ⁻¹' U := by
      rintro ⟨y, z⟩ ⟨rfl : y = x, hz⟩
      exact (hd z hz).imp_right (fun h ↦ hU h)
    obtain ⟨W, V, hw, hv, hxw, hvb, ht⟩ :=
      generalized_tube_lemma isCompact_singleton (B x).isCompact
        (isOpen_interior.union (ho.preimage continuous_snd)) hs
    filter_upwards [hw.mem_nhds (hxw rfl), hb V hv hvb] with y hy hvy z hz
    rcases ht (show (y, z) ∈ W ×ˢ V from ⟨hy, hvy (hsub y hz)⟩) with h | h
    · have he : z ∈ interior (B y : Set Y) :=
        preimage_interior_subset_interior_preimage
          (t := S) (continuous_const.prodMk continuous_id) h
      rw [hf] at hz
      exact False.elim (hz.2 he)
    · exact h
  · refine tendsto_nonemptyCompacts_iff.mpr ⟨hb, ?_⟩
    rintro U ho ⟨z, hz, hzu⟩
    rcases hd z hz with h | h
    · have hc : Continuous (fun y : X ↦ (y, z)) := continuous_id.prodMk continuous_const
      filter_upwards [(isOpen_interior.preimage hc).mem_nhds h] with y hy
      exact ⟨z, show (y, z) ∈ S from interior_subset hy, hzu⟩
    · filter_upwards [ha U ho ⟨z, h, hzu⟩] with y hy
      exact hy.mono (inter_subset_inter (hsub y) Subset.rfl)

end TopologyByExample
