/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.General.Bundle18
public import TopologyByExample.Theorems.Compactness.Bundle06
public import TopologyByExample.Theorems.General.Bundle15
public import TopologyByExample.Theorems.General.Bundle07
public import TopologyByExample.Theorems.HomeomorphismGroups.Bundle01
public import TopologyByExample.Theorems.KCSquare
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.Compactness.Bundle07
import TopologyByExample.Theorems.General.Bundle14

/-!
# Clopen separation, metrization and compact tests

The exclusion statements package consequences for signed property profiles.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.ForbiddenTriples

open CompactTests ZeroSets

universe u

/-- Comparing the absolute values of the two functions gives a cozero separator. -/
theorem f2_1 (X : Type u) [TopologicalSpace X] (h : BasicallyDisconnectedSpace X)
    (hn : ¬StronglyZeroDimensionalSpace X) : False := by
  apply hn
  constructor
  rintro _ _ ⟨f, hf, rfl⟩ ⟨g, hg, rfl⟩ hd
  let d := fun x ↦ |f x| - |g x|
  have hc : Continuous d := hf.abs.sub hg.abs
  have ho : IsCozero {x | d x < 0} := by
    unfold IsCozero
    simpa only [compl_ofPred, not_lt] using isZeroSet_ge hc 0
  refine ⟨_, ho.isClopen_closure, fun x hx ↦ subset_closure ?_, fun x hx hy ↦ ?_⟩
  · have hne : g x ≠ 0 := disjoint_left.mp hd hx
    change f x = 0 at hx
    change |f x| - |g x| < 0
    rw [hx, abs_zero, sub_neg]
    exact abs_pos.mpr hne
  · have hne : f x ≠ 0 := fun he ↦ disjoint_left.mp hd he hx
    have hle : d x ≤ 0 := closure_minimal (fun _ ht ↦ le_of_lt ht)
      (isClosed_le hc continuous_const) hy
    change g x = 0 at hx
    exact (abs_pos.mpr hne).not_ge (by simpa [d, hx] using hle)

