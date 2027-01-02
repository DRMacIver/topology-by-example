/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Bridge.Topology
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Closure, separability and cardinality in the full universe

For hereditary separability the topology on a subspace need never be
materialised. Density there is equivalent to lying in the ambient closure.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.UniverseCode

open Set Internal TopologicalSpace Topology

variable {α : Type} {X : ZFSet.{0}} (c : UniverseCode α X)

include c in
/-- Smallness is the cardinal bound by the continuum. -/
theorem small_iff_continuum :
    Small univ X ↔ Cardinal.mk α ≤ Cardinal.continuum := by
  rw [Internal.Small, hasInjectionIn_univ_iff, c.card_eq, nat.pow.card_eq, Cardinal.mk_set_nat]

/-- Disjointness of subsets can be checked on codes. -/
theorem disjoint_iff {A B : Set α} :
    (∀ z ∈ c.subsetCode A, z ∉ c.subsetCode B) ↔ Disjoint A B := by
  simp only [c.all_subset_iff, c.enc_mem]
  exact ⟨fun h ↦ Set.disjoint_left.mpr (fun _ ↦ h _), fun h _ ha ↦ Set.disjoint_left.mp h ha⟩

variable [TopologicalSpace α]

/-- Internal Hausdorffness recovers the Hausdorff axiom. -/
theorem hausdorff_iff : Hausdorff X c.opens ↔ T2Space α := by
  simp only [Hausdorff, c.all_iff, ne_eq, c.inj.eq_iff, c.ex_open, c.enc_mem, c.disjoint_iff]
  constructor
  · refine fun h ↦ ⟨fun x y hxy ↦ ?_⟩
    obtain ⟨U, hu, hx, V, hv, hy, hd⟩ := h x y hxy
    exact ⟨U, V, hu, hv, hx, hy, hd⟩
  · intro h x y hxy
    obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
    exact ⟨U, hu, hx, V, hv, hy, hd⟩

/-- Adherence recovers membership in the closure. -/
theorem adherent_iff {A : Set α} {x : α} :
    Adherent c.opens (c.subsetCode A) (c.enc x) ↔ x ∈ closure A := by
  simp only [Adherent, c.all_opens, c.ex_subset_iff, c.enc_mem, mem_closure_iff,
    Set.Nonempty, Set.mem_inter_iff, and_comm]

/-- Countable tightness recovers the study property. -/
theorem countablyTight_iff :
    CountablyTight univ X c.opens ↔ CountablyTightSpace α := by
  simp only [CountablyTight, c.all_pow, c.all_iff, c.adherent_iff, c.ex_below, c.isCountable_iff]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-- The ambient closure test for a dense subset of a subspace. -/
theorem separable_subspace_iff {s : Set α} :
    Separable univ (c.subsetCode s) c.opens ↔ SeparableSpace s := by
  simp only [Separable, c.ex_below, c.isCountable_iff, c.all_subset_iff,
    c.adherent_iff, separableSpace_iff, IsInducing.subtypeVal.dense_iff]
  constructor
  · rintro ⟨d, hd, hdc, hs⟩
    refine ⟨Subtype.val ⁻¹' d, hdc.preimage Subtype.val_injective, fun x ↦ ?_⟩
    apply closure_mono _ (hs x x.property)
    exact fun a ha ↦ ⟨⟨a, hd ha⟩, ha, rfl⟩
  · rintro ⟨d, hdc, hd⟩
    exact ⟨Subtype.val '' d, fun _ ⟨x, _, hx⟩ ↦ hx ▸ x.property,
      hdc.image _, fun x hx ↦ hd ⟨x, hx⟩⟩

/-- Internal separability recovers separability. -/
theorem separable_iff : Separable univ X c.opens ↔ SeparableSpace α := by
  simp only [Separable, c.ex_pow, c.isCountable_iff, c.all_iff, c.adherent_iff,
    separableSpace_iff, Dense]

/-- Internal hereditary separability recovers hereditary separability. -/
theorem hereditarilySeparable_iff :
    HereditarilySeparable univ X c.opens ↔ HereditarilySeparableSpace α := by
  simp only [HereditarilySeparable, c.all_pow, c.separable_subspace_iff]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

end TopologyByExample.Forcing.UniverseCode
