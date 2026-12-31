/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableSpread
public import TopologyByExample.Theorems.ClosedRetracts

/-!
# A countable set meeting every nonempty regular open set

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

section

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountableSetsClosed X] [CountableSpread X] [SecondCountableTopology Y]

omit [CountableSpread X] in
/-- Isolated points are the only obstruction to discarding countable
sets when passing to a regular open set. -/
private theorem large {V : Set X} (hv : IsOpen V) (hs : ∀ x ∈ V, ¬ IsOpen ({x} : Set X))
    (hn : V.Nonempty) : ¬ V.Countable := by
  intro hc
  obtain ⟨x, hx⟩ := hn
  apply hs x hx
  have ho := hv.sdiff (CountableSetsClosed.out (V \ {x}) (hc.mono sdiff_subset))
  rwa [sdiff_sdiff_right_self, inter_eq_self_of_subset_right (singleton_subset_iff.mpr hx)] at ho

/-- The regular open sets admit a countable transversal when a continuous
map to a second countable space has small inverse images of nowhere
dense sets and every open fills its projected closure up to countably
many points. -/
theorem meets_regular_open {p : X → Y} (hp : Continuous p)
    (hsmall : ∀ M : Set Y, IsNowhereDense M → (p ⁻¹' M).Countable)
    (hgap : ∀ U : Set X, IsOpen U → (p ⁻¹' closure (p '' U) \ U).Countable) :
    ∃ D : Set X, D.Countable ∧
      ∀ V : Set X, IsOpen V → V.Nonempty → (D ∩ interior (closure V)).Nonempty := by
  classical
  let I := {x : X | IsOpen ({x} : Set X)}
  have hi : I.Countable := CountableSpread.out I (isDiscrete_iff_forall_mem_exists_isOpen.mpr
    fun x hx ↦ ⟨{x}, hx, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩)
  have ho : IsOpen Iᶜ := (CountableSetsClosed.out I hi).isOpen_compl
  by_cases hn : (p '' Iᶜ).Nonempty
  · have : Nonempty (p '' Iᶜ) := hn.to_subtype
    obtain ⟨d, hd⟩ := exists_dense_seq (p '' Iᶜ)
    choose x hx he using fun n ↦ (d n).property
    refine ⟨I ∪ range x, hi.union (countable_range _), fun V hv hV ↦ ?_⟩
    by_cases ht : (I ∩ V).Nonempty
    · exact ht.mono (inter_subset_inter subset_union_left
        (interior_maximal subset_closure hv))
    have hs : V ⊆ Iᶜ := fun y hy h ↦ ht ⟨y, h, hy⟩
    let W := interior (closure (p '' V))
    have hw : W.Nonempty := by
      by_contra h
      exact large hv (fun _ hy ↦ hs hy) hV ((hsmall _ (not_nonempty_iff_eq_empty.mp h)).mono
        (subset_preimage_image p V))
    obtain ⟨y, hy⟩ := hw
    obtain ⟨_, hy', z, hz, rfl⟩ :=
      mem_closure_iff.mp (interior_subset hy) W isOpen_interior hy
    have how : IsOpen W := isOpen_interior
    obtain ⟨n, hd'⟩ := hd.exists_mem_open (how.preimage
      (continuous_subtypeVal (p := (· ∈ p '' Iᶜ)))) ⟨⟨p z, z, hs hz, rfl⟩, hy'⟩
    have hm : Iᶜ ∩ p ⁻¹' W ⊆ closure V := by
      intro t h
      by_contra hc
      refine large (V := (Iᶜ ∩ p ⁻¹' W) \ closure V)
        ((ho.inter (how.preimage hp)).sdiff isClosed_closure)
        (fun _ hu ↦ hu.1.1) ⟨t, h, hc⟩ ?_
      refine (hgap V hv).mono ?_
      intro z hu
      have hz : p z ∈ closure (p '' V) := interior_subset hu.1.2
      exact ⟨hz, fun h ↦ hu.2 (subset_closure h)⟩
    refine ⟨x n, .inr (mem_range_self _), interior_maximal hm
      (ho.inter (how.preimage hp)) ⟨hx n, ?_⟩⟩
    change p (x n) ∈ W
    rw [he]
    exact hd'
  refine ⟨I, hi, ?_⟩
  rintro V hv ⟨x, hx⟩
  exact ⟨x, Classical.byContradiction fun h ↦ hn ⟨p x, x, h, rfl⟩,
    interior_maximal subset_closure hv hx⟩

end

end TopologyByExample.SplitLuzin
