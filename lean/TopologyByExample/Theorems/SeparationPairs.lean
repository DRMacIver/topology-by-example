/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.Refinements
public import TopologyByExample.Theorems.OrderCountablyMetacompact
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.GeneralTopologyDefinitions
public import TopologyByExample.Theorems.SeparationMore
public import TopologyByExample.Theorems.ClopenHSpace
public import TopologyByExample.Theorems.ExtensionHSpace
public import TopologyByExample.Theorems.HomotopyMore
public import TopologyByExample.Theorems.CWCompact1D
public import TopologyByExample.Theorems.CWComplexOperators
public import TopologyByExample.Theorems.PathlessDegreeZero
public import TopologyByExample.Theorems.TotallyPathDisconnectedHomotopy
public import TopologyByExample.Spaces.FortissimoTwoToC

/-!
# Covering properties and almost discrete spaces

For an almost discrete space, keep the nonisolated point and the clopen singletons.
This totally disconnected subspace has the homotopy type of the whole space,
even in the absence of separation axioms.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Shrinking an increasing countable cover gives a closed shrinking. -/
theorem countablyParacompact_of_shrinking [ShrinkingSpace X] :
    CountablyParacompactSpace X := by
  have : NormalSpace X := normal_of_shrinking
  suffices CountablyMetacompactSpace X from countablyParacompactSpace_of_normal_countablyMetacompact
  apply countablyMetacompactSpace_of_exists_closed_shrinking
  intro G _ ho hu
  obtain ⟨W, hw, hc⟩ := ShrinkingSpace.shrink (range G) (forall_mem_range.mpr ho)
    (by rwa [sUnion_range])
  refine ⟨fun n ↦ closure (W (G n)), fun _ ↦ isClosed_closure,
    fun n ↦ (hw _ (mem_range_self n)).2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨_, ⟨n, rfl⟩, hx⟩ := hc x
  exact mem_iUnion.mpr ⟨n, subset_closure hx⟩

/-- Each subspace is normal paracompact and hence collectionwise normal. -/
theorem hereditaryCollectionwise_of_completelyNormal_hereditaryParacompact
    [CompletelyNormalSpace X] [h : HereditarilyParacompactSpace X] :
    HereditarilyCollectionwiseNormalSpace X := by
  constructor
  intro D
  have := h.out D
  have : FullyT4Space D := fullyT4Space_of_normalSpace_of_paracompactSpace
  exact collectionwise_of_strongCollectionwise (X := D) (h := strongCollectionwise_of_fullyT4)

namespace AlmostDiscreteSpace

variable [AlmostDiscreteSpace X]

/-- Take one member around the nonisolated point and individual singletons elsewhere. -/
theorem ultraparacompact_pairs : UltraparacompactSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro U ho hc
  obtain ⟨S, hS, hp⟩ := Refinements.member hc p
  let V := insert S ((fun x ↦ ({x} : Set X)) '' Sᶜ)
  refine ⟨fun _ ↦ V, fun _ ↦ ⟨?_, ?_, ?_⟩, ?_⟩
  · rintro _ (rfl | ⟨x, hx, rfl⟩)
    · exact ho _ hS
    exact hi x (fun he ↦ hx (he.symm ▸ hp))
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ S
    · exact mem_sUnion.mpr ⟨S, .inl rfl, hx⟩
    exact mem_sUnion.mpr ⟨{x}, .inr ⟨x, hx, rfl⟩, rfl⟩
  · rintro _ (rfl | ⟨x, _, rfl⟩)
    · exact ⟨_, hS, subset_rfl⟩
    obtain ⟨T, ht, hx⟩ := Refinements.member hc x
    exact ⟨T, ht, singleton_subset_iff.mpr hx⟩
  · rintro x _ ⟨(rfl | ⟨y, hy, rfl⟩), hx⟩ _ ⟨(rfl | ⟨z, hz, rfl⟩), hx'⟩ <;>
      grind

