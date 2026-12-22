/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.ForbiddenTriples.Games
import all TopologyByExample.ForbiddenTriples.Games

public import TopologyByExample.Theorems.ClosedPointCovering
public import TopologyByExample.Theorems.NetworkMultiplicity
public import TopologyByExample.Theorems.SeparationMore
import all TopologyByExample.Theorems.NetworkMultiplicity

/-!
# Separating closed sets by testing minimal closed subspaces

Each compact point closure contains a minimal nonempty closed set.
All its points are indistinguishable, so any multiplicity bound applies to
the entire set. Pseudonormality only requires countability on this side.
The final step uses locally finite refinements or countable separating covers,
as in Mathlib's normality proofs for paracompact and Lindelöf spaces.

Written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.MinimalSeparation

variable {X : Type*} [TopologicalSpace X]

/-- Every compact point closure contains a closed indistinguishability class. -/
public theorem minimal (x : X) (hc : IsCompact (closure ({x} : Set X))) :
    ∃ y : X, ∃ F : Set X, y ∈ F ∧ IsClosed F ∧ F ⊆ closure ({x} : Set X) ∧
      ∀ z ∈ F, Inseparable z y := by
  let K := closure ({x} : Set X)
  have : CompactSpace K := isCompact_iff_compactSpace.mp hc
  have : Nonempty K := ⟨⟨x, subset_closure (mem_singleton x)⟩⟩
  obtain ⟨A, -, ⟨a, ha⟩, hA, hm⟩ :=
    (isClosed_univ (X := K)).exists_minimal_nonempty_closed_subset univ_nonempty
  have he (z : K) (hz : z ∈ A) : closure ({z} : Set K) = A :=
    hm _ (closure_minimal (singleton_subset_iff.mpr hz) hA)
      ⟨z, subset_closure (mem_singleton z)⟩ isClosed_closure
  have hK : IsClosed K := isClosed_closure
  refine ⟨a, Subtype.val '' A, mem_image_of_mem _ ha, hK.isClosedMap_subtypeVal _ hA,
    image_subset_iff.mpr (fun z _ ↦ z.property), ?_⟩
  rintro _ ⟨z, hz, rfl⟩
  exact (inseparable_iff_closure_eq.mpr ((he z hz).trans (he a ha).symm)).map continuous_subtypeVal

/-- A countable closed test set inside each point closure. -/
public def SmallTests (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ x : X, ∃ F : Set X, F.Nonempty ∧ F.Countable ∧ IsClosed F ∧ F ⊆ closure ({x} : Set X)

/-- Compactness gives minimality and the fibre bound gives countability. -/
public theorem tests (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : SmallTests X := by
  intro x
  obtain ⟨y, F, hy, hF, hFx, hsep⟩ := minimal x (hc x)
  exact ⟨F, ⟨y, hy⟩, (hf y).mono (fun z hz ↦ hsep z hz), hF, hFx⟩

private theorem dtest (h : VanDouwenDSpace X) : SmallTests X := by
  intro x
  obtain ⟨y, hy, hyx⟩ := ForbiddenTriples.closed_specialization X h x
  exact ⟨{y}, singleton_nonempty y, countable_singleton y, hy, singleton_subset_iff.mpr hyx⟩

variable [PseudonormalSpace X]

/-- A point in one closed set has a neighbourhood whose closure avoids
the other closed set. The closedness of both sets matters here. -/
public theorem separate (h : SmallTests X)
    {s t : Set X} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) (x : s) :
    ∃ U : Set X, IsOpen U ∧ x.val ∈ U ∧ Disjoint (closure U) t := by
  obtain ⟨F, ⟨y, hy⟩, hcount, hF, hFx⟩ := h x
  have hFs := hFx.trans (closure_minimal (singleton_subset_iff.mpr x.property) hs)
  obtain ⟨U, V, ho, hv, hu, htV, hUV⟩ :=
    PseudonormalSpace.out hcount hF ht (hd.mono_left hFs)
  refine ⟨U, ho, (specializes_iff_mem_closure.mpr (hFx hy)).mem_open ho (hu hy), ?_⟩
  exact disjoint_left.mpr fun _ hu' ht' ↦
    closure_minimal (show U ⊆ Vᶜ from fun _ h ↦ disjoint_left.mp hUV h)
      hv.isClosed_compl hu' (htV ht')

