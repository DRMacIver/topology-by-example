/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.QuasiHClosedProducts
public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Operators.CountablePower
import Mathlib.Tactic.TypeStar

/-!
# Closed images and mixed compactness theorems

Quasi-H-closed spaces have closed continuous images in Hausdorff spaces.
Products with them preserve feeble compactness because projections along
them preserve local finiteness of families of open sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Any continuous image of a quasi-H-closed space in a Hausdorff space is closed. -/
theorem QuasiHClosedSpace.isClosed_range (h : QuasiHClosedSpace X) [T2Space Y]
    {f : X → Y} (hf : Continuous f) : IsClosed (range f) := by
  refine isClosed_of_closure_subset fun y hy ↦ ?_
  by_contra hn
  choose U V hu hv hx hyv hd using fun x : X ↦ t2_separation
    (show f x ≠ y from fun he ↦ hn ⟨x, he⟩)
  obtain ⟨s, hs, hcov⟩ := ClosureCover.elim (b := .finite) h (fun x ↦ f ⁻¹' U x)
    (fun x ↦ (hu x).preimage hf) (fun x ↦ ⟨x, hx x⟩)
  have hs' : s.Finite := hs
  obtain ⟨_, hz, z, rfl⟩ := mem_closure_iff.mp hy _
    (hs'.isOpen_biInter (fun x _ ↦ hv x)) (mem_iInter₂.mpr fun x _ ↦ hyv x)
  obtain ⟨x, hxs, hzx⟩ := hcov z
  obtain ⟨w, hw, hw'⟩ := mem_closure_iff.mp hzx _ ((hv x).preimage hf)
    (mem_iInter₂.mp hz x hxs)
  exact disjoint_left.mp (hd x) hw' hw

/-- Projection along a quasi-H-closed space preserves local finiteness of open families. -/
theorem QuasiHClosedSpace.locallyFinite_fst (hY : QuasiHClosedSpace Y)
    {ι : Type*} {U : ι → Set (X × Y)} (hl : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) :
    LocallyFinite fun i ↦ Prod.fst '' U i := by
  intro x
  choose W hw hf using fun y : Y ↦ hl (x, y)
  choose A B ha hx hb hy hs using fun y ↦ mem_nhds_prod_iff'.mp (hw y)
  obtain ⟨s, hsf, hcov⟩ := ClosureCover.elim (b := .finite) hY B hb (fun y ↦ ⟨y, hy y⟩)
  have hsf' : s.Finite := hsf
  refine ⟨⋂ y ∈ s, A y, (biInter_mem hsf').mpr (fun y _ ↦ (ha y).mem_nhds (hx y)),
    (hsf'.biUnion fun y _ ↦ hf y).subset ?_⟩
  rintro i ⟨_, ⟨⟨a, b⟩, hab, rfl⟩, ha'⟩
  obtain ⟨y, hys, hby⟩ := hcov b
  obtain ⟨b', hb', hb''⟩ := mem_closure_iff.mp hby _
    ((ho i).preimage (continuous_const.prodMk continuous_id)) hab
  exact mem_iUnion₂.mpr ⟨y, hys, (a, b'), hb', hs y ⟨mem_iInter₂.mp ha' y hys, hb''⟩⟩

/-- A quasi-H-closed factor preserves feeble compactness. -/
theorem FeeblyCompactSpace.prod_quasiHClosed (hX : FeeblyCompactSpace X)
    (hY : QuasiHClosedSpace Y) : FeeblyCompactSpace (X × Y) := by
  refine iff_locallyFinite.mpr fun U hl ho ↦ ?_
  exact (hX.finite_nonempty (hY.locallyFinite_fst hl ho) fun i ↦
    isOpenMap_fst _ (ho i)).subset fun _ hn ↦ hn.image _

namespace HClosedSpace

/-- A disjoint sum is H-closed exactly when both summands are. -/
theorem sum_iff : HClosedSpace (X ⊕ Y) ↔ HClosedSpace X ∧ HClosedSpace Y := by
  unfold HClosedSpace
  rw [t2Space_sum_iff, QuasiHClosedSpace.sum_iff, and_and_and_comm]

/-- The product of two H-closed spaces is H-closed. -/
theorem prod (hX : HClosedSpace X) (hY : HClosedSpace Y) : HClosedSpace (X × Y) := by
  have := hX.t2
  have := hY.t2
  exact ⟨inferInstance, hX.quasiHClosed.prod hY.quasiHClosed⟩

/-- A nonempty product is H-closed exactly when both factors are. -/
theorem prod_iff [Nonempty X] [Nonempty Y] :
    HClosedSpace (X × Y) ↔ HClosedSpace X ∧ HClosedSpace Y := by
  unfold HClosedSpace
  rw [t2Space_prod_iff, QuasiHClosedSpace.prod_iff, and_and_and_comm]

/-- A countable power is H-closed exactly when its base is. -/
theorem power_iff : HClosedSpace (ℕ → X) ↔ HClosedSpace X := by
  unfold HClosedSpace
  rw [t2Space_pi_nat_iff, QuasiHClosedSpace.power_iff]

end HClosedSpace
end TopologyByExample
