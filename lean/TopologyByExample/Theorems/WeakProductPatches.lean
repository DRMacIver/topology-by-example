/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductTests

/-!
# Simultaneous control of the two marker records

At a point x, the second record can be filled from any other point
whose marked open sets still contain the nearby tuple, provided that
the common support has been included among the retained coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}
variable {L : Type} (M : ∀ i, Markers (b i) L)
variable {Q : Set I} (c : Bool)

theorem overlay_near (x : Space b) (p : Tags I L) :
    ∀ᶠ z in 𝓝 x, ∀ y : Space b, hits M y ⊆ hits M z → Q = supp x ∩ supp y →
      (overlay (record M Q c x) (record M Q (!c) y)).val p = (record M Q c x).val p := by
  have h : ∀ᶠ z in 𝓝 x, p.2 ∈ hits M z → p.2.1 ∈ supp x := by
    by_cases hp : p.2.1 ∈ supp x
    · exact Eventually.of_forall fun _ _ ↦ hp
    filter_upwards [omit_at_base M hp] with z hz
    exact fun he ↦ (hz he).elim
  filter_upwards [h] with z hz y hy he
  have hn : (record M Q (!c) y).val p = false := by
    by_contra hne
    obtain ⟨-, hu, hv⟩ := (record_true M Q (!c) y p).mp (Bool.eq_true_of_not_eq_false hne)
    exact hu (he.symm ▸ (show p.2.1 ∈ supp x ∩ supp y from ⟨hz (hy hv), hit_supp M hv⟩))
  simp only [overlay, hn, Bool.or_false]

theorem patch (x : Space b) {U : Set (Test X L Q)} (hu : U ∈ 𝓝 (test M Q c x)) :
    ∀ᶠ z in 𝓝 x, ∀ y : Space b, hits M y ⊆ hits M z → Q = supp x ∩ supp y →
      (project Q z, overlay (record M Q c x) (record M Q (!c) y)) ∈ U := by
  rw [nhds_prod_eq] at hu
  obtain ⟨S, hs, T, ht, hsub⟩ := mem_prod_iff.mp hu
  obtain ⟨V, hv, ho, hp⟩ := mem_nhds_iff.mp ht
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, A, ha, hF⟩ := isOpen_pi_iff.mp hw (record M Q c x).val hp
  have h₁ : ∀ᶠ z in 𝓝 x, project Q z ∈ S :=
    (continuous_project Q).continuousAt.preimage_mem_nhds hs
  have h₂ := (eventually_all_finset F).mpr fun p _ ↦ overlay_near (Q := Q) M c x p
  filter_upwards [h₁, h₂] with z hz he y hy hq
  refine hsub ⟨hz, hv (hF ?_)⟩
  intro p hp
  rw [he p hp y hy hq]
  exact (ha p hp).2

end TopologyByExample.WeakProduct