/-- Paracompactness lets one unite all the neighbourhoods on one side
after a locally finite refinement. -/
public theorem normal_para [ParacompactSpace X] (h : SmallTests X) : NormalSpace X := by
  constructor
  intro s t hs ht hd
  choose U ho hx hu using separate h hs ht hd
  obtain ⟨V, hv, hcov, hfin, hsub⟩ :=
    precise_refinement_set hs U ho (fun x h ↦ mem_iUnion.mpr ⟨⟨x,h⟩, hx _⟩)
  refine ⟨⋃ i, V i, (closure (⋃ i, V i))ᶜ, isOpen_iUnion hv, isClosed_closure.isOpen_compl,
    hcov, ?_, disjoint_compl_right.mono le_rfl (compl_le_compl subset_closure)⟩
  rw [hfin.closure_iUnion, compl_iUnion, subset_iInter_iff]
  exact fun i _ htx hxv ↦ disjoint_left.mp (hu i) (closure_mono (hsub i) hxv) htx

/-- Lindelöfness suffices once point closures are known to be compact. -/
public theorem normal_lindelof [LindelofSpace X] (h : SmallTests X) : NormalSpace X := by
  have side {s t : Set X} (hs : IsClosed s) (ht : IsClosed t) (hd : Disjoint s t) :
      HasSeparatingCover s t := by
    rcases s.eq_empty_or_nonempty with rfl | hne
    · exact (hasSeparatingCovers_iff_separatedNhds.mpr (SeparatedNhds.empty_left t)).1
    have : Nonempty s := hne.to_subtype
    choose U ho hx hu using separate h hs ht hd
    obtain ⟨f, hcov⟩ := hs.isLindelof.indexed_countable_subcover U ho
      (fun x h ↦ mem_iUnion.mpr ⟨⟨x,h⟩, hx _⟩)
    exact ⟨U ∘ f, hcov, fun n ↦ ⟨ho _, hu _⟩⟩
  exact ⟨fun _ _ hs ht hd ↦ hasSeparatingCovers_iff_separatedNhds.mp
    ⟨side hs ht hd, side ht hs hd.symm⟩⟩

/-- A compact neighbourhood of a closed specialisation gives a compact
closed neighbourhood of the original point. -/
public theorem compact_dSpace [WeaklyLocallyCompactSpace X] (h : VanDouwenDSpace X) :
    LocallyRelativelyCompactSpace X := by
  constructor
  intro x
  obtain ⟨y, hy, hyx⟩ := ForbiddenTriples.closed_specialization X h x
  obtain ⟨K, hk, hn⟩ := exists_compact_mem_nhds y
  have hi := mem_interior_iff_mem_nhds.mpr hn
  obtain ⟨U, V, ho, hv, hu, htV, hUV⟩ := PseudonormalSpace.out (countable_singleton y)
    hy isOpen_interior.isClosed_compl (disjoint_compl_right.mono_left (singleton_subset_iff.mpr hi))
  refine ⟨U, ho, (specializes_iff_mem_closure.mpr hyx).mem_open ho (hu rfl),
    hk.of_isClosed_subset isClosed_closure ?_⟩
  have hsub : closure U ⊆ Vᶜ := closure_minimal
    (fun _ h' ↦ disjoint_left.mp hUV h') hv.isClosed_compl
  exact fun _ hz ↦ interior_subset (not_not.mp fun h' ↦ hsub hz (htV h'))

private theorem normal_of_para [ParacompactSpace X]
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : NormalSpace X := by
  have : SubmetacompactSpace X := submeta_of_metacompact
  exact normal_para (tests isCompact_closure_singleton_of_submetacompact hf)

private theorem normal_of_lindelof [LindelofSpace X]
    (hc : ∀ x : X, IsCompact (closure ({x} : Set X)))
    (hf : ∀ x : X, {y : X | Inseparable y x}.Countable) : NormalSpace X :=
  normal_lindelof (tests hc hf)

/-- D-spaces supply singleton test sets. -/
public theorem para_dSpace [ParacompactSpace X] (h : VanDouwenDSpace X) : NormalSpace X :=
  normal_para (dtest h)

/-- D-spaces supply singleton test sets. -/
public theorem lindelof_dSpace [LindelofSpace X] (h : VanDouwenDSpace X) : NormalSpace X :=
  normal_lindelof (dtest h)

