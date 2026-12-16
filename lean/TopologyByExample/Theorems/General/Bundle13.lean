/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Nat.Pairing
import Mathlib.Order.Zorn
public import Mathlib.SetTheory.Cardinal.Arithmetic
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Compactness.Paracompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Instances.Rat
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Spaces.RealAndMetric.Bundle04
public import TopologyByExample.Spaces.StoneCechNaturals
public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Compactness.Bundle03
public import TopologyByExample.Theorems.Connectedness.Bundle01
public import TopologyByExample.Theorems.Connectedness.Bundle02
public import TopologyByExample.Theorems.Connectedness.Bundle04
public import TopologyByExample.Theorems.Connectedness.Bundle05
public import TopologyByExample.Theorems.ConnectednessExtremes
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheory.Bundle01
public import TopologyByExample.Theorems.DomainTheoryCore
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.FullNormality
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.General.Bundle12
public import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.OrderAndOrdinal.Bundle02
public import TopologyByExample.Theorems.Separation.Bundle01
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Theorems.General.Bundle13`

Consolidated from 18 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.AvoidingFibreRecursion
section _Consolidated_001

/-!
# A clopen recursion with a nowhere dense distinguished fibre

One side is exhausted to obtain a continuous surjection. On the other side,
each nonempty clopen must meet a matched clopen whose source avoids the
distinguished point. These additional requirements make its fibre nowhere dense.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.ClopenPatterns.AvoidingFibre

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [Nonempty X] [Nonempty Y] [CompactSpace X] [CompactSpace Y]
    [ZeroDimensionalSpace X] [ZeroDimensionalSpace Y] [T1Space X] [T1Space Y]
    [PerfectSpace Y]

/-- An extension includes its past, the scheduled source clopen, and an avoidance witness. -/
def StepSpec {a : OmegaOne} (old : Iio a → State X Y) (p : X)
    (U : Clopens X) (B : Clopens Y) (T : State X Y) : Prop :=
  (∀ b, (old b).pairs ⊆ T.pairs) ∧ (∃ V, (U, V) ∈ T.pairs) ∧
    ((B : Set Y).Nonempty → ∃ V W, (V, W) ∈ T.pairs ∧ p ∉ V ∧
      ((W : Set Y) ∩ (B : Set Y)).Nonempty)

/-- The two scheduled requirements can always be added to a coherent countable history. -/
theorem exists_step (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    {a : OmegaOne} (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : ∃ T, StepSpec old p U B T := by
  let S := BackAndForth.past old hg
  obtain ⟨V, hV⟩ := S.corresponds.extend_left hS hG S.countable U
  have hpast (b : Iio a) : (old b).pairs ⊆ insert (U, V) S.pairs :=
    (subset_iUnion (BackAndForth.pastSets old) (some b)).trans (subset_insert _ _)
  by_cases hB : (B : Set Y).Nonempty
  · obtain ⟨W, Z, hWZ, hpW, hZB⟩ := hV.extend_avoiding hS hG
      (S.countable.insert _) hp hni B hB
    exact ⟨⟨insert (W, Z) (insert (U, V) S.pairs), (S.countable.insert _).insert _, hWZ⟩,
      fun b ↦ (hpast b).trans (subset_insert _ _),
      ⟨V, mem_insert_of_mem _ (mem_insert _ _)⟩,
      fun _ ↦ ⟨W, Z, mem_insert _ _, hpW, hZB⟩⟩
  · exact ⟨⟨insert (U, V) S.pairs, S.countable.insert _, hV⟩,
      hpast, ⟨V, mem_insert _ _⟩, fun hn ↦ (hB hn).elim⟩

/-- Choose the extension, with an unused empty fallback for incoherent histories. -/
def next (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (U : Clopens X) (B : Clopens Y) : State X Y := by
  classical
  exact if hg : BackAndForth.Good old then (exists_step hS hG hp hni old hg U B).choose
    else State.empty

/-- The chosen step satisfies the specifications on every coherent history. -/
theorem next_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (a : OmegaOne) (old : Iio a → State X Y) (hg : BackAndForth.Good old)
    (U : Clopens X) (B : Clopens Y) : StepSpec old p U B (next hS hG hp hni a old U B) := by
  simp only [next, dite_eq_left hg]
  exact (exists_step hS hG hp hni old hg U B).choose_spec

/-- The constructed sequence of countable correspondences. -/
def stages (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) : OmegaOne → State X Y :=
  wellFounded_lt.fix fun a old ↦ next hS hG hp hni a
    (fun b ↦ old b.val b.property) (A a) (B a)

/-- Induction validates every step, including limit stages. -/
theorem stages_spec (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) (a : OmegaOne) :
    StepSpec (fun b : Iio a ↦ stages hS hG hp hni A B b.val)
      p (A a) (B a) (stages hS hG hp hni A B a) := by
  induction a using (wellFounded_lt : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop)).induction
    with
  | h a ih =>
    have hg : BackAndForth.Good (fun b : Iio a ↦ stages hS hG hp hni A B b.val) := by
      intro b c hbc
      exact (ih c.val c.property).1 ⟨b.val, hbc⟩
    conv_rhs => rw [stages, WellFounded.fix_eq]
    exact next_spec hS hG hp hni a _ hg (A a) (B a)

/-- The full union preserves all finite Boolean patterns. -/
theorem corresponds_union (hS : CountableSeparation Y) (hG : InfiniteGdeltaInterior Y)
    {p : X} (hp : SpecialPoints.IsPPoint p) (hni : ({p} : Set X) ∉ 𝓝 p)
    (A : OmegaOne → Clopens X) (B : OmegaOne → Clopens Y) :
    Corresponds (⋃ a, (stages hS hG hp hni A B a).pairs) := by
  apply Corresponds.iUnion (fun a ↦ (stages hS hG hp hni A B a).corresponds)
  intro a b
  rcases le_total a b with hab | hba
  · refine ⟨b, ?_, subset_rfl⟩
    rcases hab.eq_or_lt with rfl | hab
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B b).1 ⟨a, hab⟩
  · refine ⟨a, subset_rfl, ?_⟩
    rcases hba.eq_or_lt with rfl | hba
    · exact subset_rfl
    · exact (stages_spec hS hG hp hni A B a).1 ⟨b, hba⟩

end TopologyByExample.ClopenPatterns.AvoidingFibre

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.ClosedExtensionObstructions
section _Consolidated_002

/-!
# Arc and biconnectedness obstructions for closed extensions

The new point is isolated and belongs to every nonempty open set. This excludes
arc connectedness and local arc connectedness whenever the original space is nonempty.
Biconnectedness of the extension descends to a preconnected original space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

private theorem not_injectivelyPathConnectedSpace_of_isOpen_singleton {X : Type*}
    [TopologicalSpace X]
    [Nontrivial X] (p : X) (hp : IsOpen ({p} : Set X)) : ¬InjectivelyPathConnectedSpace X := by
  intro h
  obtain ⟨a, ha, b, hb, hab⟩ := nontrivial_open_of_injectivelyPathConnectedSpace hp
      (singleton_nonempty p)
  exact hab (ha.trans hb.symm)

namespace ClosedExtension

variable {X : Type*} [TopologicalSpace X]

/-- The closed extension of a nonempty space is not arc connected. -/
theorem not_injectivelyPathConnectedSpace [Nonempty X] : ¬InjectivelyPathConnectedSpace
    (ClosedExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  let : Nontrivial (ClosedExtension X) := ⟨⟨point, some x, point_ne_some x⟩⟩
  exact not_injectivelyPathConnectedSpace_of_isOpen_singleton point isOpen_singleton_point

/-- The closed extension of a nonempty space is not locally arc connected. -/
theorem not_locallyInjectivelyPathConnectedSpace [Nonempty X] :
    ¬LocallyInjectivelyPathConnectedSpace (ClosedExtension X) := by
  intro h
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨V, hV, hxV, -, hA⟩ :=
    h.exists_open (some x) univ isOpen_univ (mem_univ _)
  have hpV : point ∈ V := point_mem_of_isOpen hV ⟨some x, hxV⟩
  let p : V := ⟨point, hpV⟩
  let : Nontrivial V := ⟨⟨p, ⟨some x, hxV⟩,
    fun he ↦ point_ne_some x (congrArg Subtype.val he)⟩⟩
  have hp : IsOpen ({p} : Set V) := by
    convert (isOpen_singleton_point (X := X)).preimage continuous_subtypeVal using 1
    ext z
    simp [p, Subtype.ext_iff]
  exact not_injectivelyPathConnectedSpace_of_isOpen_singleton p hp hA

/-- Failure of total path disconnectedness supplies the nonempty base needed to
exclude arcs in a closed extension. -/
theorem not_injectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    (hX : ¬TotallyPathDisconnectedSpace X) : ¬InjectivelyPathConnectedSpace (ClosedExtension X)
        := by
  rcases isEmpty_or_nonempty X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact not_injectivelyPathConnectedSpace

/-- Failure of total path disconnectedness supplies the nonempty base needed to
exclude local arc connectedness in a closed extension. -/
theorem not_locallyInjectivelyPathConnectedSpace_of_not_totallyPathDisconnected
    (hX : ¬TotallyPathDisconnectedSpace X) : ¬LocallyInjectivelyPathConnectedSpace
        (ClosedExtension X) := by
  rcases isEmpty_or_nonempty X with h | h
  · let := h
    exact (hX inferInstance).elim
  · let := h
    exact not_locallyInjectivelyPathConnectedSpace

/-- A preconnected space whose closed extension is biconnected is biconnected. -/
theorem biconnectedSpace_of_closedExtension [PreconnectedSpace X]
    [BiconnectedSpace (ClosedExtension X)] : BiconnectedSpace X where
  partition_subsingleton s t hs _ht hd hu := by
    have hA : IsPreconnected (some '' s : Set (ClosedExtension X)) :=
      hs.image _ continuous_some.continuousOn
    have hB : IsPreconnected (insert point (some '' t) : Set (ClosedExtension X)) := by
      apply isPreconnected_singleton.subset_closure (singleton_subset_iff.mpr (mem_insert _ _))
      rw [closure_singleton_point]
      exact subset_univ _
    have hdis : Disjoint (some '' s : Set (ClosedExtension X)) (insert point (some '' t)) := by
      apply Set.disjoint_left.mpr
      rintro z ⟨x, hx, rfl⟩ hz
      rcases hz with hz | ⟨y, hy, he⟩
      · exact some_ne_point x hz
      · exact Set.disjoint_left.mp hd hx (some_injective he ▸ hy)
    have hcover : (some '' s ∪ insert point (some '' t) : Set (ClosedExtension X)) = univ := by
      apply eq_univ_of_forall
      intro z
      induction z using ClosedExtension.rec with
      | point => exact Or.inr (mem_insert _ _)
      | coe x =>
        have hx : x ∈ s ∪ t := hu ▸ mem_univ x
        exact hx.elim (fun h ↦ Or.inl ⟨x, h, rfl⟩)
          (fun h ↦ Or.inr (mem_insert_of_mem _ ⟨x, h, rfl⟩))
    rcases BiconnectedSpace.partition_subsingleton _ _ hA hB hdis hcover with h | h
    · exact Or.inl fun x hx y hy ↦ some_injective (h ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩)
    · exact Or.inr fun x hx y hy ↦ some_injective
        (h (mem_insert_of_mem _ ⟨x, hx, rfl⟩) (mem_insert_of_mem _ ⟨y, hy, rfl⟩))

end ClosedExtension

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.Composants
section _Consolidated_003

/-!
# Composants of indecomposable metric continua

A composant consists of points sharing a proper subcontinuum with its base
point. A countable basis gives a compact exhaustion. For indecomposable
continua, Baire category makes each composant proper; paths remain within it.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Points sharing a proper compact connected subset with a chosen point. -/
def composant (x : X) : Set X :=
  {y | ∃ K : Set X, IsCompact K ∧ IsPreconnected K ∧ K ≠ univ ∧ x ∈ K ∧ y ∈ K}

/-- Membership in a composant is symmetric. -/
theorem mem_composant_symm {x y : X} (h : y ∈ composant x) : x ∈ composant y := by
  obtain ⟨K, hKc, hK, hp, hx, hy⟩ := h
  exact ⟨K, hKc, hK, hp, hy, hx⟩

/-- In a nontrivial space every point belongs to its own composant. -/
theorem mem_composant_self [Nontrivial X] (x : X) : x ∈ composant x := by
  refine ⟨{x}, isCompact_singleton, isPreconnected_singleton, ?_, rfl, rfl⟩
  intro he
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy (mem_singleton_iff.mp (he ▸ mem_univ y))

/-- A union of intersecting proper subcontinua is proper in an indecomposable space. -/
theorem IndecomposableSpace.union_ne_univ (h : IndecomposableSpace X) {A B : Set X}
    (hAc : IsCompact A) (hA : IsPreconnected A) (hAp : A ≠ univ)
    (hBc : IsCompact B) (hB : IsPreconnected B) (hBp : B ≠ univ) : A ∪ B ≠ univ := by
  intro he
  exact (h A B hAc hA hBc hB he).elim hAp hBp

/-- Sharing a composant is transitive in an indecomposable space. -/
theorem IndecomposableSpace.mem_composant_trans (h : IndecomposableSpace X) {x y z : X}
    (hxy : y ∈ composant x) (hyz : z ∈ composant y) : z ∈ composant x := by
  obtain ⟨A, hAc, hA, hAp, hx, hy⟩ := hxy
  obtain ⟨B, hBc, hB, hBp, hy', hz⟩ := hyz
  exact ⟨A ∪ B, hAc.union hBc, hA.union y hy hy' hB,
    h.union_ne_univ hAc hA hAp hBc hB hBp, Or.inl hx, Or.inr hz⟩

/-- Two composants that meet are equal. -/
theorem IndecomposableSpace.composant_eq_of_inter_nonempty (h : IndecomposableSpace X)
    {x y : X} (hxy : (composant x ∩ composant y).Nonempty) : composant x = composant y := by
  obtain ⟨z, hxz, hyz⟩ := hxy
  ext w
  constructor
  · intro hxw
    exact h.mem_composant_trans hyz (h.mem_composant_trans (mem_composant_symm hxz) hxw)
  · intro hyw
    exact h.mem_composant_trans hxz (h.mem_composant_trans (mem_composant_symm hyz) hyw)

/-- A component in a closed subset is closed, including the empty component convention. -/
theorem isClosed_connectedComponentIn_of_isClosed {F : Set X} (hF : IsClosed F) (x : X) :
    IsClosed (connectedComponentIn F x) := by
  by_cases hx : x ∈ F
  · apply closure_subset_iff_isClosed.mp
    exact isPreconnected_connectedComponentIn.closure.subset_connectedComponentIn
      (subset_closure (mem_connectedComponentIn hx))
      (closure_minimal (connectedComponentIn_subset F x) hF)
  · rw [connectedComponentIn_eq_empty hx]
    exact isClosed_empty

/-- Every composant of a nondegenerate compact connected Hausdorff space is dense. -/
theorem dense_composant [CompactSpace X] [T2Space X] [ConnectedSpace X] [Nontrivial X]
    (x : X) : Dense (composant x) := by
  apply dense_iff_inter_open.mpr
  intro U hU hUne
  by_cases hxU : x ∈ U
  · exact ⟨x, hxU, mem_composant_self x⟩
  obtain ⟨y, hy⟩ := hUne
  obtain ⟨F, hFy, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hy)
  let V := interior F
  have hyV : y ∈ V := mem_interior_iff_mem_nhds.mpr hFy
  have hVU : closure V ⊆ U := (closure_minimal interior_subset hFc).trans hFU
  have hxV : x ∉ V := fun hx ↦ hxU (hVU (subset_closure hx))
  obtain ⟨z, hzC, hzV⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ isOpen_interior ⟨y, trivial, hyV⟩
    (show x ∈ (univ : Set X) \ V from ⟨trivial, hxV⟩)
  let C := connectedComponentIn ((univ : Set X) \ V) x
  have hCc : IsCompact C :=
    (isClosed_connectedComponentIn_of_isClosed
      (isClosed_univ.inter isOpen_interior.isClosed_compl) x).isCompact
  have hCp : C ≠ univ := by
    intro he
    have hyC : y ∈ C := he ▸ mem_univ y
    exact (connectedComponentIn_subset _ x hyC).2 hyV
  exact ⟨z, hVU hzV, C, hCc, isPreconnected_connectedComponentIn, hCp,
    mem_connectedComponentIn ⟨trivial, hxV⟩, hzC⟩

variable [CompactSpace X] [T2Space X] [SecondCountableTopology X]

/-- The component used by a basis element in the compact composant exhaustion. -/
def composantPiece (x : X) (U : countableBasis X) : Set X :=
  connectedComponentIn (U.val)ᶜ x

omit [T2Space X] in
/-- Each composant-exhaustion piece is compact. -/
theorem isCompact_composantPiece (x : X) (U : countableBasis X) :
    IsCompact (composantPiece x U) :=
  (isClosed_connectedComponentIn_of_isClosed
    (isOpen_of_mem_countableBasis U.property).isClosed_compl x).isCompact

omit [CompactSpace X] [T2Space X] in
/-- No basis piece fills the space, since the basis element is nonempty. -/
theorem composantPiece_ne_univ (x : X) (U : countableBasis X) : composantPiece x U ≠ univ := by
  obtain ⟨u, hu⟩ := nonempty_of_mem_countableBasis U.property
  intro he
  have huc : u ∈ composantPiece x U := he ▸ mem_univ u
  exact connectedComponentIn_subset U.valᶜ x huc hu

/-- A composant is a countable union of proper compact connected sets. -/
theorem composant_eq_iUnion (x : X) : composant x = ⋃ U : countableBasis X, composantPiece x U := by
  ext y
  constructor
  · rintro ⟨K, hKc, hK, hKp, hxK, hyK⟩
    obtain ⟨z, hz⟩ := (ne_univ_iff_exists_notMem K).mp hKp
    obtain ⟨U, hU, hzU, hUK⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp
      (hKc.isClosed.isOpen_compl.mem_nhds hz)
    have hKU : K ⊆ Uᶜ := fun w hw hu ↦ hUK hu hw
    apply mem_iUnion.mpr
    exact ⟨⟨U, hU⟩, hK.subset_connectedComponentIn hxK hKU hyK⟩
  · intro hy
    obtain ⟨U, hyU⟩ := mem_iUnion.mp hy
    have hx : x ∈ U.valᶜ := by
      by_contra hx
      have hempty : composantPiece x U = ∅ := connectedComponentIn_eq_empty hx
      simp only [hempty, mem_empty_iff_false] at hyU
    exact ⟨composantPiece x U, isCompact_composantPiece x U, isPreconnected_connectedComponentIn,
      composantPiece_ne_univ x U, mem_connectedComponentIn hx, hyU⟩

/-- Every composant in a compact second-countable Hausdorff space is sigma compact. -/
theorem isSigmaCompact_composant (x : X) : IsSigmaCompact (composant x) := by
  rw [composant_eq_iUnion]
  exact isSigmaCompact_iUnion_of_isCompact _ (isCompact_composantPiece x)

/-- Each composant has a G-delta complement, giving its F-sigma description. -/
theorem isGδ_compl_composant (x : X) : IsGδ (composant x)ᶜ := by
  rw [composant_eq_iUnion, compl_iUnion]
  exact IsGδ.iInter fun U ↦ (isCompact_composantPiece x U).isClosed.isOpen_compl.isGδ

/-- In an indecomposable continuum each composant has empty interior. -/
theorem IndecomposableSpace.interior_composant_eq_empty [PreconnectedSpace X]
    (h : IndecomposableSpace X) (x : X) : interior (composant x) = ∅ := by
  rw [composant_eq_iUnion]
  apply interior_iUnion_of_isClosed
  · intro U
    exact (isCompact_composantPiece x U).isClosed
  · intro U
    exact h.isNowhereDense (isCompact_composantPiece x U) isPreconnected_connectedComponentIn
      (composantPiece_ne_univ x U)

/-- Every composant of a nonempty indecomposable continuum is proper. -/
theorem IndecomposableSpace.composant_ne_univ [ConnectedSpace X]
    (h : IndecomposableSpace X) (x : X) : composant x ≠ univ := by
  intro he
  have hi := h.interior_composant_eq_empty x
  rw [he, interior_univ] at hi
  exact Set.univ_nonempty.ne_empty hi

omit [SecondCountableTopology X] in
/-- Every path stays in the composant of its initial endpoint. -/
theorem IndecomposableSpace.path_mem_composant [PreconnectedSpace X] [Nontrivial X]
    (h : IndecomposableSpace X) {x y : X} (p : Path x y) : y ∈ composant x := by
  let : LocallyPathConnectedSpace unitInterval := (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  refine ⟨range p, isCompact_range p.continuous, (isConnected_range p.continuous).isPreconnected,
    ?_, ⟨0, p.source⟩, ⟨1, p.target⟩⟩
  intro he
  exact h.not_surjective_of_locallyConnected p.continuous (range_eq_univ.mp he)

/-- A nondegenerate compact second-countable indecomposable continuum is not path connected. -/
theorem IndecomposableSpace.not_pathPreconnectedSpace [ConnectedSpace X] [Nontrivial X]
    (h : IndecomposableSpace X) : ¬PathPreconnectedSpace X := by
  intro hp
  let x : X := Classical.choice inferInstance
  apply h.composant_ne_univ x
  apply eq_univ_of_forall
  intro y
  obtain ⟨p⟩ := PathPreconnectedSpace.joined x y
  exact h.path_mem_composant p

end TopologyByExample

end
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.HasClosedPoint
section _Consolidated_004

/-!
# Spaces with a closed point

A topological space has a closed point if some singleton `{x}` is closed. This auxiliary
property holds for every nonempty T₁ space, every nonempty compact T₀ space, and every
open extension or uniform/pathless cone, and passes through products, sums, closed
extensions, and closed-point wedges.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A space has a closed point if some singleton is closed. -/
class HasClosedPoint (X : Type*) [TopologicalSpace X] : Prop where
  /-- Existence of a closed singleton. -/
  exists_isClosed : ∃ x : X, IsClosed ({x} : Set X)

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Having a closed point implies nonemptiness. -/
theorem nonempty_of_hasClosedPoint [HasClosedPoint X] : Nonempty X :=
  let ⟨x, _⟩ := HasClosedPoint.exists_isClosed (X := X); ⟨x⟩

/-- A homeomorphism preserves having a closed point. -/
theorem Homeomorph.hasClosedPoint_iff (e : X ≃ₜ Y) :
    HasClosedPoint X ↔ HasClosedPoint Y := by
  constructor
  · rintro ⟨x, hx⟩
    refine ⟨e x, ?_⟩
    simpa only [image_singleton] using e.isClosedMap _ hx
  · rintro ⟨y, hy⟩
    refine ⟨e.symm y, ?_⟩
    simpa only [image_singleton] using e.symm.isClosedMap _ hy

/-- Every nonempty T₁ space has a closed point. -/
theorem hasClosedPoint_of_t1Space [T1Space X] [Nonempty X] : HasClosedPoint X :=
  ⟨Classical.arbitrary X, isClosed_singleton⟩

/-- Every nonempty compact T₀ space has a closed point (by Zorn's lemma on nonempty closed sets). -/
theorem hasClosedPoint_of_compactSpace_t0Space [CompactSpace X] [T0Space X] [Nonempty X] :
    HasClosedPoint X := by
  let S : Set (Set X) := {F | IsClosed F ∧ F.Nonempty}
  have hchain : ∀ c ⊆ S, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ lb ∈ S, ∀ a ∈ c, lb ⊆ a := by
    intro c hcS hch hne
    refine ⟨⋂₀ c, ⟨isClosed_sInter fun F hF ↦ (hcS hF).1, ?_⟩, fun a ha ↦ sInter_subset_of_mem ha⟩
    have : Nonempty c := hne.to_subtype
    have hdir : DirectedOn (· ⊇ ·) c := fun A hA B hB ↦ by
      rcases hch.total hA hB with hAB | hBA
      · exact ⟨A, hA, Subset.rfl, hAB⟩
      · exact ⟨B, hB, hBA, Subset.rfl⟩
    exact IsCompact.nonempty_sInter_of_directed_nonempty_isCompact_isClosed
      hdir (fun F hF ↦ (hcS hF).2) (fun F hF ↦ (hcS hF).1.isCompact)
      (fun F hF ↦ (hcS hF).1)
  obtain ⟨M, -, hMS, hmin⟩ := zorn_superset_nonempty S
    (fun c hcS hch hne ↦ hchain c hcS hch hne) univ ⟨isClosed_univ, univ_nonempty⟩
  obtain ⟨x, hxM⟩ := hMS.2
  refine ⟨x, ?_⟩
  have hcl_sub : closure ({x} : Set X) ⊆ M :=
    closure_minimal (singleton_subset_iff.mpr hxM) hMS.1
  have hcl_eq : closure ({x} : Set X) = M :=
    Subset.antisymm hcl_sub (hmin ⟨isClosed_closure, ⟨x, subset_closure rfl⟩⟩ hcl_sub)
  have hsing : M = {x} := by
    apply Subset.antisymm _ (singleton_subset_iff.mpr hxM)
    intro y hyM
    have hy_cl_sub : closure ({y} : Set X) ⊆ M :=
      closure_minimal (singleton_subset_iff.mpr hyM) hMS.1
    have hy_cl_eq : closure ({y} : Set X) = M :=
      Subset.antisymm hy_cl_sub (hmin ⟨isClosed_closure, ⟨y, subset_closure rfl⟩⟩ hy_cl_sub)
    have hxy : x ⤳ y := specializes_iff_mem_closure.mpr (hcl_eq.symm ▸ hyM)
    have hyx : y ⤳ x := specializes_iff_mem_closure.mpr (hy_cl_eq.symm ▸ hxM)
    exact (hyx.antisymm hxy).eq
  exact hsing ▸ hMS.1

/-- The open extension always has a closed point (the adjoined point). -/
theorem hasClosedPoint_openExtension : HasClosedPoint (OpenExtension X) :=
  ⟨OpenExtension.point, OpenExtension.isClosed_singleton_point⟩

/-- The closed extension preserves having a closed point. -/
theorem hasClosedPoint_closedExtension [HasClosedPoint X] :
    HasClosedPoint (ClosedExtension X) := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨ClosedExtension.some x, ?_⟩
  simpa only [image_singleton] using
    ClosedExtension.isClosedEmbedding_some.isClosedMap _ hx

/-- The uniform-height cone always has a closed point (the apex). -/
theorem hasClosedPoint_uniformCone : HasClosedPoint (UniformCone X) :=
  ⟨UniformCone.apex, UniformCone.isClosed_singleton_apex⟩

/-- The pathless cone always has a closed point (the apex). -/
theorem hasClosedPoint_pathlessCone : HasClosedPoint (PathlessCone X) :=
  ⟨PathlessCone.apex, PathlessCone.isClosed_singleton_apex⟩

/-- The product of two spaces with closed points has a closed point. -/
theorem hasClosedPoint_prod [HasClosedPoint X] [HasClosedPoint Y] :
    HasClosedPoint (X × Y) := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine ⟨(x, y), ?_⟩
  simpa only [singleton_prod_singleton] using hx.prod hy

/-- The disjoint sum has a closed point if the left summand does. -/
theorem hasClosedPoint_sum_left [HasClosedPoint X] : HasClosedPoint (X ⊕ Y) := by
  obtain ⟨x, hx⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨Sum.inl x, ?_⟩
  simpa only [image_singleton] using IsClosedEmbedding.inl.isClosedMap _ hx

/-- The disjoint sum has a closed point if the right summand does. -/
theorem hasClosedPoint_sum_right [HasClosedPoint Y] : HasClosedPoint (X ⊕ Y) := by
  obtain ⟨y, hy⟩ := HasClosedPoint.exists_isClosed (X := Y)
  refine ⟨Sum.inr y, ?_⟩
  simpa only [image_singleton] using IsClosedEmbedding.inr.isClosedMap _ hy

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.AuxiliaryStudyTheorems
section _Consolidated_005

/-!
# Auxiliary study theorems for ultraconnected spaces with a closed point

* `TopologyByExample.compactSpace_of_ultraconnectedSpace_of_hasClosedPoint`: every ultraconnected
  space that has a closed point is compact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every ultraconnected space with a closed point is compact. -/
theorem compactSpace_of_ultraconnectedSpace_of_hasClosedPoint
    [UltraconnectedSpace X] [HasClosedPoint X] : CompactSpace X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine ⟨isCompact_iff_finite_subcover.mpr fun U hUo hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_univ p))
  refine ⟨{i₀}, fun x _ ↦ ?_⟩
  simp only [Finset.mem_singleton, iUnion_iUnion_eq_left]
  by_contra hx
  obtain ⟨z, hzp, hzx⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  rw [hp.closure_eq, mem_singleton_iff] at hzp
  have hsub : closure ({x} : Set X) ⊆ (U i₀)ᶜ :=
    closure_minimal (singleton_subset_iff.mpr hx) (hUo i₀).isClosed_compl
  exact hsub (hzp ▸ hzx) hi₀

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.ExtensionHSpace
section _Consolidated_006

/-!
# H-space structures from extreme points in the specialization order

A point comparable in the same direction with every other point gives
a pointed contraction. The constant multiplication at that point therefore
admits a homotopy unit. This applies to both one-point extension operators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set ContinuousMap
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A pointed contraction gives an H-space with constant multiplication. -/
theorem admitsHSpace_of_pointed_contraction (e : X)
    (H : (ContinuousMap.const X e).HomotopyRel (ContinuousMap.id X) {e}) :
    AdmitsHSpaceStructure X :=
  ⟨⟨{ hmul := ContinuousMap.const (X × X) e
      e := e
      hmul_e_e := rfl
      eHmul := H
      hmulE := H }⟩⟩

/-- A common specialization point can serve as the homotopy unit. -/
theorem admitsHSpace_of_specializes (e : X) (h : ∀ x, x ⤳ e) :
    AdmitsHSpaceStructure X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact admitsHSpace_of_pointed_contraction e {
    toFun := S.piecewise (fun _ ↦ e) Prod.snd
    continuous_toFun := hs.continuous_piecewise_of_specializes continuous_const continuous_snd
      (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise] }

/-- A dense singleton can serve as the homotopy unit. -/
theorem admitsHSpace_of_generic_point (e : X) (h : ∀ x, e ⤳ x) :
    AdmitsHSpaceStructure X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact admitsHSpace_of_pointed_contraction e {
    toFun := S.piecewise Prod.snd (fun _ ↦ e)
    continuous_toFun := hs.continuous_piecewise_of_specializes continuous_snd continuous_const
      (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise] }

/-- Every open extension admits an H-space structure. -/
theorem openExtension_admitsHSpace : AdmitsHSpaceStructure (OpenExtension X) :=
  admitsHSpace_of_specializes OpenExtension.point OpenExtension.specializes_point

/-- Every closed extension admits an H-space structure. -/
theorem closedExtension_admitsHSpace : AdmitsHSpaceStructure (ClosedExtension X) :=
  admitsHSpace_of_generic_point ClosedExtension.point ClosedExtension.point_specializes

/-- In a sober hyperconnected space the generic point is a homotopy unit. -/
theorem sober_preirreducible_admitsHSpace [Nonempty X] [SoberSpace X]
    [PreirreducibleSpace X] : AdmitsHSpaceStructure X := by
  have h : IsIrreducible (univ : Set X) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  refine admitsHSpace_of_generic_point h.genericPoint fun x ↦ ?_
  rw [specializes_iff_mem_closure, h.isGenericPoint_genericPoint isClosed_univ]
  exact mem_univ x

/-- A closed point in an ultraconnected space is a homotopy unit. -/
theorem ultraconnected_hasClosedPoint_admitsHSpace [UltraconnectedSpace X]
    [HasClosedPoint X] : AdmitsHSpaceStructure X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine admitsHSpace_of_specializes p fun x ↦ specializes_iff_mem_closure.mpr ?_
  obtain ⟨z, hz, hx⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  rw [hp.closure_eq, mem_singleton_iff] at hz
  exact hz ▸ hx

end TopologyByExample

end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.FiniteT0
section _Consolidated_007

/-!
# Finite T₀ spaces and their specialization orders

A finite T₀ topology is the upper set topology of its specialization order.
The bridge turns checks on open and closed sets, continuous maps, and separation into checks
on the underlying finite partial order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.FiniteT0

/-- Every Alexandrov T₀ topology is the upper set topology for its specialization order.
Finite spaces supply the Alexandrov hypothesis automatically. -/
theorem isUpperSet_specializationOrder (X : Type*) [t : TopologicalSpace X] [T0Space X]
    [AlexandrovDiscrete X] : @Topology.IsUpperSet X t (specializationOrder X).toPreorder := by
  let _ := specializationOrder X
  refine ⟨TopologicalSpace.ext (funext fun s ↦ propext ?_)⟩
  exact isOpen_iff_forall_specializes.trans (by
    change (∀ x y : X, x ⤳ y → y ∈ s → x ∈ s) ↔ IsUpperSet s
    exact ⟨fun h a b hab ha ↦ h b a hab ha, fun h x y hxy hy ↦ h hxy hy⟩)

section UpperSet

variable {X : Type*} [PartialOrder X] [TopologicalSpace X] [Topology.IsUpperSet X]

/-- A closed singleton in the upper set topology is a minimal element, and conversely. -/
theorem isClosed_singleton_iff_isMin (x : X) : IsClosed ({x} : Set X) ↔ IsMin x := by
  rw [Topology.IsUpperSet.isClosed_iff_isLower]
  constructor
  · intro h y hy
    have heq : y = x := mem_singleton_iff.1 (h hy (mem_singleton x))
    exact heq.symm.le
  · intro h a b hab hb
    obtain rfl := mem_singleton_iff.1 hb
    exact mem_singleton_iff.2 (hab.antisymm (h hab))

/-- An open singleton in the upper set topology is a maximal element, and conversely. -/
theorem isOpen_singleton_iff_isMax (x : X) : IsOpen ({x} : Set X) ↔ IsMax x := by
  rw [Topology.IsUpperSet.isOpen_iff_isUpperSet]
  constructor
  · intro h y hy
    have heq : y = x := mem_singleton_iff.1 (h hy (mem_singleton x))
    exact heq.le
  · intro h a b hab ha
    subst a
    exact mem_singleton_iff.2 ((h hab).antisymm hab)

/-- In the upper set topology the original order determines whether the space is discrete. -/
theorem discreteTopology_iff_le_eq : DiscreteTopology X ↔ ∀ a b : X, a ≤ b → a = b := by
  rw [discreteTopology_iff_isOpen_singleton]
  constructor
  · intro h a b hab
    exact hab.antisymm (isOpen_singleton_iff_isMax a |>.1 (h a) hab)
  · intro h a
    exact (isOpen_singleton_iff_isMax a).2 fun _ hab ↦ (h _ _ hab).symm.le

omit [TopologicalSpace X] [Topology.IsUpperSet X] in
private theorem exists_isMin_le [Finite X] (x : X) : ∃ m, IsMin m ∧ m ≤ x := by
  obtain ⟨m, hxm, hm⟩ := Finite.exists_le_maximal (α := Xᵒᵈ)
    (p := fun _ ↦ True) (a := OrderDual.toDual x) trivial
  exact ⟨OrderDual.ofDual m, fun _ hy ↦ hm.2 trivial hy, hxm⟩

/-- Distinct minimal elements cannot have a common upper bound in a normal finite poset.
Conversely, this uniqueness condition suffices to separate disjoint closed sets. -/
theorem normalSpace_iff_unique_minimum_below [Finite X] :
    NormalSpace X ↔ ∀ x a b : X, IsMin a → IsMin b → a ≤ x → b ≤ x → a = b := by
  constructor
  · intro h x a b ha hb hax hbx
    by_contra hab
    have hdisj : Disjoint ({a} : Set X) {b} := by
      simpa using hab
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
      h.normal _ _ ((isClosed_singleton_iff_isMin a).2 ha)
        ((isClosed_singleton_iff_isMin b).2 hb) hdisj
    exact Set.disjoint_left.1 hUV
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hax (haU (mem_singleton a)))
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hbx (hbV (mem_singleton b)))
  · intro h
    refine ⟨fun s t hs ht hst ↦ ?_⟩
    refine ⟨↑(upperClosure s), ↑(upperClosure t), ?_, ?_, subset_upperClosure,
      subset_upperClosure, Set.disjoint_left.2 ?_⟩
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure s).upper
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure t).upper
    · intro x hx₁ hx₂
      obtain ⟨a, ha, hax⟩ := mem_upperClosure.1 hx₁
      obtain ⟨b, hb, hbx⟩ := mem_upperClosure.1 hx₂
      obtain ⟨a₀, ha₀, ha₀a⟩ := exists_isMin_le a
      obtain ⟨b₀, hb₀, hb₀b⟩ := exists_isMin_le b
      have heq : a₀ = b₀ := h x a₀ b₀ ha₀ hb₀ (ha₀a.trans hax) (hb₀b.trans hbx)
      exact Set.disjoint_left.1 hst
        (Topology.IsUpperSet.isClosed_iff_isLower.1 hs ha₀a ha)
        (heq ▸ (Topology.IsUpperSet.isClosed_iff_isLower.1 ht hb₀b hb))

/-- Two disjoint closed sets in a normal finite poset are separated by clopen sets. -/
theorem exists_isClopen_separating [Finite X] [NormalSpace X] {s t : Set X}
    (hs : IsClosed s) (ht : IsClosed t) (hst : Disjoint s t) :
    ∃ U : Set X, IsClopen U ∧ s ⊆ U ∧ Disjoint U t := by
  let U : Set X := {x | ∃ m, IsMin m ∧ m ∈ s ∧ m ≤ x}
  refine ⟨U, ⟨?_, ?_⟩, ?_, ?_⟩
  · refine Topology.IsUpperSet.isClosed_iff_isLower.2 fun y x hxy ⟨m, hm, hms, hmy⟩ ↦ ?_
    obtain ⟨n, hn, hnx⟩ := exists_isMin_le x
    have hmn := normalSpace_iff_unique_minimum_below.1 ‹_› y m n hm hn hmy (hnx.trans hxy)
    exact ⟨m, hm, hms, hmn ▸ hnx⟩
  · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2
      fun _ _ hxy ⟨m, hm, hms, hmx⟩ ↦ ⟨m, hm, hms, hmx.trans hxy⟩
  · intro x hx
    obtain ⟨m, hm, hmx⟩ := exists_isMin_le x
    exact ⟨m, hm, Topology.IsUpperSet.isClosed_iff_isLower.1 hs hmx hx, hmx⟩
  · exact Set.disjoint_left.2 fun x ⟨m, _, hms, hmx⟩ hxt ↦
      Set.disjoint_left.1 hst hms (Topology.IsUpperSet.isClosed_iff_isLower.1 ht hmx hxt)

/-- Complete normality of a poset with the upper set topology means that the points
below any given point are linearly ordered. -/
theorem completelyNormalSpace_iff_comparable_below :
    CompletelyNormalSpace X ↔ ∀ x a b : X, a ≤ x → b ≤ x → a ≤ b ∨ b ≤ a := by
  constructor
  · intro h x a b hax hbx
    by_contra! hab
    have h₁ : Disjoint (closure ({a} : Set X)) {b} := by
      rw [Topology.IsUpperSet.closure_singleton]
      exact Set.disjoint_left.2 fun y hy hyb ↦ hab.2 (mem_singleton_iff.1 hyb ▸ hy)
    have h₂ : Disjoint ({a} : Set X) (closure {b}) := by
      rw [Topology.IsUpperSet.closure_singleton]
      exact Set.disjoint_left.2 fun y hya hy ↦ hab.1 (mem_singleton_iff.1 hya ▸ hy)
    obtain ⟨U, V, hU, hV, haU, hbV, hUV⟩ :=
      separatedNhds_iff_disjoint.2 (h.completely_normal h₁ h₂)
    exact Set.disjoint_left.1 hUV
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hax (haU (mem_singleton a)))
      (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hbx (hbV (mem_singleton b)))
  · refine fun h ↦ ⟨fun {s t} h₁ h₂ ↦ separatedNhds_iff_disjoint.1 ?_⟩
    refine ⟨↑(upperClosure s), ↑(upperClosure t), ?_, ?_, subset_upperClosure,
      subset_upperClosure, Set.disjoint_left.2 ?_⟩
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure s).upper
    · exact Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (upperClosure t).upper
    · intro x hx₁ hx₂
      obtain ⟨a, ha, hax⟩ := mem_upperClosure.1 hx₁
      obtain ⟨b, hb, hbx⟩ := mem_upperClosure.1 hx₂
      rcases h x a b hax hbx with hab | hba
      · apply Set.disjoint_left.1 h₂ ha
        rw [Topology.IsUpperSet.closure_eq_lowerClosure]
        exact mem_lowerClosure.2 ⟨b, hb, hab⟩
      · apply Set.disjoint_left.1 h₁ _ hb
        rw [Topology.IsUpperSet.closure_eq_lowerClosure]
        exact mem_lowerClosure.2 ⟨a, ha, hba⟩

/-- Extremal disconnectedness of a finite poset is the dual condition to normality:
each point lies below a unique maximal element. -/
theorem extremallyDisconnected_iff_unique_maximum_above [Finite X] :
    ExtremallyDisconnected X ↔ ∀ x a b : X, IsMax a → IsMax b → x ≤ a → x ≤ b → a = b := by
  constructor
  · intro h x a b ha hb hxa hxb
    have hopen := h.open_closure {a} ((isOpen_singleton_iff_isMax a).2 ha)
    rw [Topology.IsUpperSet.closure_singleton] at hopen
    have hba : b ≤ a := Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hopen hxb hxa
    exact (hb hba).antisymm hba
  · intro h
    refine ⟨fun U hU ↦ ?_⟩
    rw [Topology.IsUpperSet.closure_eq_lowerClosure]
    refine Topology.IsUpperSet.isOpen_iff_isUpperSet.2 fun x y hxy hx ↦ ?_
    obtain ⟨a, ha, hxa⟩ := mem_lowerClosure.1 hx
    obtain ⟨m, ham, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := a) trivial
    obtain ⟨n, hyn, hn⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := y) trivial
    have heq := h x m n (fun _ hy ↦ hm.2 trivial hy) (fun _ hy ↦ hn.2 trivial hy)
      (hxa.trans ham) (hxy.trans hyn)
    exact mem_lowerClosure.2 ⟨n, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU (heq ▸ ham) ha,
      hyn⟩

/-- The upper set topology is preconnected exactly when each pair of points is joined
by a zigzag in the partial order. -/
theorem preconnectedSpace_iff_comparability :
    PreconnectedSpace X ↔ ∀ x y : X, Relation.EqvGen (· ≤ ·) x y := by
  rw [preconnectedSpace_iff_clopen]
  constructor
  · intro h x y
    let C : Set X := {z | Relation.EqvGen (· ≤ ·) x z}
    have hC : IsClopen C := ⟨Topology.IsUpperSet.isClosed_iff_isLower.2
        (fun _ _ hab hz ↦ Relation.EqvGen.trans _ _ _ hz
          (Relation.EqvGen.symm _ _ (Relation.EqvGen.rel _ _ hab))),
      Topology.IsUpperSet.isOpen_iff_isUpperSet.2
        (fun _ _ hab hz ↦ Relation.EqvGen.trans _ _ _ hz (Relation.EqvGen.rel _ _ hab))⟩
    have hx : x ∈ C := Relation.EqvGen.refl x
    rcases h C hC with he | hu
    · rw [he] at hx
      exact hx.elim
    · have hy : y ∈ C := hu.symm ▸ mem_univ _
      exact hy
  · intro h s hs
    obtain rfl | ⟨x, hx⟩ := s.eq_empty_or_nonempty
    · exact Or.inl rfl
    · refine Or.inr (eq_univ_iff_forall.2 fun y ↦ ?_)
      have hreach : ∀ {a b : X}, Relation.EqvGen (· ≤ ·) a b → (a ∈ s ↔ b ∈ s) := by
        intro a b hab
        induction hab with
        | rel a b hle =>
          exact ⟨Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hs.isOpen hle,
            Topology.IsUpperSet.isClosed_iff_isLower.1 hs.isClosed hle⟩
        | refl => rfl
        | symm _ _ _ ih => exact ih.symm
        | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂
      exact (hreach (h x y)).1 hx

/-- Connectedness and path connectedness agree in the upper set topology, including the empty
space under the convention that both unbundled properties hold there. -/
theorem pathPreconnectedSpace_iff_preconnectedSpace :
    PathPreconnectedSpace X ↔ PreconnectedSpace X := by
  refine ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ ⟨fun x y ↦ ?_⟩⟩
  have hz := preconnectedSpace_iff_comparability.1 h x y
  induction hz with
  | rel a b hle =>
    have hab : b ⤳ a := Topology.IsUpperSet.specializes_iff_le.2 hle
    exact (hab.joinedIn (F := univ) (mem_univ _) (mem_univ _)).joined.symm
  | refl => exact Joined.refl _
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih₁ ih₂ => exact ih₁.trans ih₂

/-- A poset with its upper set topology is hereditarily connected exactly when all
points are comparable. -/
theorem hereditarilyConnectedSpace_iff_comparable :
    HereditarilyConnectedSpace X ↔ ∀ a b : X, a ≤ b ∨ b ≤ a := by
  constructor
  · intro h a b
    let _ := h
    rcases HereditarilyConnectedSpace.specializes_or_specializes a b with hab | hba
    · exact Or.inr (Topology.IsUpperSet.specializes_iff_le.1 hab)
    · exact Or.inl (Topology.IsUpperSet.specializes_iff_le.1 hba)
  · refine fun h ↦ hereditarilyConnectedSpace_iff_isChain_isOpen.2 ?_
    intro U hU V hV _
    by_contra! hUV
    obtain ⟨u, hu, huv⟩ := not_subset.1 hUV.1
    obtain ⟨v, hv, hvu⟩ := not_subset.1 hUV.2
    rcases h u v with huv' | hvu'
    · exact hvu (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU huv' hu)
    · exact huv (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hvu' hv)

/-- A finite upper set topology is hyperconnected exactly when it has at most one maximal
element. The empty poset satisfies both conditions. -/
theorem preirreducibleSpace_iff_maxima_subsingleton [Finite X] :
    PreirreducibleSpace X ↔ {x : X | IsMax x}.Subsingleton := by
  constructor
  · intro h a ha b hb
    let _ := h
    obtain ⟨x, hx₁, hx₂⟩ := nonempty_preirreducible_inter
      ((isOpen_singleton_iff_isMax a).2 ha) ((isOpen_singleton_iff_isMax b).2 hb)
      (singleton_nonempty a) (singleton_nonempty b)
    exact (mem_singleton_iff.1 hx₁).symm.trans (mem_singleton_iff.1 hx₂)
  · refine fun h ↦ PreirreducibleSpace.of_forall_nonempty_inter
      (fun {_ _} hU hV ⟨u, hu⟩ ⟨v, hv⟩ ↦ ?_)
    obtain ⟨m, hum, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := u) trivial
    obtain ⟨n, hvn, hn⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := v) trivial
    have hmn : m = n := h (fun _ hz ↦ hm.2 trivial hz) (fun _ hz ↦ hn.2 trivial hz)
    exact ⟨m, Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hum hu,
      hmn.symm ▸ (Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hV hvn hv)⟩

/-- A finite upper set topology is ultraconnected exactly when it has at most one minimal
element. The empty poset satisfies both conditions. -/
theorem ultraconnectedSpace_iff_minima_subsingleton [Finite X] :
    UltraconnectedSpace X ↔ {x : X | IsMin x}.Subsingleton := by
  constructor
  · intro h a ha b hb
    have hne := h.closure_inter_closure_nonempty a b
    rw [((isClosed_singleton_iff_isMin a).2 ha).closure_eq,
      ((isClosed_singleton_iff_isMin b).2 hb).closure_eq] at hne
    obtain ⟨x, hx₁, hx₂⟩ := hne
    exact (mem_singleton_iff.1 hx₁).symm.trans (mem_singleton_iff.1 hx₂)
  · refine fun h ↦ ⟨fun x y ↦ ?_⟩
    rw [Topology.IsUpperSet.closure_singleton, Topology.IsUpperSet.closure_singleton]
    obtain ⟨m, hm, hmx⟩ := exists_isMin_le x
    obtain ⟨n, hn, hny⟩ := exists_isMin_le y
    have hmn : m = n := h hm hn
    exact ⟨m, hmx, hmn.symm ▸ hny⟩

/-- In a finite upper set topology, normality supplies empty partitions between any
pair of disjoint closed sets. -/
theorem weaklyInfiniteDimensionalSpace_iff_normalSpace [Finite X] :
    WeaklyInfiniteDimensionalSpace X ↔ NormalSpace X := by
  constructor
  · refine fun h ↦ ⟨fun s t hs ht hst ↦ ?_⟩
    obtain ⟨L, hL, _⟩ := h.out (fun _ ↦ s) (fun _ ↦ t) (fun _ ↦ ⟨hs, ht, hst⟩)
    obtain ⟨_, U, V, hU, hV, hd, hsU, htV, _⟩ := hL 0
    exact ⟨U, V, hU, hV, hsU, htV, hd⟩
  · intro h
    let _ := h
    refine ⟨fun A B hAB ↦ ⟨fun _ ↦ ∅, ?_,
      eq_empty_iff_forall_notMem.2 fun _ hx ↦ (mem_iInter.1 hx) 0⟩⟩
    intro n
    obtain ⟨U, hU, hAU, hUB⟩ :=
      exists_isClopen_separating (hAB n).1 (hAB n).2.1 (hAB n).2.2
    exact ⟨isClosed_empty, U, Uᶜ, hU.isOpen, hU.isClosed.isOpen_compl, disjoint_compl_right,
      hAU, fun _ hx hxU ↦ Set.disjoint_left.1 hUB hxU hx, by simp⟩

/-- A poset with the upper set topology is semiregular exactly when all its principal
upper sets are regular open. -/
theorem semiregularSpace_iff_isRegularOpen_Ici :
    SemiregularSpace X ↔ ∀ x : X, IsRegularOpen (Ici x) := by
  constructor
  · intro h x
    obtain ⟨V, hV, hxV, hsub⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
      (mem_Ici.2 le_rfl) (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x))
    have heq : V = Ici x := subset_antisymm hsub fun _ hy ↦
      Topology.IsUpperSet.isOpen_iff_isUpperSet.1 ((show IsRegularOpen V from hV).isOpen) hy hxV
    exact heq ▸ hV
  · intro h
    refine ⟨isTopologicalBasis_of_isOpen_of_nhds
      (fun U hU ↦ (show IsRegularOpen U from hU).isOpen) ?_⟩
    exact fun x U hx hU ↦ ⟨Ici x, h x, mem_Ici.2 le_rfl,
      fun _ hxy ↦ Topology.IsUpperSet.isOpen_iff_isUpperSet.1 hU hxy hx⟩

/-- Order test for semiregularity. If every element above `y` has a common upper bound
with `x`, then `x ≤ y`. -/
theorem semiregularSpace_iff_common_upper_bounds :
    SemiregularSpace X ↔
      ∀ x y : X, (∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w) → x ≤ y := by
  rw [semiregularSpace_iff_isRegularOpen_Ici]
  have hmem (x y : X) : y ∈ interior (closure (Ici x)) ↔
      ∀ z, y ≤ z → ∃ w, x ≤ w ∧ z ≤ w := by
    rw [mem_interior_iff_mem_nhds, Topology.IsUpperSet.nhds_eq_principal_Ici, Filter.mem_principal,
      Topology.IsUpperSet.closure_eq_lowerClosure]
    exact ⟨fun h z hz ↦ mem_lowerClosure.1 (h hz), fun h z hz ↦ mem_lowerClosure.2 (h z hz)⟩
  constructor
  · intro h x y hy
    have hin := (hmem x y).2 hy
    rwa [h x] at hin
  · refine fun h x ↦ subset_antisymm (fun y hy ↦ h x y ((hmem x y).1 hy)) ?_
    exact (Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x)).subset_interior_iff.2
      subset_closure

end UpperSet

section Topological

variable {X : Type*} [TopologicalSpace X] [T0Space X]

/-- An indiscrete T₀ space has at most one point. -/
theorem indiscreteTopology_iff_subsingleton : IndiscreteTopology X ↔ Subsingleton X := by
  constructor
  · intro h
    let _ := h
    refine ⟨fun a b ↦ Inseparable.eq (inseparable_iff_forall_isOpen.2 fun s hs ↦ ?_)⟩
    rcases (IndiscreteTopology.isOpen_iff s).1 hs with rfl | rfl
    · simp
    · simp
  · intro h
    let _ := h
    infer_instance

variable [Finite X]

/-- A finite T₀ space has a closed point exactly when it is nonempty. -/
theorem hasClosedPoint_iff_nonempty : HasClosedPoint X ↔ Nonempty X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun ⟨⟨x, _⟩⟩ ↦ ⟨x⟩, fun ⟨x⟩ ↦ ?_⟩
  obtain ⟨m, hm, _⟩ := exists_isMin_le x
  exact ⟨⟨m, (isClosed_singleton_iff_isMin m).2 hm⟩⟩

/-- A finite T₀ space has an isolated point exactly when it is nonempty. -/
theorem hasIsolatedPoint_iff_nonempty : HasIsolatedPoint X ↔ Nonempty X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun ⟨⟨x, _⟩⟩ ↦ ⟨x⟩, fun ⟨x⟩ ↦ ?_⟩
  obtain ⟨m, _, hm⟩ := Finite.exists_le_maximal (p := fun _ : X ↦ True) (a := x) trivial
  exact ⟨⟨m, (isOpen_singleton_iff_isMax m).2 fun _ hy ↦ hm.2 trivial hy⟩⟩

omit [T0Space X] in
/-- For a finite space, discreteness and the T₁ property are equivalent. -/
theorem discreteTopology_iff_t1Space : DiscreteTopology X ↔ T1Space X :=
  ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ let _ := h; inferInstance⟩

/-- A homogeneous finite T₀ space is discrete, and every discrete space is homogeneous. -/
theorem homogeneousSpace_iff_discreteTopology : HomogeneousSpace X ↔ DiscreteTopology X := by
  classical
  exact ⟨fun h ↦ let _ := h; HomeoGroups.finite_t0_homogeneous_discrete,
    fun h ↦ let _ := h; ⟨fun x y ↦ ⟨HomeoGroups.discreteHomeomorph (Equiv.swap x y),
      Equiv.swap_apply_left x y⟩⟩⟩

/-- A strongly two-homogeneous finite T₀ space is discrete. -/
theorem stronglyTwoHomogeneousSpace_iff_discreteTopology :
    StronglyTwoHomogeneousSpace X ↔ DiscreteTopology X := by
  refine ⟨fun h ↦ ?_, fun h ↦ let _ := h; HomeoGroups.discrete_stronglyTwoHomogeneous⟩
  let _ := h
  let _ := HomeoGroups.stronglyTwoHomogeneous_bihomogeneous (X := X)
  exact homogeneousSpace_iff_discreteTopology.1 ⟨fun x y ↦ by
    obtain ⟨f, hxy, _⟩ := BihomogeneousSpace.out x y
    exact ⟨f, hxy⟩⟩

omit [T0Space X] in
/-- Normality and full T₄ coincide on finite spaces. -/
theorem fullyT4Space_iff_normalSpace : FullyT4Space X ↔ NormalSpace X :=
  ⟨fun h ↦ let _ := h; inferInstance, fun h ↦ let _ := h;
    fullyT4Space_of_normalSpace_of_paracompactSpace⟩

/-- The intersection of the smallest open and closed sets containing a point in an Alexandrov
T₀ space is its singleton. -/
theorem tdSpace : TDSpace X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  refine ⟨fun x ↦ ⟨Ici x, Iic x, Topology.IsUpperSet.isOpen_iff_isUpperSet.2 (IsUpperSet.Ici x),
    Topology.IsUpperSet.isClosed_iff_isLower.2 (IsLowerSet.Iic x), ?_⟩⟩
  ext y
  constructor
  · intro hy
    obtain rfl := mem_singleton_iff.1 hy
    exact ⟨mem_Ici.2 le_rfl, mem_Iic.2 le_rfl⟩
  · exact fun ⟨h₁, h₂⟩ ↦ mem_singleton_iff.2 (h₂.antisymm h₁)

/-- Every finite T₀ space is scattered. -/
theorem scatteredSpace : ScatteredSpace X := by
  let _ := specializationOrder X
  let _ := isUpperSet_specializationOrder X
  exact Topology.IsUpperSet.scatteredSpace

end Topological

end TopologyByExample.FiniteT0

end

end _Consolidated_007

-- Source: TopologyByExample.Theorems.HereditarilyDecomposable
section _Consolidated_008

/-!
# Hereditary decomposability of sine resolutions

Compact monotone images of indecomposable spaces are indecomposable.
Applying this to every subcontinuum shows that a radial sine resolution
preserves hereditary decomposability: an indecomposable subcontinuum projects
to a point, then injects into the real height coordinate and is degenerate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- Every indecomposable subcontinuum is degenerate. -/
def HereditarilyDecomposableSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S → IndecomposableSpace S → S.Subsingleton

/-- A compact monotone surjection preserves indecomposability. -/
theorem IndecomposableSpace.of_surjective_monotone
    {X Y : Type*} [TopologicalSpace X] [CompactSpace X] [TopologicalSpace Y] [T2Space Y]
    (hX : IndecomposableSpace X) {f : X → Y} (hf : Continuous f)
    (hs : Function.Surjective f) (hconn : HasConnectedFibers f) : IndecomposableSpace Y := by
  intro A B hAc hA hBc hB hcover
  have hpreA := isPreconnected_preimage_of_connectedFibers hf.isClosedMap hconn hA
    (by simp [range_eq_univ.mpr hs])
  have hpreB := isPreconnected_preimage_of_connectedFibers hf.isClosedMap hconn hB
    (by simp [range_eq_univ.mpr hs])
  have hprecover : (f ⁻¹' A) ∪ (f ⁻¹' B) = univ := by
    rw [← preimage_union, hcover, preimage_univ]
  rcases hX _ _ (hAc.isClosed.preimage hf).isCompact hpreA
      (hBc.isClosed.preimage hf).isCompact hpreB hprecover with h | h
  · left
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact show x ∈ f ⁻¹' A from h.symm ▸ mem_univ x
  · right
    apply eq_univ_of_forall
    intro y
    obtain ⟨x, rfl⟩ := hs y
    exact show x ∈ f ⁻¹' B from h.symm ▸ mem_univ x

/-- An indecomposable compact connected space that injects into the line is degenerate. -/
theorem IndecomposableSpace.subsingleton_of_injective_real
    {X : Type*} [TopologicalSpace X] [CompactSpace X] [PreconnectedSpace X] [T2Space X]
    (hX : IndecomposableSpace X) {f : X → ℝ} (hf : Continuous f)
    (hinj : Function.Injective f) : Subsingleton X := by
  by_contra h
  let : Nontrivial X := not_subsingleton_iff_nontrivial.mp h
  let : ConnectedSpace X := ⟨inferInstance⟩
  obtain ⟨e⟩ := exists_homeomorph_unitInterval_of_injective_real hf hinj
  let : LocallyPathConnectedSpace unitInterval :=
    (convex_Icc (0 : ℝ) 1).locallyPathConnectedSpace
  exact hX.not_surjective_of_locallyConnected e.symm.continuous e.symm.surjective

/-- A space continuously injected into the real line is hereditarily decomposable. -/
theorem hereditarilyDecomposableSpace_of_injective_real
    {X : Type*} [TopologicalSpace X] [T2Space X] {f : X → ℝ}
    (hf : Continuous f) (hinj : Function.Injective f) : HereditarilyDecomposableSpace X := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  have hsub := hI.subsingleton_of_injective_real (hf.comp continuous_subtypeVal)
    (hinj.comp Subtype.val_injective)
  intro x hx y hy
  exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨x, hx⟩ ⟨y, hy⟩)

/-- The real line is hereditarily decomposable. -/
theorem hereditarilyDecomposableSpace_real : HereditarilyDecomposableSpace ℝ :=
  hereditarilyDecomposableSpace_of_injective_real continuous_id Function.injective_id

namespace SineInsertion

variable {X : Type*} [MetricSpace X]

/-- A radial sine point resolution preserves hereditary decomposability. -/
theorem hereditarilyDecomposableSpace_resolution (hX : HereditarilyDecomposableSpace X)
    (p : X) : HereditarilyDecomposableSpace (Resolution p) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  let R := projection p '' S
  let q : S → R := fun z ↦ ⟨projection p z.val, mem_image_of_mem _ z.property⟩
  have hq : Continuous q :=
    ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _
  have hqs : Function.Surjective q := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨z, hz⟩, rfl⟩
  have hqconn : HasConnectedFibers q := by
    intro y
    convert hasConnectedFibers_restriction p hSc hS y.val using 1
    ext z
    simp [q, Subtype.ext_iff]
  have hR : R.Subsingleton := hX R (hSc.image (projection p).continuous)
    (hS.image _ (projection p).continuous.continuousOn)
    (hI.of_surjective_monotone hq hqs hqconn)
  have hinj : Function.Injective (fun z : S ↦ z.val.val.2) := by
    intro a b he
    apply Subtype.ext
    apply Subtype.ext
    apply Prod.ext _ he
    exact hR (mem_image_of_mem _ a.property) (mem_image_of_mem _ b.property)
  have hsub := hI.subsingleton_of_injective_real
    (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)) hinj
  intro x hx y hy
  exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨x, hx⟩ ⟨y, hy⟩)

end SineInsertion
end TopologyByExample

end
end

end _Consolidated_008

-- Source: TopologyByExample.Theorems.HereditarilyDecomposableInverseLimits
section _Consolidated_009

/-!
# Hereditary decomposability in inverse sequences

If every bonding map remains monotone on each subcontinuum, the same is true
of each inverse-limit projection. Restrict to the actual coordinate images
of the subcontinuum and use the compact coordinate-determination theorem.
Indecomposable subcontinua then have singleton images in every hereditarily
decomposable factor, and hence are themselves singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A map remains monotone after restricting its domain to any subcontinuum. -/
def HasHereditarilyConnectedFibers {X Y : Type*} [TopologicalSpace X] (f : X → Y) : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S →
    HasConnectedFibers (fun z : S ↦ f z.val)

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)] [∀ n, T2Space (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- Hereditary connectedness of bonding fibres passes to all limit projections. -/
theorem hasHereditarilyConnectedFibers_projection
    (hf : ∀ n, HasHereditarilyConnectedFibers (f n)) (n : ℕ) :
    HasHereditarilyConnectedFibers (projection f n) := by
  intro S hSc hS x
  let Q : ∀ m, Set (X m) := fun m ↦ projection f m '' S
  have hQc (m : ℕ) : IsCompact (Q m) := hSc.image (projection f m).continuous
  have hQconn (m : ℕ) : IsPreconnected (Q m) :=
    hS.image _ (projection f m).continuous.continuousOn
  have hQ (m : ℕ) : MapsTo (f m) (Q (m + 1)) (Q m) := by
    rintro _ ⟨z, hz, rfl⟩
    exact ⟨z, hz, (bonding_projection f m z).symm⟩
  let g := restrictBonding f Q hQ
  let : ∀ m, CompactSpace (Q m) := fun m ↦ isCompact_iff_compactSpace.mp (hQc m)
  have hgs (m : ℕ) : Function.Surjective (g m) := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨projection f (m + 1) z, mem_image_of_mem _ hz⟩,
      Subtype.ext (bonding_projection f m z)⟩
  have hgm (m : ℕ) : HasConnectedFibers (g m) := by
    intro y
    convert hf m _ (hQc (m + 1)) (hQconn (m + 1)) y.val using 1
    ext z
    simp [g, restrictBonding, Subtype.ext_iff]
  let K := restrictInclusion f Q hQ
  have hKr : range K = S := by
    rw [range_restrictInclusion]
    ext z
    exact (mem_compact_iff_projections f hSc z).symm
  have hinter : IsPreconnected (S ∩ projection f n ⁻¹' {x}) := by
    by_cases hx : x ∈ Q n
    · let y : Q n := ⟨x, hx⟩
      have he : K '' (projection (X := fun m ↦ Q m) g n ⁻¹' {y}) =
          S ∩ projection f n ⁻¹' {x} := by
        ext z
        constructor
        · rintro ⟨w, hw, rfl⟩
          refine ⟨hKr ▸ mem_range_self w, ?_⟩
          exact congrArg Subtype.val (mem_singleton_iff.mp hw)
        · rintro ⟨hz, hzx⟩
          obtain ⟨w, rfl⟩ := hKr.symm ▸ hz
          exact ⟨w, Subtype.ext (mem_singleton_iff.mp hzx), rfl⟩
      rw [← he]
      exact (hasConnectedFibers_projection (X := fun m ↦ Q m) g hgs hgm n y).image
        K K.continuous.continuousOn
    · have he : S ∩ projection f n ⁻¹' {x} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro z ⟨hz, hzx⟩
        exact hx ⟨z, hz, mem_singleton_iff.mp hzx⟩
      rw [he]
      exact isPreconnected_empty
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ projection f n z.val) ⁻¹' {x}) =
      S ∩ projection f n ⁻¹' {x} := by
    ext z
    simp [and_comm]
  rw [he]
  exact hinter

/-- Hereditarily decomposable factors and hereditary monotone bonds have
a hereditarily decomposable inverse limit. -/
theorem hereditarilyDecomposableSpace
    (hX : ∀ n, HereditarilyDecomposableSpace (X n))
    (hf : ∀ n, HasHereditarilyConnectedFibers (f n)) :
    HereditarilyDecomposableSpace (Limit f) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  have hcoord (n : ℕ) : (projection f n '' S).Subsingleton := by
    let R := projection f n '' S
    let q : S → R := fun z ↦ ⟨projection f n z.val, mem_image_of_mem _ z.property⟩
    have hq : Continuous q :=
      ((projection f n).continuous.comp continuous_subtypeVal).subtype_mk _
    have hqs : Function.Surjective q := by
      rintro ⟨_, z, hz, rfl⟩
      exact ⟨⟨z, hz⟩, rfl⟩
    have hqc : HasConnectedFibers q := by
      intro y
      convert hasHereditarilyConnectedFibers_projection f hf n S hSc hS y.val using 1
      ext z
      simp [q, Subtype.ext_iff]
    exact hX n R (hSc.image (projection f n).continuous)
      (hS.image _ (projection f n).continuous.continuousOn)
      (hI.of_surjective_monotone hq hqs hqc)
  intro a ha b hb
  apply Subtype.ext
  funext n
  exact hcoord n (mem_image_of_mem _ ha) (mem_image_of_mem _ hb)

end SequentialInverseLimit
end TopologyByExample

end
end

end _Consolidated_009

-- Source: TopologyByExample.Theorems.PPointClosedIntersection
section _Consolidated_010

/-!
# P-points obtained from a one-point intersection

In a compact zero-dimensional F-space, a closed set meeting the closure of an
open F-sigma in one point makes that point a P-point of the closed subspace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample

namespace SpecialPoints

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- Avoidance of closures of sigma-compact sets characterizes the P-point property
in the direction needed for closed-subspace constructions. -/
theorem isPPoint_of_sigmaCompact_closure (p : X)
    (h : ∀ S : Set X, IsSigmaCompact S → p ∉ S → p ∉ closure S) : IsPPoint p := by
  apply isPPoint_of_stronglyOmegaBounded_punctured p
  intro S hS
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hp : p ∉ Subtype.val '' S := by
    rintro ⟨x, _, hx⟩
    exact x.property hx
  have hpc := h _ hI hp
  rw [IsEmbedding.subtypeVal.closure_eq_preimage_closure_image]
  apply IsInducing.subtypeVal.isCompact_preimage' isClosed_closure.isCompact
  intro x hx
  exact ⟨⟨x, fun he ↦ hpc (he ▸ hx)⟩, rfl⟩

end SpecialPoints
namespace ClopenPatterns

variable {X : Type*} [TopologicalSpace X] [CompactSpace X] [T2Space X]
    [ZeroDimensionalSpace X]

omit [CompactSpace X] [T2Space X] in
/-- A sigma-compact set disjoint from a closed set can be enlarged to a countable
union of clopens still avoiding that closed set. -/
theorem exists_clopen_union_between {S K : Set X} (hS : IsSigmaCompact S)
    (hK : IsClosed K) (hd : Disjoint S K) :
    ∃ A : ℕ → Clopens X, S ⊆ ⋃ n, (A n : Set X) ∧ Disjoint (⋃ n, (A n : Set X)) K := by
  obtain ⟨C, hC, he⟩ := hS
  have hsub (n) : C n ⊆ Kᶜ := by
    intro x hx hxK
    exact disjoint_left.mp hd (he ▸ mem_iUnion.mpr ⟨n, hx⟩) hxK
  choose A hCA hAK using fun n ↦ exists_clopen_between (hC n) hK.isOpen_compl (hsub n)
  refine ⟨A, ?_, disjoint_left.mpr ?_⟩
  · rw [← he]
    exact iUnion_mono hCA
  · intro x hx hxK
    obtain ⟨n, hn⟩ := mem_iUnion.mp hx
    exact hAK n hn hxK

omit [CompactSpace X] [T2Space X] in
/-- The closure of a sigma-compact set stays disjoint from the closure of an open
F-sigma whenever the original set misses that closure. -/
theorem CountableSeparation.disjoint_closure_sigmaCompact (h : CountableSeparation X)
    (A : ℕ → Clopens X) {S : Set X} (hS : IsSigmaCompact S)
    (hd : Disjoint S (closure (⋃ n, (A n : Set X)))) :
    Disjoint (closure S) (closure (⋃ n, (A n : Set X))) := by
  obtain ⟨B, hSB, hBA⟩ := exists_clopen_union_between hS isClosed_closure hd
  obtain ⟨C, hBC, hAC⟩ := h B A (hBA.mono_right subset_closure)
  apply disjoint_compl_right.mono
  · exact closure_minimal (hSB.trans hBC) C.isClosed
  · exact closure_minimal hAC C.isClopen.compl.isClosed

/-- A one-point intersection with an open F-sigma closure creates a P-point
of the closed subspace. -/
theorem CountableSeparation.isPPoint_of_intersection (h : CountableSeparation X)
    (A : ℕ → Clopens X) {Y : Set X} (hY : IsClosed Y) (p : Y)
    (hp : p.val ∈ closure (⋃ n, (A n : Set X)))
    (hi : Y ∩ closure (⋃ n, (A n : Set X)) = {p.val}) : SpecialPoints.IsPPoint p := by
  let : CompactSpace Y := isCompact_iff_compactSpace.mp hY.isCompact
  apply SpecialPoints.isPPoint_of_sigmaCompact_closure p
  intro S hS hpS hpcl
  have hI : IsSigmaCompact (Subtype.val '' S : Set X) := hS.image continuous_subtypeVal
  have hd : Disjoint (Subtype.val '' S) (closure (⋃ n, (A n : Set X))) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ hxA
    have he : x.val = p.val := by
      have := (show x.val ∈ Y ∩ closure (⋃ n, (A n : Set X)) from ⟨x.property, hxA⟩)
      simpa only [hi, mem_singleton_iff] using this
    exact hpS ((Subtype.ext he : x = p) ▸ hx)
  have hsep := h.disjoint_closure_sigmaCompact A hI hd
  have himg : p.val ∈ closure (Subtype.val '' S : Set X) :=
    image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem Subtype.val hpcl)
  exact disjoint_left.mp hsep himg hp

end ClopenPatterns
end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Theorems.ProductTransfersExtra
section _Consolidated_011

/-!
# Additional product transfer theorems

This file exposes two high-yield product transfers:

* `locallyInjectivelyPathConnectedSpace_preconnected_prod_indiscrete` (and its symmetric form):
  the product of a nontrivial connected locally arc-connected space with an indiscrete
  space is locally arc connected.
* `normalSpace_prod_of_compact_regular_secondCountable_left`: symmetric form of
  Dowker's compact-metric product normality theorem.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Every nonempty open subset of a nontrivial connected T₁ space has at least two points. -/
theorem nontrivial_open_of_t1_preconnected [T1Space X] [PreconnectedSpace X] [Nontrivial X]
    {U : Set X} (hU : IsOpen U) (hne : U.Nonempty) : U.Nontrivial := by
  by_contra h
  obtain ⟨x, hx⟩ := hne
  have hs : U.Subsingleton := fun a ha b hb ↦ by
    by_contra hab
    exact h ⟨a, ha, b, hb, hab⟩
  have heq : U = {x} := Subset.antisymm (fun y hy ↦ hs hy hx) (singleton_subset_iff.mpr hx)
  have hcl : IsClosed U := heq ▸ isClosed_singleton
  have hall : U = univ := IsClopen.eq_univ ⟨hcl, hU⟩ ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  have : y ∈ ({x} : Set X) := heq ▸ (hall ▸ mem_univ y)
  exact hy this

/-- A nontrivial connected T₁ locally arc-connected space remains locally arc connected
when multiplied by an indiscrete space. -/
theorem locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete
    [T1Space X] [PreconnectedSpace X] [LocallyInjectivelyPathConnectedSpace X] [Nontrivial X]
    [IndiscreteTopology Y] : LocallyInjectivelyPathConnectedSpace (X × Y) :=
  locallyInjectivelyPathConnectedSpace_prod_indiscrete fun _ hU hne ↦
    nontrivial_open_of_t1_preconnected hU hne

/-- An indiscrete space times a nontrivial connected T₁ locally arc-connected space is
locally arc connected. -/
theorem locallyInjectivelyPathConnectedSpace_indiscrete_prod_t1_preconnected
    [IndiscreteTopology X] [T1Space Y] [PreconnectedSpace Y]
        [LocallyInjectivelyPathConnectedSpace Y]
    [Nontrivial Y] : LocallyInjectivelyPathConnectedSpace (X × Y) :=
  (Homeomorph.locallyInjectivelyPathConnectedSpace_iff (Homeomorph.prodComm X Y)).mpr
    locallyInjectivelyPathConnectedSpace_t1_preconnected_prod_indiscrete

/-- Symmetric form of Dowker's compact-metric product normality theorem. -/
theorem normalSpace_prod_of_compact_regular_secondCountable_left
    [CompactSpace X] [RegularSpace X] [SecondCountableTopology X]
    [NormalSpace Y] [CountablyParacompactSpace Y] : NormalSpace (X × Y) :=
  (Homeomorph.normalSpace_iff (Homeomorph.prodComm X Y)).mpr
    normalSpace_prod_of_countablyParacompactSpace

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Theorems.SimultaneousSineResolutionAtomic
section _Consolidated_012

/-!
# Atomic fibres of simultaneous resolutions

Forgetting all but one height reduces the crossing and path arguments to
the single-point resolution. Distinct indexing forces the other coordinates,
so a subcontinuum crossing an exceptional fibre contains its whole interval.
Selecting a continuumwise-dense set therefore makes every path project
constantly to the preceding space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

/-- A set meets every nondegenerate subcontinuum. -/
def IsContinuumwiseDense {X : Type*} [TopologicalSpace X] (D : Set X) : Prop :=
  ∀ S : Set X, IsCompact S → IsPreconnected S → ¬S.Subsingleton → (S ∩ D).Nonempty

namespace SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- Over a selected point its own height is the only free coordinate. -/
theorem eq_of_selected_projection {d : D} {z w : Simultaneous D}
    (hz : simultaneousProjection D z = d.val) (hw : simultaneousProjection D w = d.val)
    (he : (z.val.2 d).val = (w.val.2 d).val) : z = w := by
  apply Subtype.ext
  apply Prod.ext (hz.trans hw.symm)
  funext e
  apply Subtype.ext
  by_cases hed : e = d
  · subst e
    exact he
  · have hze : z.val.1 ≠ e.val := fun h ↦ hed (Subtype.ext (h.symm.trans hz))
    have hwe : w.val.1 ≠ e.val := fun h ↦ hed (Subtype.ext (h.symm.trans hw))
    rw [(z.property e).resolve_left hze, (w.property e).resolve_left hwe]
    exact congrArg (fun x ↦ Real.sin (dist x e.val)⁻¹) (hz.trans hw.symm)

/-- A subcontinuum crossing a selected fibre contains that whole interval. -/
theorem simultaneousFiber_subset_of_crossing {S : Set (Simultaneous D)} (hSc : IsCompact S)
    (hS : IsPreconnected S) {d : D} {a b : Simultaneous D} (ha : a ∈ S) (hb : b ∈ S)
    (hap : simultaneousProjection D a = d.val) (hbp : simultaneousProjection D b ≠ d.val) :
    simultaneousProjection D ⁻¹' {d.val} ⊆ S := by
  let c := singleCoordinate D d
  have hfull := fiber_subset_of_crossing d.val (hSc.image c.continuous)
    (hS.image c c.continuous.continuousOn) (mem_image_of_mem c ha) (mem_image_of_mem c hb)
    hap hbp
  intro z hz
  obtain ⟨w, hw, he⟩ := hfull (show c z ∈ projection d.val ⁻¹' {d.val} from hz)
  have hwp : simultaneousProjection D w = d.val :=
    (congrArg (projection d.val) he).trans hz
  have hheight : (w.val.2 d).val = (z.val.2 d).val :=
    congrArg (fun u : Resolution d.val ↦ u.val.2) he
  exact eq_of_selected_projection D hwp hz hheight ▸ hw

/-- Every subcontinuum meets a simultaneous projection fibre in a connected set. -/
theorem isPreconnected_inter_simultaneousFiber {S : Set (Simultaneous D)} (hSc : IsCompact S)
    (hS : IsPreconnected S) (x : X) :
    IsPreconnected (S ∩ simultaneousProjection D ⁻¹' {x}) := by
  by_cases hx : x ∈ D
  · by_cases hsub : S ⊆ simultaneousProjection D ⁻¹' {x}
    · simpa only [inter_eq_left.mpr hsub] using hS
    · obtain ⟨b, hb, hbp⟩ := not_subset.mp hsub
      by_cases hne : (S ∩ simultaneousProjection D ⁻¹' {x}).Nonempty
      · obtain ⟨a, ha, hap⟩ := hne
        have hfull := simultaneousFiber_subset_of_crossing D hSc hS (d := ⟨x, hx⟩)
          ha hb hap hbp
        rw [inter_eq_right.mpr hfull]
        exact hasConnectedFibers_simultaneousProjection D x
      · rw [not_nonempty_iff_eq_empty.mp hne]
        exact isPreconnected_empty
  · rw [simultaneousFiber_eq_singleton D hx]
    exact (show (S ∩ {simultaneousGraphPoint D x}).Subsingleton from
      fun _ ha _ hb ↦ (mem_singleton_iff.mp ha.2).trans
        (mem_singleton_iff.mp hb.2).symm).isPreconnected

/-- Simultaneous projection remains monotone on every subcontinuum. -/
theorem hasHereditarilyConnectedFibers_simultaneousProjection :
    HasHereditarilyConnectedFibers (simultaneousProjection D) := by
  intro S hSc hS x
  apply Topology.IsInducing.subtypeVal.isPreconnected_image.mp
  have he : Subtype.val '' ((fun z : S ↦ simultaneousProjection D z.val) ⁻¹' {x}) =
      S ∩ simultaneousProjection D ⁻¹' {x} := by
    ext z
    simp [and_comm]
  rw [he]
  exact isPreconnected_inter_simultaneousFiber D hSc hS x

/-- Simultaneous resolution preserves hereditary decomposability. -/
theorem hereditarilyDecomposableSpace_simultaneous (hX : HereditarilyDecomposableSpace X) :
    HereditarilyDecomposableSpace (Simultaneous D) := by
  intro S hSc hS hI
  let : CompactSpace S := isCompact_iff_compactSpace.mp hSc
  let : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hS
  let R := simultaneousProjection D '' S
  let q : S → R := fun z ↦ ⟨simultaneousProjection D z.val, mem_image_of_mem _ z.property⟩
  have hq : Continuous q :=
    ((simultaneousProjection D).continuous.comp continuous_subtypeVal).subtype_mk _
  have hqs : Function.Surjective q := by
    rintro ⟨_, z, hz, rfl⟩
    exact ⟨⟨z, hz⟩, rfl⟩
  have hqc : HasConnectedFibers q := by
    intro y
    convert hasHereditarilyConnectedFibers_simultaneousProjection D S hSc hS y.val using 1
    ext z
    simp [q, Subtype.ext_iff]
  have hR : R.Subsingleton := hX R (hSc.image (simultaneousProjection D).continuous)
    (hS.image _ (simultaneousProjection D).continuous.continuousOn)
    (hI.of_surjective_monotone hq hqs hqc)
  by_cases hne : S.Nonempty
  · obtain ⟨a, ha⟩ := hne
    have hsame (z : S) : simultaneousProjection D z.val = simultaneousProjection D a :=
      hR (mem_image_of_mem _ z.property) (mem_image_of_mem _ ha)
    by_cases hd : simultaneousProjection D a ∈ D
    · let d : D := ⟨simultaneousProjection D a, hd⟩
      have hinj : Function.Injective (fun z : S ↦ (z.val.val.2 d).val) := by
        intro z w he
        exact Subtype.ext (eq_of_selected_projection D (hsame z) (hsame w) he)
      have hsub := hI.subsingleton_of_injective_real
        (continuous_subtypeVal.comp ((continuous_apply d).comp
          (continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)))) hinj
      intro z hz w hw
      exact congrArg Subtype.val (@Subsingleton.elim S hsub ⟨z, hz⟩ ⟨w, hw⟩)
    · intro z hz w hw
      have hz' := hsame ⟨z, hz⟩
      have hw' := hsame ⟨w, hw⟩
      have hsingleton := simultaneousFiber_eq_singleton D hd
      change z ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D a} at hz'
      change w ∈ simultaneousProjection D ⁻¹' {simultaneousProjection D a} at hw'
      rw [hsingleton] at hz' hw'
      exact (mem_singleton_iff.mp hz').trans (mem_singleton_iff.mp hw').symm
  · rw [not_nonempty_iff_eq_empty.mp hne]
    exact subsingleton_empty

/-- Resolving a continuumwise-dense set makes every path project to one point. -/
theorem simultaneousProjection_eq_of_joined (hD : IsContinuumwiseDense D)
    {a b : Simultaneous D} (h : Joined a b) :
    simultaneousProjection D a = simultaneousProjection D b := by
  let : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by norm_num⟩)
  by_contra hne
  let γ := h.somePath
  let g : unitInterval → X := fun t ↦ simultaneousProjection D (γ t)
  have hg : Continuous g := (simultaneousProjection D).continuous.comp γ.continuous
  have hgn : ¬(range g).Subsingleton := by
    intro hs
    apply hne
    exact hs ⟨0, by simp [g, γ]⟩ ⟨1, by simp [g, γ]⟩
  obtain ⟨x, ⟨t, ht⟩, hx⟩ := hD (range g) (isCompact_range hg)
    (isPreconnected_range hg) hgn
  let d : D := ⟨x, hx⟩
  have hstart : projection d.val (singleCoordinate D d (γ t)) = d.val := ht
  have hleft := projection_eq_of_joined d.val
    (((PathConnectedSpace.joined t 0).map γ.continuous).map (singleCoordinate D d).continuous)
    hstart
  have hright := projection_eq_of_joined d.val
    (((PathConnectedSpace.joined t 1).map γ.continuous).map (singleCoordinate D d).continuous)
    hstart
  apply hne
  simpa [singleCoordinate, projection, simultaneousProjection, γ] using hleft.trans hright.symm

end SineInsertion
end TopologyByExample

end
end

end _Consolidated_012

-- Source: TopologyByExample.Theorems.SineResolutionCovers
section _Consolidated_013

/-!
# Countable linear covers survive sine insertion

The inserted interval is one new cover member. All other members are lifted
pieces of the old cover a positive distance from the exceptional point.
Their real coordinates remain injective because projection is one-to-one
away from the inserted fibre. Pairing natural indices gives an actual
countable cover of the new space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample

namespace SineInsertion

variable {X : Type*} [MetricSpace X] (D : CountableLinearCover X) (p : X)

/-- An old cover member lifted a fixed positive distance from the inserted fibre. -/
def awayPiece (n k : ℕ) : Set (Resolution p) :=
  {z | projection p z ∈ D.piece n ∧ 1 / ((k : ℝ) + 1) ≤ dist (projection p z) p}

/-- Every point in an away piece projects away from the exceptional point. -/
theorem awayPiece_ne {n k : ℕ} {z : Resolution p} (hz : z ∈ awayPiece D p n k) :
    projection p z ≠ p := by
  intro he
  have hpos : 0 < 1 / ((k : ℝ) + 1) := by positivity
  have h := hz.2
  rw [he, dist_self] at h
  exact not_le_of_gt hpos h

/-- Every away piece is closed. -/
theorem isClosed_awayPiece (n k : ℕ) : IsClosed (awayPiece D p n k) :=
  ((D.compact n).isClosed.preimage (projection p).continuous).inter
    (isClosed_le continuous_const ((projection p).continuous.dist continuous_const))

/-- The old real coordinate lifts continuously to an away piece. -/
def awayCoordinate (n k : ℕ) : C(awayPiece D p n k, ℝ) :=
  (D.coordinate n).comp
    ⟨fun z ↦ ⟨projection p z.val, z.property.1⟩,
      ((projection p).continuous.comp continuous_subtypeVal).subtype_mk _⟩

/-- The lifted real coordinate is injective because its points avoid the exceptional fibre. -/
theorem injective_awayCoordinate (n k : ℕ) : Function.Injective (awayCoordinate D p n k) := by
  intro a b hab
  have he : projection p a.val = projection p b.val :=
    congrArg Subtype.val (D.injective n hab)
  apply Subtype.ext
  apply Subtype.ext
  apply Prod.ext he
  have ha := a.val.property.2.resolve_left (awayPiece_ne D p a.property)
  have hb := b.val.property.2.resolve_left (awayPiece_ne D p b.property)
  change a.val.val.2 = b.val.val.2
  rw [ha, hb]
  exact congrArg (fun x ↦ Real.sin (dist x p)⁻¹) he

/-- A radial sine point resolution has an explicit countable compact linear cover. -/
def resolutionLinearCover [CompactSpace X] : CountableLinearCover (Resolution p) where
  piece
    | 0 => projection p ⁻¹' {p}
    | m + 1 => awayPiece D p (Nat.unpair m).1 (Nat.unpair m).2
  compact
    | 0 => (isClosed_singleton.preimage (projection p).continuous).isCompact
    | m + 1 => (isClosed_awayPiece D p _ _).isCompact
  covers z := by
    by_cases hz : projection p z = p
    · exact ⟨0, hz⟩
    · obtain ⟨n, hn⟩ := D.covers (projection p z)
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (dist_pos.mpr hz)
      refine ⟨Nat.pair n k + 1, ?_⟩
      simpa only [Nat.unpair_pair] using (show z ∈ awayPiece D p n k from ⟨hn, hk.le⟩)
  coordinate
    | 0 => ⟨fun z ↦ z.val.val.2,
        continuous_snd.comp (continuous_subtypeVal.comp continuous_subtypeVal)⟩
    | m + 1 => awayCoordinate D p _ _
  injective
    | 0 => by
      intro a b hab
      exact Subtype.ext (Subtype.ext (Prod.ext (a.property.trans b.property.symm) hab))
    | m + 1 => injective_awayCoordinate D p _ _

end SineInsertion
end TopologyByExample

end
end

end _Consolidated_013

-- Source: TopologyByExample.Theorems.SineResolutionSelectedSets
section _Consolidated_014

/-!
# The next countable continuumwise-dense selected set

Take rational heights on each inserted interval. A subcontinuum with
nondegenerate projection contains a whole selected fibre by atomicity.
A vertical nondegenerate subcontinuum has an interval of heights and hence
contains a rational height. This constructs the next selected set rather
than assuming a new continuumwise-dense set exists.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology

namespace TopologyByExample.SineInsertion

variable {X : Type*} [MetricSpace X] (D : Set X)

/-- The rational heights in the inserted interval. -/
def rationalHeights : Set Height := Subtype.val ⁻¹' range (fun q : ℚ ↦ (q : ℝ))

/-- The set of rational heights is countable. -/
theorem countable_rationalHeights : rationalHeights.Countable :=
  (countable_range (fun q : ℚ ↦ (q : ℝ))).preimage Subtype.val_injective

/-- The next selected set consists of rational points on all inserted fibres. -/
def nextSelected : Set (Simultaneous D) :=
  ⋃ d : D, simultaneousFiberEmbedding D d '' rationalHeights

/-- A countable collection of inserted intervals supplies a countable next selected set. -/
theorem countable_nextSelected [Countable D] : (nextSelected D).Countable :=
  countable_iUnion fun d ↦ countable_rationalHeights.image (simultaneousFiberEmbedding D d)

/-- The next selected set meets every nondegenerate subcontinuum. -/
theorem isContinuumwiseDense_nextSelected (hD : IsContinuumwiseDense D) :
    IsContinuumwiseDense (nextSelected D) := by
  intro S hSc hS hSn
  let R := simultaneousProjection D '' S
  have hRc : IsCompact R := hSc.image (simultaneousProjection D).continuous
  have hR : IsPreconnected R := hS.image _ (simultaneousProjection D).continuous.continuousOn
  by_cases hRn : R.Subsingleton
  · obtain ⟨a, ha, b, hb, hab⟩ := Set.not_subsingleton_iff.mp hSn
    let x := simultaneousProjection D a
    have hsame (z : Simultaneous D) (hz : z ∈ S) : simultaneousProjection D z = x :=
      hRn (mem_image_of_mem _ hz) (mem_image_of_mem _ ha)
    have hx : x ∈ D := by
      by_contra hx
      have hsingle := simultaneousFiber_eq_singleton D hx
      have ha' : a ∈ simultaneousProjection D ⁻¹' {x} := hsame a ha
      have hb' : b ∈ simultaneousProjection D ⁻¹' {x} := hsame b hb
      rw [hsingle] at ha' hb'
      exact hab ((mem_singleton_iff.mp ha').trans (mem_singleton_iff.mp hb').symm)
    let d : D := ⟨x, hx⟩
    let H : Simultaneous D → ℝ := fun z ↦ (z.val.2 d).val
    have hH : Continuous H := continuous_subtypeVal.comp ((continuous_apply d).comp
      (continuous_snd.comp continuous_subtypeVal))
    have hne : H a ≠ H b := fun he ↦ hab
      (eq_of_selected_projection D (hsame a ha) (hsame b hb) he)
    have hrat : ∃ z ∈ S, ∃ q : ℚ, H z = q := by
      rcases lt_or_gt_of_ne hne with hlt | hlt
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
        obtain ⟨z, hz, he⟩ := (hS.image H hH.continuousOn).Icc_subset
          (mem_image_of_mem H ha) (mem_image_of_mem H hb) ⟨hq1.le, hq2.le⟩
        exact ⟨z, hz, q, he⟩
      · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
        obtain ⟨z, hz, he⟩ := (hS.image H hH.continuousOn).Icc_subset
          (mem_image_of_mem H hb) (mem_image_of_mem H ha) ⟨hq1.le, hq2.le⟩
        exact ⟨z, hz, q, he⟩
    obtain ⟨z, hz, q, hq⟩ := hrat
    have he : simultaneousFiberEmbedding D d (z.val.2 d) = z := by
      apply eq_of_selected_projection D (d := d)
        (z := simultaneousFiberEmbedding D d (z.val.2 d)) rfl (hsame z hz)
      simp [simultaneousFiberEmbedding]
    exact ⟨z, hz, mem_iUnion.mpr ⟨d, z.val.2 d, ⟨q, hq.symm⟩, he⟩⟩
  · obtain ⟨x, ⟨a, ha, hax⟩, hx⟩ := hD R hRc hR hRn
    have hbad : ∃ b ∈ S, simultaneousProjection D b ≠ x := by
      by_contra hbad
      push Not at hbad
      apply hRn
      rintro y ⟨b, hb, rfl⟩ z ⟨c, hc, rfl⟩
      exact (hbad b hb).trans (hbad c hc).symm
    obtain ⟨b, hb, hbx⟩ := hbad
    let d : D := ⟨x, hx⟩
    let t : Height := ⟨0, by norm_num⟩
    have hfull := simultaneousFiber_subset_of_crossing D hSc hS (d := d) ha hb hax hbx
    refine ⟨simultaneousFiberEmbedding D d t, hfull rfl, ?_⟩
    exact mem_iUnion.mpr ⟨d, t, ⟨0, by simp [t]⟩, rfl⟩

end TopologyByExample.SineInsertion

end
end

end _Consolidated_014

-- Source: TopologyByExample.Theorems.SizeTwoGapResolutions
section _Consolidated_015

/-!
# Resolutions of elementary size-2 frontier gaps

Elementary implication theorems (finite ⇒ Baire, regular ⇒ coherent, almost discrete ⇒
hereditarily paracompact, Noetherian ⇒ hereditarily Lindelöf / CCC / locally connected,
totally disconnected ⇒ sober, hereditarily separable ⇒ countable extent, cardinality `< 𝔠` ⇒ no
closed discrete subset of size `𝔠`, closed discrete subset of size `𝔠` ⇒ has a closed point,
and obstructions from containing `βℕ`) together with concrete space witnesses (`discrete-reals`,
`discrete-supercontinuum`, `indiscrete-supercontinuum`).

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.SizeTwoGapResolutions

universe u

variable {X : Type u} [TopologicalSpace X]

/-! ### Elementary implication theorems -/

private theorem dense_sInter_of_finite {S : Set (Set X)} (hfin : S.Finite)
    (hS : ∀ U ∈ S, IsOpen U ∧ Dense U) : Dense (⋂₀ S) := by
  obtain ⟨T, rfl⟩ := hfin.exists_finset_coe
  induction T using Finset.induction_on with
  | empty => simp [dense_univ]
  | @insert U T _ ih =>
    rw [Finset.coe_insert, sInter_insert]
    have hU := hS U (by simp)
    have hT := ih T.finite_toSet fun V hV ↦ hS V (by simp [hV])
    exact hU.2.inter_of_isOpen_left hT hU.1

/-- Every finite topological space is a Baire space: any countable family of dense open sets has
only finitely many distinct members, so its intersection is a finite intersection of dense open
sets, hence dense. -/
theorem baireSpace_of_finite [Finite X] : BaireSpace X where
  baire_property f hopen hdense := by
    have hfin : (range f).Finite := Set.toFinite (range f)
    have heq : (⋂ n : ℕ, f n) = ⋂₀ (range f) := (sInter_range f).symm
    rw [heq]
    refine dense_sInter_of_finite hfin ?_
    rintro U ⟨n, rfl⟩
    exact ⟨hopen n, hdense n⟩

/-- A space of cardinality strictly less than `𝔠` cannot contain a closed discrete subset of
cardinality at least `𝔠`. -/
theorem not_closedDiscreteContinuum_of_cardinalityLessThanContinuum (h : #X < (𝔠 : Cardinal.{u})) :
    ¬∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s := by
  rintro ⟨s, -, -, hmk⟩
  exact (hmk.trans (mk_set_le s)).not_gt h

/-- A space containing a closed discrete subset of cardinality at least `𝔠` has a closed point. -/
theorem hasClosedPoint_of_closedDiscreteContinuum
    (h : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{u}) ≤ #s) :
    HasClosedPoint X := by
  obtain ⟨s, hs, hd, hmk⟩ := h
  have hne : s.Nonempty := by
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    subst hempty
    simp only [mk_eq_zero] at hmk
    exact (zero_lt_one.trans (one_lt_aleph0.trans aleph0_lt_continuum)).not_ge hmk
  obtain ⟨x, hx⟩ := hne
  refine ⟨x, ?_⟩
  have hdisc : DiscreteTopology s := hd.to_subtype
  have hcl_sub : IsClosed ({(⟨x, hx⟩ : s)} : Set s) := isClosed_discrete _
  have himg : Subtype.val '' ({(⟨x, hx⟩ : s)} : Set s) = {x} := by ext; simp
  rw [← himg]
  exact hs.isClosedEmbedding_subtypeVal.isClosedMap _ hcl_sub

/-- Every hereditarily separable space has countable extent: any closed discrete subset is
separable and discrete, hence countable. -/
theorem countableExtent_of_hereditarilySeparable [hX : HereditarilySeparableSpace X] :
    ∀ s : Set X, ¬s.Countable → ∃ x, AccPt x (𝓟 s) := by
  rw [countableExtent_iff]
  intro s _ hd
  have : SeparableSpace s := hX.out s
  have : DiscreteTopology s := hd.to_subtype
  obtain ⟨d, hd_cnt, hd_dense⟩ := exists_countable_dense s
  have huniv : (Set.univ : Set s) ⊆ d := fun x _ ↦ by
    obtain ⟨y, hy1, hy2⟩ := dense_iff_inter_open.1 hd_dense {x} (isOpen_discrete _) ⟨x, rfl⟩
    exact hy1 ▸ hy2
  exact Set.countable_coe_iff.mp (Set.countable_univ_iff.1 (hd_cnt.mono huniv))

/-- Every Noetherian space is hereditarily Lindelöf (every subspace is compact). -/
theorem hereditarilyLindelofSpace_of_noetherian [NoetherianSpace X] :
    HereditarilyLindelofSpace X where
  isHereditarilyLindelof_univ s _ := (NoetherianSpace.isCompact s).isLindelof

/-- Every Noetherian space satisfies the countable chain condition: any pairwise disjoint family of
nonempty open sets is finite, hence countable. -/
theorem countableChainCondition_of_noetherian [NoetherianSpace X] :
    ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hS hdisj
  have hcomp : IsCompact (⋃₀ S) := NoetherianSpace.isCompact (⋃₀ S)
  obtain ⟨t, htS, ht_fin, hcov⟩ := hcomp.elim_finite_subcover_image (fun U hU ↦ (hS U hU).1)
    (fun x hx ↦ let ⟨U, hUS, hxU⟩ := mem_sUnion.1 hx; mem_iUnion₂.2 ⟨U, hUS, hxU⟩)
  have hsub : S ⊆ t := by
    intro U hUS
    obtain ⟨x, hxU⟩ := (hS U hUS).2
    have hx : x ∈ ⋃ V ∈ t, V := hcov (mem_sUnion.2 ⟨U, hUS, hxU⟩)
    obtain ⟨V, hVt, hxV⟩ := mem_iUnion₂.1 hx
    by_contra hUt
    have hne : U ≠ V := fun h ↦ hUt (h ▸ hVt)
    exact Set.disjoint_left.1 (hdisj hUS (htS hVt) hne) hxU hxV
  exact (ht_fin.subset hsub).countable

/-- Every Noetherian space is locally connected: every open subset is Noetherian, hence a finite
union of irreducible closed components, so each connected component of an open subset is open. -/
theorem locallyConnectedSpace_of_noetherian [NoetherianSpace X] : LocallyConnectedSpace X := by
  rw [locallyConnectedSpace_iff_connectedComponentIn_open]
  intro U hU x hxU
  have : NoetherianSpace U := inferInstance
  let S : Set (Set U) := irreducibleComponents U
  have hfin : S.Finite := NoetherianSpace.finite_irreducibleComponents
  let K : Set U := connectedComponent ⟨x, hxU⟩
  let T : Set (Set U) := {C ∈ S | Disjoint C K}
  have hT_fin : T.Finite := hfin.subset fun _ h ↦ h.1
  have hT_closed : IsClosed (⋃₀ T) :=
    hT_fin.isClosed_sUnion fun C hC ↦ isClosed_of_mem_irreducibleComponents C hC.1
  have hK_compl : Kᶜ = ⋃₀ T := by
    ext y
    constructor
    · intro hyK
      have hyU : y ∈ ⋃₀ irreducibleComponents U := by
        rw [sUnion_irreducibleComponents]
        exact mem_univ y
      obtain ⟨C, hCS, hyC⟩ := mem_sUnion.1 hyU
      refine mem_sUnion.2 ⟨C, ⟨hCS, ?_⟩, hyC⟩
      rw [Set.disjoint_left]
      intro z hzC hzK
      have hconnC : IsConnected C := hCS.1.isConnected
      have hsub : C ⊆ connectedComponent z := hconnC.subset_connectedComponent hzC
      have hcz : connectedComponent z = K := (connectedComponent_eq hzK).symm
      exact hyK (hcz ▸ hsub hyC)
    · rintro ⟨C, ⟨_, hdisj⟩, hyC⟩
      exact Set.disjoint_left.1 hdisj hyC
  have hK_open_U : IsOpen K := by
    rw [← isClosed_compl_iff, hK_compl]
    exact hT_closed
  have himg : Subtype.val '' K = connectedComponentIn U x := by
    rw [connectedComponentIn_eq_image hxU]
  rw [← himg]
  exact hU.isOpenEmbedding_subtypeVal.isOpenMap _ hK_open_U

/-- Every totally disconnected space is sober: every irreducible closed set is connected, hence a
singleton, and two inseparable points form a connected pair, so the space is `T₀`. -/
theorem soberSpace_of_totallyDisconnected [TotallyDisconnectedSpace X] : SoberSpace X :=
  { sober := fun {S} hSirr hS ↦ by
      have hsub : S.Subsingleton :=
        TotallyDisconnectedSpace.isTotallyDisconnected_univ S (subset_univ S)
          hSirr.isConnected.isPreconnected
      obtain ⟨x, hx⟩ := hSirr.nonempty
      have hSeq : S = {x} := Subset.antisymm (fun y hy ↦ hsub hy hx) (singleton_subset_iff.2 hx)
      refine ⟨x, ?_⟩
      rw [isGenericPoint_def, ← hSeq]
      exact hS.closure_eq
    t0 := fun x y hxy ↦ by
      have hconn : IsPreconnected ({x, y} : Set X) := by
        intro u v hu hv hcov ⟨a, ha, hau⟩ ⟨b, hb, hbv⟩
        have hmem : ∀ z ∈ ({x, y} : Set X), (z ∈ u ↔ x ∈ u) ∧ (z ∈ v ↔ x ∈ v) := by
          rintro z (rfl | rfl)
          · exact ⟨Iff.rfl, Iff.rfl⟩
          · exact ⟨(hxy.mem_open_iff hu).symm, (hxy.mem_open_iff hv).symm⟩
        exact ⟨x, mem_insert x {y}, (hmem a ha).1.1 hau, (hmem b hb).2.1 hbv⟩
      exact TotallyDisconnectedSpace.isTotallyDisconnected_univ {x, y} (subset_univ _) hconn
        (mem_insert x {y}) (mem_insert_of_mem x rfl) }

/-- Every almost discrete space is hereditarily paracompact: every subspace has at most one
non-isolated point, so any open cover admits a pairwise disjoint open refinement. -/
theorem hereditarilyParacompactSpace_of_almostDiscrete [hX : AlmostDiscreteSpace X] :
    HereditarilyParacompactSpace X where
  out S := by
    classical
    obtain ⟨p, -, hiso⟩ := hX.exists_not_isOpen_singleton
    have hisoS : ∀ x : S, x.val ≠ p → IsOpen ({x} : Set S) := fun x hx ↦ by
      have hopen : IsOpen ({x.val} : Set X) := hiso x.val hx
      have heq : ({x} : Set S) = Subtype.val ⁻¹' {x.val} := by ext y; simp [Subtype.ext_iff]
      rw [heq]
      exact hopen.preimage continuous_subtypeVal
    refine ⟨fun ι u hu hcov ↦ ?_⟩
    by_cases hp : p ∈ S
    · have hp_cov : (⟨p, hp⟩ : S) ∈ ⋃ i, u i := hcov ▸ mem_univ _
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hp_cov
      let J := Option {x : S // x ∉ u i₀}
      let v : J → Set S := fun j ↦ match j with
        | none => u i₀
        | some x => {x.val}
      refine ⟨J, v, ?_, ?_, ?_, ?_⟩
      · rintro (_ | ⟨x, hx⟩)
        · exact hu i₀
        · exact hisoS x fun hxp ↦ hx (by
            have : x = ⟨p, hp⟩ := Subtype.ext hxp
            rwa [this])
      · ext x
        simp only [mem_iUnion, mem_univ, iff_true]
        by_cases hx : x ∈ u i₀
        · exact ⟨none, hx⟩
        · exact ⟨some ⟨x, hx⟩, rfl⟩
      · intro x
        by_cases hx : x ∈ u i₀
        · refine ⟨u i₀, (hu i₀).mem_nhds hx, ?_⟩
          have hsub : {j : J | (v j ∩ u i₀).Nonempty} ⊆ {none} := by
            rintro (_ | ⟨y, hy⟩) hne
            · rfl
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hzy : z = y := hz1
              exact (hy (hzy ▸ hz2)).elim
          exact (finite_singleton none).subset hsub
        · have hxp : x.val ≠ p := fun h ↦ hx (by
            have : x = ⟨p, hp⟩ := Subtype.ext h
            rwa [this])
          refine ⟨{x}, (hisoS x hxp).mem_nhds rfl, ?_⟩
          have hsub : {j : J | (v j ∩ {x}).Nonempty} ⊆ {some ⟨x, hx⟩} := by
            rintro (_ | ⟨y, hy⟩) hne
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hzx : z = x := hz2
              exact (hx (hzx ▸ hz1)).elim
            · obtain ⟨z, hz1, hz2⟩ := hne
              have hyx : y = x := hz1.symm.trans hz2
              simp only [mem_singleton_iff]
              congr 1
              exact Subtype.ext hyx
          exact (finite_singleton _).subset hsub
      · rintro (_ | ⟨x, hx⟩)
        · exact ⟨i₀, subset_rfl⟩
        · have hx_cov : x ∈ ⋃ i, u i := hcov ▸ mem_univ _
          obtain ⟨i, hi⟩ := mem_iUnion.1 hx_cov
          exact ⟨i, singleton_subset_iff.2 hi⟩
    · refine ⟨S, fun x ↦ {x}, fun x ↦ hisoS x fun h ↦ hp (h ▸ x.property),
        by ext x; simp, fun x ↦ ⟨{x}, (hisoS x fun h ↦ hp (h ▸ x.property)).mem_nhds rfl,
          (finite_singleton x).subset fun y ⟨z, hz1, hz2⟩ ↦ hz1.symm.trans hz2⟩,
        fun x ↦ let ⟨i, hi⟩ := mem_iUnion.1 (hcov ▸ mem_univ x); ⟨i, singleton_subset_iff.2 hi⟩⟩

/-- Every regular space is coherent: every compact saturated subset of a regular space is closed,
so the intersection of two compact saturated subsets is closed in a compact set, hence compact. -/
theorem coherentSpace_of_regular [RegularSpace X] : CoherentSpace X where
  isCompact_inter K₁ K₂ hK₁ _ hK₂ hS₂ := by
    have isClosed_of_compact_saturated :
        ∀ K : Set X, IsCompact K → IsSaturated K → IsClosed K := fun K hK hS ↦ by
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro x hxK
      have hnot : x ∉ saturation K := by rwa [hS]
      simp only [saturation, mem_sInter, mem_ofPred_eq] at hnot
      push Not at hnot
      obtain ⟨U, ⟨hUo, hKU⟩, hxU⟩ := hnot
      have hsep : ∀ y ∈ K, ∃ V W : Set X,
          IsOpen V ∧ IsOpen W ∧ y ∈ V ∧ Uᶜ ⊆ W ∧ Disjoint V W := by
        intro y hyK
        have hyU : y ∉ Uᶜ := fun h ↦ h (hKU hyK)
        have hdisj : Disjoint (𝓝ˢ Uᶜ) (𝓝 y) := RegularSpace.regular hUo.isClosed_compl hyU
        obtain ⟨W₀, hW₀, V₀, hV₀, hdisj₀⟩ := Filter.disjoint_iff.1 hdisj
        obtain ⟨W, hWo, hUcW, hWW₀⟩ := mem_nhdsSet_iff_exists.1 hW₀
        obtain ⟨V, hVV₀, hVo, hyV⟩ := mem_nhds_iff.1 hV₀
        exact ⟨V, W, hVo, hWo, hyV, hUcW, hdisj₀.symm.mono hVV₀ hWW₀⟩
      choose V W hVo hWo hyV hUcW hVW using fun y : K ↦ hsep y.val y.property
      obtain ⟨t, ht⟩ := hK.elim_finite_subcover V hVo fun y hy ↦
        mem_iUnion.2 ⟨⟨y, hy⟩, hyV ⟨y, hy⟩⟩
      let O : Set X := ⋂ y ∈ t, W y
      have hOo : IsOpen O := t.finite_toSet.isOpen_biInter fun y _ ↦ hWo y
      have hxO : x ∈ O := mem_iInter₂.2 fun y _ ↦ hUcW y hxU
      refine Filter.mem_of_superset (hOo.mem_nhds hxO) fun z hzO hzK ↦ ?_
      obtain ⟨y, hyt, hzVy⟩ := mem_iUnion₂.1 (ht hzK)
      exact Set.disjoint_left.1 (hVW y) hzVy (mem_iInter₂.1 hzO y hyt)
    exact hK₁.inter_right (isClosed_of_compact_saturated K₂ hK₂ hS₂)

/-! ### Obstructions from containing `βℕ` -/

/-- A space containing a copy of `βℕ` is not anticompact. -/
theorem not_anticompactSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬AnticompactSpace X := by
  intro hA
  obtain ⟨f, hf⟩ := hX.out
  have : Infinite (Ultrafilter ℕ) := Infinite.of_injective pure Ultrafilter.pure_injective
  have hcomp : IsCompact (range f) := isCompact_range hf.continuous
  have hfin : (range f).Finite := hA.finite_of_isCompact (range f) hcomp
  have hinf : (range f).Infinite := infinite_range_of_injective hf.injective
  exact hinf hfin

/-- A space containing a copy of `βℕ` is not Noetherian. -/
theorem not_noetherianSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬NoetherianSpace X := by
  intro hN
  obtain ⟨f, hf⟩ := hX.out
  let s : Set X := range (f ∘ (pure : ℕ → Ultrafilter ℕ))
  have hcomp : IsCompact s := NoetherianSpace.isCompact s
  have hopen_nat : ∀ n : ℕ, IsOpen ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) := fun n ↦ by
    have : ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) =
        {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
      ext u
      simp only [mem_singleton_iff, mem_ofPred_eq]
      constructor
      · rintro rfl; exact rfl
      · intro h
        exact Ultrafilter.eq_of_le (le_pure_iff.2 h)
    rw [this]
    exact ultrafilter_isOpen_basic {n}
  have hopen_s : ∀ n : ℕ, ∃ U : Set X, IsOpen U ∧ U ∩ s = {f (pure n)} := fun n ↦ by
    have h1 := hopen_nat n
    rw [hf.isInducing.isOpen_iff] at h1
    obtain ⟨U, hU, hpre⟩ := h1
    refine ⟨U, hU, ?_⟩
    ext y
    constructor
    · rintro ⟨hyU, ⟨m, rfl⟩⟩
      have hm : (pure m : Ultrafilter ℕ) ∈ f ⁻¹' U := hyU
      rw [hpre] at hm
      simp only [mem_singleton_iff] at hm
      exact congrArg f hm
    · rintro rfl
      refine ⟨?_, ⟨n, rfl⟩⟩
      change (pure n : Ultrafilter ℕ) ∈ f ⁻¹' U
      rw [hpre]; rfl
  choose U hUo hUi using hopen_s
  obtain ⟨t, ht⟩ := hcomp.elim_finite_subcover U hUo fun y hy ↦ by
    obtain ⟨n, rfl⟩ := hy
    exact mem_iUnion.2 ⟨n, (hUi n ▸ mem_singleton (f (pure n))).1⟩
  have hsub : (Set.univ : Set ℕ) ⊆ (t : Set ℕ) := fun n _ ↦ by
    obtain ⟨m, hmt, hm⟩ := mem_iUnion₂.1 (ht ⟨n, rfl⟩)
    have hmem : f (pure n) ∈ U m ∩ s := ⟨hm, ⟨n, rfl⟩⟩
    rw [hUi m] at hmem
    have heq : n = m := Ultrafilter.pure_injective (hf.injective hmem)
    exact heq ▸ hmt
  exact Set.infinite_univ (t.finite_toSet.subset hsub)

/-- A space containing a copy of `βℕ` is not scattered. -/
theorem not_scatteredSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬ScatteredSpace X := by
  intro hSc
  obtain ⟨f, hf⟩ := hX.out
  apply StoneCechNaturals.not_scatteredSpace
  refine ⟨fun s hs ↦ ?_⟩
  have hf_img : f '' s = ∅ := hSc.eq_empty_of_preperfect (f '' s) fun y hy ↦ by
    obtain ⟨x, hxs, rfl⟩ := hy
    have hx := hs x hxs
    rw [accPt_iff_nhds] at hx ⊢
    intro U hU
    obtain ⟨z, ⟨hzU, hzs⟩, hzx⟩ := hx (f ⁻¹' U) (hf.continuous.continuousAt.preimage_mem_nhds hU)
    exact ⟨f z, ⟨hzU, ⟨z, hzs, rfl⟩⟩, fun h ↦ hzx (hf.injective h)⟩
  simpa using hf_img

private theorem metrizableSpace_betaNat_of_continuous {Z : Type u} [TopologicalSpace Z]
    [MetrizableSpace Z] (f : Ultrafilter ℕ → Z) (hcont : Continuous f)
    (hinj : Function.Injective f) : MetrizableSpace (Ultrafilter ℕ) :=
  (hcont.isClosedEmbedding hinj).isEmbedding.metrizableSpace

/-- A space containing a copy of `βℕ` is not submetrizable (a compact subspace of a submetrizable
space is metrizable, hence sequentially compact, contradicting
`¬SeqCompactSpace (Ultrafilter ℕ)`). -/
theorem not_submetrizableSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬SubmetrizableSpace X := by
  intro hSub
  obtain ⟨f, hf⟩ := hX.out
  have hopen : ∀ U : Set X, IsOpen U → IsOpen (f ⁻¹' U) :=
    fun U hU ↦ hf.continuous.isOpen_preimage U hU
  have hfi := hf.injective
  obtain ⟨t, hle, hmet⟩ := hSub.exists_metrizable_le
  have hcont : @Continuous (Ultrafilter ℕ) X _ t f :=
    (@continuous_def (Ultrafilter ℕ) X _ t f).2 fun U hU ↦ hopen U (hle U hU)
  have hmet_beta : MetrizableSpace (Ultrafilter ℕ) :=
    @metrizableSpace_betaNat_of_continuous X t hmet f hcont hfi
  have hseq : SeqCompactSpace (Ultrafilter ℕ) := inferInstance
  exact StoneCechNaturals.not_seqCompactSpace hseq

/-- A space containing a copy of `βℕ` is not hereditarily Lindelöf (since `βℕ` contains a discrete
subspace of cardinality `𝔠`). -/
theorem not_hereditarilyLindelofSpace_of_containsBetaNat [hX : ContainsBetaNat X] :
    ¬HereditarilyLindelofSpace X := by
  intro hHL
  obtain ⟨f, hf⟩ := hX.out
  obtain ⟨s, hds, hcard⟩ := StoneCechNaturals.exists_discreteTopology_continuum_le_mk
  have hL : IsLindelof (f '' s) := hHL.isLindelof (f '' s)
  have hopen_s : ∀ x : s, ∃ U : Set X, IsOpen U ∧ U ∩ (f '' s) = {f x.val} := fun x ↦ by
    have h1 : IsOpen ({x} : Set s) := @isOpen_discrete s _ hds {x}
    rw [isOpen_induced_iff] at h1
    obtain ⟨V, hV, hVs⟩ := h1
    rw [hf.isInducing.isOpen_iff] at hV
    obtain ⟨U, hU, hpre⟩ := hV
    refine ⟨U, hU, ?_⟩
    ext y
    constructor
    · rintro ⟨hyU, ⟨z, hzs, rfl⟩⟩
      have hzV : z ∈ V := hpre ▸ hyU
      have hzx : (⟨z, hzs⟩ : s) ∈ ({x} : Set s) := hVs ▸ hzV
      rw [mem_singleton_iff] at hzx
      exact congrArg (fun w : s ↦ f w.val) hzx
    · rintro rfl
      have hxV : x.val ∈ V := by
        have : x ∈ Subtype.val ⁻¹' V := by rw [hVs]; rfl
        exact this
      exact ⟨by rw [← mem_preimage, hpre]; exact hxV, ⟨x.val, x.property, rfl⟩⟩
  choose U hUo hUi using hopen_s
  obtain ⟨t, ht_cnt, ht_cov⟩ := hL.elim_countable_subcover U hUo fun y hy ↦ by
    obtain ⟨z, hzs, rfl⟩ := hy
    exact mem_iUnion.2 ⟨⟨z, hzs⟩, (hUi ⟨z, hzs⟩ ▸ mem_singleton (f z)).1⟩
  have hsub : (Set.univ : Set s) ⊆ t := fun x _ ↦ by
    obtain ⟨z, hzt, hzU⟩ := mem_iUnion₂.1 (ht_cov ⟨x.val, x.property, rfl⟩)
    have hmem : f x.val ∈ U z ∩ (f '' s) := ⟨hzU, ⟨x.val, x.property, rfl⟩⟩
    rw [hUi z] at hmem
    have hxz : x = z := Subtype.ext (hf.injective hmem)
    exact hxz ▸ hzt
  have hcnt : Countable s := Set.countable_univ_iff.1 (ht_cnt.mono hsub)
  have hle : #s ≤ ℵ₀ := mk_le_aleph0
  exact (aleph0_lt_continuum.trans_le hcard).not_ge hle

/-! ### Concrete space witnesses -/

/-- The discrete real line has a closed discrete subset of cardinality `𝔠` (namely `univ`). -/
theorem discreteReals_closedDiscreteContinuum :
    ∃ s : Set (WithDiscreteTopology ℝ), IsClosed s ∧ IsDiscrete s ∧ (𝔠 : Cardinal.{0}) ≤ #s := by
  refine ⟨Set.univ, isClosed_univ, isDiscrete_iff_discreteTopology.2 inferInstance, ?_⟩
  rw [mk_univ, mk_congr (WithTopology.equiv ℝ ⊥), mk_real]

/-- The set `Set (Set ℝ)` of cardinality `2 ^ (2 ^ 𝔠) > 2 ^ 𝔠`. -/
abbrev SuperContinuum : Type := Set (Set ℝ)

/-- `SuperContinuum` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem superContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#SuperContinuum ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  have hmk : #SuperContinuum = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
    simp [SuperContinuum, mk_set, mk_real]
  rw [hmk]
  exact (cantor ((2 : Cardinal.{0}) ^ 𝔠)).not_ge

/-- `SuperContinuum` is uncountable. -/
theorem superContinuum_uncountable : Uncountable SuperContinuum := by
  rw [← aleph0_lt_mk_iff]
  exact (aleph0_lt_continuum.trans (cantor 𝔠)).trans (by
    have : #SuperContinuum = (2 : Cardinal.{0}) ^ ((2 : Cardinal.{0}) ^ 𝔠) := by
      simp [SuperContinuum, mk_set, mk_real]
    rw [this]
    exact cantor ((2 : Cardinal.{0}) ^ 𝔠))

/-- The discrete double power set of the reals, of cardinality `2 ^ (2 ^ 𝔠) > 2 ^ 𝔠`. -/
abbrev DiscreteSuperContinuum : Type := WithDiscreteTopology SuperContinuum

/-- `DiscreteSuperContinuum` is uncountable. -/
theorem discreteSuperContinuum_uncountable : Uncountable DiscreteSuperContinuum := by
  have : Uncountable SuperContinuum := superContinuum_uncountable
  exact (WithTopology.equiv SuperContinuum ⊥).symm.injective.uncountable

/-- `DiscreteSuperContinuum` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem discreteSuperContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#DiscreteSuperContinuum ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊥)]
  exact superContinuum_not_cardinalityAtMostTwoToContinuum

/-- `SuperContinuum` with the indiscrete topology is nontrivial. -/
theorem indiscreteSuperContinuum_nontrivial : Nontrivial (WithTopology SuperContinuum ⊤) := by
  have : Uncountable SuperContinuum := superContinuum_uncountable
  have : Uncountable (WithTopology SuperContinuum ⊤) :=
    (WithTopology.equiv SuperContinuum ⊤).symm.injective.uncountable
  infer_instance

/-- `SuperContinuum` with the indiscrete topology has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem indiscreteSuperContinuum_not_cardinalityAtMostTwoToContinuum :
    ¬(#(WithTopology SuperContinuum ⊤) ≤ (2 : Cardinal.{0}) ^ 𝔠) := by
  rw [mk_congr (WithTopology.equiv SuperContinuum ⊤)]
  exact superContinuum_not_cardinalityAtMostTwoToContinuum

end TopologyByExample.SizeTwoGapResolutions

end

end _Consolidated_015

-- Source: TopologyByExample.Theorems.SmallFiberEmbeddings
section _Consolidated_016

/-!
# Embeddings from arbitrarily close maps with small fibers

Suppose a nonempty family of continuous maps from a compact metric space to a
complete metric space can be approximated, within that family, by maps with
arbitrarily small fibers. Choosing successive approximations with retained
positive separation radii gives a uniformly convergent sequence whose limit
is injective. The construction keeps every earlier separation estimate, so
injectivity is proved independently of mere uniform convergence.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology Filter

namespace TopologyByExample.SmallFiberEmbeddings

variable {X Y : Type*} [MetricSpace X] [CompactSpace X] [MetricSpace Y]

/-- A map approximation with positive radii retained for every earlier stage. -/
structure Stage (F : Set C(X, Y)) (n : ℕ) where
  /-- The current continuous map. -/
  map : C(X, Y)
  /-- The map stays in the specified approximation family. -/
  mem : map ∈ F
  /-- Positive separation radii, with unused entries after the current stage. -/
  radius : ℕ → ℝ
  /-- Every radius is positive. -/
  radius_pos : ∀ i, 0 < radius i
  /-- Points separated at the current domain scale have a strict image separation. -/
  separates : ∀ x y, 1 / ((n : ℝ) + 1) ≤ dist x y →
    2 * radius n < dist (map x) (map y)

variable (F : Set C(X, Y))
variable (hF : ∀ f ∈ F, ∀ ε > 0, ∀ η > 0,
  ∃ g ∈ F, dist f g < ε ∧ ArcLike.HasSmallFibers g η)

include hF in
/-- The approximation hypothesis supplies an initial separating stage. -/
theorem exists_initial_stage (hne : F.Nonempty) : Nonempty (Stage F 0) := by
  obtain ⟨f, hf⟩ := hne
  obtain ⟨g, hg, _, hsmall⟩ := hF f hf 1 zero_lt_one 1 zero_lt_one
  obtain ⟨r, hr, _, hsep⟩ := ArcLike.HasSmallFibers.exists_separation_radius hsmall
  exact ⟨{ map := g
           mem := hg
           radius := fun _ ↦ r
           radius_pos := fun _ ↦ hr
           separates := by simpa using hsep }⟩

include hF in
/-- Each new map preserves all earlier error allowances and stores its own separation radius. -/
theorem exists_next_stage (n : ℕ) (P : Stage F n) :
    ∃ Q : Stage F (n + 1), (∀ i, i ≤ n → Q.radius i = P.radius i) ∧
      ∀ i, i ≤ n → dist P.map Q.map ≤ P.radius i / 2 / 2 ^ n := by
  classical
  let δ : Fin (n + 1) → ℝ := fun i ↦ P.radius i / 2 / 2 ^ n
  have hδ (i : Fin (n + 1)) : 0 < δ i := by
    have := P.radius_pos i
    dsimp [δ]
    positivity
  let ε := Finset.univ.inf' Finset.univ_nonempty δ
  have hε : 0 < ε := (Finset.lt_inf'_iff _).mpr fun i _ ↦ hδ i
  obtain ⟨g, hg, hdist, hsmall⟩ := hF P.map P.mem ε hε
    (1 / (((n + 1 : ℕ) : ℝ) + 1)) (by positivity)
  obtain ⟨r, hr, _, hsep⟩ := ArcLike.HasSmallFibers.exists_separation_radius hsmall
  let Q : Stage F (n + 1) :=
    { map := g
      mem := hg
      radius := Function.update P.radius (n + 1) r
      radius_pos := by
        intro i
        by_cases hi : i = n + 1
        · simp only [hi, Function.update_self]; exact hr
        · simpa only [Function.update_of_ne hi] using P.radius_pos i
      separates := by simpa only [Function.update_self] using hsep }
  refine ⟨Q, (fun i hi ↦ Function.update_of_ne (by omega) _ _), ?_⟩
  intro i hi
  exact hdist.le.trans (Finset.inf'_le _ (Finset.mem_univ (⟨i, by omega⟩ : Fin (n + 1))))

include hF in
/-- Arbitrarily close small-fiber approximations construct an actual closed embedding. -/
theorem exists_embedding [CompleteSpace Y] (hne : F.Nonempty) :
    ∃ e : C(X, Y), IsClosedEmbedding e := by
  classical
  choose next hradius hstep using exists_next_stage F hF
  let P : (n : ℕ) → Stage F n := Nat.rec (exists_initial_stage F hF hne).some next
  let r : ℕ → ℝ := fun i ↦ (P i).radius i
  let u : ℕ → C(X, Y) := fun n ↦ (P n).map
  have rpos (i : ℕ) : 0 < r i := (P i).radius_pos i
  have radius_eq (i n : ℕ) (hin : i ≤ n) : (P n).radius i = r i := by
    induction n with
    | zero =>
      have hi : i = 0 := by omega
      subst i
      rfl
    | succ n ih =>
      by_cases he : i = n + 1
      · subst i
        rfl
      · have hn : i ≤ n := by omega
        exact (hradius n (P n) i hn).trans (ih hn)
  have hbound (i n : ℕ) (hin : i ≤ n) : dist (u n) (u (n + 1)) ≤ r i / 2 / 2 ^ n := by
    have h := hstep n (P n) i hin
    rw [radius_eq i n hin] at h
    exact h
  have hcauchy : CauchySeq u :=
    cauchySeq_of_le_geometric_two (C := r 0) (fun n ↦ hbound 0 n (Nat.zero_le n))
  obtain ⟨e, he⟩ := cauchySeq_tendsto_of_complete hcauchy
  have herror (i : ℕ) : dist (u i) e ≤ r i := by
    let v : ℕ → C(X, Y) := fun n ↦ u (max i n)
    have hvs (n : ℕ) : dist (v n) (v (n + 1)) ≤ r i / 2 / 2 ^ n := by
      have hr := rpos i
      by_cases hin : i ≤ n
      · simpa only [v, max_eq_right hin, max_eq_right (show i ≤ n + 1 by omega)]
          using hbound i n hin
      · simp only [v, max_eq_left (show n ≤ i by omega),
          max_eq_left (show n + 1 ≤ i by omega), dist_self]
        positivity
    have heq : v =ᶠ[atTop] u := by
      filter_upwards [eventually_ge_atTop i] with n hn
      exact congrArg u (max_eq_right hn)
    have hv : Tendsto v atTop (𝓝 e) := he.congr' heq.symm
    have hb := dist_le_of_le_geometric_two_of_tendsto₀ (C := r i) hvs hv
    simpa only [v, max_eq_left (Nat.zero_le i)] using hb
  have hinj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨i, hi⟩ := exists_nat_one_div_lt (dist_pos.mpr hne)
    have hsep := (P i).separates x y hi.le
    have hx := (ContinuousMap.dist_apply_le_dist x).trans (herror i)
    have hy := (ContinuousMap.dist_apply_le_dist y).trans (herror i)
    have htri := dist_triangle (u i x) (e x) (u i y)
    rw [hxy] at htri hx
    rw [dist_comm (e y)] at htri
    change 2 * r i < dist (u i x) (u i y) at hsep
    linarith
  exact ⟨e, e.continuous.isClosedEmbedding hinj⟩

end TopologyByExample.SmallFiberEmbeddings

end
end

end _Consolidated_016

-- Source: TopologyByExample.Theorems.TriageBatch10Theorems
section _Consolidated_017

/-!
# Triage batch 10 theorems

Formalizations resolving unary operator transfer candidates from open-problem triage batch 10:

* `ClosedExtension` preserves `HasCountableDispersionSet`, `HasNontrivialConvergentSequence`,
  `RadialSpace`, `SequentialSpace`, `FrechetUrysohnSpace`, `CountablyTightSpace`, countable extent,
  limit-point compactness, and `¬ closed-discrete-continuum`, and reflects `ContainsBetaNat`.
* `OnePoint` reflects `NoetherianSpace`, `HereditarilyLindelofSpace`, and `ContainsBetaNat`, and
  preserves `HasClosedPoint` and `BaireSpace`.
* `ℕ → X` preserves `HasClosedPoint`.
* `UniformCone` preserves `PseudocompactSpace`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

universe u v

/-! ### Shared helper for reflecting `ContainsBetaNat` through a co-singleton embedding -/

private theorem continuous_ultrafilter_map {α β : Type*} (g : α → β) :
    Continuous (Ultrafilter.map g : Ultrafilter α → Ultrafilter β) := by
  rw [continuous_generateFrom_iff]
  rintro _ ⟨s, rfl⟩
  change IsOpen {u : Ultrafilter α | g ⁻¹' s ∈ u}
  exact isOpen_generateFrom_of_mem ⟨g ⁻¹' s, rfl⟩

private theorem isEmbedding_ultrafilter_map_of_injective {α β : Type*} {g : α → β}
    (hg : Function.Injective g) :
    IsEmbedding (Ultrafilter.map g : Ultrafilter α → Ultrafilter β) := by
  refine (continuous_ultrafilter_map g).isClosedEmbedding ?_ |>.isEmbedding
  intro u v huv
  ext s
  have h1 : g '' s ∈ Ultrafilter.map g u ↔ g '' s ∈ Ultrafilter.map g v := by rw [huv]
  simpa only [Ultrafilter.mem_map, hg.preimage_image] using h1

private theorem containsBetaNat_of_embedding_compl_singleton {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y]
    {ι : X → Y} (hι : IsEmbedding ι) (p : Y) (hrange : range ι = {p}ᶜ)
    (hY : ContainsBetaNat Y) : ContainsBetaNat X := by
  obtain ⟨f, hf⟩ := hY
  let e0 : ℕ → ℕ := fun n ↦ 2 * n
  let e1 : ℕ → ℕ := fun n ↦ 2 * n + 1
  have he0 : Function.Injective e0 := fun a b h ↦ by dsimp [e0] at h; omega
  have he1 : Function.Injective e1 := fun a b h ↦ by dsimp [e1] at h; omega
  have hdisj : Disjoint (range (Ultrafilter.map e0)) (range (Ultrafilter.map e1)) := by
    rw [Set.disjoint_left]
    rintro w ⟨u, rfl⟩ ⟨v, hv⟩
    have h0 : range e0 ∈ Ultrafilter.map e0 u := by
      rw [Ultrafilter.mem_map]
      have : e0 ⁻¹' range e0 = Set.univ := by ext n; simp
      rw [this]
      exact Filter.univ_mem
    have h1 : range e1 ∈ Ultrafilter.map e1 v := by
      rw [Ultrafilter.mem_map]
      have : e1 ⁻¹' range e1 = Set.univ := by ext n; simp
      rw [this]
      exact Filter.univ_mem
    rw [hv] at h1
    have hinter : (range e0 ∩ range e1) ∈ Ultrafilter.map e0 u := Filter.inter_mem h0 h1
    have hempty : range e0 ∩ range e1 = ∅ := by
      ext k
      simp only [mem_inter_iff, mem_range, mem_empty_iff_false, iff_false, not_and]
      rintro ⟨a, rfl⟩ ⟨b, hb⟩
      dsimp [e0, e1] at hb
      omega
    rw [hempty] at hinter
    exact (Ultrafilter.map e0 u).empty_notMem hinter
  have hsub_or : (∀ u, f (Ultrafilter.map e0 u) ≠ p) ∨ (∀ u, f (Ultrafilter.map e1 u) ≠ p) := by
    by_contra h
    push Not at h
    obtain ⟨⟨u, hu⟩, ⟨v, hv⟩⟩ := h
    have heq : Ultrafilter.map e0 u = Ultrafilter.map e1 v := hf.injective (hu.trans hv.symm)
    exact Set.disjoint_left.1 hdisj ⟨u, rfl⟩ ⟨v, heq.symm⟩
  have lift : ∀ (e : ℕ → ℕ), Function.Injective e →
      (∀ u, f (Ultrafilter.map e u) ≠ p) → ContainsBetaNat X := by
    intro e he hne
    have hmem : ∀ u, f (Ultrafilter.map e u) ∈ range ι := fun u ↦ by
      rw [hrange]
      exact hne u
    choose g hg using hmem
    have hcomp : ι ∘ g = f ∘ Ultrafilter.map e := funext hg
    have hfe : IsEmbedding (f ∘ Ultrafilter.map e) :=
      hf.comp (isEmbedding_ultrafilter_map_of_injective he)
    have hgemb : IsEmbedding g := by
      refine ⟨⟨?_⟩, ?_⟩
      · rw [hfe.eq_induced, ← hcomp, hι.eq_induced, induced_compose]
      · intro a b hab
        exact hfe.injective (by simpa only [Function.comp_apply, ← hg] using congrArg ι hab)
    exact ⟨⟨g, hgemb⟩⟩
  rcases hsub_or with h0 | h1
  · exact lift e0 he0 h0
  · exact lift e1 he1 h1

/-! ### `ClosedExtension` transfers -/

/-- The closed extension preserves having a countable dispersion set. -/
theorem closedExtension_hasCountableDispersionSet {X : Type u} [TopologicalSpace X]
    (hX : HasCountableDispersionSet X) : HasCountableDispersionSet (ClosedExtension X) := by
  obtain ⟨D, hDc, hDtd⟩ := hX.exists_set
  refine ⟨⟨insert ClosedExtension.point (ClosedExtension.some '' D),
    (hDc.image _).insert _, ?_⟩⟩
  have hcompl : (insert ClosedExtension.point (ClosedExtension.some '' D))ᶜ =
      ClosedExtension.some '' Dᶜ := by
    ext z
    cases z with
    | point => simp
    | coe x => simp [ClosedExtension.some_injective.mem_set_image]
  rw [hcompl]
  intro s hs hpre
  have hsub : ClosedExtension.some ⁻¹' s ⊆ Dᶜ := by
    intro x hx
    have : ClosedExtension.some x ∈ ClosedExtension.some '' Dᶜ := hs hx
    rwa [ClosedExtension.some_injective.mem_set_image] at this
  have hpre' : IsPreconnected (ClosedExtension.some ⁻¹' s) := by
    intro U V hUo hVo hcov hU hV
    let U' : Set (ClosedExtension X) := insert ClosedExtension.point (ClosedExtension.some '' U)
    let V' : Set (ClosedExtension X) := insert ClosedExtension.point (ClosedExtension.some '' V)
    have hU'o : IsOpen U' := ⟨by simpa [U'] using hUo, fun _ ↦ mem_insert _ _⟩
    have hV'o : IsOpen V' := ⟨by simpa [V'] using hVo, fun _ ↦ mem_insert _ _⟩
    have hcov' : s ⊆ U' ∪ V' := by
      intro z hz
      obtain ⟨x, _, rfl⟩ := hs hz
      rcases hcov hz with hxU | hxV
      · exact Or.inl (mem_insert_of_mem _ ⟨x, hxU, rfl⟩)
      · exact Or.inr (mem_insert_of_mem _ ⟨x, hxV, rfl⟩)
    have hU'ne : (s ∩ U').Nonempty := by
      obtain ⟨x, hxs, hxU⟩ := hU
      exact ⟨ClosedExtension.some x, hxs, mem_insert_of_mem _ ⟨x, hxU, rfl⟩⟩
    have hV'ne : (s ∩ V').Nonempty := by
      obtain ⟨x, hxs, hxV⟩ := hV
      exact ⟨ClosedExtension.some x, hxs, mem_insert_of_mem _ ⟨x, hxV, rfl⟩⟩
    obtain ⟨z, hzs, hzU', hzV'⟩ := hpre U' V' hU'o hV'o hcov' hU'ne hV'ne
    obtain ⟨x, _, rfl⟩ := hs hzs
    rcases hzU' with hp | ⟨x1, hx1U, h1⟩
    · exact (ClosedExtension.some_ne_point x hp).elim
    · rcases hzV' with hp | ⟨x2, hx2V, h2⟩
      · exact (ClosedExtension.some_ne_point x hp).elim
      · exact ⟨x, hzs, ClosedExtension.some_injective h1 ▸ hx1U,
          ClosedExtension.some_injective h2 ▸ hx2V⟩
  have hss : (ClosedExtension.some ⁻¹' s).Subsingleton := hDtd _ hsub hpre'
  intro a ha b hb
  obtain ⟨x, _, rfl⟩ := hs ha
  obtain ⟨y, _, rfl⟩ := hs hb
  exact congrArg ClosedExtension.some (hss ha hb)

/-- The closed extension reflects containing a copy of `βℕ`. -/
theorem closedExtension_containsBetaNat_reflects {X : Type u} [TopologicalSpace X]
    (h : ContainsBetaNat (ClosedExtension X)) : ContainsBetaNat X :=
  containsBetaNat_of_embedding_compl_singleton
    ClosedExtension.isClosedEmbedding_some.isEmbedding
    ClosedExtension.point ClosedExtension.range_some h

/-- The closed extension preserves having a nontrivial convergent sequence. -/
theorem closedExtension_hasNontrivialConvergentSequence {X : Type u} [TopologicalSpace X]
    (h : HasNontrivialConvergentSequence X) :
    HasNontrivialConvergentSequence (ClosedExtension X) := by
  obtain ⟨f, x, hfinj, hftend⟩ := h
  exact ⟨⟨ClosedExtension.some ∘ f, ClosedExtension.some x,
    ClosedExtension.some_injective.comp hfinj,
    (ClosedExtension.isClosedEmbedding_some.continuous.tendsto x).comp hftend⟩⟩

private theorem closedExtension_tendsto_point (X : Type u) [TopologicalSpace X]
    (z : ClosedExtension X) :
    Tendsto (fun _ : ℕ ↦ (ClosedExtension.point : ClosedExtension X)) atTop (𝓝 z) := by
  rw [tendsto_nhds]
  intro U hUo hzU
  have hpU : ClosedExtension.point ∈ U := hUo.2 ⟨z, hzU⟩
  exact Filter.Eventually.of_forall fun _ ↦ hpU

/-- The closed extension preserves radiality. -/
theorem closedExtension_radialSpace {X : Type u} [TopologicalSpace X]
    (hX : RadialSpace X) : RadialSpace (ClosedExtension X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  by_cases hpA : ClosedExtension.point ∈ A
  · let lin : LinearOrder ({ClosedExtension.point} : Set (ClosedExtension X)) :=
      LinearOrder.lift' (fun _ ↦ (0 : ℕ))
        (fun a b _ ↦ Subtype.ext (a.property.trans b.property.symm))
    have hwf : WellFoundedLT ({ClosedExtension.point} : Set (ClosedExtension X)) :=
      InvImage.wf (fun _ ↦ (0 : ℕ)) Nat.lt_wfRel.wf
    refine ⟨{ClosedExtension.point}, ⟨⟨ClosedExtension.point, rfl⟩⟩,
      lin, hwf, singleton_subset_iff.2 hpA, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hzU
    exact Filter.Eventually.of_forall fun y ↦ by
      rw [y.property]
      exact hUo.2 ⟨z, hzU⟩
  · cases z with
    | point =>
      rw [mem_closure_iff] at hz
      obtain ⟨y, hyU, hyA⟩ := hz {ClosedExtension.point} ClosedExtension.isOpen_singleton_point rfl
      exact (hpA (hyU ▸ hyA)).elim
    | coe x =>
      have hxcl : x ∈ closure (ClosedExtension.some ⁻¹' A) := by
        have hAeq : A = ClosedExtension.some '' (ClosedExtension.some ⁻¹' A) := by
          ext w
          cases w with
          | point => simp [hpA]
          | coe y => simp
        rw [hAeq, ClosedExtension.isClosedEmbedding_some.closure_image_eq] at hz
        rwa [ClosedExtension.some_injective.mem_set_image] at hz
      obtain ⟨S, hSne, hSlin, hSwf, hSA, hStend⟩ := hX.out _ x hxcl
      let e : S ≃ (ClosedExtension.some '' S : Set (ClosedExtension X)) :=
        Equiv.Set.image ClosedExtension.some S ClosedExtension.some_injective
      let hne' : Nonempty (ClosedExtension.some '' S : Set (ClosedExtension X)) :=
        ⟨e (Classical.arbitrary S)⟩
      let hlin' : LinearOrder (ClosedExtension.some '' S : Set (ClosedExtension X)) :=
        LinearOrder.lift' e.symm e.symm.injective
      have hwf' : WellFoundedLT (ClosedExtension.some '' S : Set (ClosedExtension X)) :=
        InvImage.wf e.symm hSwf
      refine ⟨ClosedExtension.some '' S, hne', hlin', hwf', ?_, ?_⟩
      · rintro _ ⟨y, hyS, rfl⟩
        exact hSA hyS
      · have hmono : Tendsto e.symm atTop atTop := by
          rw [tendsto_atTop_atTop]
          intro a
          refine ⟨e a, fun b hb ↦ ?_⟩
          have : e.symm (e a) ≤ e.symm b := hb
          simpa using this
        have hcomp := (ClosedExtension.isClosedEmbedding_some.continuous.tendsto x).comp
          (hStend.comp hmono)
        convert hcomp using 1
        funext y
        change y.val = ClosedExtension.some (e.symm y).val
        have h1 := congrArg Subtype.val (Equiv.apply_symm_apply e y)
        exact h1.symm

/-- The closed extension preserves sequentiality. -/
theorem closedExtension_sequentialSpace {X : Type u} [TopologicalSpace X]
    (hX : SequentialSpace X) : SequentialSpace (ClosedExtension X) := by
  let _ := hX
  refine ⟨fun s hs ↦ ?_⟩
  by_cases hps : ClosedExtension.point ∈ s
  · have huniv : s = Set.univ := by
      ext z
      simp only [mem_univ, iff_true]
      exact hs (fun _ ↦ hps) (closedExtension_tendsto_point X z)
    rw [huniv]
    exact isClosed_univ
  · have hpre_seq : IsSeqClosed (ClosedExtension.some ⁻¹' s) := by
      intro f x hf hftend
      exact hs (fun n ↦ hf n)
        ((ClosedExtension.isClosedEmbedding_some.continuous.tendsto x).comp hftend)
    have hpre_closed : IsClosed (ClosedExtension.some ⁻¹' s) := hpre_seq.isClosed
    have hseq : s = ClosedExtension.some '' (ClosedExtension.some ⁻¹' s) := by
      ext w
      cases w with
      | point => simp [hps]
      | coe y => simp
    rw [hseq]
    exact ClosedExtension.isClosedEmbedding_some.isClosedMap _ hpre_closed

/-- The closed extension preserves being Fréchet–Urysohn. -/
theorem closedExtension_frechetUrysohnSpace {X : Type u} [TopologicalSpace X]
    (hX : FrechetUrysohnSpace X) : FrechetUrysohnSpace (ClosedExtension X) := by
  let _ := hX
  refine ⟨fun s z hz ↦ ?_⟩
  by_cases hps : ClosedExtension.point ∈ s
  · exact ⟨fun _ ↦ ClosedExtension.point, fun _ ↦ hps, closedExtension_tendsto_point X z⟩
  · cases z with
    | point =>
      rw [mem_closure_iff] at hz
      obtain ⟨y, hyU, hyA⟩ := hz {ClosedExtension.point} ClosedExtension.isOpen_singleton_point rfl
      exact (hps (hyU ▸ hyA)).elim
    | coe x =>
      have hxcl : x ∈ closure (ClosedExtension.some ⁻¹' s) := by
        have hseq : s = ClosedExtension.some '' (ClosedExtension.some ⁻¹' s) := by
          ext w
          cases w with
          | point => simp [hps]
          | coe y => simp
        rw [hseq, ClosedExtension.isClosedEmbedding_some.closure_image_eq] at hz
        rwa [ClosedExtension.some_injective.mem_set_image] at hz
      have hxseq : x ∈ seqClosure (ClosedExtension.some ⁻¹' s) :=
        FrechetUrysohnSpace.closure_subset_seqClosure _ hxcl
      obtain ⟨f, hf, hftend⟩ := hxseq
      exact ⟨ClosedExtension.some ∘ f, fun n ↦ hf n,
        (ClosedExtension.isClosedEmbedding_some.continuous.tendsto x).comp hftend⟩

/-- The closed extension preserves countable tightness. -/
theorem closedExtension_countablyTightSpace {X : Type u} [TopologicalSpace X]
    (hX : CountablyTightSpace X) : CountablyTightSpace (ClosedExtension X) := by
  refine ⟨fun A z hz ↦ ?_⟩
  by_cases hpA : ClosedExtension.point ∈ A
  · refine ⟨{ClosedExtension.point}, singleton_subset_iff.2 hpA, countable_singleton _, ?_⟩
    rw [ClosedExtension.closure_singleton_point]
    exact mem_univ z
  · cases z with
    | point =>
      rw [mem_closure_iff] at hz
      obtain ⟨y, hyU, hyA⟩ := hz {ClosedExtension.point} ClosedExtension.isOpen_singleton_point rfl
      exact (hpA (hyU ▸ hyA)).elim
    | coe x =>
      have hxcl : x ∈ closure (ClosedExtension.some ⁻¹' A) := by
        have hAeq : A = ClosedExtension.some '' (ClosedExtension.some ⁻¹' A) := by
          ext w
          cases w with
          | point => simp [hpA]
          | coe y => simp
        rw [hAeq, ClosedExtension.isClosedEmbedding_some.closure_image_eq] at hz
        rwa [ClosedExtension.some_injective.mem_set_image] at hz
      obtain ⟨C, hCA, hCc, hxC⟩ := hX.out _ x hxcl
      refine ⟨ClosedExtension.some '' C, ?_, hCc.image _, ?_⟩
      · rintro _ ⟨y, hyC, rfl⟩
        exact hCA hyC
      · rw [ClosedExtension.isClosedEmbedding_some.closure_image_eq]
        exact ⟨x, hxC, rfl⟩

/-- The closed extension preserves countable extent. -/
theorem closedExtension_countableExtent {X : Type u} [TopologicalSpace X]
    (hX : ∀ s : Set X, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set (ClosedExtension X), ¬ s.Countable → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  have hpre_unc : ¬ (ClosedExtension.some ⁻¹' s).Countable := by
    intro hc
    apply hs
    have hsub : s ⊆ insert ClosedExtension.point
        (ClosedExtension.some '' (ClosedExtension.some ⁻¹' s)) := by
      intro z hz
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
    exact ((hc.image _).insert _).mono hsub
  obtain ⟨x, hx⟩ := hX _ hpre_unc
  refine ⟨ClosedExtension.some x, ?_⟩
  rw [accPt_iff_nhds] at hx ⊢
  intro U hU
  obtain ⟨y, ⟨hyU, hys⟩, hyx⟩ := hx (ClosedExtension.some ⁻¹' U)
    (ClosedExtension.isClosedEmbedding_some.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨ClosedExtension.some y, ⟨hyU, hys⟩, fun h ↦ hyx (ClosedExtension.some_injective h)⟩

/-- The closed extension preserves limit-point compactness. -/
theorem closedExtension_limitPointCompact {X : Type u} [TopologicalSpace X]
    (hX : ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s)) :
    ∀ s : Set (ClosedExtension X), s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  have hpre_inf : (ClosedExtension.some ⁻¹' s).Infinite := by
    intro hfin
    apply hs
    have hsub : s ⊆ insert ClosedExtension.point
        (ClosedExtension.some '' (ClosedExtension.some ⁻¹' s)) := by
      intro z hz
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
    exact ((hfin.image _).insert _).subset hsub
  obtain ⟨x, hx⟩ := hX _ hpre_inf
  refine ⟨ClosedExtension.some x, ?_⟩
  rw [accPt_iff_nhds] at hx ⊢
  intro U hU
  obtain ⟨y, ⟨hyU, hys⟩, hyx⟩ := hx (ClosedExtension.some ⁻¹' U)
    (ClosedExtension.isClosedEmbedding_some.continuous.continuousAt.preimage_mem_nhds hU)
  exact ⟨ClosedExtension.some y, ⟨hyU, hys⟩, fun h ↦ hyx (ClosedExtension.some_injective h)⟩

/-- The closed extension reflects having a closed discrete subset of cardinality at least `𝔠`. -/
theorem closedExtension_closedDiscreteContinuum_reflects {X : Type u} [TopologicalSpace X]
    (h : ∃ s : Set (ClosedExtension X), IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  obtain ⟨s, hscl, hsdisc, hscard⟩ := h
  refine ⟨ClosedExtension.some ⁻¹' s,
    hscl.preimage ClosedExtension.isClosedEmbedding_some.continuous, ?_, ?_⟩
  · rw [isDiscrete_iff_discreteTopology] at hsdisc ⊢
    rw [discreteTopology_iff_isOpen_singleton]
    intro x
    have hopen_img : IsOpen ({(⟨ClosedExtension.some x.val, x.property⟩ : s)} : Set s) :=
      isOpen_discrete _
    let f : ↥(ClosedExtension.some ⁻¹' s) → ↥s := fun y ↦ ⟨ClosedExtension.some y.val, y.property⟩
    have hfc : Continuous f :=
      (ClosedExtension.isClosedEmbedding_some.continuous.comp continuous_subtypeVal).subtype_mk _
    have hpre : f ⁻¹' {⟨ClosedExtension.some x.val, x.property⟩} = {x} := by
      ext y
      simp [f, Subtype.ext_iff]
    exact hpre ▸ hopen_img.preimage hfc
  · have hsub : s ⊆ insert ClosedExtension.point
        (ClosedExtension.some '' (ClosedExtension.some ⁻¹' s)) := by
      intro z hz
      cases z with
      | point => exact mem_insert _ _
      | coe x => exact mem_insert_of_mem _ ⟨x, hz, rfl⟩
    have hle : #s ≤ #(ClosedExtension.some ⁻¹' s) + 1 := by
      calc #s ≤ #(insert ClosedExtension.point
              (ClosedExtension.some '' (ClosedExtension.some ⁻¹' s)) : Set (ClosedExtension X)) :=
            Cardinal.mk_le_mk_of_subset hsub
        _ ≤ #(ClosedExtension.some '' (ClosedExtension.some ⁻¹' s)) + 1 := Cardinal.mk_insert_le
        _ = #(ClosedExtension.some ⁻¹' s) + 1 := by
            rw [Cardinal.mk_image_eq ClosedExtension.some_injective]
    by_contra hlt
    have hlt' : #(ClosedExtension.some ⁻¹' s) < 𝔠 := not_le.1 hlt
    have h1lt : (1 : Cardinal.{u}) < Cardinal.continuum.{u} :=
      lt_of_lt_of_le (by simp [Cardinal.one_lt_aleph0]) Cardinal.aleph0_le_continuum
    have hsum : #(ClosedExtension.some ⁻¹' s) + 1 < 𝔠 :=
      Cardinal.add_lt_of_lt Cardinal.aleph0_le_continuum hlt' h1lt
    exact not_lt_of_ge (hscard.trans hle) hsum

/-! ### `OnePoint` transfers -/

/-- The one-point compactification reflects Noetherianity. -/
theorem onePoint_noetherianSpace_reflects {X : Type u} [TopologicalSpace X]
    (h : NoetherianSpace (OnePoint X)) : NoetherianSpace X := by
  let _ := h
  exact (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding.noetherianSpace

/-- The one-point compactification reflects hereditary Lindelöfness. -/
theorem onePoint_hereditarilyLindelofSpace_reflects {X : Type u} [TopologicalSpace X]
    (h : HereditarilyLindelofSpace (OnePoint X)) : HereditarilyLindelofSpace X := by
  let _ := h
  refine ⟨fun s _ ↦ ?_⟩
  exact (OnePoint.isOpenEmbedding_coe (X := X)).isInducing.isLindelof_iff.2
    (HereditarilyLindelofSpace.isLindelof _)

/-- The one-point compactification preserves having a closed point. -/
theorem onePoint_hasClosedPoint {X : Type u} [TopologicalSpace X]
    (h : HasClosedPoint X) : HasClosedPoint (OnePoint X) := by
  obtain ⟨x, hx⟩ := h.exists_isClosed
  refine ⟨⟨OnePoint.some x, ?_⟩⟩
  rw [← isOpen_compl_iff, OnePoint.isOpen_iff_of_mem (by simp)]
  have hpre : (OnePoint.some : X → OnePoint X) ⁻¹' ({OnePoint.some x}ᶜ) = {x}ᶜ := by
    ext y
    simp
  rw [hpre, compl_compl]
  exact ⟨hx, isCompact_singleton⟩

/-- The one-point compactification reflects containing a copy of `βℕ`. -/
theorem onePoint_containsBetaNat_reflects {X : Type u} [TopologicalSpace X]
    (h : ContainsBetaNat (OnePoint X)) : ContainsBetaNat X := by
  refine containsBetaNat_of_embedding_compl_singleton
    (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding (OnePoint.infty : OnePoint X) ?_ h
  ext z
  cases z <;> simp

/-- The one-point compactification preserves being a Baire space. -/
theorem onePoint_baireSpace {X : Type u} [TopologicalSpace X]
    (hX : BaireSpace X) : BaireSpace (OnePoint X) := by
  let _ := hX
  refine ⟨fun U hUo hUd ↦ ?_⟩
  rw [dense_iff_inter_open]
  intro V hVo hVne
  by_cases hVinf : (V ∩ range (OnePoint.some : X → OnePoint X)).Nonempty
  · have hpre_open : ∀ n, IsOpen ((OnePoint.some : X → OnePoint X) ⁻¹' U n) := fun n ↦
      (hUo n).preimage OnePoint.continuous_coe
    have hpre_dense : ∀ n, Dense ((OnePoint.some : X → OnePoint X) ⁻¹' U n) := by
      intro n
      rw [dense_iff_inter_open]
      intro W hWo hWne
      have hW' : IsOpen ((OnePoint.some : X → OnePoint X) '' W) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap W hWo
      obtain ⟨z, hzW', hzU⟩ := (dense_iff_inter_open.1 (hUd n)) _ hW' (hWne.image _)
      obtain ⟨x, hxW, rfl⟩ := hzW'
      exact ⟨x, hxW, hzU⟩
    have hd := dense_iInter_of_isOpen hpre_open hpre_dense
    have hVpre_ne : ((OnePoint.some : X → OnePoint X) ⁻¹' V).Nonempty := by
      obtain ⟨_, hv, x, rfl⟩ := hVinf
      exact ⟨x, hv⟩
    obtain ⟨x, hxV, hxU⟩ := (dense_iff_inter_open.1 hd) _
      (hVo.preimage OnePoint.continuous_coe) hVpre_ne
    exact ⟨OnePoint.some x, hxV, by simpa using hxU⟩
  · have hVeq : V = {(OnePoint.infty : OnePoint X)} := by
      ext z
      cases z with
      | infty =>
        simp only [mem_singleton_iff, iff_true]
        obtain ⟨w, hw⟩ := hVne
        cases w with
        | infty => exact hw
        | coe x => exact (hVinf ⟨OnePoint.some x, hw, x, rfl⟩).elim
      | coe x =>
        simp only [mem_singleton_iff, OnePoint.coe_ne_infty, iff_false]
        intro hx
        exact hVinf ⟨OnePoint.some x, hx, x, rfl⟩
    have hinf_mem : ∀ n, (OnePoint.infty : OnePoint X) ∈ U n := by
      intro n
      obtain ⟨z, hzV, hzU⟩ := (dense_iff_inter_open.1 (hUd n)) V hVo hVne
      rw [hVeq, mem_singleton_iff] at hzV
      exact hzV ▸ hzU
    exact ⟨OnePoint.infty, hVeq ▸ rfl, mem_iInter.2 hinf_mem⟩

/-! ### `CountablePower` transfers -/

/-- A countable power preserves having a closed point. -/
theorem countablePower_hasClosedPoint {X : Type u} [TopologicalSpace X]
    (h : HasClosedPoint X) : HasClosedPoint (ℕ → X) := by
  obtain ⟨x, hx⟩ := h.exists_isClosed
  refine ⟨⟨fun _ ↦ x, ?_⟩⟩
  have heq : ({fun _ : ℕ ↦ x} : Set (ℕ → X)) = ⋂ n : ℕ, (fun f : ℕ → X ↦ f n) ⁻¹' {x} := by
    ext f
    simp [funext_iff]
  rw [heq]
  exact isClosed_iInter fun n ↦ hx.preimage (continuous_apply n)

/-! ### `UniformCone` transfers -/

/-- The uniform-height cone preserves pseudocompactness. -/
theorem uniformCone_pseudocompactSpace {X : Type u} [TopologicalSpace X]
    (hX : PseudocompactSpace X) : PseudocompactSpace (UniformCone X) := by
  refine ⟨fun f ↦ ?_⟩
  have hcont_at : ContinuousAt f UniformCone.apex := f.continuous.continuousAt
  have hnbhd : f ⁻¹' Metric.ball (f UniformCone.apex) 1 ∈ 𝓝 (UniformCone.apex : UniformCone X) :=
    hcont_at (Metric.ball_mem_nhds _ zero_lt_one)
  rw [mem_nhds_iff] at hnbhd
  obtain ⟨U, hUf, hUo, haU⟩ := hnbhd
  obtain ⟨ε, hε, hstrip⟩ := (UniformCone.isOpen_iff U).1 hUo |>.2 haU
  let δ : ℝ := min (ε / 2) 1
  have hδpos : 0 < δ := lt_min (half_pos hε) zero_lt_one
  have hδle : δ ≤ 1 := min_le_right _ _
  have hδlt : δ < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  let I : Type := ↥(Icc δ 1)
  have : CompactSpace I := isCompact_iff_compactSpace.1 isCompact_Icc
  have : Nonempty I := ⟨⟨δ, left_mem_Icc.2 hδle⟩⟩
  let embed : X × I → UniformCone X :=
    fun p ↦ UniformCone.of (p.1, ⟨p.2.val, lt_of_lt_of_le hδpos p.2.property.1, p.2.property.2⟩)
  have hembed_cont : Continuous embed :=
    UniformCone.continuous_of.comp
      (continuous_fst.prodMk ((continuous_subtypeVal.comp continuous_snd).subtype_mk _))
  let g : C(X × I, ℝ) := f.comp ⟨embed, hembed_cont⟩
  have hbdd_top : ∀ x : X, ∃ t : I, ∀ s : I, g (x, s) ≤ g (x, t) := fun x ↦
    isCompact_univ.exists_isMaxOn univ_nonempty
      (g.continuous.comp (continuous_const.prodMk continuous_id)).continuousOn |>
      fun ⟨t, _, ht⟩ ↦ ⟨t, fun s ↦ ht (mem_univ s)⟩
  have hbdd_bot : ∀ x : X, ∃ t : I, ∀ s : I, g (x, t) ≤ g (x, s) := fun x ↦
    isCompact_univ.exists_isMinOn univ_nonempty
      (g.continuous.comp (continuous_const.prodMk continuous_id)).continuousOn |>
      fun ⟨t, _, ht⟩ ↦ ⟨t, fun s ↦ ht (mem_univ s)⟩
  let supG : X → ℝ := fun x ↦ ⨆ s : I, g (x, s)
  let infG : X → ℝ := fun x ↦ ⨅ s : I, g (x, s)
  have hsup_cont : Continuous supG := by
    rw [continuous_iff_continuousAt]
    intro x
    rw [Metric.continuousAt_iff']
    intro η hη
    have htube : ∀ s : I, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
        ∃ V : Set I, IsOpen V ∧ s ∈ V ∧ ∀ p ∈ W ×ˢ V, dist (g p) (g (x, s)) < η / 2 := by
      intro s
      have hmem : g ⁻¹' Metric.ball (g (x, s)) (η / 2) ∈ 𝓝 (x, s) :=
        g.continuous.continuousAt (Metric.ball_mem_nhds _ (half_pos hη))
      rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
      obtain ⟨W₀, hW₀, V₀, hV₀, hsub⟩ := hmem
      obtain ⟨W, hWW₀, hWo, hxW⟩ := mem_nhds_iff.1 hW₀
      obtain ⟨V, hVV₀, hVo, hsV⟩ := mem_nhds_iff.1 hV₀
      exact ⟨W, hWo, hxW, V, hVo, hsV, fun p hp ↦ hsub ⟨hWW₀ hp.1, hVV₀ hp.2⟩⟩
    choose W hWo hxW V hVo hsV hdist using htube
    obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover V hVo (fun s _ ↦ mem_iUnion.2 ⟨s, hsV s⟩)
    refine Filter.mem_of_superset
      ((isOpen_biInter_finset (s := F) fun s _ ↦ hWo s).mem_nhds
        (mem_iInter₂.2 fun s _ ↦ hxW s))
      fun y hy ↦ ?_
    have hpt : ∀ s : I, |g (y, s) - g (x, s)| < η := by
      intro s
      have hsF : s ∈ ⋃ t ∈ F, V t := hF (mem_univ s)
      simp only [mem_iUnion] at hsF
      obtain ⟨t, htF, hst⟩ := hsF
      have hyW : y ∈ W t := mem_iInter₂.1 hy t htF
      have d1 : dist (g (y, s)) (g (x, t)) < η / 2 := hdist t (y, s) ⟨hyW, hst⟩
      have d2 : dist (g (x, s)) (g (x, t)) < η / 2 := hdist t (x, s) ⟨hxW t, hst⟩
      have d3 : dist (g (y, s)) (g (x, s)) < η :=
        lt_of_le_of_lt (dist_triangle_right _ _ _) (by linarith)
      simpa [Real.dist_eq] using d3
    obtain ⟨ty, hty⟩ := hbdd_top y
    obtain ⟨tx, htx⟩ := hbdd_top x
    have hsy : supG y = g (y, ty) := le_antisymm (ciSup_le hty)
      (le_ciSup ⟨g (y, ty), by rintro _ ⟨s, rfl⟩; exact hty s⟩ ty)
    have hsx : supG x = g (x, tx) := le_antisymm (ciSup_le htx)
      (le_ciSup ⟨g (x, tx), by rintro _ ⟨s, rfl⟩; exact htx s⟩ tx)
    change dist (supG y) (supG x) < η
    rw [Real.dist_eq, abs_lt, hsy, hsx]
    have h1 := (abs_lt.1 (hpt ty)).2
    have h2 := (abs_lt.1 (hpt tx)).1
    constructor <;> linarith [hty tx, htx ty]
  have hinf_cont : Continuous infG := by
    have heq : infG = fun x ↦ -(⨆ s : I, (-g) (x, s)) := by
      funext x
      obtain ⟨tx, htx⟩ := hbdd_bot x
      have h1 : infG x = g (x, tx) :=
        le_antisymm (ciInf_le ⟨g (x, tx), by rintro _ ⟨s, rfl⟩; exact htx s⟩ tx) (le_ciInf htx)
      have h2 : (⨆ s : I, -g (x, s)) = -g (x, tx) :=
        le_antisymm (ciSup_le fun s ↦ neg_le_neg (htx s))
          (le_ciSup ⟨-g (x, tx), by rintro _ ⟨s, rfl⟩; exact neg_le_neg (htx s)⟩ tx)
      simp [h1, h2]
    rw [heq]
    have hneg_cont : Continuous (fun x ↦ ⨆ s : I, (-g) (x, s)) := by
      rw [continuous_iff_continuousAt]
      intro x
      rw [Metric.continuousAt_iff']
      intro η hη
      have htube : ∀ s : I, ∃ W : Set X, IsOpen W ∧ x ∈ W ∧
          ∃ V : Set I, IsOpen V ∧ s ∈ V ∧
            ∀ p ∈ W ×ˢ V, dist ((-g) p) ((-g) (x, s)) < η / 2 := by
        intro s
        have hmem : (-g) ⁻¹' Metric.ball ((-g) (x, s)) (η / 2) ∈ 𝓝 (x, s) :=
          (-g).continuous.continuousAt (Metric.ball_mem_nhds _ (half_pos hη))
        rw [nhds_prod_eq, Filter.mem_prod_iff] at hmem
        obtain ⟨W₀, hW₀, V₀, hV₀, hsub⟩ := hmem
        obtain ⟨W, hWW₀, hWo, hxW⟩ := mem_nhds_iff.1 hW₀
        obtain ⟨V, hVV₀, hVo, hsV⟩ := mem_nhds_iff.1 hV₀
        exact ⟨W, hWo, hxW, V, hVo, hsV, fun p hp ↦ hsub ⟨hWW₀ hp.1, hVV₀ hp.2⟩⟩
      choose W hWo hxW V hVo hsV hdist using htube
      obtain ⟨F, hF⟩ :=
        isCompact_univ.elim_finite_subcover V hVo (fun s _ ↦ mem_iUnion.2 ⟨s, hsV s⟩)
      refine Filter.mem_of_superset
        ((isOpen_biInter_finset (s := F) fun s _ ↦ hWo s).mem_nhds
          (mem_iInter₂.2 fun s _ ↦ hxW s))
        fun y hy ↦ ?_
      have hpt : ∀ s : I, |(-g) (y, s) - (-g) (x, s)| < η := by
        intro s
        have hsF : s ∈ ⋃ t ∈ F, V t := hF (mem_univ s)
        simp only [mem_iUnion] at hsF
        obtain ⟨t, htF, hst⟩ := hsF
        have hyW : y ∈ W t := mem_iInter₂.1 hy t htF
        have d1 : dist ((-g) (y, s)) ((-g) (x, t)) < η / 2 := hdist t (y, s) ⟨hyW, hst⟩
        have d2 : dist ((-g) (x, s)) ((-g) (x, t)) < η / 2 := hdist t (x, s) ⟨hxW t, hst⟩
        have d3 : dist ((-g) (y, s)) ((-g) (x, s)) < η :=
          lt_of_le_of_lt (dist_triangle_right _ _ _) (by linarith)
        rw [Real.dist_eq] at d3
        exact d3
      obtain ⟨ty, hty⟩ := hbdd_bot y
      obtain ⟨tx, htx⟩ := hbdd_bot x
      have hsy : (⨆ s : I, (-g) (y, s)) = (-g) (y, ty) :=
        le_antisymm (ciSup_le fun s ↦ neg_le_neg (hty s))
          (le_ciSup ⟨(-g) (y, ty), by rintro _ ⟨s, rfl⟩; exact neg_le_neg (hty s)⟩ ty)
      have hsx : (⨆ s : I, (-g) (x, s)) = (-g) (x, tx) :=
        le_antisymm (ciSup_le fun s ↦ neg_le_neg (htx s))
          (le_ciSup ⟨(-g) (x, tx), by rintro _ ⟨s, rfl⟩; exact neg_le_neg (htx s)⟩ tx)
      change dist (⨆ s : I, (-g) (y, s)) (⨆ s : I, (-g) (x, s)) < η
      rw [Real.dist_eq, abs_lt, hsy, hsx]
      have h1 := (abs_lt.1 (hpt ty)).2
      have h2 := (abs_lt.1 (hpt tx)).1
      have hty' : (-g) (y, tx) ≤ (-g) (y, ty) := neg_le_neg (hty tx)
      have htx' : (-g) (x, ty) ≤ (-g) (x, tx) := neg_le_neg (htx ty)
      constructor <;> linarith
    exact hneg_cont.neg
  obtain ⟨M, hM⟩ := (hX.bddAbove_and_bddBelow_range ⟨supG, hsup_cont⟩).1
  obtain ⟨m, hm⟩ := (hX.bddAbove_and_bddBelow_range ⟨infG, hinf_cont⟩).2
  refine ⟨⟨max M (f UniformCone.apex + 1), ?_⟩, ⟨min m (f UniformCone.apex - 1), ?_⟩⟩
  · rintro _ ⟨z, rfl⟩
    cases z with
    | none =>
      change f UniformCone.apex ≤ max M (f UniformCone.apex + 1)
      exact le_trans (by linarith) (le_max_right _ _)
    | some p =>
      change f (UniformCone.of p) ≤ max M (f UniformCone.apex + 1)
      by_cases hp : p.2.val < ε
      · have hdist : dist (f (UniformCone.of p)) (f UniformCone.apex) < 1 := hUf (hstrip p hp)
        rw [Real.dist_eq, abs_lt] at hdist
        exact le_trans (by linarith) (le_max_right _ _)
      · have hge : δ ≤ p.2.val := le_trans hδlt.le (not_lt.1 hp)
        let s : I := ⟨p.2.val, hge, p.2.property.2⟩
        have hle1 : f (UniformCone.of p) ≤ supG p.1 := by
          obtain ⟨t, ht⟩ := hbdd_top p.1
          exact le_ciSup ⟨g (p.1, t), by rintro _ ⟨u, rfl⟩; exact ht u⟩ s
        exact le_trans (hle1.trans (hM ⟨p.1, rfl⟩)) (le_max_left _ _)
  · rintro _ ⟨z, rfl⟩
    cases z with
    | none =>
      change min m (f UniformCone.apex - 1) ≤ f UniformCone.apex
      exact le_trans (min_le_right _ _) (by linarith)
    | some p =>
      change min m (f UniformCone.apex - 1) ≤ f (UniformCone.of p)
      by_cases hp : p.2.val < ε
      · have hdist : dist (f (UniformCone.of p)) (f UniformCone.apex) < 1 := hUf (hstrip p hp)
        rw [Real.dist_eq, abs_lt] at hdist
        exact le_trans (min_le_right _ _) (by linarith)
      · have hge : δ ≤ p.2.val := le_trans hδlt.le (not_lt.1 hp)
        let s : I := ⟨p.2.val, hge, p.2.property.2⟩
        have hle1 : infG p.1 ≤ f (UniformCone.of p) := by
          obtain ⟨t, ht⟩ := hbdd_bot p.1
          exact ciInf_le ⟨g (p.1, t), by rintro _ ⟨u, rfl⟩; exact ht u⟩ s
        exact le_trans (min_le_left _ _) ((hm ⟨p.1, rfl⟩).trans hle1)

end TopologyByExample

end

end _Consolidated_017

-- Source: TopologyByExample.Theorems.TriageBatch3Theorems
section _Consolidated_018

/-!
# Sharpenings and Counterexamples from Open-Problem Triage Batch 3

This module formalizes eight knock-out results from Batch 3:

1. `indiscrete_not_subsingleton_not_hasClosedPoint`: no indiscrete space with at least two points
   has a closed point (using `¬ Subsingleton X` rather than a side condition so it fires on all
   indiscrete space profiles directly, knocking out `compact => has-closed-point` without `T0`).
2. `finite_fSpace`: every finite space is an F-space (dropping `T1Space`).
3. `finite_scottTopologySpace`: every finite space has the Scott topology of its specialisation
   preorder (dropping `T0Space`).
4. `OpenExtension.sequentiallyCompactSpace`: the open extension of any space is sequentially
   compact (every sequence converges to the top point).
5. `OpenExtension.containsBetaNat_of_containsBetaNat`: if `X` contains a copy of `βℕ`, then so does
   `OpenExtension X` (via the open embedding `OpenExtension.some`, knocking out
   `contains-beta-nat => ~sequentially-compact` without `T2Space`).
6–8. `rightOrderRationalUnitInterval_cSpace`, `rightOrderRationalUnitInterval_coherentSpace`, and
   `rightOrderRationalUnitInterval_not_prespectralSpace`: the right order topology on
   `[0, 1] ∩ ℚ` is a countable, compact, coherent C-space without a basis of compact open sets
   (knocking out four `non-hausdorff-domain-theory` size-3 frontier triples and dropping `sober`
   from `countable, compact, locally-compact, coherent => compact-open-basis`).

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-! ## 1. Indiscrete non-subsingleton spaces have no closed point -/

/-- No indiscrete space with at least two points (`¬ Subsingleton X`) has a closed point. -/
theorem indiscrete_not_subsingleton_not_hasClosedPoint
    {X : Type*} [TopologicalSpace X] [IndiscreteTopology X] (hns : ¬ Subsingleton X) :
    ¬ HasClosedPoint X := by
  have : Nontrivial X := not_subsingleton_iff_nontrivial.mp hns
  intro ⟨x, hx⟩
  obtain ⟨y, hy⟩ := exists_ne x
  rcases (_root_.IndiscreteTopology.isOpen_iff ({x} : Set X)ᶜ).mp hx.isOpen_compl with h | h
  · have : y ∈ ({x} : Set X)ᶜ := hy
    rw [h] at this
    exact this
  · have : x ∈ ({x} : Set X)ᶜ := by rw [h]; trivial
    exact this rfl

/-! ## 2. Every finite space is an F-space (without `T1Space`) -/

/-- Every finite topological space is an F-space: the cozero set of any continuous real-valued
function is closed (being the preimage of a finite subset of `ℝ`). -/
theorem finite_fSpace {X : Type*} [TopologicalSpace X] [Finite X] : FSpace X where
  out f g hdisj := by
    have hclosed : ∀ h : C(X, ℝ), IsClosed {x : X | h x ≠ 0} := fun h ↦ by
      have heq : {x : X | h x ≠ 0} = h ⁻¹' (Set.range h \ {0}) := by
        ext x
        simp
      rw [heq]
      exact ((Set.finite_range h).sdiff.isClosed).preimage h.continuous
    rwa [(hclosed f).closure_eq, (hclosed g).closure_eq]

/-! ## 3. Every finite space has the Scott topology (without `T0Space`) -/

/-- Every finite topological space has the Scott topology of its specialisation preorder, without
assuming `T0Space`. -/
theorem finite_scottTopologySpace {X : Type*} [TopologicalSpace X] [Finite X] :
    ScottTopologySpace X where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro hU
      refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
        specLE_iff_forall_isOpen.mp hxy U hU hx, ?_⟩
      intro D hDne hDdir s hs hsU
      have hDfin : D.Finite := Set.toFinite D
      -- Every nonempty finite subset of `D` has a `SpecLE`-upper bound inside `D`.
      have hex_fin : ∀ t : Finset X, t.Nonempty → (∀ x ∈ t, x ∈ D) →
          ∃ m ∈ D, ∀ d ∈ t, SpecLE d m := by
        intro t
        induction t using Finset.cons_induction with
        | empty => intro h; exact (Finset.not_nonempty_empty h).elim
        | cons a s ha ih =>
          intro _ hsub
          have haD : a ∈ D := hsub a (Finset.mem_cons_self a s)
          rcases s.eq_empty_or_nonempty with rfl | hsne
          · exact ⟨a, haD, fun d hd ↦ by
              rw [Finset.mem_singleton.mp hd]; exact specLE_refl a⟩
          · obtain ⟨m₀, hm₀D, hm₀⟩ := ih hsne (fun x hx ↦ hsub x (Finset.mem_cons_of_mem hx))
            obtain ⟨m, hmD, ham, hm₀m⟩ := hDdir a haD m₀ hm₀D
            refine ⟨m, hmD, fun d hd ↦ ?_⟩
            rcases Finset.mem_cons.mp hd with rfl | hds
            · exact ham
            · exact specLE_iff_forall_isOpen.mpr fun V hV h ↦
                specLE_iff_forall_isOpen.mp hm₀m V hV
                  (specLE_iff_forall_isOpen.mp (hm₀ d hds) V hV h)
      obtain ⟨m, hmD, hm⟩ := hex_fin hDfin.toFinset
        (by obtain ⟨x, hx⟩ := hDne; exact ⟨x, hDfin.mem_toFinset.mpr hx⟩)
        (fun x hx ↦ hDfin.mem_toFinset.mp hx)
      have hsm : SpecLE s m := hs.2 m (fun d hd ↦ hm d (hDfin.mem_toFinset.mpr hd))
      exact ⟨m, hmD, specLE_iff_forall_isOpen.mp hsm U hU hsU⟩
    · intro hU
      have : AlexandrovDiscrete X := inferInstance
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      refine ⟨saturation ({x} : Set X), ?_, ?_, subset_saturation _ rfl⟩
      · intro y hy
        obtain ⟨z, hz, hzy⟩ := mem_saturation_iff.mp hy
        rw [mem_singleton_iff.mp hz] at hzy
        exact isSaturated_iff_forall_specLE.mp hU.1 x hx y hzy
      · have hsat :
            saturation ({x} : Set X) = ⋂ V : {V : Set X // IsOpen V ∧ x ∈ V}, V.val := by
          ext y
          simp only [mem_saturation_iff, mem_singleton_iff, exists_eq_left,
            specLE_iff_forall_isOpen, mem_iInter, Subtype.forall]
          exact ⟨fun h V hV ↦ h V hV.1 hV.2, fun h V hV hxV ↦ h V ⟨hV, hxV⟩⟩
        rw [hsat]
        exact isOpen_iInter_of_finite (fun V ↦ V.property.1)

/-! ## 4–5. `OpenExtension` is always sequentially compact and preserves `ContainsBetaNat` -/

/-- The open extension of any space is sequentially compact: every sequence converges to the
adjoined top point. -/
theorem openExtension_sequentiallyCompactSpace (X : Type*) [TopologicalSpace X] :
    SeqCompactSpace (OpenExtension X) := by
  refine ⟨fun u _ ↦ ⟨OpenExtension.point, mem_univ _, id, strictMono_id, ?_⟩⟩
  rw [tendsto_nhds]
  intro s hs hps
  have hs_univ : s = univ := (OpenExtension.isOpen_iff.mp hs).2 hps
  rw [hs_univ]
  exact Eventually.of_forall (fun _ ↦ trivial)

/-- If `X` contains a copy of `βℕ`, then so does its open extension `OpenExtension X`. -/
theorem openExtension_containsBetaNat {X : Type*} [TopologicalSpace X] (h : ContainsBetaNat X) :
    ContainsBetaNat (OpenExtension X) := by
  obtain ⟨f, hf⟩ := h.out
  exact ⟨OpenExtension.some ∘ f, OpenExtension.isOpenEmbedding_some.isEmbedding.comp hf⟩

/-! ## 6–8. Right order topology on `[0, 1] ∩ ℚ` -/

private theorem withUpper_isOpen_Ioi {α : Type*} [LinearOrder α] (a : Topology.WithUpper α) :
    IsOpen (Set.Ioi a) := by
  have : (Set.Ioi a) = (Set.Iic a)ᶜ := Set.compl_Iic.symm
  rw [this]
  exact isClosed_Iic.isOpen_compl

private theorem qUnit_specLE_iff (x y : Topology.WithUpper (Set.Icc (0 : ℚ) 1)) :
    SpecLE x y ↔ (Topology.WithUpper.ofUpper x : Set.Icc (0 : ℚ) 1) ≤
      Topology.WithUpper.ofUpper y := by
  have h1 : SpecLE x y ↔ y ⤳ x := by
    rw [specializes_iff_mem_closure]
    rfl
  rw [h1]
  exact Topology.IsUpper.specializes_iff

private theorem qUnit_saturation_singleton (b : Topology.WithUpper (Set.Icc (0 : ℚ) 1)) :
    saturation ({b} : Set (Topology.WithUpper (Set.Icc (0 : ℚ) 1))) = Set.Ici b := by
  ext y
  simp only [mem_saturation_iff, mem_singleton_iff, exists_eq_left, mem_Ici]
  exact qUnit_specLE_iff b y

/-- The right order topology on `[0, 1] ∩ ℚ` is a C-space. -/
theorem rightOrderRationalUnitInterval_cSpace :
    CSpace (Topology.WithUpper (Set.Icc (0 : ℚ) 1)) where
  exists_mem_interior_saturation U hU x hxU := by
    rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hU.mem_nhds hxU) with ⟨a, hax, haU⟩ | rfl
    · let a' : ℚ := (Topology.WithUpper.ofUpper a).val
      let x' : ℚ := (Topology.WithUpper.ofUpper x).val
      have hax' : a' < x' := hax
      let b' : Set.Icc (0 : ℚ) 1 :=
        ⟨(a' + x') / 2, by constructor <;> linarith [(Topology.WithUpper.ofUpper a).property.1,
          (Topology.WithUpper.ofUpper x).property.2]⟩
      let b : Topology.WithUpper (Set.Icc (0 : ℚ) 1) := Topology.WithUpper.toUpper b'
      have hab : a < b := by change a' < (a' + x') / 2; linarith
      have hbx : b < x := by change (a' + x') / 2 < x'; linarith
      refine ⟨b, haU hab, ?_⟩
      rw [qUnit_saturation_singleton b]
      exact mem_interior.mpr ⟨Set.Ioi b, Set.Ioi_subset_Ici_self, withUpper_isOpen_Ioi b, hbx⟩
    · let z : Topology.WithUpper (Set.Icc (0 : ℚ) 1) :=
        Topology.WithUpper.toUpper ⟨0, le_rfl, zero_le_one⟩
      refine ⟨z, trivial, ?_⟩
      rw [qUnit_saturation_singleton z]
      have huniv : Set.Ici z = univ := eq_univ_of_forall fun y ↦
        (Topology.WithUpper.ofUpper y).property.1
      rw [huniv, interior_univ]
      trivial

/-- Every compact subset of `Topology.WithUpper α` for a linear order `α` is either empty or has a
least element. -/
private theorem withUpper_isCompact_exists_min {α : Type*} [LinearOrder α]
    {K : Set (Topology.WithUpper α)} (hK : IsCompact K) (hKne : K.Nonempty) :
    ∃ m ∈ K, ∀ y ∈ K, m ≤ y := by
  by_contra hno
  push Not at hno
  have hcov : K ⊆ ⋃ x : K, Set.Ioi x.val := by
    intro y hy
    obtain ⟨z, hzK, hzy⟩ := hno y hy
    exact mem_iUnion.mpr ⟨⟨z, hzK⟩, hzy⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : K ↦ Set.Ioi x.val)
    (fun x ↦ withUpper_isOpen_Ioi x.val) hcov
  rcases t.eq_empty_or_nonempty with rfl | htne
  · obtain ⟨y, hy⟩ := hKne
    simpa using ht hy
  · obtain ⟨m, hm, hmin⟩ := t.exists_min_image (fun x : K ↦ x.val) htne
    have hm_cov := ht m.property
    simp only [mem_iUnion, mem_Ioi] at hm_cov
    obtain ⟨w, hw, hwm⟩ := hm_cov
    exact not_lt_of_ge (hmin w hw) hwm

/-- The right order topology on `[0, 1] ∩ ℚ` is coherent: every nonempty compact saturated set is
a closed ray `[m, 1]`, and the intersection of two closed rays is a closed ray, hence compact. -/
theorem rightOrderRationalUnitInterval_coherentSpace :
    CoherentSpace (Topology.WithUpper (Set.Icc (0 : ℚ) 1)) where
  isCompact_inter K₁ K₂ hK₁ hS₁ hK₂ hS₂ := by
    rcases (K₁ ∩ K₂).eq_empty_or_nonempty with h | ⟨z, hz₁, hz₂⟩
    · rw [h]; exact isCompact_empty
    · obtain ⟨m₁, hm₁, hle₁⟩ := withUpper_isCompact_exists_min hK₁ ⟨z, hz₁⟩
      obtain ⟨m₂, hm₂, hle₂⟩ := withUpper_isCompact_exists_min hK₂ ⟨z, hz₂⟩
      have hK₁_eq : K₁ = Set.Ici m₁ := by
        ext y
        exact ⟨fun hy ↦ hle₁ y hy, fun hy ↦
          isSaturated_iff_forall_specLE.mp hS₁ m₁ hm₁ y ((qUnit_specLE_iff m₁ y).mpr hy)⟩
      have hK₂_eq : K₂ = Set.Ici m₂ := by
        ext y
        exact ⟨fun hy ↦ hle₂ y hy, fun hy ↦
          isSaturated_iff_forall_specLE.mp hS₂ m₂ hm₂ y ((qUnit_specLE_iff m₂ y).mpr hy)⟩
      rw [hK₁_eq, hK₂_eq, Set.Ici_inter_Ici]
      exact Topology.IsUpper.isCompact_Ici (max m₁ m₂)

/-- The right order topology on `[0, 1] ∩ ℚ` does not have a basis of compact open sets: the only
compact open sets are `∅` and the whole space. -/
theorem rightOrderRationalUnitInterval_not_prespectralSpace :
    ¬ PrespectralSpace (Topology.WithUpper (Set.Icc (0 : ℚ) 1)) := by
  intro ⟨hbasis⟩
  let z0 : Topology.WithUpper (Set.Icc (0 : ℚ) 1) :=
    Topology.WithUpper.toUpper ⟨0, le_rfl, zero_le_one⟩
  let z1 : Topology.WithUpper (Set.Icc (0 : ℚ) 1) :=
    Topology.WithUpper.toUpper ⟨1, zero_le_one, le_rfl⟩
  have hz01 : z0 < z1 := by change (0 : ℚ) < 1; norm_num
  have hIoi_open : IsOpen (Set.Ioi z0) := withUpper_isOpen_Ioi z0
  obtain ⟨K, ⟨hKopen, hKcomp⟩, hz1K, hKsub⟩ := hbasis.exists_subset_of_mem_open hz01 hIoi_open
  obtain ⟨m, hmK, hmin⟩ := withUpper_isCompact_exists_min hKcomp ⟨z1, hz1K⟩
  have hm_pos : z0 < m := hKsub hmK
  rcases Topology.IsUpper.exists_Ioi_subset_of_mem_nhds (hKopen.mem_nhds hmK) with
    ⟨a, ham, haK⟩ | hKuniv
  · let a' : ℚ := (Topology.WithUpper.ofUpper a).val
    let m' : ℚ := (Topology.WithUpper.ofUpper m).val
    have ham' : a' < m' := ham
    let mid : Topology.WithUpper (Set.Icc (0 : ℚ) 1) := Topology.WithUpper.toUpper
      ⟨(a' + m') / 2, by constructor <;> linarith [(Topology.WithUpper.ofUpper a).property.1,
        (Topology.WithUpper.ofUpper m).property.2]⟩
    have ha_mid : a < mid := by change a' < (a' + m') / 2; linarith
    have hmid_m : mid < m := by change (a' + m') / 2 < m'; linarith
    exact not_lt_of_ge (hmin mid (haK ha_mid)) hmid_m
  · have : z0 ∈ Set.Ioi z0 := hKsub (hKuniv.symm ▸ mem_univ z0)
    exact lt_irrefl z0 this

end TopologyByExample

end

end _Consolidated_018
