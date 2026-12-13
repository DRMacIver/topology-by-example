/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AbelianOrbitCore
public import TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.MetricIsolatedActions
public import TopologyByExample.Theorems.CdhOrbits
public import TopologyByExample.Theorems.HomeomorphismGroupBoost
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesCompactDim
import all TopologyByExample.Theorems.PolishSpacesCompactDim
import all TopologyByExample.Theorems.ScatteredActions

/-!
# Local compactness in punctiform spaces with restricted homeomorphism groups

A compact neighbourhood in a crowded second-countable Hausdorff punctiform space
contains a clopen copy of Cantor space. The homeomorphisms supported on this
copy rule out countability, commutativity and torsion for the full group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.HomeoGroups

open PolishSpaces

variable {X : Type*} [TopologicalSpace X]

private def restrictedAction (X : Type*) [TopologicalSpace X] : Prop :=
  CountableHomeomorphismGroup X ∨ AbelianHomeomorphismGroup X ∨ TorsionHomeomorphismGroup X

private theorem restrict_clopen (h : restrictedAction X) {C : Set X} (hc : IsClopen C) :
    restrictedAction C := by
  classical
  rcases h with h | h | h
  · exact .inl (countableHomeo_of_isClopen hc)
  · exact .inr (.inl (abelianHomeomorphismGroup_of_isClopen hc))
  let e : C ⊕ ↥(Cᶜ) ≃ₜ X := (Equiv.Set.sumCompl C).toHomeomorphOfContinuousOpen
    (continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_subtypeVal⟩)
    (isOpenMap_sum.mpr ⟨hc.isOpen.isOpenMap_subtypeVal, hc.compl.isOpen.isOpenMap_subtypeVal⟩)
  have : TorsionHomeomorphismGroup (C ⊕ ↥(Cᶜ)) :=
    (Homeomorph.torsionHomeomorphismGroup_iff e).mpr h
  exact .inr (.inr (sum_torsion_reflects (X := C) (Y := ↥(Cᶜ))).1)

private theorem no_cdh [Nonempty X] [SecondCountableTopology X] [T1Space X]
    [CountableDenseHomogeneousSpace X] (h : restrictedAction X)
    (hi : ¬HasIsolatedPoint X) : False := by
  have hd : ¬DiscreteTopology X := fun _ ↦
    hi ⟨Classical.arbitrary X, isOpen_discrete _⟩
  rcases h with h | h | h
  · have := separable_cdh_countableHomeo_countable (X := X)
    exact countable_not_discrete_not_cdh hd inferInstance
  · have := separable_cdh_abelian_countable (X := X)
    exact countable_not_discrete_not_cdh hd inferInstance
  exact hd separable_t1_cdh_torsion_discrete

private theorem compact_piece [PunctiformSpace X] [T2Space X]
    (h : ¬NowhereLocallyCompactSpace X) :
    ∃ C : Set X, C.Nonempty ∧ IsClopen C ∧ IsCompact C := by
  rw [nowhereLocallyCompactSpace_iff_no_compact_nhds] at h
  push Not at h
  obtain ⟨x,K,hx,hk⟩ := h
  have := isCompact_iff_compactSpace.mp hk
  have := punctiform_subtype K
  have : TotallyDisconnectedSpace K := locallyCompact_t2_punctiform_totallyDisconnected
  let y : K := ⟨x,mem_of_mem_nhds hx⟩
  obtain ⟨V,hv,hy,hs⟩ := exists_clopen_of_closed_subset_open (X := K)
    (isClosed_singleton (x := y)) (isOpen_interior (s := K) |>.preimage continuous_subtypeVal)
    (singleton_subset_iff.mpr (mem_interior_iff_mem_nhds.mpr hx))
  have hc := hv.isClosed.isCompact.image continuous_subtypeVal
  refine ⟨Subtype.val '' V,⟨x,y,hy rfl,rfl⟩,⟨hc.isClosed,?_⟩,hc⟩
  obtain ⟨U,hu,he⟩ := isOpen_induced_iff.mp hv.isOpen
  have heq : Subtype.val '' V = U ∩ interior K := by
    ext z
    constructor
    · rintro ⟨w,hw,rfl⟩
      exact ⟨show w ∈ Subtype.val ⁻¹' U by rwa [he],hs hw⟩
    rintro ⟨hz,hz'⟩
    exact ⟨⟨z,interior_subset hz'⟩,he ▸ hz,rfl⟩
  rw [heq]
  exact hu.inter isOpen_interior

private theorem crowded_clopen (hi : ¬HasIsolatedPoint X) {C : Set X} (ho : IsOpen C) :
    ¬HasIsolatedPoint C := by
  rintro ⟨x,hx⟩
  exact hi ⟨x.val,by simpa using ho.isOpenMap_subtypeVal _ hx⟩