omit [PseudonormalSpace X] in
private theorem small_t0 [T0Space X] (x : X) : {y : X | Inseparable y x}.Countable :=
  (countable_singleton x).mono fun _ h ↦ (show Inseparable _ x from h).eq

/-- Specialisation to paracompact spaces with the T₀ property. -/
public theorem para_t0 [ParacompactSpace X]
    [T0Space X] : NormalSpace X :=
  normal_of_para
    small_t0

/-- Specialisation to submetacompact Lindelöf spaces with the T₀ property. -/
public theorem submeta_t0 [LindelofSpace X] [SubmetacompactSpace X]
    [T0Space X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    small_t0

/-- Locally relatively compact Lindelöf spaces with the T₀ property. -/
public theorem local_t0 [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    [T0Space X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    small_t0

/-- Specialisation to paracompact spaces with a countable dispersion set. -/
public theorem para_dispersion [ParacompactSpace X]
    [HasCountableDispersionSet X] : NormalSpace X :=
  normal_of_para
    NetworkMultiplicity.dispersion

/-- Specialisation to submetacompact Lindelöf spaces with a countable dispersion set. -/
public theorem submeta_dispersion [LindelofSpace X] [SubmetacompactSpace X]
    [HasCountableDispersionSet X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.dispersion

/-- Locally relatively compact Lindelöf spaces with a countable dispersion set. -/
public theorem local_dispersion [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    [HasCountableDispersionSet X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    NetworkMultiplicity.dispersion

/-- Specialisation to paracompact spaces with a torsion homeomorphism group. -/
public theorem para_torsion [ParacompactSpace X]
    [TorsionHomeomorphismGroup X] : NormalSpace X :=
  normal_of_para
    NetworkMultiplicity.torsion

/-- Specialisation to submetacompact Lindelöf spaces with a torsion homeomorphism group. -/
public theorem submeta_torsion [LindelofSpace X] [SubmetacompactSpace X]
    [TorsionHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.torsion

/-- Locally relatively compact Lindelöf spaces with a torsion homeomorphism group. -/
public theorem local_torsion [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    [TorsionHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    NetworkMultiplicity.torsion

/-- Specialisation to paracompact spaces with an abelian homeomorphism group. -/
public theorem para_abelian [ParacompactSpace X]
    [AbelianHomeomorphismGroup X] : NormalSpace X :=
  normal_of_para
    NetworkMultiplicity.abelian

/-- Specialisation to submetacompact Lindelöf spaces with an abelian homeomorphism group. -/
public theorem submeta_abelian [LindelofSpace X] [SubmetacompactSpace X]
    [AbelianHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.abelian

/-- Locally relatively compact Lindelöf spaces with an abelian homeomorphism group. -/
public theorem local_abelian [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    [AbelianHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    NetworkMultiplicity.abelian

/-- Specialisation to paracompact spaces with a countable homeomorphism group. -/
public theorem para_countable [ParacompactSpace X]
    [CountableHomeomorphismGroup X] : NormalSpace X :=
  normal_of_para
    NetworkMultiplicity.countable

/-- Specialisation to submetacompact Lindelöf spaces with a countable homeomorphism group. -/
public theorem submeta_countable [LindelofSpace X] [SubmetacompactSpace X]
    [CountableHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    NetworkMultiplicity.countable

/-- Locally relatively compact Lindelöf spaces with a countable homeomorphism group. -/
public theorem local_countable [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    [CountableHomeomorphismGroup X] : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    NetworkMultiplicity.countable

/-- Specialisation to paracompact spaces with no injective convergent sequence. -/
public theorem para_sequence [ParacompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : NormalSpace X :=
  normal_of_para
    (NetworkMultiplicity.sequence h)

/-- Specialisation to submetacompact Lindelöf spaces with no injective convergent sequence. -/
public theorem submeta_sequence [LindelofSpace X] [SubmetacompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_submetacompact
    (NetworkMultiplicity.sequence h)

/-- Locally relatively compact Lindelöf spaces with no injective convergent sequence. -/
public theorem local_sequence [LindelofSpace X] [LocallyRelativelyCompactSpace X]
    (h : ¬ HasNontrivialConvergentSequence X) : NormalSpace X :=
  normal_of_lindelof isCompact_closure_singleton_of_locallyRelativelyCompact
    (NetworkMultiplicity.sequence h)

end TopologyByExample.MinimalSeparation
