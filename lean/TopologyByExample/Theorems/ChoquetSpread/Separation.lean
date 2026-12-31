/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChoquetSpread.PiWeight
public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Tactic.TypeStar

/-!
# Separability with a countable cover by regular subspaces

On a regular piece which is dense in an open region, a countable family
refining closures gives a countable dense set. The Baire property makes
the union of the regions dense.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.ChoquetSpread

open Set Topology TopologicalSpace

variable {X : Type*} [TopologicalSpace X]

private theorem find_piece {A U : Set X} [RegularSpace A] (hu : IsOpen U)
    {x : X} (hx : x ∈ A) (hx' : x ∈ U) (hc : x ∈ interior (closure A)) :
    ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ closure A ∧ closure V ∩ A ⊆ U := by
  let y : A := ⟨x, hx⟩
  obtain ⟨F, hf, hfc, hfu⟩ := exists_mem_nhds_isClosed_subset
    ((hu.preimage (continuous_subtypeVal (p := (· ∈ A)))).mem_nhds (x := y) hx')
  obtain ⟨W, hwf, hw, hy⟩ := mem_nhds_iff.mp hf
  obtain ⟨B, hb, he⟩ := isOpen_induced_iff.mp hw
  refine ⟨B ∩ interior (closure A), hb.inter isOpen_interior, ⟨x, ?_, hc⟩,
    inter_subset_right.trans interior_subset, ?_⟩
  · exact (show y ∈ Subtype.val ⁻¹' B from he.symm ▸ hy)
  rintro z ⟨hz, hza⟩
  have hs : B ∩ interior (closure A) ⊆ closure (Subtype.val '' F) := by
    intro t ht
    refine closure_mono ?_ (show t ∈ closure (A ∩ B) from
      hb.closure_inter ⟨interior_subset ht.2, ht.1⟩)
    rintro a ⟨ha, hab⟩
    exact ⟨⟨a, ha⟩, hwf (he ▸ (show (⟨a, ha⟩ : A) ∈ Subtype.val ⁻¹' B from hab)), rfl⟩
  exact hfu (a := ⟨z, hza⟩) (hfc.closure_eq.subset
    (closure_subtype.mpr (closure_minimal hs isClosed_closure hz)))

/-- In a Baire space with a countable cover by regular subspaces,
countable refinement of open set closures gives separability. -/
theorem separable_of_regular_cover [BaireSpace X] (h : Small (univ : Set X))
    (A : ℕ → Set X) (ha : (⋃ n, A n) = univ) (hr : ∀ n, RegularSpace (A n)) :
    SeparableSpace X := by
  obtain ⟨D, hd, hD, he⟩ := h
  let S (n : ℕ) := {V ∈ D | (V ∩ A n).Nonempty}
  have hs (n) : Countable (S n) := (hd.mono (show S n ⊆ D from fun _ h ↦ h.1)).to_subtype
  choose f hf using fun n (V : S n) ↦ V.property.2
  have hd' : Dense (⋃ n, interior (closure (A n))) := by
    apply dense_iUnion_interior_of_closed (fun _ ↦ isClosed_closure)
    exact eq_univ_of_univ_subset (ha ▸ iUnion_mono fun _ ↦ subset_closure)
  refine ⟨⋃ n, range (f n), countable_iUnion (fun _ ↦ countable_range _),
    dense_iff_inter_open.mpr fun U hu hU ↦ ?_⟩
  obtain ⟨z, hzu, hz⟩ := dense_iff_inter_open.mp hd' U hu hU
  obtain ⟨n, hz⟩ := mem_iUnion.mp hz
  obtain ⟨x, ⟨hx, hxc⟩, hxa⟩ := mem_closure_iff.mp (interior_subset hz) _
    (hu.inter isOpen_interior) ⟨hzu, hz⟩
  have := hr n
  obtain ⟨V, hv, hvn, hvc, hvu⟩ := find_piece hu hxa hx hxc
  obtain ⟨E, hex, hev⟩ := he V hv hvn (subset_univ V)
  obtain ⟨y, hy⟩ := (hD E hex).2
  have hyc := closure_minimal hvc isClosed_closure (hev hy)
  let e : S n := ⟨E, hex, mem_closure_iff.mp hyc _ (hD E hex).1 hy⟩
  exact ⟨_, hvu ⟨hev (hf n e).1, (hf n e).2⟩, mem_iUnion.mpr ⟨n, mem_range_self e⟩⟩

/-- Countable-dimensional strongly Choquet spaces of countable spread
are separable under PFA. -/
theorem separable [StronglyChoquetSpace X] [CountableSpread X] [CountableDimensionalSpace X]
    (hp : SetTheory.PFA) : SeparableSpace X := by
  obtain ⟨A, ha, hz⟩ := CountableDimensionalSpace.out (X := X)
  have : BaireSpace X := StronglyChoquetSpace.baire
  exact separable_of_regular_cover (small hp) A ha fun n ↦ by
    have := hz n
    infer_instance

end TopologyByExample.ChoquetSpread