private theorem nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    (h : restrictedAction X) (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X := by
  by_contra hn
  obtain ⟨C,hne,hc,hk⟩ := compact_piece hn
  have := hne.to_subtype
  have := isCompact_iff_compactSpace.mp hk
  have := punctiform_subtype C
  have : ZeroDimensionalSpace C := sigmaCompact_regular_t1_punctiform_zeroDimensional
  have hi' := crowded_clopen hi hc.isOpen
  have := compact_zeroDimensional_secondCountable_t1_noIsolatedPoint_countableDenseHomogeneous hi'
  exact no_cdh (restrict_clopen h hc) hi'


private theorem finite_piece [T2Space X] (h : restrictedAction X) {D : Set X}
    (ho : ∀ x ∈ D, IsOpen ({x} : Set X))
    (hb : ∀ x ∉ D, ∀ U : Set X, IsOpen U → x ∈ U → Dᶜ ∈ 𝓝 x ∨ (D \ U).Finite) :
    D.Finite := by
  have he := extend_isolated ho hb
  have hd : IsDiscrete D := isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨_, ho x hx, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩
  have := isDiscrete_iff_discreteTopology.mp hd
  apply finite_coe_iff.mp
  rcases h with h | h | h
  · choose f hf using he
    have hinj : Function.Injective f := by
      intro e g heg
      ext x
      rw [← hf, heg, hf]
    have := CountableHomeomorphismGroup.out (X := X)
    have : CountableHomeomorphismGroup D := ⟨hinj.countable⟩
    exact discrete_countableHomeo_finite
  · have : AbelianHomeomorphismGroup D := by
      constructor
      intro e d
      obtain ⟨f,hf⟩ := he e
      obtain ⟨g,hg⟩ := he d
      ext x
      change (d (e x)).val = (e (d x)).val
      rw [← hg, ← hf, ← hf, ← hg]
      exact congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out f g)
    exact discrete_abelianHomeo_finite
  have : TorsionHomeomorphismGroup D := by
    constructor
    intro e
    obtain ⟨f, hf⟩ := he e
    obtain ⟨n, hn, hn'⟩ := TorsionHomeomorphismGroup.out f
    have hs : Function.Semiconj (Subtype.val : D → X) e f := fun x ↦ (hf x).symm
    exact ⟨n, hn, funext fun x ↦ Subtype.ext ((hs.iterate_right n x).trans (congrFun hn' _))⟩
  exact discrete_torsionHomeo_finite

private theorem finite_isolates [T2Space X] [SequentialSpace X] (h : restrictedAction X) :
    {x : X | IsOpen ({x} : Set X)}.Finite := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hc : IsClosed A := by
    apply IsSeqClosed.isClosed
    intro u p hu ht
    by_contra hp
    have hpu : p ∉ range u := fun ⟨n, hn⟩ ↦ hp (hn ▸ hu n)
    have hr : (range u).Finite := by
      apply finite_piece h
      · rintro _ ⟨n, rfl⟩
        exact hu n
      intro x hx U ho hU
      by_cases he : x = p
      · subst x
        right
        obtain ⟨N, hN⟩ := eventually_atTop.mp (ht (ho.mem_nhds hU))
        apply ((finite_lt_nat N).image u).subset
        rintro _ ⟨⟨n, rfl⟩, hn⟩
        exact ⟨n, lt_of_not_ge fun g ↦ hn (hN n g), rfl⟩
      left
      have hm : x ∉ insert p (range u) := fun h ↦ h.elim he hx
      exact mem_of_superset (ht.isCompact_insert_range.isClosed.isOpen_compl.mem_nhds hm)
        (compl_subset_compl.mpr (subset_insert _ _))
    exact hpu (hr.isClosed.mem_of_tendsto ht (Eventually.of_forall fun n ↦ mem_range_self n))
  exact finite_piece h (D := A) (fun _ h ↦ h) fun _ h _ _ _ ↦ .inl (hc.isOpen_compl.mem_nhds h)

private theorem remainder [T2Space X] [SecondCountableTopology X] [PunctiformSpace X]
    (h : restrictedAction X) (hn : ¬Finite X) :
    ∃ C : Set X, C.Nonempty ∧ IsClopen C ∧ ¬HasIsolatedPoint C ∧ NowhereLocallyCompactSpace C := by
  let A := {x : X | IsOpen ({x} : Set X)}
  have hf := finite_isolates h
  have hc : IsClopen Aᶜ := IsClopen.compl ⟨hf.isClosed,
    isOpen_iff_forall_mem_open.2 fun x hx ↦ ⟨{x}, singleton_subset_iff.2 hx, hx, rfl⟩⟩
  have hne : Aᶜ.Nonempty := by
    by_contra he
    exact hn (finite_univ_iff.mp (hf.subset fun x _ ↦ by_contra fun hx ↦ he ⟨x,hx⟩))
  have hi : ¬HasIsolatedPoint ↥(Aᶜ) := by
    rintro ⟨x,hx⟩
    exact x.property (show IsOpen ({x.val} : Set X) by
      simpa using hc.isOpen.isOpenMap_subtypeVal _ hx)
  have := punctiform_subtype Aᶜ
  exact ⟨_,hne,hc,hi,nowhere (restrict_clopen h hc) hi⟩

private theorem finite_polish [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] (h : restrictedAction X) : Finite X := by
  have : PunctiformSpace X := totallyDisconnected_punctiform
  by_contra hn
  obtain ⟨C,hne,hc,hi,hnow⟩ := remainder h hn
  have := hne.to_subtype
  have := hc.isClosed.isCompletelyMetrizableSpace
  have : ZeroDimensionalSpace C := zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal
  have := nowhereLocallyCompact_zeroDimensional_polish_countableDenseHomogeneous (X := C)
  exact no_cdh (restrict_clopen h hc) hi


private theorem finite_baire [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [BaireSpace X] [SigmaCompactSpace X] (h : restrictedAction X) : Finite X := by
  by_contra hn
  obtain ⟨C,hne,hc,_,hnow⟩ := remainder h hn
  have := sigmaCompact_of_isClosed hc.isClosed
  have := baireSpace_of_isOpen hc.isOpen
  exact (sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty (X := C)).false
    (Classical.choice hne.to_subtype)

/-- A countable Hausdorff Baire space with countably many homeomorphisms is finite. -/
theorem countable_baire_countableHomeo_finite [Countable X] [T2Space X] [BaireSpace X]
    [CountableHomeomorphismGroup X] : Finite X :=
  finite_of_finite_isolated countable_baire_dense
    finite_isolated_of_countable_countableHomeomorphismGroup

/-- A countable sequential Hausdorff Baire space with torsion homeomorphism group is finite. -/
theorem countable_baire_sequential_torsion_finite [Countable X] [T2Space X] [BaireSpace X]
    [SequentialSpace X] [TorsionHomeomorphismGroup X] : Finite X :=
  finite_of_finite_isolated countable_baire_dense (finite_isolates (.inr (.inr inferInstance)))

/-- In a crowded second-countable Hausdorff punctiform space, a countable
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_countableHomeo_nowhere [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [CountableHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) :
    NowhereLocallyCompactSpace X :=
  nowhere (.inl inferInstance) hi

/-- A zero-dimensional Polish space with a countable homeomorphism group is finite. -/
theorem polish_zeroDim_countableHomeo_finite [IsCompletelyMetrizableSpace X]
    [SecondCountableTopology X] [ZeroDimensionalSpace X] [CountableHomeomorphismGroup X] :
    Finite X :=
  finite_polish (.inl inferInstance)

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
countable homeomorphism group is finite. -/
theorem baire_punctiform_countableHomeo_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [CountableHomeomorphismGroup X] : Finite X :=
  finite_baire (.inl inferInstance)

/-- In a crowded second-countable Hausdorff punctiform space, a commutative
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_abelian_nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [AbelianHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X :=
  nowhere (.inr (.inl inferInstance)) hi

/-- A zero-dimensional Polish space with a commutative homeomorphism group is finite. -/
theorem polish_zeroDim_abelian_finite [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] [AbelianHomeomorphismGroup X] : Finite X :=
  finite_polish (.inr (.inl inferInstance))

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
commutative homeomorphism group is finite. -/
theorem baire_punctiform_abelian_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [AbelianHomeomorphismGroup X] : Finite X :=
  finite_baire (.inr (.inl inferInstance))

/-- In a crowded second-countable Hausdorff punctiform space, a torsion
homeomorphism group rules out compact neighbourhoods. -/
theorem punctiform_torsion_nowhere [PunctiformSpace X] [T2Space X] [SecondCountableTopology X]
    [TorsionHomeomorphismGroup X] (hi : ¬HasIsolatedPoint X) : NowhereLocallyCompactSpace X :=
  nowhere (.inr (.inr inferInstance)) hi

/-- A zero-dimensional Polish space with a torsion homeomorphism group is finite. -/
theorem polish_zeroDim_torsion_finite [IsCompletelyMetrizableSpace X] [SecondCountableTopology X]
    [ZeroDimensionalSpace X] [TorsionHomeomorphismGroup X] : Finite X :=
  finite_polish (.inr (.inr inferInstance))

/-- A second-countable Hausdorff σ-compact punctiform Baire space with a
torsion homeomorphism group is finite. -/
theorem baire_punctiform_torsion_finite [PunctiformSpace X] [T2Space X]
    [SecondCountableTopology X] [BaireSpace X] [SigmaCompactSpace X]
    [TorsionHomeomorphismGroup X] : Finite X :=
  finite_baire (.inr (.inr inferInstance))

end TopologyByExample.HomeoGroups
