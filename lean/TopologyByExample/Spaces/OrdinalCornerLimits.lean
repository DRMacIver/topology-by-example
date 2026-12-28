/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalCorner
public import TopologyByExample.Theorems.RadialMore

/-!
# Incompatible cofinalities at the upper corner

A linearly indexed net in the rectangle cannot converge to its upper
corner, since a cofinal set of indices of size at most ℵ₁ already leaves
the second coordinates bounded.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OrdinalCorner

open RankedP

private theorem corner_not_open : ¬ IsOpen ({corner} : Set Space) := by
  have : Nonempty Height := by
    rw [Height, Ordinal.nonempty_toType_iff, ne_eq, ord_eq_zero]
    exact (continuum_pos.trans (Order.lt_succ _)).ne'
  have : NoMaxOrder Height := by
    constructor
    intro a
    obtain ⟨b, hb⟩ := bound_height (I := Unit) (mk_le_aleph0.trans aleph0_le_continuum)
      (fun _ ↦ a)
    exact ⟨b, hb ()⟩
  intro h
  obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp h
  have hc : (last OmegaOne, last Height) ∈ U := by
    change corner ∈ Subtype.val ⁻¹' U
    rw [he]
    exact mem_singleton _
  obtain ⟨V, W, hv, hw, h₁, h₂, hs⟩ := isOpen_prod_iff.mp hu _ _ hc
  obtain ⟨a, ha⟩ := reaches hv h₁
  obtain ⟨b, hb⟩ := reaches hw h₂
  have hm : point a b ∈ Subtype.val ⁻¹' U := hs ⟨ha, hb⟩
  rw [he] at hm
  exact ne_corner a b hm

private theorem not_limit {I : Type*} [Nonempty I] [LinearOrder I] (u : I → Space)
    (hu : ∀ i, u i ≠ corner) (ht : Tendsto u atTop (𝓝 corner)) : False := by
  choose a b he using fun i ↦ of_ne_corner (hu i)
  have first (r : OmegaOne) : ∀ᶠ i in atTop, r < a i := by
    have ho : IsOpen {x : Space | atVal r < x.val.1} :=
      (isOpen_Ioi (a := atVal r)).preimage continuous_subtypeVal.fst
    filter_upwards [ht.eventually (ho.eventually_mem (atVal_lt_last _))] with i hi
    change atVal r < (u i).val.1 at hi
    rw [he] at hi
    exact atVal_lt.mp hi
  choose j hj using fun r ↦ eventually_atTop.1 (first r)
  obtain ⟨s, hs⟩ := bound_height omegaOne_le (fun r ↦ b (j r))
  have second : ∀ᶠ i in atTop, s < b i := by
    have ho : IsOpen {x : Space | atVal s < x.val.2} :=
      (isOpen_Ioi (a := atVal s)).preimage continuous_subtypeVal.snd
    filter_upwards [ht.eventually (ho.eventually_mem (atVal_lt_last _))] with i hi
    change atVal s < (u i).val.2 at hi
    rw [he] at hi
    exact atVal_lt.mp hi
  obtain ⟨k, hk⟩ := eventually_atTop.1 second
  have h : k ≤ j (a k) := le_of_not_gt fun h ↦ lt_irrefl _ (hj (a k) k h.le)
  exact (hs _).not_ge (hk _ h).le

/-- The rectangle misses a point in its closure but is radially closed. -/
theorem not_pseudo : ¬ RadialMore.Pseudo Space := by
  intro h
  apply corner_not_open
  rw [← isClosed_compl_iff]
  apply h.out
  intro S _ _ _ hs x ht hx
  have he : x = corner := hx
  subst x
  exact not_limit Subtype.val (fun i ↦ hs i.property) ht

end TopologyByExample.OrdinalCorner
