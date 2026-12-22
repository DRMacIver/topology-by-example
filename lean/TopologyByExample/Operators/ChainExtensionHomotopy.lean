/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ChainExtension
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.LocalHomotopy
import all TopologyByExample.Theorems.LocalHomotopy
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.CWCompact1D
import TopologyByExample.Theorems.SemilocalProducts
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Theorems.SpecializationContractions

/-!
# Homotopy invariants of the chain extension

Every point of the extension specialises to its image under the collapse. Moving all points
to their images at the final time of a homotopy shows that the collapse is a homotopy
equivalence. The same homotopy works over every subset of the original space, so
neighbourhoods with prescribed homotopy types lift as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

universe u

namespace TopologyByExample.ChainExtension

open Space CWComplexes

variable {X : Type u} [TopologicalSpace X] {d : ℕ → X}

/-- Collapsing the chains is a homotopy equivalence. -/
def homotopyEquiv (d : ℕ → X) : ContinuousMap.HomotopyEquiv (Space d) X where
  toFun := ⟨retract, continuous_retract⟩
  invFun := ⟨base, continuous_base⟩
  left_inv := .symm <|
    SpecializationContractions.homotopic_of_specializes fun z ↦ specializes_retract z
  right_inv := ⟨ContinuousMap.Homotopy.refl _⟩

