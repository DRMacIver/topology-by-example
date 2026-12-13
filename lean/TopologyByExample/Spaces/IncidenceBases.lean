/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PeriodicSpectrum
public import TopologyByExample.Operators.Sum
public import Mathlib.Topology.Spectral.Prespectral
public import Mathlib.Topology.ExtremallyDisconnected
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.Disconnectedness
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Bases in incidence spaces and their disjoint sums

The countability of the underlying group makes even the collection
of all opens countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] (S : Set G)

/-- A proper closed set is a finite union of blocks and singletons. -/
theorem closed_code {U : Set (Point S)} (ho : IsOpen U) (hu : U.Nonempty) :
    ∃ I : Finset G, ∃ D : Finset (Point S), Uᶜ = (⋃ i ∈ I, block S i) ∪ D := by
  classical
  obtain ⟨K, hK, he⟩ := (isOpen_iff.mp ho).1 hu
  let L := {i ∈ K | block S i ⊆ Uᶜ}
  have hl : L.Finite := hK.subset fun _ hx ↦ hx.1
  have hf (i) (hi : i ∈ K \ L) : (block S i \ U).Finite := by
    have hn : ¬block S i ⊆ Uᶜ := fun h ↦ hi.2 ⟨hi.1, h⟩
    obtain ⟨x, hx, hux⟩ := not_subset.mp hn
    exact (isOpen_iff.mp ho).2 i x (notMem_compl_iff.mp hux) hx
  have hd : (Uᶜ \ ⋃ i ∈ L, block S i).Finite := by
    refine (he.union ((show (K \ L).Finite from hK.sdiff).biUnion hf)).subset ?_
    rintro x ⟨hx, hn⟩
    by_cases h : x ∈ ⋃ i ∈ K, block S i
    · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp h
      exact Or.inr (mem_iUnion₂.mpr ⟨i, ⟨hi, fun hL ↦ hn (mem_iUnion₂.mpr ⟨i, hL, hxi⟩)⟩,
        hxi, hx⟩)
    · exact Or.inl ⟨hx, h⟩
  refine ⟨hl.toFinset, hd.toFinset, ?_⟩
  simp only [Finite.mem_toFinset, Finite.coe_toFinset]
  have hs : (⋃ i ∈ L, block S i) ⊆ Uᶜ := iUnion₂_subset fun _ hi ↦ hi.2
  exact (union_sdiff_cancel hs).symm

/-- Countable incidence spaces have only countably many open subsets. -/
theorem second [Countable G] : SecondCountableTopology (Point S) := by
  classical
  let f (p : Finset G × Finset (Point S)) :=
    ((⋃ i ∈ p.1, block S i) ∪ (p.2 : Set (Point S)))ᶜ
  refine isTopologicalBasis_opens.secondCountableTopology
    (((countable_range f).insert ∅).mono ?_)
  intro U hU
  rcases U.eq_empty_or_nonempty with h | h
  · exact Or.inl h
  obtain ⟨I, D, he⟩ := closed_code S hU h
  exact Or.inr ⟨(I, D), (congrArg (fun s ↦ sᶜ) he).symm.trans (compl_compl U)⟩

namespace Periodic

variable (F : System)

/-- Compact summands give a paracompact sum. -/
theorem para : ParacompactSpace F.total := by
  let (i : F.I) : NoetherianSpace (F.piece i) := noetherian
  exact inferInstanceAs (ParacompactSpace (Σ i, F.piece i))

/-- The summands are open and second countable. -/
theorem first [∀ i, Countable (F.G i)] : FirstCountableTopology F.total := by
  let (i : F.I) : SecondCountableTopology (F.piece i) := second _
  constructor
  intro x
  rw [Sigma.nhds_eq]
  infer_instance

attribute [local instance] multCountable

/-- Countably many second countable summands. -/
theorem sequenceSecond : SecondCountableTopology Y := by
  let (i : ℕ) : SecondCountableTopology (X i) := second _
  exact inferInstanceAs (SecondCountableTopology (Σ i, X i))

/-- The basis of compact open neighbourhoods inside single summands. -/
theorem basis : PrespectralSpace F.total where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro ⟨i, x⟩ U hx hU
    let V := Sigma.mk i ⁻¹' U
    have hc : IsCompact V := noetherianSpace_iff_isCompact.mp noetherian _
    exact ⟨_, ⟨isOpenMap_sigmaMk V (hU.preimage continuous_sigmaMk),
      hc.image continuous_sigmaMk⟩, ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- Each summand is a compact clopen neighbourhood of its points. -/
theorem relativelyCompact : LocallyRelativelyCompactSpace F.total where
  exists_isOpen_isCompact_closure := by
    rintro ⟨i, x⟩
    let : NoetherianSpace (F.piece i) := noetherian
    exact ⟨_, isOpen_range_sigmaMk, ⟨x, rfl⟩, by
      rw [isClosed_range_sigmaMk.closure_eq]
      exact isCompact_range continuous_sigmaMk⟩

