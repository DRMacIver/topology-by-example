/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ShiftOrbit.Marked

/-!
# Removing matching clopen patches

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.ShiftOrbit

namespace Patches

variable {X I : Type*} [TopologicalSpace X] {p q : I → X}

/-- A step removes homeomorphic open sets and addresses both prescribed
points if they have not yet been removed. -/
structure Step (r s : Rest p q) (x y : X) : Prop where
  /-- The unused source shrinks. -/
  su : s.u ⊆ r.u
  /-- The unused target shrinks. -/
  sv : s.v ⊆ r.v
  /-- The source request has been met. -/
  nx : x ∉ s.u
  /-- The target request has been met. -/
  ny : y ∉ s.v
  /-- The removed source set is open. -/
  ou : IsOpen (r.u \ s.u)
  /-- The removed target set is open. -/
  ov : IsOpen (r.v \ s.v)
  /-- The match respects all marked points. -/
  matched : ∃ e : (r.u \ s.u : Set X) ≃ₜ (r.v \ s.v : Set X),
    ∀ z, Related p q z.val (e z).val

variable [T1Space X] [ZeroDimensionalSpace X] [HomogeneousSpace X]

/-- Choose the marked or unmarked points to match, then restrict an
ambient homeomorphism to an appropriate clopen patch. -/
theorem Rest.step (r : Rest p q) (hc : ¬ HasIsolatedPoint X) (hp : Marked p) (hq : Marked q)
    {x y : X} (h : Related p q x y) : ∃ s, Step r s x y := by
  obtain ⟨a, ha, b, hb, hab, hax, hby⟩ := r.choose hc hp hq h
  obtain ⟨U, hu, hau, hsu, hnu, hpu⟩ := hp.room hc r.hu ha
  obtain ⟨V, hv, hbv, hsv, hnv, hqv⟩ := hq.room hc r.hv hb
  obtain ⟨e, he⟩ := HomogeneousSpace.out a b
  obtain ⟨C, hC, haC, hs⟩ := exists_isClopen_mem_of_isOpen
    (hu.inter (hv.preimage e.continuous)) (show a ∈ U ∩ e ⁻¹' V from ⟨hau,
      show e a ∈ V from he.symm ▸ hbv⟩)
  let D := e '' C
  have hbD : b ∈ D := ⟨a, haC, he⟩
  have hD : IsClopen D := ⟨e.isClosed_image.mpr hC.1, e.isOpen_image.mpr hC.2⟩
  have hCU : C ⊆ U := hs.trans inter_subset_left
  have hDV : D ⊆ V := image_subset_iff.mpr (hs.trans inter_subset_right)
  have hsync (i : I) : p i ∈ C ↔ q i ∈ D := by
    constructor
    · intro hi
      exact (hab i).mp (hpu i (hCU hi)).symm ▸ hbD
    intro hi
    exact (hab i).mpr (hqv i (hDV hi)).symm ▸ haC
  let s : Rest p q := ⟨r.u \ C, r.v \ D, r.hu.sdiff hC.1, r.hv.sdiff hD.1,
    hnu.mono (sdiff_subset_sdiff_right hCU), hnv.mono (sdiff_subset_sdiff_right hDV),
    fun i ↦ and_congr (r.sync i) (not_congr (hsync i))⟩
  have cu : r.u \ s.u = C := sdiff_sdiff_cancel_left (hCU.trans hsu)
  have dv : r.v \ s.v = D := sdiff_sdiff_cancel_left (hDV.trans hsv)
  refine ⟨s, sdiff_subset, sdiff_subset, fun hx ↦ hx.2 (hax hx.1 ▸ haC),
    fun hy ↦ hy.2 (hby hy.1 ▸ hbD), cu.symm ▸ hC.2, dv.symm ▸ hD.2, ?_⟩
  rw [cu, dv]
  refine ⟨e.sets (e.preimage_image C).symm, fun z i ↦ ?_⟩
  change z.val = p i ↔ e z.val = q i
  constructor
  · intro hz
    have hi := (hpu i (hCU (hz ▸ z.property))).symm
    exact (congrArg e (hz.trans hi.symm)).trans (he.trans ((hab i).mp hi))
  intro hz
  have hi := (hqv i (hDV (hz ▸ (show e z.val ∈ D from mem_image_of_mem _ z.property)))).symm
  exact (e.injective ((hz.trans hi.symm).trans he.symm)).trans ((hab i).mpr hi)

end Patches

end TopologyByExample.ShiftOrbit