/-- Collapsing the chains over a subset is a homotopy equivalence. -/
private def preimageEquiv (d : ℕ → X) (S : Set X) :
    ContinuousMap.HomotopyEquiv ↥((retract : Space d → X) ⁻¹' S) S where
  toFun := ⟨fun z ↦ ⟨retract z.val, z.property⟩,
    (continuous_retract.comp continuous_subtypeVal).subtype_mk _⟩
  invFun := ⟨fun x ↦ ⟨base x.val, x.property⟩,
    (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
  left_inv := .symm <| SpecializationContractions.homotopic_of_specializes fun z ↦
    (subtype_specializes_iff _ _).mpr (specializes_retract z.val)
  right_inv := .refl _

/-- Contractibility is preserved and reflected. -/
theorem contractible_iff : ContractibleSpace (ChainExtension X) ↔ ContractibleSpace X :=
  iff_of_sequences fun d ↦ contractibleSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Simple connectedness is preserved and reflected. -/
theorem simplyConnected_iff : SimplyConnectedSpace (ChainExtension X) ↔ SimplyConnectedSpace X :=
  iff_of_sequences fun d ↦ (homotopyEquiv d).simplyConnectedSpace_iff

/-- Any two points are joined by a path in the extension exactly when this holds in the
original space. -/
theorem pathConnected_iff :
    PathPreconnectedSpace (ChainExtension X) ↔ PathPreconnectedSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ PathPreconnectedSpace T) fun d ↦
    ⟨fun _ ↦ pathPreconnectedSpace_of_surjective (fun x ↦ ⟨(base x : Space d), rfl⟩)
      continuous_retract,
      fun h ↦ ⟨fun x y ↦ ?_⟩⟩
  have hj (z : Space d) : Joined z (base (retract z)) :=
    ((specializes_retract z).joinedIn (mem_univ _) (mem_univ _)).joined
  exact (hj x).trans (((h.joined (retract x) (retract y)).map continuous_base).trans (hj y).symm)

/-- Triviality of the higher homotopy groups is preserved and reflected. -/
theorem aspherical_iff : AsphericalSpace (ChainExtension X) ↔ AsphericalSpace X :=
  iff_of_sequences fun d ↦ asphericalSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Commutativity of the fundamental groups is preserved and reflected. -/
theorem abelianFundamentalGroup_iff :
    AbelianFundamentalGroupSpace (ChainExtension X) ↔ AbelianFundamentalGroupSpace X :=
  iff_of_sequences fun d ↦ abelianFundamentalGroupSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Torsion-freeness of the fundamental groups is preserved and reflected. -/
theorem torsionFreeFundamentalGroup_iff :
    TorsionFreeFundamentalGroupSpace (ChainExtension X) ↔ TorsionFreeFundamentalGroupSpace X :=
  iff_of_sequences fun d ↦
    torsionFreeFundamentalGroupSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Finite generation of the fundamental groups is preserved and reflected. -/
theorem finitelyGeneratedFundamentalGroup_iff :
    FinitelyGeneratedFundamentalGroupSpace (ChainExtension X) ↔
      FinitelyGeneratedFundamentalGroupSpace X := by
  refine iff_of_sequences (P := fun T _ ↦ FinitelyGeneratedFundamentalGroupSpace T) fun d ↦
    ⟨fun h ↦ ⟨fun x ↦ ?_⟩, fun h ↦ ⟨fun z ↦ ?_⟩⟩
  · have := h.out (base x)
    let e := homotopyEquivFundamentalGroupMulEquiv (homotopyEquiv d) (base x)
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective
  · have := h.out (homotopyEquiv d z)
    let e := (homotopyEquivFundamentalGroupMulEquiv (homotopyEquiv d) z).symm
    exact Group.fg_of_surjective (f := e.toMonoidHom) e.surjective

/-- Vanishing of the first integral homology group is preserved and reflected. -/
theorem trivialFirstHomology_iff :
    TrivialFirstHomologySpace (ChainExtension X) ↔ TrivialFirstHomologySpace X :=
  iff_of_sequences fun d ↦ trivialFirstHomologySpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Torsion-freeness of integral homology is preserved and reflected. -/
theorem torsionFreeHomology_iff :
    TorsionFreeHomologySpace (ChainExtension X) ↔ TorsionFreeHomologySpace X :=
  iff_of_sequences fun d ↦ torsionFreeHomologySpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Finite generation of integral homology is preserved and reflected. -/
theorem finitelyGeneratedHomology_iff :
    FinitelyGeneratedHomologySpace (ChainExtension X) ↔ FinitelyGeneratedHomologySpace X :=
  iff_of_sequences fun d ↦ finitelyGeneratedHomologySpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Integral acyclicity is preserved and reflected. -/
theorem acyclic_iff : AcyclicSpace (ChainExtension X) ↔ AcyclicSpace X :=
  iff_of_sequences fun d ↦ acyclicSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Rational acyclicity is preserved and reflected. -/
theorem rationallyAcyclic_iff :
    RationallyAcyclicSpace (ChainExtension X) ↔ RationallyAcyclicSpace X :=
  iff_of_sequences fun d ↦ rationallyAcyclicSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-- Vanishing of the Euler characteristic is preserved and reflected. -/
theorem euler_iff :
    EulerCharacteristicZeroSpace (ChainExtension X) ↔ EulerCharacteristicZeroSpace X :=
  iff_of_sequences fun d ↦ eulerCharacteristicZeroSpace_iff_of_homotopyEquiv (homotopyEquiv d)

/-! ### Local homotopy -/

/-- Semilocal contractibility is preserved and reflected. -/
theorem semiContractible_iff :
    LocalHomotopy.SemiContractible (ChainExtension X) ↔ LocalHomotopy.SemiContractible X := by
  refine iff_of_sequences (P := fun T _ ↦ LocalHomotopy.SemiContractible T) fun d ↦
    ⟨fun h ↦ h.retract continuous_base continuous_retract (fun _ ↦ rfl), fun h z ↦ ?_⟩
  obtain ⟨U, hu, hc⟩ := h (retract z)
  obtain ⟨a, ha⟩ := (hc.comp_left (preimageEquiv d U).toFun).comp_right (homotopyEquiv d).invFun
  refine ⟨retract ⁻¹' U, continuous_retract.continuousAt.preimage_mem_nhds hu, a,
    ContinuousMap.Homotopic.trans ?_ ha⟩
  exact SpecializationContractions.homotopic_of_specializes fun w ↦ specializes_retract w.val

/-- Simply connected neighbourhoods lift to the extension. -/
theorem weakLocalSimple (h : LocalHomotopy.WeakLocalSimple X) :
    LocalHomotopy.WeakLocalSimple (ChainExtension X) := by
  refine induction (P := fun T _ ↦ LocalHomotopy.WeakLocalSimple T) (fun d _ z ↦ ?_) fun _ ↦ h
  obtain ⟨U, hu, hs⟩ := h (retract z)
  exact ⟨retract ⁻¹' U, continuous_retract.continuousAt.preimage_mem_nhds hu,
    (preimageEquiv d U).simplyConnectedSpace_iff.mpr hs⟩

/-- A connected set meeting the original space contains the attachment point of each
chain which it meets, provided points of the original space are closed. -/
private theorem eq_preimage_of_connected [T1Space X] {S : Set (Space d)} (h : IsPreconnected S)
    {x : X} (hx : base x ∈ S) {z : Space d} (hz : z ∈ S) : base (retract z) ∈ S := by
  cases z with
  | base _ => exact hz
  | node n i =>
    by_contra hn
    have ho : IsOpen (range (node n : Fin (2 * n + 1) → Space d)) := by
      rw [← image_univ, ← Ici_bot]
      exact open_tail n ⊥
    have hc : IsOpen (insert (base (d n)) (range (node n : Fin (2 * n + 1) → Space d)))ᶜ := by
      refine ⟨?_, ?_, ?_⟩
      · convert (isOpen_compl_singleton : IsOpen ({d n}ᶜ : Set X)) using 1
        ext y
        simp
      · rintro m j k - hj ( hk | ⟨l, hl⟩)
        · cases hk
        · cases hl
          exact hj (.inr ⟨j, rfl⟩)
      · rintro m hm j (hk | ⟨l, hl⟩)
        · cases hk
        · cases hl
          exact hm (.inl rfl)
    have hcov : S ⊆ range (node n) ∪ (insert (base (d n)) (range (node n)))ᶜ := fun w hw ↦ by
      by_cases h' : w ∈ range (node n : Fin (2 * n + 1) → Space d)
      · exact .inl h'
      · refine .inr fun h'' ↦ h''.elim (fun e ↦ hn ?_) h'
        rw [e] at hw
        exact hw
    have hb : base x ∉ insert (base (d n)) (range (node n : Fin (2 * n + 1) → Space d)) := by
      rintro (e | ⟨l, hl⟩)
      · rw [e] at hx
        exact hn hx
      · cases hl
    obtain ⟨w, -, hw, hw'⟩ := h _ _ ho hc hcov ⟨_, hz, mem_range_self i⟩ ⟨_, hx, hb⟩
    exact hw' (.inr hw)

/-- If points are closed, simply connected neighbourhoods in the extension restrict to
simply connected neighbourhoods in the original space. -/
theorem weakLocalSimple_base [T1Space X] (h : LocalHomotopy.WeakLocalSimple (ChainExtension X)) :
    LocalHomotopy.WeakLocalSimple X := by
  revert h
  refine induction (P := fun T _ ↦ LocalHomotopy.WeakLocalSimple T →
    LocalHomotopy.WeakLocalSimple X) (fun d _ h x ↦ ?_) fun _ ↦ id
  obtain ⟨S, hS, hs⟩ := h (base x)
  have hp : IsPreconnected S := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hr {z : Space d} (hz : z ∈ S) := eq_preimage_of_connected hp (mem_of_mem_nhds hS) hz
  refine ⟨base ⁻¹' S, continuous_base.continuousAt.preimage_mem_nhds hS, ?_⟩
  let e : ContinuousMap.HomotopyEquiv S ↥(base ⁻¹' S) := {
    toFun := ⟨fun z ↦ ⟨retract z.val, hr z.property⟩,
      (continuous_retract.comp continuous_subtypeVal).subtype_mk _⟩
    invFun := ⟨fun x ↦ ⟨base x.val, x.property⟩,
      (continuous_base.comp continuous_subtypeVal).subtype_mk _⟩
    left_inv := .symm <| SpecializationContractions.homotopic_of_specializes fun z ↦
      (subtype_specializes_iff _ _).mpr (specializes_retract z.val)
    right_inv := .refl _ }
  exact e.simplyConnectedSpace_iff.mp hs

/-- A basis of open contractible sets lifts to the extension. -/
theorem localContractible (h : LocalHomotopy.LocalContractible X) :
    LocalHomotopy.LocalContractible (ChainExtension X) := by
  refine induction (P := fun T _ ↦ LocalHomotopy.LocalContractible T)
    (fun d _ z U hu ↦ ?_) fun _ ↦ h
  obtain ⟨V, hvu, hv, hz⟩ := mem_nhds_iff.mp hu
  cases z with
  | base x =>
    obtain ⟨S, hs, ho, hsv, hc⟩ := h x _ (hv.1.mem_nhds hz)
    exact ⟨retract ⁻¹' S, continuous_retract.continuousAt.preimage_mem_nhds hs,
      ho.preimage continuous_retract, fun a ha ↦ hvu (mem_of_retract hv (hsv ha)),
      (preimageEquiv d S).contractibleSpace_iff.mpr hc⟩
  | node n i =>
    have hi : node n i ∈ (node n : Fin (2 * n + 1) → Space d) '' Ici i :=
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨_, (open_tail n i).mem_nhds hi, open_tail n i,
      fun _ h ↦ hvu ((specializes_node.mpr h).mem_open hv hz), ?_⟩
    exact SpecializationContractions.contractible_of_extremum ⟨_, hi⟩
      (.inl fun y ↦ (subtype_specializes_iff _ _).mpr (specializes_node.mpr y.property))

end TopologyByExample.ChainExtension
