/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Refinements
import all TopologyByExample.Theorems.StarCountableCovers
import Mathlib.Logic.Relation

/-!
# Disjoint clopen refinements from star-finite covers

Refine an open cover first by clopens and then by a star-finite open cover.
Each component of the intersection graph is countable and covers a clopen
block. On each block enumerate the clopens assigned to those cover members,
subtracting the earlier ones to obtain a disjoint refinement.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Relation

namespace TopologyByExample

variable {X ι : Type*} [TopologicalSpace X]

namespace StarCountableCover

private theorem disjoint_refinement {U : ι → Set X} (h : StarCountableCover U)
    (C : ι → Set X) (hc : ∀ i, IsClopen (C i)) (hs : ∀ i, U i ⊆ C i) :
    ∃ V : Set (Set X), OpenRefinement (range C) V ∧
      ∀ x, {v ∈ V | x ∈ v}.Subsingleton := by
  choose r hr using fun x : X ↦ mem_iUnion.mp (h.cover.ge (mem_univ x))
  let K := {s : Set ι // s.Countable ∧ s.Nonempty}
  let L (x : X) : K := ⟨component U (r x), h.component_countable _, r x, ReflTransGen.refl⟩
  have ho (s : K) : IsOpen (L ⁻¹' {s}) := by
    refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ⟨U (r x), ?_, h.isOpen _, hr x⟩
    intro y hy
    have he : L y = L x :=
      Subtype.ext (Subset.antisymm
        (fun _ h ↦ ReflTransGen.head ⟨y, hr y, hy⟩ h)
        (fun _ h ↦ ReflTransGen.head ⟨y, hy, hr y⟩ h))
    exact he.trans hx
  choose g hg using fun s : K ↦ s.property.1.exists_eq_range s.property.2
  let W (s : K) (n : ℕ) := L ⁻¹' {s} ∩ disjointed (C ∘ g s) n
  refine ⟨⋃ s, range (W s), ⟨?_, ?_, ?_⟩, ?_⟩
  · intro _ hv
    obtain ⟨s, n, rfl⟩ := mem_iUnion.mp hv
    apply (ho s).inter
    rw [disjointed_apply, Finset.sup_eq_iSup]
    exact (hc _).isOpen.sdiff (isClosed_biUnion_finset fun _ _ ↦ (hc _).isClosed)
  · refine eq_univ_of_forall fun x ↦ ?_
    have hx : x ∈ ⋃ n, disjointed (C ∘ g (L x)) n := by
      rw [iUnion_disjointed]
      have hm : r x ∈ range (g (L x)) := by
        rw [← hg]
        exact ReflTransGen.refl
      obtain ⟨n, hn⟩ := hm
      exact mem_iUnion.mpr ⟨n, show x ∈ C (g (L x) n) by rw [hn]; exact hs _ (hr x)⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact mem_sUnion.mpr ⟨W (L x) n, mem_iUnion.mpr ⟨L x, mem_range_self _⟩, rfl, hn⟩
  · intro _ hv
    obtain ⟨s, n, rfl⟩ := mem_iUnion.mp hv
    exact ⟨C (g s n), mem_range_self _, inter_subset_right.trans (disjointed_le _ n)⟩
  rintro x _ ⟨hv, hx⟩ _ ⟨hv', hx'⟩
  obtain ⟨s, n, rfl⟩ := mem_iUnion.mp hv
  obtain ⟨t, m, rfl⟩ := mem_iUnion.mp hv'
  have he : s = t := (show L x = s from hx.1).symm.trans hx'.1
  subst t
  by_cases hnm : n = m
  · rw [hnm]
  exact (disjoint_left.mp (disjoint_disjointed _ hnm) hx.2 hx'.2).elim

end StarCountableCover

/-- Strong paracompactness upgrades a clopen base to disjoint open refinements. -/
theorem UltraparacompactSpace.of_stronglyParacompact_zeroDimensional
    [h : StronglyParacompactSpace X] [ZeroDimensionalSpace X] : UltraparacompactSpace X := by
  constructor
  intro U ho hc
  let A := {v : Set X | IsClopen v ∧ ∃ u ∈ U, v ⊆ u}
  have ha : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨u, hu, hx⟩ := Refinements.member hc x
    obtain ⟨v, hv, hxv, hsub⟩ :=
      (zeroDimensionalSpace_iff_isTopologicalBasis_isClopen.mp ‹_›).exists_subset_of_mem_open
        hx (ho u hu)
    exact mem_sUnion.mpr ⟨v, ⟨hv, u, hu, hsub⟩, hxv⟩
  obtain ⟨V, hv, hs⟩ := h.refineCover A (fun _ h ↦ h.1.isOpen) ha
  have hstar : StarCountableCover (fun v : V 0 ↦ v.val) := by
    refine ⟨fun v ↦ (hv 0).isOpen _ v.property, sUnion_eq_iUnion.symm.trans (hv 0).cover, ?_⟩
    intro v
    refine ((hs _ v.property).countable.preimage Subtype.val_injective).mono ?_
    exact fun w hw ↦ ⟨w.property, hw⟩
  choose C hC hvC using fun v : V 0 ↦ (hv 0).refines _ v.property
  obtain ⟨W, hw, hd⟩ := hstar.disjoint_refinement C (fun i ↦ (hC i).1) hvC
  refine ⟨fun _ ↦ W, fun _ ↦ ⟨hw.isOpen, hw.cover, ?_⟩, hd⟩
  intro w hm
  obtain ⟨_, ⟨i, rfl⟩, hwi⟩ := hw.refines w hm
  obtain ⟨u, hu, hi⟩ := (hC i).2
  exact ⟨u, hu, hwi.trans hi⟩

end TopologyByExample