/-- Each nonempty open subset inside a summand is hyperconnected. -/
theorem lc : LocallyConnectedSpace F.total := by
  apply locallyConnectedSpace_iff_isTopologicalBasis_isOpen_isPreconnected.mpr
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
  rintro ⟨i, x⟩ U hx hU
  let := F.hyper i
  let V := Sigma.mk i ⁻¹' U
  have ho : IsOpen V := hU.preimage continuous_sigmaMk
  have hp : IsPreconnected V := by
    have hi := PreirreducibleSpace.isPreirreducible_univ.subset_irreducible
      (show V.Nonempty from ⟨x, hx⟩) ho Subset.rfl (subset_univ V)
    exact hi.2.isPreconnected
  exact ⟨_, ⟨isOpenMap_sigmaMk V ho, hp.image _ continuous_sigmaMk.continuousOn⟩,
    ⟨x, hx, rfl⟩, image_preimage_subset _ _⟩

/-- The closure of an open set fills every summand that it meets. -/
theorem ed : ExtremallyDisconnected F.total where
  open_closure U hU := by
    rw [isOpen_sigma_iff]
    intro i
    let := F.hyper i
    rw [isOpenMap_sigmaMk.preimage_closure_eq_closure_preimage continuous_sigmaMk]
    rcases (Sigma.mk i ⁻¹' U).eq_empty_or_nonempty with h | h
    · rw [h, closure_empty]
      exact isOpen_empty
    · rw [((hU.preimage continuous_sigmaMk).dense h).closure_eq]
      exact isOpen_univ

/-- Each summand is a nondegenerate compact connected subset. -/
theorem notPunctiform : ¬ PunctiformSpace F.total := by
  intro h
  obtain ⟨i⟩ := (inferInstance : Nonempty F.I)
  let := F.hyper i
  let : NoetherianSpace (F.piece i) := noetherian
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hs := h.out (range (Sigma.mk (β := F.piece) i)) (isCompact_range continuous_sigmaMk)
    (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

/-- Each Boolean summand has countable neighbourhood bases. -/
theorem spectrumFirst : FirstCountableTopology spectrum.total := by
  let : ∀ i, Countable (spectrum.G i) := fun _ ↦ inferInstanceAs (Countable (V 2))
  exact first spectrum

/-- A countable deletion misses a nontrivial connected summand. -/
theorem noDispersion [Uncountable F.I] : ¬ HasCountableDispersionSet F.total := by
  intro h
  obtain ⟨D, hd, ht⟩ := h.exists_set
  obtain ⟨i, hi⟩ : ∃ i, i ∉ Sigma.fst '' D := by
    by_contra! he
    have hh := hd.image Sigma.fst
    rw [eq_univ_of_forall he] at hh
    exact not_countable (countable_univ_iff.mp hh)
  let := F.hyper i
  obtain ⟨x, y, hn⟩ := exists_pair_ne (F.piece i)
  have hm : range (Sigma.mk (β := F.piece) i) ⊆ Dᶜ := by
    rintro _ ⟨z, rfl⟩ hz
    exact hi ⟨_, hz, rfl⟩
  have hs := ht _ hm (isPreconnected_range continuous_sigmaMk)
  exact hn (sigma_mk_injective (hs ⟨x, rfl⟩ ⟨y, rfl⟩))

open Cardinal

/-- The identity elements, one in each open summand. -/
def sectionPoint (i : F.I) : F.total := ⟨i, ⟨1⟩⟩

/-- The identity section is closed and discrete. -/
theorem sectionClosed :
    IsClosed (range (sectionPoint F)) ∧ IsDiscrete (range (sectionPoint F)) := by
  constructor
  · rw [isClosed_sigma_iff]
    intro i
    have he : Sigma.mk i ⁻¹' range (sectionPoint F) = {(⟨1⟩ : F.piece i)} := by
      ext x
      constructor
      · rintro ⟨j, hj⟩
        have hji : j = i := congrArg Sigma.fst hj
        subst j
        exact (sigma_mk_injective (β := F.piece) (i := i) hj).symm
      · rintro rfl
        exact ⟨i, rfl⟩
    rw [he]
    exact isClosed_singleton
  · apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    rintro _ ⟨i, rfl⟩
    refine ⟨range (Sigma.mk (β := F.piece) i), isOpen_range_sigmaMk, ?_⟩
    ext z
    constructor
    · rintro ⟨⟨x, rfl⟩, ⟨j, he⟩⟩
      have hji : j = i := congrArg Sigma.fst he
      subst j
      exact he.symm
    · rintro rfl
      exact ⟨⟨_, rfl⟩, ⟨_, rfl⟩⟩

/-- No countable set meets all the Boolean components. -/
theorem spectrumNoDispersion : ¬ HasCountableDispersionSet spectrum.total := by
  have hu : Uncountable (ℕ → Bool) := by
    constructor
    intro h
    obtain ⟨e, he⟩ := exists_surjective_nat (ℕ → Bool)
    obtain ⟨k, hk⟩ := he (fun n ↦ !(e n n))
    have hx := congrFun hk k
    simp at hx
  let : Uncountable spectrum.I := hu
  exact noDispersion spectrum

end Periodic

end TopologyByExample.Spaces.Incidence
