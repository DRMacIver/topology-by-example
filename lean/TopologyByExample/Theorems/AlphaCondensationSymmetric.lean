/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCondensationOrder
public import TopologyByExample.Theorems.Develop
public import TopologyByExample.Theorems.LocalProperties

/-!
# Closed discrete layers in symmetrizable spaces

Two points sufficiently close in the symmetric distance lie in one
another's assigned open sets. At a fixed scale this lets the open
cover argument distinguish the different discrete layers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Develop.Symmetrizable

variable {X : Type*} [TopologicalSpace X] [Symmetrizable X]

/-- A nonempty relatively open σ-discrete part in each nonempty closed
subspace suffices for a countable cover by closed discrete sets. -/
theorem of_scatteredBy_layers (h : ScatteredBy (fun K : Set X ↦ SigmaDiscreteSpace K)) :
    SigmaClosedDiscreteSpace X := by
  have : T1Space X := Develop.t1
  obtain ⟨V, a, D, ho, hV, he, hd, hD⟩ := h.discrete_assignment
  obtain ⟨B, -, hsym, hm, -, hb⟩ := Symmetrizable.out (X := X)
  let E (m n : ℕ) := {x : X | x ∈ D (a x) m ∧ B n x ⊆ V (a x) ∧
    B n x ∩ closure (D (a x) m) ⊆ {x}}
  have small (m n : ℕ) (y : X) : ∃ k, B k y ∩ E m n ⊆ {y} := by
    obtain ⟨i, hi⟩ := (hb _).mp (ho _) _ (hV y)
    have hy : ∃ k, n ≤ k ∧ B k y ⊆ V (a y) ∧
        (y ∉ closure (D (a y) m) → Disjoint (B k y) (D (a y) m)) := by
      by_cases hc : y ∈ closure (D (a y) m)
      · exact ⟨max n i, le_max_left .., (hm y (le_max_right ..)).trans hi,
          fun h ↦ (h hc).elim⟩
      obtain ⟨j, hj⟩ := (hb _).mp isClosed_closure.isOpen_compl y hc
      refine ⟨max n (max i j), le_max_left .., (hm y (by omega)).trans hi, fun _ ↦ ?_⟩
      exact disjoint_left.mpr fun _ h hz ↦ hj (hm y (by omega) h) (subset_closure hz)
    obtain ⟨k, hk, hv, hdis⟩ := hy
    refine ⟨k, fun x hx ↦ ?_⟩
    have hyx := hsym n y x (hm y hk hx.1)
    have hxy := he x y (hv hx.1) (hx.2.2.1 hyx)
    have hcl : y ∈ closure (D (a x) m) := by
      by_contra hn
      exact disjoint_left.mp (hdis (hxy ▸ hn)) hx.1 (hxy ▸ hx.2.1)
    exact (show y = x from hx.2.2.2 ⟨hyx, hcl⟩).symm
  have closed (m n : ℕ) (T : Set X) (ht : T ⊆ E m n) : IsClosed T := by
    apply isOpen_compl_iff.mp
    apply (hb _).mpr
    intro y hy
    obtain ⟨k, hk⟩ := small m n y
    exact ⟨k, fun x hx hn ↦ hy ((show x = y from hk ⟨hx, ht hn⟩) ▸ hn)⟩
  refine ⟨fun n ↦ E (Nat.unpair n).1 (Nat.unpair n).2, eq_univ_of_forall fun x ↦ ?_,
    fun n ↦ ⟨closed _ _ _ Subset.rfl, isDiscrete_iff_forall_mem_exists_isClosed.mpr
      fun T ht ↦ ⟨T, closed _ _ T ht, inter_eq_self_of_subset_left ht⟩⟩⟩
  obtain ⟨m, hx⟩ := hD x
  obtain ⟨W, hw, hwe⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp (hd _ _) x hx
  have hwx : x ∈ W := (hwe.symm.subset (mem_singleton x)).1
  obtain ⟨n, hn⟩ := (hb _).mp ((ho _).inter hw) x ⟨hV x, hwx⟩
  have hit : x ∈ E m n := by
    refine ⟨hx, hn.trans inter_subset_left, fun y hy ↦ ?_⟩
    by_contra hne
    obtain ⟨z, hz, hz'⟩ := mem_closure_iff.mp hy.2 (W \ {x})
      (hw.sdiff isClosed_singleton) ⟨(hn hy.1).2, hne⟩
    exact hz.2 (hwe.subset ⟨hz.1, hz'⟩)
  exact mem_iUnion.mpr ⟨Nat.pair m n, by simpa only [Nat.unpair_pair] using hit⟩

/-- One σ-discrete piece already suffices if it is the whole space. -/
theorem closed_layers [SigmaDiscreteSpace X] : SigmaClosedDiscreteSpace X := by
  apply of_scatteredBy_layers
  intro A _ ha
  have : SigmaDiscreteSpace (univ : Set X) :=
    SigmaDiscreteSpace.of_injective continuous_subtypeVal Subtype.val_injective
  exact ⟨univ, isOpen_univ, by rwa [univ_inter], univ, this, subset_univ _⟩

/-- At a relatively isolated point use the singleton as the piece. -/
theorem closed_layers_of_scattered [ScatteredSpace X] : SigmaClosedDiscreteSpace X := by
  apply of_scatteredBy_layers
  intro A _ ha
  obtain ⟨x, hx, W, hw, hs⟩ := ScatteredSpace.exists_isolated ha
  exact ⟨interior W, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hw, hx⟩,
    {x}, SigmaDiscreteSpace.of_countable, fun _ h ↦ hs ⟨interior_subset h.1, h.2⟩⟩

/-- A countable neighbourhood supplies a piece in every closed subspace. -/
theorem closed_layers_of_locallyCountable [LocallyCountableSpace X] :
    SigmaClosedDiscreteSpace X := by
  apply of_scatteredBy_layers
  rintro A _ ⟨x, hx⟩
  obtain ⟨W, hw, hc⟩ := LocallyCountableSpace.out x
  have := hc.to_subtype
  exact ⟨interior W, isOpen_interior, ⟨x, mem_interior_iff_mem_nhds.mpr hw, hx⟩,
    W, SigmaDiscreteSpace.of_countable, inter_subset_left.trans interior_subset⟩

end TopologyByExample.Develop.Symmetrizable