/-- The nonisolated point and the complement of its assigned set form a kernel. -/
theorem vanDouwen : VanDouwenDSpace X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  intro N hn
  let D := insert p (N p)ᶜ
  refine ⟨D, isOpen_compl_iff.mp (isOpen_of_forall_ne_isOpen_singleton hi (by simp [D])),
    isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_, eq_univ_of_forall fun x ↦ ?_⟩
  · intro x hx
    by_cases h : x = p
    · subst x
      exact ⟨N p, (hn p).2, by ext y; simp [D]; grind⟩
    exact ⟨{x}, hi x h, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  · by_cases h : x ∈ N p
    · exact mem_iUnion₂.mpr ⟨p, .inl rfl, h⟩
    exact mem_iUnion₂.mpr ⟨x, .inr h, (hn x).1⟩

/-- The nonisolated point alone is a dispersion set. -/
theorem countableDispersion : HasCountableDispersionSet X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  have hd : IsDiscrete ({p}ᶜ : Set X) := isDiscrete_iff_forall_mem_exists_isOpen.mpr
    fun x hx ↦ ⟨{x}, hi x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have : DiscreteTopology ({p}ᶜ : Set X) := hd.to_subtype
  exact ⟨{p}, countable_singleton _, totallyDisconnectedSpace_subtype_iff.mp inferInstance⟩

/-- At the nonisolated point use the given open set, elsewhere a singleton. -/
theorem monotonicallyNormal_pairs [T1Space X] : MonotonicallyNormalSpace X := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  refine { operator := ⟨fun x U ↦ if x = p then U else {x}, ?_, ?_⟩ }
  · intro x U ho hx
    dsimp only
    split
    · exact ⟨ho, hx⟩
    · exact ⟨hi x ‹x ≠ p›, rfl⟩
  · rintro x U _ hx y V _ hy ⟨z, hz, hz'⟩
    dsimp only at hz hz'
    split_ifs at hz hz' <;> grind

omit [AlmostDiscreteSpace X] in
private theorem clopen_or_specializes {p : X}
    (hi : ∀ x, x ≠ p → IsOpen ({x} : Set X)) (x : X) :
    IsClopen ({x} : Set X) ∨ x ⤳ p := by
  by_cases h : x ⤳ p
  · exact .inr h
  refine .inl ⟨isClosed_of_closure_subset ?_, hi x (fun he ↦ h (he ▸ specializes_refl _))⟩
  intro y hy
  have hs := specializes_iff_mem_closure.mpr hy
  exact (show x = y from hs.mem_open (hi y fun e ↦ h (e ▸ hs)) rfl).symm

