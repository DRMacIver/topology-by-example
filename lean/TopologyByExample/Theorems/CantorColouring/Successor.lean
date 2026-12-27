/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorColouring.Columns
public import TopologyByExample.Cardinals.Inequalities

/-!
# A sufficient condition for splitting every Hausdorff space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CantorColouring

open Set Filter Topology TopologicalSpace Cardinal
open Order

variable {X : Type} [TopologicalSpace X] [T2Space X] {μ : Cardinal.{0}}

/-- At a successor of a cardinal of countable cofinality, weak approachability
and the indicated arithmetic suffice for the induction. -/
theorem successor (hm : 𝔠 < μ) (hc : μ.ord.cof = ℵ₀)
    (hp : ∀ ν < μ, ν ^ ℵ₀ ≤ μ) (ha : WeakApproach μ)
    (hx : #X = succ μ) (ih : ∀ A : Set X, #A < #X → Splittable A) :
    Splittable (univ : Set X) := by
  have h := aleph0_le_continuum.trans hm.le
  obtain ⟨r⟩ : Nonempty (X ≃ Idx (succ μ)) := Cardinal.eq.mp (hx.trans (mk_idx _).symm)
  obtain ⟨E, he, hb⟩ := matrix h hc r.injective
  obtain ⟨F, hf⟩ := exists_control r h hp E hb
  obtain ⟨C, hC, hg⟩ := ha F
  have hr : 𝔠 < cof (Idx (succ μ)) := (hm.trans (lt_succ _)).trans_eq (cof_next h).symm
  have hd := hC.inter (aleph0_le_continuum.trans_lt hr).ne' (club_closed h (fun i ↦ F {i}))
  refine of_club (r := r) hr hd (fun a hh ↦ of_approached h (hg a hh.1) hh.2 he hf)
    (fun a ↦ ih _ ?_)
  rw [hx, ← mk_image_eq r.injective]
  exact (mk_le_mk_of_subset (image_preimage_subset _ _)).trans_lt (mk_before a)

theorem countable_power (hg : Cardinals.GCH.{0}) (hm : ℵ₀ ≤ μ) :
    μ ^ ℵ₀ ≤ succ μ := by
  calc
    _ ≤ (2 ^ μ) ^ ℵ₀ := power_le_power_right (cantor _).le
    _ = succ μ := by rw [← power_mul, mul_eq_left hm hm aleph0_pos.ne', hg _ hm]

/-- The only approachability assumptions used under GCH concern singular cardinals
of countable cofinality. -/
theorem of_gch (hg : Cardinals.GCH.{0})
    (ha : ∀ μ : Cardinal.{0}, 𝔠 < μ → μ.ord.cof = ℵ₀ → μ.IsSingular → WeakApproach μ) :
    Splittable (univ : Set X) := by
  refine of_critical (κ := #X) ?_ X le_rfl
  intro Y _ _ _ ih μ hμ hp hc hω hs
  have hm := aleph0_lt_continuum.trans hc
  have hy := (hp.trans (countable_power hg hm.le)).antisymm (succ_le_of_lt hμ)
  refine successor hc hω ?_ (ha _ hc hω hs) hy ih
  intro ν hv
  have hb : ℵ₀ ≤ max ℵ₀ ν := le_max_left _ _
  exact ((power_le_power_right (le_max_right _ _)).trans (countable_power hg hb)).trans
    (hs.isSuccLimit.succ_lt (max_lt hm hv)).le

end TopologyByExample.CantorColouring
