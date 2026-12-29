/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.LocalCountability
public import TopologyByExample.Theorems.StarLayerExtent
import TopologyByExample.Theorems.CountableChainCondition

/-!
# Star selections and disjoint open families with a σ-locally finite network

For a disjoint open family each of whose members contains a point closure,
a σ-locally finite network groups these closures into countably many closed
unions. Star selections then give the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Group point closures inside disjoint open sets into countably many closed unions. -/
theorem SigmaLocallyFiniteNetwork.closed_sets_meeting [SigmaLocallyFiniteNetwork X]
    {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U) (hd : B.PairwiseDisjoint id)
    (hp : ∀ U ∈ B, ∃ x, closure {x} ⊆ U) :
    ∃ F : ℕ → Set X, (∀ n, IsClosed (F n) ∧ F n ⊆ ⋃₀ B) ∧
      ∀ U ∈ B, ∃ n, (F n ∩ U).Nonempty := by
  obtain ⟨N, hn, hl⟩ := out (X := X)
  choose p hsub using fun U : B ↦ hp U U.property
  have hm (U : B) : p U ∈ U.val := hsub U (subset_closure rfl)
  choose M hM hmM hs using fun U : B ↦ hn (p U) U.val (ho _ U.property) (hm U)
  let L (n : ℕ) := {U : B | M U ∈ N n}
  refine ⟨fun n ↦ ⋃ U : L n, closure {p U.val}, fun n ↦ ?_, fun U hu ↦ ?_⟩
  · let g (U : L n) : N n := ⟨M U.val, U.property⟩
    have hi : Function.Injective g := by
      intro U V he
      have he' : M U.val = M V.val := congrArg Subtype.val he
      exact Subtype.ext (Subtype.ext (hd.elim U.val.property V.val.property
        (not_disjoint_iff.mpr ⟨p U.val, hm U.val, hs V.val (he' ▸ hmM U.val)⟩)))
    have hlf : LocallyFinite (fun U : L n ↦ ({p U.val} : Set X)) :=
      ((hl n).comp_injective hi).subset fun U ↦ singleton_subset_iff.mpr (hmM U.val)
    exact ⟨hlf.closure.isClosed_iUnion (fun _ ↦ isClosed_closure),
      iUnion_subset fun U ↦ (hsub U.val).trans (subset_sUnion_of_mem U.val.property)⟩
  let V : B := ⟨U, hu⟩
  obtain ⟨n, h⟩ := mem_iUnion.mp (hM V)
  exact ⟨n, p V, mem_iUnion.mpr ⟨⟨V, h⟩, subset_closure rfl⟩, hm V⟩

namespace StarCover

/-- A countable point star suffices to reduce a disjoint open cover of a closed set. -/
private theorem StronglyStarLindelof.disjoint_subcover (h : StronglyStarLindelof X)
    {F : Set X} (hf : IsClosed F) {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U)
    (hd : B.PairwiseDisjoint id) (hs : F ⊆ ⋃₀ B) :
    ∃ A ⊆ B, A.Countable ∧ F ⊆ ⋃₀ A := by
  have hcov : ⋃₀ insert Fᶜ B = univ := by
    rw [sUnion_insert]
    exact eq_univ_of_forall fun _ ↦ or_iff_not_imp_left.mpr fun h ↦ hs (not_not.mp h)
  have hopp : ∀ U ∈ insert Fᶜ B, IsOpen U := by
    rintro U (rfl | hu)
    · exact hf.isOpen_compl
    exact ho U hu
  obtain ⟨D, hD, he⟩ := h _ hopp hcov
  have : Countable D := (show D.Countable from hD).to_subtype
  have hc := countable_setOf_preimage_nonempty_of_ccc
    (continuous_subtypeVal (p := fun x ↦ x ∈ D)) countableChainCondition_of_separableSpace ho hd
  refine ⟨{U ∈ B | ((Subtype.val : D → X) ⁻¹' U).Nonempty}, fun _ h ↦ h.1, hc,
    fun x hx ↦ ?_⟩
  obtain ⟨U, hu, hxU, y, hy, hyU⟩ := mem_star.mp (he.ge (mem_univ x))
  have hU : U ∈ B := hu.resolve_left fun h ↦ (h ▸ hxU : x ∈ Fᶜ) hx
  exact mem_sUnion.mpr ⟨U, ⟨hU, ⟨y, hy⟩, hyU⟩, hxU⟩

private theorem disjoint_subcover
    (h : StronglyStarLindelof X ∨ StarLindelof X ∧ LocallyCCCSpace X)
    {F : Set X} (hf : IsClosed F) {B : Set (Set X)} (ho : ∀ U ∈ B, IsOpen U)
    (hd : B.PairwiseDisjoint id) (hs : F ⊆ ⋃₀ B) :
    ∃ A ⊆ B, A.Countable ∧ F ⊆ ⋃₀ A := by
  rcases h with h | ⟨h, hc⟩
  · exact h.disjoint_subcover hf ho hd hs
  refine h.countable_subcover hf B ho hs fun x ↦ ?_
  obtain ⟨V, hv, hV⟩ := hc.out x
  refine ⟨V, hv, (countable_setOf_preimage_nonempty_of_ccc continuous_subtypeVal hV ho hd).mono ?_⟩
  rintro U ⟨hU, y, hy, hyV⟩
  exact ⟨hU, ⟨y, hyV⟩, hy⟩

variable [SigmaLocallyFiniteNetwork X]

/-- Star selections bound disjoint families when every nonempty open set
contains a point closure. -/
theorem ccc_of_network (h : StronglyStarLindelof X ∨ StarLindelof X ∧ LocallyCCCSpace X)
    (hp : ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x, closure {x} ⊆ U) :
    HasCountableChainCondition X := by
  intro B ho hd
  have hopen (U) (hu : U ∈ B) := (ho U hu).1
  obtain ⟨F, hf, hh⟩ := SigmaLocallyFiniteNetwork.closed_sets_meeting hopen hd
    (fun U hu ↦ hp U (hopen U hu) (ho U hu).2)
  choose A ha hc hs using fun n ↦ disjoint_subcover h (hf n).1 hopen hd (hf n).2
  refine (countable_iUnion hc).mono fun U hu ↦ ?_
  obtain ⟨n, x, hx, hxU⟩ := hh U hu
  obtain ⟨V, hv, hxV⟩ := mem_sUnion.mp (hs n hx)
  have he : V = U := hd.elim (ha n hv) hu (not_disjoint_iff.mpr ⟨x, hxV, hxU⟩)
  exact mem_iUnion.mpr ⟨n, he ▸ hv⟩

/-- The chain condition from point stars in an R₀ space with a σ-locally finite network. -/
theorem StronglyStarLindelof.ccc_of_network_r0 [R0Space X] (h : StronglyStarLindelof X) :
    HasCountableChainCondition X := by
  refine ccc_of_network (.inl h) ?_
  rintro U ho ⟨x, hx⟩
  exact ⟨x, fun _ hy ↦ (specializes_iff_mem_closure.mpr hy).symm.mem_open ho hx⟩

/-- The chain condition from point stars in a quasi-regular space
with a σ-locally finite network. -/
theorem StronglyStarLindelof.ccc_of_network_quasiRegular (h : StronglyStarLindelof X)
    (hq : QuasiRegularSpace X) : HasCountableChainCondition X := by
  refine ccc_of_network (.inl h) fun U ho hn ↦ ?_
  obtain ⟨_, _, ⟨x, hx⟩, hs⟩ := hq U ho hn
  exact ⟨x, (closure_mono (singleton_subset_iff.mpr hx)).trans hs⟩

variable [LocallyCCCSpace X]

/-- In a star-Lindelöf R₀ space with a σ-locally finite network, local ccc suffices. -/
theorem StarLindelof.ccc_of_network_r0 [R0Space X] (h : StarLindelof X) :
    HasCountableChainCondition X := by
  refine ccc_of_network (.inr ⟨h, inferInstance⟩) ?_
  rintro U ho ⟨x, hx⟩
  exact ⟨x, fun _ hy ↦ (specializes_iff_mem_closure.mpr hy).symm.mem_open ho hx⟩

/-- In a quasi-regular star-Lindelöf space with a σ-locally finite network,
local ccc suffices. -/
theorem StarLindelof.ccc_of_network_quasiRegular (h : StarLindelof X)
    (hq : QuasiRegularSpace X) : HasCountableChainCondition X := by
  refine ccc_of_network (.inr ⟨h, inferInstance⟩) fun U ho hn ↦ ?_
  obtain ⟨_, _, ⟨x, hx⟩, hs⟩ := hq U ho hn
  exact ⟨x, (closure_mono (singleton_subset_iff.mpr hx)).trans hs⟩

end StarCover

end TopologyByExample