/-- Points outside the component of the nonisolated point are clopen singletons. -/
theorem connectedQuasicomponents : ConnectedQuasicomponents X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  constructor
  intro x y hy
  have hne : y ≠ x := fun e ↦ hy (e.symm ▸ mem_connectedComponent)
  rcases clopen_or_specializes hi x with hx | hx
  · exact ⟨_, hx, rfl, hne⟩
  rcases clopen_or_specializes hi y with hy' | hy'
  · exact ⟨_, hy'.compl, hne.symm, by simp⟩
  have hp {z : X} (h : z ⤳ p) : p ∈ connectedComponent z :=
    isClosed_connectedComponent.closure_subset
      (closure_mono (singleton_subset_iff.mpr mem_connectedComponent)
        (specializes_iff_mem_closure.mp h))
  exact (hy (by rw [connectedComponent_eq (hp hx), ← connectedComponent_eq (hp hy')]
                exact mem_connectedComponent)).elim

/-- A clopen singleton gives a strict unit, and otherwise there is a focal point. -/
theorem hSpace : AdmitsHSpaceStructure X := by
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  by_cases h : ∃ x : X, IsClopen ({x} : Set X)
  · obtain ⟨x, hx⟩ := h
    exact admitsHSpace_of_clopen_sequence x (fun _ ↦ {x}) (fun _ ↦ hx) (fun _ ↦ rfl)
      (fun _ he ↦ ⟨0, he⟩)
  exact admitsHSpace_of_specializes p fun x ↦ (clopen_or_specializes hi x).resolve_left
    (fun hx ↦ h ⟨x, hx⟩)

/-- Collapsing the points specializing to the nonisolated point gives a homotopy
equivalence onto a nonempty totally separated subspace. -/
theorem homotopyEquiv : ∃ Y : Set X, Nonempty Y ∧ TotallySeparatedSpace Y ∧
    Nonempty (ContinuousMap.HomotopyEquiv X Y) := by
  classical
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  let Y := {x : X | x = p ∨ IsClopen ({x} : Set X)}
  have hp : p ∈ Y := Or.inl rfl
  refine ⟨Y, ⟨⟨p, hp⟩⟩, totallySeparatedSpace_iff_exists_isClopen.mpr ?_, ?_⟩
  · intro x y h
    have hne : x.val ≠ y.val := fun e ↦ h (Subtype.ext e)
    rcases x.property with hx | hx
    · have hy := y.property.resolve_left fun e ↦ hne (hx.trans e.symm)
      exact ⟨_, hy.compl.preimage continuous_subtypeVal, hne, fun h ↦ h rfl⟩
    exact ⟨_, hx.preimage continuous_subtypeVal, rfl, hne.symm⟩
  let r (x : X) := if x ∈ Y then x else p
  have hs (x : X) : x ⤳ r x := by
    unfold r
    split
    · exact specializes_refl _
    · exact (clopen_or_specializes hi x).resolve_left fun h ↦ ‹x ∉ Y› (.inr h)
  have hr : Continuous r := by
    apply continuous_def.mpr
    intro U ho
    by_cases h : p ∈ U
    · have he : r ⁻¹' U = U := by
        ext x
        exact ⟨(hs x).mem_open ho, fun hx ↦ by change r x ∈ U; unfold r; split <;> assumption⟩
      rwa [he]
    exact isOpen_of_forall_ne_isOpen_singleton hi (by simp [r, h])
  have hm (x : X) : r x ∈ Y := by unfold r; split <;> assumption
  let f : C(X, Y) := ⟨fun x ↦ ⟨r x, hm x⟩, hr.subtype_mk hm⟩
  let g : C(Y, X) := ⟨Subtype.val, continuous_subtypeVal⟩
  have he : f.comp g = ContinuousMap.id Y := by
    ext x
    exact ite_eq_left x.property
  exact ⟨f, g, (HomotopyMore.jump (f := ContinuousMap.id X) (g := g.comp f) hs).symm,
    he.symm ▸ ContinuousMap.Homotopic.refl _⟩

/-- The fundamental groups are trivial. -/
theorem fundamental (x : X) : Subsingleton (FundamentalGroup X x) := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  have := TotallyPathDisconnectedSpace.subsingleton_fundamentalGroup (e x)
  exact (CWComplexes.homotopyEquivFundamentalGroupMulEquiv e x).injective.subsingleton

/-- The fundamental groups are abelian. -/
theorem abelian : AbelianFundamentalGroupSpace X :=
  ⟨fun x _ _ ↦ (fundamental x).elim _ _⟩

/-- The fundamental groups are finite. -/
theorem finitePiOne : FiniteFundamentalGroupSpace X :=
  ⟨fun x ↦ by have := fundamental x; infer_instance⟩

/-- The fundamental groups have no torsion. -/
theorem torsionFreePiOne : TorsionFreeFundamentalGroupSpace X :=
  ⟨fun x _ _ _ _ ↦ (fundamental x).elim _ _⟩

/-- The higher homotopy groups are trivial. -/
theorem aspherical : AsphericalSpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  have : AsphericalSpace Y := TotallyPathDisconnectedSpace.asphericalSpace
  exact CWComplexes.asphericalSpace_of_homotopyEquiv e

/-- First integral singular homology vanishes. -/
theorem trivialFirst : TrivialFirstHomologySpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.trivialFirstHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.trivialFirstHomologySpace

/-- Singular homology has no torsion. -/
theorem torsionFree : TorsionFreeHomologySpace X := by
  obtain ⟨Y, -, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact (CWComplexes.torsionFreeHomologySpace_iff_of_homotopyEquiv e).mpr
    TotallyPathDisconnectedSpace.torsionFreeHomologySpace

/-- The Euler characteristic cannot vanish. -/
theorem not_eulerZero : ¬ EulerCharacteristicZeroSpace X := by
  obtain ⟨Y, hn, ht, ⟨e⟩⟩ := homotopyEquiv (X := X)
  exact mt (CWComplexes.eulerCharacteristicZeroSpace_iff_of_homotopyEquiv e).mp
    TotallyPathDisconnectedSpace.not_eulerCharacteristicZeroSpace

end AlmostDiscreteSpace

end TopologyByExample
