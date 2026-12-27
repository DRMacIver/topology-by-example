/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SigmaGroupMarking

/-!
# From marked scales to a point-countable π-base

When a small translate meets a marked open set near a chosen point,
the whole translate lies in the prescribed open neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaGroup

open Cardinals

/-- Every point belongs to at most countably many members of some π-base. -/
def PointCountablePiBase (G : Type) [TopologicalSpace G] : Prop :=
  ∃ B : Set (Set G), IsPiBase B ∧ ∀ x, {U ∈ B | x ∈ U}.Countable

variable {G J : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

private theorem small_translate (P : Region G) {x g p z : G}
    (hp : p ∈ left x (step P 1).val)
    (hp' : p ∈ left g (step P 1).val) (hz : z ∈ left g (step P 1).val) :
    x⁻¹ * z ∈ P.val := by
  have ha : x⁻¹ * p ∈ (step P 1).val := hp
  have hb : g⁻¹ * p ∈ (step P 1).val := hp'
  have hc : g⁻¹ * z ∈ (step P 1).val := hz
  have h := step_mul_zero P (step_sub P 0 ha)
    (step_mul P 0 (step_inv P 1 hb) hc)
  simpa [mul_assoc] using h

/-- Point-countable incidence at the marked scales suffices locally. -/
theorem Scales.piBase {U : J → Set G} (u : Scales U) (m : LocallyMarked U) :
    PointCountablePiBase G := by
  obtain ⟨A, hm, ha⟩ := m.spread
  let D (j : J) := (exists_mesh (A j) (u.basic j).1 (u.basic j).2).some
  refine ⟨⋃ j, (D j).cells, ⟨?_, ?_⟩, ?_⟩
  · intro b hb
    obtain ⟨j, hj⟩ := mem_iUnion.mp hb
    exact ⟨((D j).basic b hj).1, ((D j).basic b hj).2.1⟩
  · intro V ho hn
    obtain ⟨x, hx, R, hr, hR⟩ := ha V ho hn
    let P : Region G := ⟨{y | x * y ∈ V},
      (ho.preimage (continuous_const.mul continuous_id)).mem_nhds
        (show x * (1 : G) ∈ V by simpa using hx)⟩
    obtain ⟨j, hj⟩ := u.refines _ (inter_mem hr (step P 1).property)
    obtain ⟨y, hy, hy'⟩ := hR j (hj.trans inter_subset_left)
    have hx' : x * y ∈ left x (step P 1).val := by
      change x⁻¹ * (x * y) ∈ (step P 1).val
      rw [inv_mul_cancel_left]
      exact (hj hy).2
    obtain ⟨b, hb, p, hp, hp'⟩ :=
      (D j).meets _ ((left_open x (step_open P 1)).inter (hm.isOpen j))
        ⟨_, hx', hy'⟩ inter_subset_right
    obtain ⟨g, hg⟩ := ((D j).basic b hb).2.2.2
    have hs (z : G) (hz : z ∈ b) : z ∈ left g (step P 1).val :=
      (hj (hg hz)).2
    refine ⟨b, mem_iUnion.mpr ⟨j, hb⟩, ?_⟩
    intro z hz
    have he : x * (x⁻¹ * z) ∈ V := small_translate P hp.1 (hs p hp') (hs z hz)
    rwa [mul_inv_cancel_left] at he
  · intro x
    refine ((hm.countable x).biUnion (fun j _ ↦ ((D j).incidence x).countable)).mono ?_
    rintro b ⟨hb, hx⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp hb
    exact mem_biUnion (show j ∈ {j | x ∈ A j} from ((D j).basic b hj).2.2.1 hx)
      ⟨hj, hx⟩

end TopologyByExample.SigmaGroup
