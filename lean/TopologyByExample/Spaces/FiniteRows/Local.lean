/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FiniteRows.Homotopy
public import TopologyByExample.Spaces.FiniteRows.Paths
public import TopologyByExample.Theorems.FiniteRows.Retract
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Open subsets and deformation retracts

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.FiniteRows

open Cardinal

universe u

variable {X : Type u} [TopologicalSpace X] {I : Type} {p : X → I}

namespace Rows

omit [TopologicalSpace X] in
/-- Continuum many rows suffice to encode both a time and a row. -/
theorem parameter (hs : 𝔠 ≤ #(range p)) : #(unitInterval × range p) ≤ #(range p) := by
  simp only [mk_prod, lift_id, mk_unitInterval]
  exact (mul_le_mul_left hs _).trans (mul_eq_self (aleph0_le_continuum.trans hs)).le

/-- Every retraction gives a strong deformation retraction when the
space has at least continuum many occupied rows. -/
theorem strong_retract_iff (h : Rows p) (hs : 𝔠 ≤ #(range p)) (S : Set X) :
    Retract S ↔ ∃ r : ContinuousMap X X, (∀ x, r x ∈ S) ∧
      (ContinuousMap.id X).HomotopicRel r S := by
  constructor
  · rintro ⟨r, hr, he⟩
    exact ⟨r, hr, h.relative (parameter hs) r he⟩
  · rintro ⟨r, hr, he⟩
    exact ⟨r, hr, fun _ hx ↦ (he.fst_eq_snd hx).symm⟩

/-- Removing finitely many row labels leaves the cardinality unchanged. -/
theorem open_size (h : Rows p) (hs : 𝔠 ≤ #(range p)) {U : Set X} (ho : IsOpen U)
    (hn : U.Nonempty) : 𝔠 ≤ #(range (fun x : U ↦ p x.val)) := by
  have hi : (range p).Infinite := aleph0_le_mk_set.mp (aleph0_le_continuum.trans hs)
  have hsub : range p \ (p '' Uᶜ) ⊆ range (fun x : U ↦ p x.val) := by
    rintro _ ⟨⟨x, rfl⟩, hx⟩
    exact ⟨⟨x, by_contra fun hn ↦ hx (mem_image_of_mem p hn)⟩, rfl⟩
  exact hs.trans ((mk_sdiff_eq_left_of_finite hi ((h U).mp ho hn)).ge.trans
    (mk_le_mk_of_subset hsub))

/-- At least continuum many rows imply contractibility. -/
theorem contractible (h : Rows p) (hs : 𝔠 ≤ #(range p)) : ContractibleSpace X := by
  have hi : (range p).Infinite := aleph0_le_mk_set.mp (aleph0_le_continuum.trans hs)
  obtain ⟨_, x, rfl⟩ := hi.nonempty
  exact (contractible_iff_id_nullhomotopic X).mpr ⟨x, (h.pointed (parameter hs) x).homotopic⟩

/-- Every nonempty open subset is contractible. -/
theorem local_contractible (h : Rows p) (hs : 𝔠 ≤ #(range p)) :
    LocalHomotopy.LocalContractible X := by
  intro x V hv
  obtain ⟨U, hu, ho, hx⟩ := mem_nhds_iff.mp hv
  exact ⟨U, ho.mem_nhds hx, ho, hu, (h.subspace U).contractible (h.open_size hs ho ⟨x, hx⟩)⟩

/-- Every nonempty open subset admits injective paths between distinct points. -/
theorem local_injective_paths (h : Rows p) (hs : 𝔠 ≤ #(range p)) :
    LocallyInjectivelyPathConnectedSpace X :=
  ⟨fun x U ho hx ↦ ⟨U, ho, hx, Subset.rfl,
    (h.subspace U).injective_paths (h.open_size hs ho ⟨x, hx⟩)⟩⟩

end Rows

end TopologyByExample.FiniteRows
