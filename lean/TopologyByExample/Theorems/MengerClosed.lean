/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.JacobsonSpace
public import TopologyByExample.ForbiddenTriples.GamesMenger
public import TopologyByExample.Theorems.MetaLindelofPoints
public import TopologyByExample.Theorems.NetworkExtensions
import all TopologyByExample.Theorems.CoverGames
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UltrametricPairs
import Mathlib.Tactic.TypeStar

/-!
# Testing covering games on closed points

If every point specialises to some point of a subspace, an open family
covering the subspace covers the entire space. This transfers winning
strategies to the subspace without additional memory. When all its points
are closed, closed discrete kernels in the subspace remain closed discrete
in the ambient space. This reduces the Menger D-space theorem to the T₁ case.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

namespace CoverGames

/-- A point-cover strategy transfers to a subspace containing a specialisation
of every point, preserving the memory and response-size restrictions. -/
theorem wins_of_specializations {s : Set X} (hs : ∀ x, ∃ y ∈ s, x ⤳ y)
    {r : Size} {m : Memory} (h : Wins .point r m X) : Wins .point r m s := by
  let tr (u : Set X) : Set s := Subtype.val ⁻¹' u
  let L (U : Set (Set s)) := {u : Set X | IsOpen u ∧ tr u ∈ U}
  have hl {U : Set (Set s)} (hu : Legal .point U) : Legal .point (L U) := by
    refine ⟨?_, fun _ h ↦ h.1, fun h ↦ (h rfl).elim, ?_⟩
    · obtain ⟨u, hu'⟩ := hu.1
      obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp (hu.2.1 _ hu')
      exact ⟨v, hv, hu'⟩
    · rintro _ ⟨x, rfl⟩
      obtain ⟨y, hy, hxy⟩ := hs x
      let z : s := ⟨y, hy⟩
      obtain ⟨u, hu', hz⟩ := hu.2.2.2 {z} ⟨z, rfl⟩
      obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp (hu.2.1 _ hu')
      exact ⟨v, ⟨hv, hu'⟩, singleton_subset_iff.mpr (hxy.mem_open hv (hz rfl))⟩
  obtain ⟨F, hg, hw⟩ := h.out
  refine ⟨fun U n ↦ tr '' F (L ∘ U) n, ?_, fun U hu ↦ ?_⟩
  · intro U V n he
    exact congrArg (Set.image tr) (hg _ _ n fun i hi ↦ congrArg L (he i hi))
  obtain ⟨hf, hc⟩ := hw (L ∘ U) (fun n ↦ hl (hu n))
  constructor
  · intro n
    obtain ⟨hsub, hr⟩ := hf n
    refine ⟨?_, ?_⟩
    · rintro _ ⟨v, hv, rfl⟩
      exact (hsub hv).2
    · cases r with
      | fin => exact Set.Finite.image tr hr
      | one =>
        obtain ⟨v, hv⟩ := hr
        exact ⟨tr v, (congrArg (Set.image tr) hv).trans image_singleton⟩
  · rintro _ ⟨x, rfl⟩
    obtain ⟨u, hu', hx⟩ := hc {x.val} ⟨x.val, rfl⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp hu'
    exact ⟨tr u, mem_iUnion.mpr ⟨n, mem_image_of_mem _ hn⟩, singleton_subset_iff.mpr (hx rfl)⟩

end CoverGames

namespace VanDouwenDSpace

/-- If every point has a closed specialisation, a closed discrete set in
the subspace of closed points remains closed in the entire space. -/
theorem closed_image_of_closedPoints (hs : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y)
    {D : Set (closedPoints X)} (hc : IsClosed D) (hd : IsDiscrete D) :
    IsClosed (Subtype.val '' D : Set X) := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff_forall_mem_open.mpr fun x hx ↦ ?_
  obtain ⟨y, hy, hxy⟩ := hs x
  let z : closedPoints X := ⟨y, hy⟩
  by_cases hz : z ∈ D
  · obtain ⟨u, hu, hzu⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd z hz
    obtain ⟨v, hv, rfl⟩ := isOpen_induced_iff.mp hu
    have hyV : y ∈ v := (show z ∈ Subtype.val ⁻¹' v ∩ D from hzu.symm ▸ mem_singleton z).1
    refine ⟨v ∩ {y}ᶜ, ?_, hv.inter (mem_closedPoints_iff.mp hy).isOpen_compl,
      hxy.mem_open hv hyV, fun h ↦ hx ⟨z, hz, (mem_singleton_iff.mp h).symm⟩⟩
    rintro _ ⟨ha, hne⟩ ⟨a, hD, rfl⟩
    have he : a = z := mem_singleton_iff.mp (hzu ▸
      (show a ∈ Subtype.val ⁻¹' v ∩ D from ⟨ha, hD⟩))
    exact hne (congrArg Subtype.val he)
  · obtain ⟨v, hv, he⟩ := isOpen_induced_iff.mp hc.isOpen_compl
    have hyV : z ∈ Subtype.val ⁻¹' v := he.symm ▸ (show z ∈ Dᶜ from hz)
    refine ⟨v, ?_, hv, hxy.mem_open hv hyV⟩
    rintro _ ha ⟨a, hD, rfl⟩
    exact (show a ∈ Dᶜ from he ▸ (show a ∈ Subtype.val ⁻¹' v from ha)) hD

/-- A closed specialisation at each point suffices to lift the D-space
property from the closed points. -/
theorem of_closedPoints (hs : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y)
    (h : VanDouwenDSpace (closedPoints X)) : VanDouwenDSpace X := by
  intro N hN
  obtain ⟨D, hc, hd, hcov⟩ := h (fun z ↦ Subtype.val ⁻¹' N z.val)
    (fun z ↦ ⟨(hN _).1, (hN _).2.preimage continuous_subtypeVal⟩)
  refine ⟨Subtype.val '' D, closed_image_of_closedPoints hs hc hd, hd.image .subtypeVal,
    eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨y, hy, hxy⟩ := hs x
  obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (hcov.ge (mem_univ (⟨y, hy⟩ : closedPoints X)))
  exact mem_iUnion₂.mpr ⟨z.val, mem_image_of_mem _ hz, hxy.mem_open (hN _).2 hyz⟩


private theorem t1_closedPoints : T1Space (closedPoints X) := by
  refine ⟨fun x ↦ ?_⟩
  have h : ({x} : Set (closedPoints X)) = Subtype.val ⁻¹' ({x.val} : Set X) := by
    ext y
    exact ⟨fun h ↦ congrArg Subtype.val h, fun h ↦ Subtype.ext h⟩
  rw [h]
  exact (mem_closedPoints_iff.mp x.property).preimage continuous_subtypeVal

/-- Menger spaces are D-spaces whenever every point has a closed specialisation. -/
theorem of_menger_closedPoints (hs : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y)
    (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X := by
  apply of_closedPoints hs
  exact Classical.byContradiction (ForbiddenTriples.k6_1 _ t1_closedPoints
    (CoverGames.wins_of_specializations hs h))

/-- A σ-locally finite network restricts to the subspace of closed points. -/
theorem of_network_closedPoints (hs : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y)
    [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X := by
  have := t1_closedPoints (X := X)
  have : SigmaLocallyFiniteNetwork (closedPoints X) :=
    SigmaLocallyFiniteNetwork.of_isInducing (X := X) .subtypeVal
  exact of_closedPoints hs vanDouwen_of_t1_sigmaLocallyFiniteNetwork

/-- In a C-space, the interior of a closed point's upper cone isolates it
among closed points. -/
theorem discrete_closedPoints [CSpace X] : IsDiscrete (closedPoints X) := by
  rw [isDiscrete_iff_forall_mem_exists_isOpen]
  intro x hx
  obtain ⟨y, _, hxy⟩ := CSpace.exists_mem_interior_saturation univ isOpen_univ x (mem_univ x)
  have aux (a b : X) (ha : a ∈ closedPoints X) (hab : a ∈ interior (saturation {b})) :
      b = a := by
    have hm : a ∈ saturation {b} := interior_subset hab
    rw [saturation_singleton_eq] at hm
    have hb : b ∈ closure ({a} : Set X) := hm
    rw [(mem_closedPoints_iff.mp ha).closure_eq] at hb
    exact hb
  have he := aux x y hx hxy
  subst y
  refine ⟨_, isOpen_interior, subset_antisymm ?_ (singleton_subset_iff.mpr ⟨hxy, hx⟩)⟩
  exact fun a ha ↦ (aux a x ha.2 ha.1).symm

/-- When every point has a closed specialisation, the discrete closed
points of a C-space already give a kernel for every assignment. -/
theorem of_cSpace_closedPoints (hs : ∀ x : X, ∃ y ∈ closedPoints X, x ⤳ y)
    [CSpace X] : VanDouwenDSpace X := by
  have : DiscreteTopology (closedPoints X) := (discrete_closedPoints (X := X)).to_subtype
  apply of_closedPoints hs
  intro N hN
  refine ⟨univ, isClosed_univ, IsDiscrete.univ, eq_univ_of_forall ?_⟩
  exact fun x ↦ mem_iUnion₂.mpr ⟨x, mem_univ x, (hN x).1⟩

private theorem from_lrc [T0Space X] [LocallyRelativelyCompactSpace X] (x : X) :
    ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_locallyRelativelyCompact x)
  exact ⟨y, hy, specializes_iff_mem_closure.mpr hxy⟩

private theorem from_submeta [T0Space X] [SubmetacompactSpace X] (x : X) :
    ∃ y ∈ closedPoints X, x ⤳ y := by
  obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_submetacompact x)
  exact ⟨y, hy, specializes_iff_mem_closure.mpr hxy⟩

/-- The Menger property suffices for a locally relatively compact
T₀ space to be a D-space. -/
theorem of_menger_locallyRelativelyCompact [T0Space X] [LocallyRelativelyCompactSpace X]
    (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X :=
  of_menger_closedPoints from_lrc h

/-- The Menger property suffices for a submetacompact
T₀ space to be a D-space. -/
theorem of_menger_submetacompact [T0Space X] [SubmetacompactSpace X]
    (h : CoverGames.Wins .point .fin .sequence X) : VanDouwenDSpace X :=
  of_menger_closedPoints from_submeta h

/-- The existence of a σ-locally finite network suffices for a locally relatively compact
T₀ space to be a D-space. -/
theorem of_network_locallyRelativelyCompact [T0Space X] [LocallyRelativelyCompactSpace X]
    [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X :=
  of_network_closedPoints from_lrc

/-- Countable metacompactness makes each point closure countably compact.
Its σ-locally finite network is then countable, making it compact. -/
theorem of_network_countablyMetacompact [T0Space X] [CountablyMetacompactSpace X]
    [SigmaLocallyFiniteNetwork X] : VanDouwenDSpace X := by
  refine of_network_closedPoints (fun x ↦ ?_)
  let K := closure ({x} : Set X)
  have : CountablyCompactSpace K := isCountablyCompact_iff_countablyCompactSpace.mp
    (isCountablyCompact_closure_singleton_of_countablyMetacompact x)
  have : SigmaLocallyFiniteNetwork K :=
    SigmaLocallyFiniteNetwork.of_isInducing (X := X) .subtypeVal
  have : CountableNetwork K := SigmaLocallyFiniteNetwork.countable_of_countablyCompact
  have : HereditarilyLindelofSpace K := CountableNetwork.hereditarilyLindelof
  have hc : IsCompact K := isCompact_iff_compactSpace.mpr LindelofSpace.compactSpace
  obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x hc
  exact ⟨y, hy, specializes_iff_mem_closure.mpr hxy⟩

/-- Meta-Lindelöfness also upgrades countably compact point closures to compact ones. -/
theorem of_cSpace_meta_countablyMetacompact [T0Space X] [MetaLindelofSpace X]
    [CountablyMetacompactSpace X] [CSpace X] : VanDouwenDSpace X := by
  refine of_cSpace_closedPoints (fun x ↦ ?_)
  obtain ⟨y, hxy, hy⟩ := closedPoint_of_compact_closure_singleton x
    (isCompact_closure_singleton_of_meta_countablyMetacompact x)
  exact ⟨y, hy, specializes_iff_mem_closure.mpr hxy⟩

/-- The C-space property suffices for a locally relatively compact
T₀ space to be a D-space. -/
theorem of_cSpace_locallyRelativelyCompact [T0Space X] [LocallyRelativelyCompactSpace X]
    [CSpace X] : VanDouwenDSpace X :=
  of_cSpace_closedPoints from_lrc

/-- The C-space property suffices for a submetacompact
T₀ space to be a D-space. -/
theorem of_cSpace_submetacompact [T0Space X] [SubmetacompactSpace X]
    [CSpace X] : VanDouwenDSpace X :=
  of_cSpace_closedPoints from_submeta

end VanDouwenDSpace

end TopologyByExample