/-- A disjoint refinement of the complementary pair of opens gives a clopen separator. -/
theorem f7_1 (X : Type u) [TopologicalSpace X] (h : UltraparacompactSpace X)
    (hn : ¬UltranormalSpace X) : False := by
  apply hn
  constructor
  intro A B ha hb hd
  have hc : ⋃₀ ({Aᶜ, Bᶜ} : Set (Set X)) = univ := by
    rw [sUnion_insert, sUnion_singleton]
    exact eq_univ_of_forall fun _ ↦ or_iff_not_imp_left.mpr fun h' ↦
      disjoint_left.mp hd (not_not.mp h')
  obtain ⟨V, hV, hs⟩ := h.refineCover _ (by
    rintro _ (rfl | h')
    · exact ha.isOpen_compl
    · rw [mem_singleton_iff] at h'
      exact h'.symm ▸ hb.isOpen_compl) hc
  let U := {x | ∃ v ∈ V 0, x ∈ v ∧ v ⊆ Bᶜ}
  have hu : IsOpen U := by
    rw [isOpen_iff_mem_nhds]
    rintro x ⟨v, hv, hx, hvb⟩
    exact mem_of_superset ((hV 0).isOpen _ hv |>.mem_nhds hx) fun y hy ↦ ⟨v, hv, hy, hvb⟩
  have hcl : IsClosed U := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
    refine mem_of_superset (((hV 0).isOpen _ hv).mem_nhds hxv) ?_
    rintro y hy ⟨w, hw, hyw, hwb⟩
    have he : v = w := hs y ⟨hv, hy⟩ ⟨hw, hyw⟩
    exact hx ⟨v, hv, hxv, he.symm ▸ hwb⟩
  refine ⟨U, ⟨hcl, hu⟩, ?_, ?_⟩
  · intro x hx
    obtain ⟨v, hv, hxv⟩ := Refinements.member (hV 0).cover x
    obtain ⟨w, hw, hwv⟩ := (hV 0).refines _ hv
    rcases hw with rfl | hw
    · exact absurd hx (hwv hxv)
    · exact ⟨v, hv, hxv, (mem_singleton_iff.mp hw) ▸ hwv⟩
  · rintro x hx ⟨v, _, hxv, hvb⟩
    exact hvb hxv hx

/-- Pseudometric spaces have a sigma-locally finite base, hence are perfectly normal. -/
theorem f11_1 (X : Type u) [TopologicalSpace X] (h : PseudoMetrizableSpace X)
    (hn : ¬PerfectlyNormalSpace X) : False := by
  have := sigmaLocallyFiniteBase_of_pseudoMetrizableSpace (X := X)
  have := paracompactSpace_of_pseudoMetrizableSpace (X := X)
  have := normalSpace_of_paracompactSpace_of_regularSpace (X := X)
  exact hn perfectlyNormalSpace_of_regularSpace_of_normalSpace_of_sigmaLocallyFiniteBase

/-- Locally finite refinements at each scale give a sigma-locally finite base. -/
theorem f11_2 (X : Type u) [TopologicalSpace X] (h : PseudoMetrizableSpace X)
    (hn : ¬SigmaLocallyFiniteBase X) : False :=
  hn sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

/-- Every subspace of a pseudometrizable space is paracompact. -/
theorem f11_3 (X : Type u) [TopologicalSpace X] (h : PseudoMetrizableSpace X)
    (hn : ¬HereditarilyParacompactSpace X) : False :=
  hn ⟨fun _ ↦ paracompactSpace_of_pseudoMetrizableSpace⟩

/-- Closed countable sets suffice to test discreteness at countable tightness. -/
theorem f14_1 (X : Type u) [TopologicalSpace X] (_h : T1Space X)
    (hc : CountableSetsClosed X) (ht : CountablyTightSpace X)
    (hn : ¬DiscreteTopology X) : False := by
  apply hn
  apply discreteTopology_iff_forall_isClosed.mpr
  intro A
  apply isClosed_of_closure_subset
  intro x hx
  obtain ⟨C, hC, hct, hxC⟩ := ht.out A x hx
  exact hC ((hc.out _ hct).closure_subset hxC)

/-- A closed neighbourhood avoiding the wrong fibre has a closed image. -/
theorem f15_1 (X : Type u) [TopologicalSpace X] (h : WeakHausdorffSpace X)
    (hn : ¬KTwoHausdorff X) : False := by
  have := t1_of_weakHausdorff (X := X)
  apply hn
  constructor
  intro K _ _ _ f g hf hg
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro x hx
  obtain ⟨S, hS, hsc, hsub⟩ := exists_mem_nhds_isClosed_subset
    (((isClosed_singleton (x := g x)).preimage hf).isOpen_compl.mem_nhds hx)
  have hxg : g x ∉ f '' S := fun ⟨_, hy, he⟩ ↦ hsub hy he
  have hg' := ((WeakHausdorffSpace.isClosedMap hf _ hsc).preimage hg).isOpen_compl
  refine mem_of_superset (inter_mem hS (hg'.mem_nhds hxg)) ?_
  exact fun y hy he ↦ hy.2 ⟨y, hy.1, he⟩

/-- The compact stages already cover the whole space. -/
theorem f16_1 (X : Type u) [TopologicalSpace X] (h : KOmega false X)
    (hn : ¬SigmaCompactSpace X) : False := by
  obtain ⟨K, _, hk, _, hu, _⟩ := h.out
  exact hn ⟨K, hk, hu⟩

/-- A compact neighbourhood is Hausdorff whenever every compact set is. -/
theorem f17_1 (X : Type u) [TopologicalSpace X] (h : KOneHausdorff X)
    (hc : WeaklyLocallyCompactSpace X) (hn : ¬LocallyHausdorffSpace X) : False := by
  apply hn
  constructor
  intro x
  obtain ⟨K, hk, hx⟩ := exists_compact_mem_nhds x
  exact ⟨K, hx, h.out K hk⟩

private theorem retract_eq {X : Type*} {A : Set X} {f : X → X}
    (ha : ∀ x, f x ∈ A) (he : EqOn f id A) : A = {x | f x = x} :=
  Set.ext fun x ↦ ⟨fun hx ↦ he hx, fun h ↦ (show f x = x from h) ▸ ha x⟩

/-- Restrict the retraction and identity to a common Hausdorff compactum. -/
theorem f18_1 (X : Type u) [TopologicalSpace X] (h : KOneHausdorff X)
    (hc : CompactlyCoherentSpace X) (hn : ¬ClosedRetracts X) : False := by
  apply hn
  constructor
  intro A f hf ha he
  rw [retract_eq ha he]
  apply (CompactlyCoherentSpace.isClosed_iff _).mpr
  intro K hk
  let L := K ∪ f '' K
  have := h.out L (hk.union (hk.image hf))
  have hu : Continuous (fun y : K ↦ (⟨f y, .inr (mem_image_of_mem _ y.property)⟩ : L)) :=
    (hf.comp continuous_subtypeVal).subtype_mk _
  have hv : Continuous (fun y : K ↦ (⟨y, .inl y.property⟩ : L)) :=
    continuous_subtypeVal.subtype_mk _
  convert isClosed_eq hu hv using 1
  ext z
  exact ⟨fun h ↦ Subtype.ext h, fun h ↦ congrArg Subtype.val h⟩

/-- Test a retraction against the identity by maps out of compact Hausdorff spaces. -/
theorem f19_1 (X : Type u) [TopologicalSpace X] (h : KTwoHausdorff X)
    (hc : CompactlyGeneratedSpace X) (hn : ¬ClosedRetracts X) : False := by
  apply hn
  constructor
  intro A f hf ha he
  rw [retract_eq ha he]
  exact CompactlyGeneratedSpace.isClosed' fun K _ _ _ g hg ↦ h.out K _ _ (hf.comp hg) hg

/-- The compact subspace test ensures both closedness and Hausdorffness. -/
theorem r7_1 (X : Type u) [TopologicalSpace X] (h : KOneHausdorff X)
    (hn : ¬KCSquare X) : False :=
  hn (kcSquare_iff.mpr fun K hk ↦ ⟨k1h_kc.isClosed_of_isCompact K hk, h.out K hk⟩)

/-- Restrict closedness of the compact diagonal to each compact subspace. -/
theorem r7_2 (X : Type u) [TopologicalSpace X] (h : KCSquare X)
    (hn : ¬KOneHausdorff X) : False :=
  hn ⟨fun K hk ↦ (kcSquare_iff.mp h K hk).2⟩

end TopologyByExample.ForbiddenTriples
