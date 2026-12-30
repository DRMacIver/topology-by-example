/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FullyClosedMaps.Colouring
public import TopologyByExample.Theorems.CountableSpread

/-!
# Fully closed maps and neighbourhoods of fibres

In a fully closed map, any two disjoint closed sets meet
the same fibres only finitely often. If none of a collection
of fibres sits inside the chosen neighbourhood of another one,
selected points form a discrete subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.FullyClosedMaps

/-- Full closedness for a continuous closed map. -/
def FullyClosed {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B → (f '' A ∩ f '' B).Finite

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  {f : X → Y} {S : Set Y}

/-- The fibres lying wholly inside U, indexed by S. -/
def inside (f : X → Y) (S : Set Y) (U : Set X) : Set S :=
  Subtype.val ⁻¹' (f '' Uᶜ)ᶜ

omit [TopologicalSpace X] [TopologicalSpace Y] in
theorem inside_mem {U : Set X} {y : S} (hy : y ∈ inside f S U)
    {x : X} (hx : f x = y.val) : x ∈ U := by
  by_contra h
  exact hy ⟨x, h, hx⟩

theorem open_inside (h : IsClosedMap f) {U : Set X} (hu : IsOpen U) :
    IsOpen (inside f S U) :=
  (h _ hu.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal

variable [RegularSpace X] [CountableSpread X] [T1Space Y]

/-- An independent set for a patch assignment is countable. -/
theorem countable_independent (hc : Continuous f) (hf : FullyClosed f)
    (a : S → X) (ha : ∀ y, f (a y) = y.val)
    (U : S → Set X) (ho : ∀ y, IsOpen (U y)) (hu : ∀ y, a y ∈ U y)
    (T : Set S) (hi : ∀ y ∈ T, ∀ z ∈ T, y ≠ z → z ∉ inside f S (U y)) :
    T.Countable := by
  choose C hn hC hs using fun y ↦ exists_mem_nhds_isClosed_subset
    ((ho y).mem_nhds (hu y))
  let F (y : S) := (f '' C y ∩ f '' (U y)ᶜ) \ {y.val}
  have hF (y) : (F y).Finite :=
    (hf _ _ (hC y) (ho y).isClosed_compl
      (disjoint_left.mpr fun x hx h ↦ h (hs y hx))).subset sdiff_subset
  let V (y : S) := interior (C y) \ f ⁻¹' F y
  have hv (y) : IsOpen (V y) :=
    isOpen_interior.sdiff ((hF y).isClosed.preimage hc)
  have hv' (y) : a y ∈ V y :=
    ⟨mem_interior_iff_mem_nhds.mpr (hn y), fun h ↦ h.2 (ha y)⟩
  refine countable_coe_iff.mp (CountableSpread.countable_index (fun i : T ↦ a i.val)
    (fun i ↦ V i.val) (fun i ↦ hv _) ?_)
  intro i j
  refine ⟨fun h ↦ ?_, by rintro rfl; exact hv' _⟩
  by_contra hn
  have hn' : i.val ≠ j.val := fun he ↦ hn (Subtype.ext he)
  have hy := hi i.val i.property j.val j.property hn'
  have hbad : j.val.val ∈ f '' (U i.val)ᶜ := by_contra fun h' ↦ hy h'
  apply h.2
  rw [mem_preimage, ha]
  exact ⟨⟨⟨a j.val, interior_subset h.1, ha _⟩, hbad⟩,
    fun he ↦ hn' (Subtype.ext (Eq.symm he))⟩

/-- Choose a point and a neighbourhood missing some point of its
own fibre. There is an uncountable subset where each pair has one
whole fibre inside the patch at the other index. -/
theorem patch_clique [SecondCountableTopology Y] (h : SetTheory.OCAAleph1)
    (hc : Continuous f) (hf : FullyClosed f) (hm : IsClosedMap f)
    (a : S → X) (ha : ∀ y, f (a y) = y.val)
    (U : S → Set X) (ho : ∀ y, IsOpen (U y)) (hu : ∀ y, a y ∈ U y)
    (hn : ∀ y, y ∉ inside f S (U y)) {T : Set S} (ht : ¬T.Countable) :
    ∃ D ⊆ T, ¬D.Countable ∧ ∀ x ∈ D, ∀ y ∈ D, x ≠ y →
      y ∈ inside f S (U x) ∨ x ∈ inside f S (U y) :=
  clique h _ (fun y ↦ open_inside hm (ho y)) hn
    (countable_independent hc hf a ha U ho hu) ht

end TopologyByExample.FullyClosedMaps
