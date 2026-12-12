/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DomainTheoryOperatorTransfers
public import TopologyByExample.Theorems.CoreCompactTransfers

/-!
# Core-compactness of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private theorem compact_iff_wayBelowOpen_self {S : Set X} : IsCompact S ↔ WayBelowOpen S S := by
  classical
  constructor
  · intro hs
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    obtain ⟨F, hF, hf, h⟩ := hs.elim_finite_subcover_image ho
      (by simpa only [sUnion_eq_biUnion] using hc)
    exact ⟨F, hF, hf, by simpa only [sUnion_eq_biUnion] using h⟩
  · intro h
    apply isCompact_of_finite_subcover
    intro ι U ho hc
    obtain ⟨F, hF, hf, hsub⟩ := h.2 (range U)
      (by rintro _ ⟨i, rfl⟩; exact ho i) (by rwa [sUnion_range])
    choose f hfe using fun A : F ↦ hF A.property
    have : Finite F := hf.to_subtype
    refine ⟨(finite_range f).toFinset, fun x hx ↦ ?_⟩
    obtain ⟨B, hb, hxb⟩ := hsub hx
    exact mem_iUnion₂.mpr ⟨f ⟨B, hb⟩, by simp, by rwa [hfe]⟩

private theorem wayBelowOpen_cylinder [CompactSpace X] {U V : ℕ → Set X}
    (s : Finset ℕ) (h : ∀ i ∈ s, WayBelowOpen (V i) (U i)) :
    WayBelowOpen ((s : Set ℕ).pi V) ((s : Set ℕ).pi U) := by
  induction s using Finset.induction_on with
  | empty =>
    simpa using (compact_iff_wayBelowOpen_self.mp
      (show IsCompact (univ : Set (ℕ → X)) from isCompact_univ))
  | @insert i s hi ih =>
    let f : (ℕ → X) × X → (ℕ → X) := fun p ↦ Function.update p.1 i p.2
    have hprod := (ih fun j hj ↦ h j (Finset.mem_insert_of_mem hj)).prod
      (h i (Finset.mem_insert_self i s))
    refine WayBelowOpen.mono ?_ (hprod.image (show Continuous f from continuous_update i)) ?_
    · intro x hx
      exact ⟨(x, x i), ⟨fun j hj ↦ hx j (Finset.mem_insert_of_mem hj),
        hx i (Finset.mem_insert_self i s)⟩, Function.update_eq_self i x⟩
    · rintro _ ⟨⟨x, y⟩, ⟨hx, hy⟩, rfl⟩ j hj
      rcases Finset.mem_insert.mp hj with rfl | hj
      · simpa [f] using hy
      · simpa [f, Function.update_of_ne (ne_of_mem_of_not_mem hj hi)] using hx j hj

/-- A countable power is core-compact exactly for compact core-compact factors. -/
theorem coreCompactSpace_pi_nat_iff :
    CoreCompactSpace (ℕ → X) ↔ CoreCompactSpace X ∧ CompactSpace X := by
  constructor
  · intro h
    refine ⟨coreCompactSpace_of_retract (fun x _ ↦ x) (Function.eval 0)
      (continuous_pi fun _ ↦ continuous_id) (continuous_apply 0) (fun _ ↦ rfl), ?_⟩
    rcases isEmpty_or_nonempty X with _ | hX
    · infer_instance
    obtain ⟨x⟩ := hX
    obtain ⟨V, ho, hx, hw⟩ := h.exists_wayBelowOpen _ isOpen_univ (fun _ ↦ x) trivial
    obtain ⟨_, ⟨U, s, _, rfl⟩, hu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
    refine isCompact_univ_iff.mp (compact_iff_wayBelowOpen_self.mpr
      (WayBelowOpen.mono ?_ (hw.image (continuous_apply i)) (subset_univ _)))
    intro y _
    refine ⟨Function.update (fun _ ↦ x) i y, hsub (fun j hj ↦ ?_), by simp⟩
    rw [Function.update_of_ne (ne_of_mem_of_not_mem hj hi)]
    exact hu j hj
  · rintro ⟨h, _⟩
    refine ⟨fun W ho x hx ↦ ?_⟩
    obtain ⟨_, ⟨U, s, hu, rfl⟩, hxu, hsub⟩ :=
      (isTopologicalBasis_pi fun _ : ℕ ↦ isTopologicalBasis_opens).exists_subset_of_mem_open hx ho
    choose! V hv hxv hw using fun i (hi : i ∈ s) ↦
      h.exists_wayBelowOpen (U i) (hu i hi) (x i) (hxu i hi)
    exact ⟨_, isOpen_set_pi s.finite_toSet hv, hxv,
      WayBelowOpen.mono subset_rfl (wayBelowOpen_cylinder s hw) hsub⟩

end TopologyByExample
