/-
Copyright (c) 2026 Evgenii Pavlov, Lucas Wiman, Deklan Webster,
  David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, Lucas Wiman, Deklan Webster, David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Angle
import Mathlib.Topology.Compactness.LocallyFinite
public import TopologyByExample.OpenProblems.CoveringBridges
public import TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Spaces.BiconnectedGroups.Submetrizable
public import TopologyByExample.Spaces.FiniteSupportFilters
import TopologyByExample.Theorems.ClosedDiscreteContinuum
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.BoolValued
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.Metacompact
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotLindelof
public import TopologyByExample.Theorems.CpOmegaOnePlusOne.NotRealcompact
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.EngelkingIntegration
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Metacompactness
public import TopologyByExample.Theorems.OnePointCompactlyGenerated
public import TopologyByExample.Theorems.OrderConnectedIntervals
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.SparseTwin009
import TopologyByExample.Theorems.SparseTwin013
import TopologyByExample.Theorems.SparseTwin021
import TopologyByExample.Theorems.SparseTwin059

/-!
# `TopologyByExample.OpenProblems.Resolved.MultiCatLayer050`

DAG-level domain-clustered bundle of 10 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: CompactClosures.lean
section _Consolidated_001

/-!
# Compact closures in core-compact spaces

A cover of a closure extends to the whole space using the complement.
For each point, find an open neighbourhood whose closure is covered by
finitely many members. Local finiteness gives this directly. Alternatively
use two successive point-star refinements. The way-below condition now
reduces the cover to finitely many neighbourhoods.

The paracompact case extends the point-closure argument of
Theorems/ParaClosures.lean to sets way below the whole space.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactClosures

open FrontierMined

variable {X : Type} [TopologicalSpace X]

private def RefinesClosures (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type) (U : ι → Set X), (∀ i, IsOpen (U i)) → (⋃ i, U i) = univ →
    ∀ x : X, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ ∃ s : Finset ι, closure V ⊆ ⋃ i ∈ s, U i

private theorem compact_closure (h : RefinesClosures X) {V : Set X}
    (hv : WayBelowOpen V univ) : IsCompact (closure V) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  rcases (closure V).eq_empty_or_nonempty with he|⟨a,ha⟩
  · exact ⟨∅,he ▸ empty_subset _⟩
  let W (i : ι) := U i ∪ (closure V)ᶜ
  obtain ⟨j,hj⟩ := mem_iUnion.mp (hc ha)
  have hw : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : x ∈ closure V
    · obtain ⟨i,hi⟩ := mem_iUnion.mp (hc hx)
      exact mem_iUnion.mpr ⟨i,.inl hi⟩
    exact mem_iUnion.mpr ⟨j,.inr hx⟩
  let D := {B : Set X | IsOpen B ∧ ∃ s : Finset ι, closure B ⊆ ⋃ i ∈ s, W i}
  have hd : univ ⊆ ⋃₀ D := by
    intro x _
    obtain ⟨B,hb,hx,hs⟩ := h _ W (fun i ↦ (ho i).union isClosed_closure.isOpen_compl) hw x
    exact mem_sUnion.mpr ⟨B,⟨hb,hs⟩,hx⟩
  obtain ⟨A,ha',hf,hsub⟩ := hv.2 D (fun _ h ↦ h.1) hd
  have : Finite A := hf
  choose s hs using fun B : A ↦ (ha' B.property).2
  let F := ⋃ B : A, (s B : Set ι)
  have hfin : F.Finite := finite_iUnion fun _ ↦ Finset.finite_toSet _
  have hcl : closure V ⊆ ⋃ B : A, closure B.val := by
    apply closure_minimal _ (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure)
    intro x hx
    obtain ⟨B,hb,hx'⟩ := mem_sUnion.mp (hsub hx)
    exact mem_iUnion.mpr ⟨⟨B,hb⟩,subset_closure hx'⟩
  refine ⟨hfin.toFinset, fun x hx ↦ ?_⟩
  obtain ⟨B,hx'⟩ := mem_iUnion.mp (hcl hx)
  obtain ⟨i,hi,hxi⟩ := mem_iUnion₂.mp (hs B hx')
  exact mem_iUnion₂.mpr ⟨i,hfin.mem_toFinset.mpr (mem_iUnion.mpr ⟨B,hi⟩),
    hxi.resolve_right (fun he ↦ he hx)⟩

private theorem para [ParacompactSpace X] : RefinesClosures X := by
  classical
  intro ι U ho hc x
  obtain ⟨V,hv,hcover,hf,hs⟩ := precise_refinement U ho hc
  obtain ⟨N,hn,hfin⟩ := hf x
  refine ⟨interior N,isOpen_interior,mem_interior_iff_mem_nhds.mpr hn,
    hfin.toFinset,fun y hy ↦ ?_⟩
  obtain ⟨i,hi⟩ := iUnion_eq_univ_iff.mp hcover y
  obtain ⟨z,hz,hz'⟩ := mem_closure_iff.mp hy _ (hv i) hi
  exact mem_iUnion₂.mpr ⟨i,hfin.mem_toFinset.mpr ⟨z,hz,interior_subset hz'⟩,hs i hi⟩

private theorem star [FullyT4Space X] : RefinesClosures X := by
  classical
  intro ι U ho hc x
  obtain ⟨V,hv,hcov,hstar⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨i,rfl⟩; exact ho i) (by simpa using hc)
  obtain ⟨W,hw,hcov',hstar'⟩ := FullyT4Space.pointStar_refinement V hv hcov
  obtain ⟨B,hb,hx⟩ := mem_sUnion.mp (hcov'.symm ▸ mem_univ x : x ∈ ⋃₀ W)
  obtain ⟨_,⟨i,rfl⟩,hi⟩ := hstar x
  refine ⟨B,hw _ hb,hx,{i},fun y hy ↦ ?_⟩
  obtain ⟨C,hc,hyc⟩ := mem_sUnion.mp (hcov'.symm ▸ mem_univ y : y ∈ ⋃₀ W)
  obtain ⟨z,hzc,hzb⟩ := mem_closure_iff.mp hy _ (hw _ hc) hyc
  obtain ⟨A,ha,hz⟩ := hstar' z
  exact mem_iUnion₂.mpr ⟨i,Finset.mem_singleton_self _,hi A ha (hz B hb hzb hx) (hz C hc hzc hyc)⟩

private theorem local_relative [CoreCompactSpace X] (h : RefinesClosures X) :
    LocallyRelativelyCompactSpace X where
  exists_isOpen_isCompact_closure x := by
    obtain ⟨V,hv,hx,hv'⟩ := CoreCompactSpace.exists_wayBelowOpen _ isOpen_univ x trivial
    exact ⟨V,hv,hx,compact_closure h hv'⟩

private theorem restrict {V U : Set X} (hu : IsOpen U) (hv : WayBelowOpen V U) :
    WayBelowOpen (Subtype.val ⁻¹' V : Set U) univ := by
  refine ⟨subset_univ _, fun C ho hcov ↦ ?_⟩
  let f (A : Set U) := Subtype.val '' A
  have hopen : ∀ B ∈ f '' C, IsOpen B := by
    rintro _ ⟨A,ha,rfl⟩
    exact hu.isOpenMap_subtypeVal _ (ho A ha)
  have cover : U ⊆ ⋃₀ (f '' C) := by
    intro x hx
    obtain ⟨A,ha,hxa⟩ := mem_sUnion.mp (hcov (mem_univ (⟨x,hx⟩ : U)))
    exact mem_sUnion.mpr ⟨_,⟨A,ha,rfl⟩,_,hxa,rfl⟩
  obtain ⟨F,hf,hfin,hs⟩ := hv.2 _ hopen cover
  obtain ⟨D,hd,hfd,rfl⟩ := hfin.exists_subset_finite_image_eq hf
  refine ⟨D,hd,hfd,fun x hx ↦ ?_⟩
  obtain ⟨_,⟨A,ha,rfl⟩,y,hy,he⟩ := mem_sUnion.mp (hs hx)
  exact mem_sUnion.mpr ⟨A,ha,Subtype.ext he ▸ hy⟩

private theorem hereditary [CoreCompactSpace X] [HereditarilyParacompactSpace X] :
    LocallyCompactSpace X where
  local_compact_nhds x N hn := by
    obtain ⟨U,hs,hu,hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨V,hv,hx',hw⟩ := CoreCompactSpace.exists_wayBelowOpen _ hu x hx
    have : ParacompactSpace U := HereditarilyParacompactSpace.out U
    have hc := (compact_closure para (restrict hu hw)).image continuous_subtypeVal
    refine ⟨_,Filter.mem_of_superset (hv.mem_nhds hx') ?_,?_,hc⟩
    · exact fun y hy ↦ ⟨⟨y,hw.1 hy⟩,subset_closure hy,rfl⟩
    · rintro _ ⟨y,_,rfl⟩
      exact hs y.property


/-- TBE-OP-9237. Paracompactness gives compact closures. -/
public theorem op9237 : ¬Curated100Frontier9237 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn (local_relative para)

/-- TBE-OP-10213. Point-star refinements give compact neighbourhoods. -/
public theorem op10213 : ¬Curated100Frontier10213 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := local_relative (X := X) star
  exact hn inferInstance

/-- TBE-OP-10214. Hereditary paracompactness gives compact neighbourhoods. -/
public theorem op10214 : ¬Curated100Frontier10214 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := hereditary (X := X)
  exact hn inferInstance

/-- TBE-OP-10308. Point-star refinements give compact closures. -/
public theorem op10308 : ¬Curated100Frontier10308 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn (local_relative star)

/-- TBE-OP-10309. Hereditary paracompactness gives compact closures. -/
public theorem op10309 : ¬Curated100Frontier10309 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact hn (local_relative para)

/-- TBE-OP-10478. Paracompactness gives compact neighbourhoods. -/
public theorem op10478 : ¬Curated100Frontier10478 := by
  rintro ⟨X,t,hc,hp,hn⟩
  have := local_relative (X := X) para
  exact hn inferInstance

/-- TBE-OP-10967. Apply the compact closure argument within each open subspace. -/
public theorem op10967 : ¬Curated100Frontier10967 := by
  rintro ⟨X,t,hc,hp,hn⟩
  exact hn hereditary

end TopologyByExample.OpenProblems.Solutions.CompactClosures

end _Consolidated_001

-- Source: CompactRefinements.lean
section _Consolidated_002

/-!
# Compact neighbourhoods with compact closure

In a weakly locally compact space, cover by the interiors of compact sets.
A locally finite refinement forces every compact set to have compact closure.
Two successive point-star refinements give a neighbourhood with compact closure
at every point. Both arguments work without separation axioms.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.CompactRefinements

open FrontierMined

variable {X : Type} [TopologicalSpace X] [WeaklyLocallyCompactSpace X]

private theorem para [ParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  have hcov : ⋃ x, interior (K x) = univ :=
    eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨ι,V,ho,hv,hf,hr⟩ := ParacompactSpace.locallyFinite_refinement X
    (fun x ↦ interior (K x)) (fun _ ↦ isOpen_interior) hcov
  choose a ha using hr
  apply locallyRelativelyCompactSpace_iff_closed.mpr
  intro x
  refine ⟨closure (K x),Filter.mem_of_superset (hn x) subset_closure,isClosed_closure,?_⟩
  have hfin := hf.finite_nonempty_inter_compact (hk x)
  have hc := hfin.isCompact_biUnion (f := K ∘ a) fun i _ ↦ hk (a i)
  apply hc.of_isClosed_subset isClosed_closure
  intro y hy
  obtain ⟨i,hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, V i by rw [hv]; trivial)
  exact mem_iUnion₂.mpr ⟨i,mem_closure_iff.mp hy (V i) (ho i) hi,interior_subset (ha i hi)⟩

private theorem stars [FullyT4Space X] : LocallyRelativelyCompactSpace X := by
  choose K hk hn using fun x : X ↦ exists_compact_mem_nhds x
  let U (x : X) := interior (K x)
  have hcov : ⋃₀ range U = univ :=
    eq_univ_of_forall fun x ↦ mem_sUnion.mpr
      ⟨U x,mem_range_self x,mem_interior_iff_mem_nhds.mpr (hn x)⟩
  obtain ⟨V,hv,hvc,hvs⟩ := FullyT4Space.pointStar_refinement (range U)
    (by rintro _ ⟨x,rfl⟩; exact isOpen_interior) hcov
  obtain ⟨W,hw,hwc,hws⟩ := FullyT4Space.pointStar_refinement V hv hvc
  have hw' (y : X) := mem_sUnion.mp (show y ∈ ⋃₀ W by rw [hwc]; trivial)
  constructor
  intro x
  obtain ⟨A,ha,hx⟩ := hw' x
  obtain ⟨_,⟨p,rfl⟩,hp⟩ := hvs x
  refine ⟨A,hw A ha,hx,(hk p).of_isClosed_subset isClosed_closure ?_⟩
  intro y hy
  obtain ⟨B,hb,hyb⟩ := hw' y
  obtain ⟨z,hzb,hza⟩ := mem_closure_iff.mp hy B (hw B hb) hyb
  obtain ⟨C,hc,hz⟩ := hws z
  exact interior_subset (hp C hc (hz A ha hza hx) (hz B hb hzb hyb))

private theorem hereditary [HereditarilyParacompactSpace X] : LocallyRelativelyCompactSpace X := by
  have : ParacompactSpace X := CompactHausdorff.hereditarilyParacompact_paracompact
  exact para

/-- TBE-OP-8432. Local finiteness controls compact closures. -/
public theorem op8432 : ¬ Curated100Frontier8432 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8682. Local finiteness controls compact closures. -/
public theorem op8682 : ¬ Curated100Frontier8682 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-8950. Two point-star refinements give compact closures. -/
public theorem op8950 : ¬ Curated100Frontier8950 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9186. Lindelöfness reduces the cover to a countable one. -/
public theorem op9186 : ¬ Curated100Frontier9186 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  have : ParacompactSpace Y := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  exact hn para

/-- TBE-OP-9472. Two point-star refinements give compact closures. -/
public theorem op9472 : ¬ Curated100Frontier9472 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9693. Two point-star refinements give compact closures. -/
public theorem op9693 : ¬ Curated100Frontier9693 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn stars

/-- TBE-OP-9779. Two point-star refinements give compact closures. -/
public theorem op9779 : ¬ Curated100Frontier9779 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn stars

/-- TBE-OP-9780. Apply the paracompact result to the whole space. -/
public theorem op9780 : ¬ Curated100Frontier9780 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-9861. Apply the paracompact result to the whole space. -/
public theorem op9861 : ¬ Curated100Frontier9861 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10055. Local finiteness controls compact closures. -/
public theorem op10055 : ¬ Curated100Frontier10055 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn para

/-- TBE-OP-10328. Apply the paracompact result to the whole space. -/
public theorem op10328 : ¬ Curated100Frontier10328 := by
  rintro ⟨Y, t, h, k, hn⟩
  exact hn hereditary

/-- TBE-OP-10442. Apply the paracompact result to the whole space. -/
public theorem op10442 : ¬ Curated100Frontier10442 := by
  rintro ⟨Y, t, h, ⟨s, k⟩, hn⟩
  exact hn hereditary

end TopologyByExample.OpenProblems.Solutions.CompactRefinements

end _Consolidated_002

-- Source: CpIntervalPseudocompact/Defs.lean
section _Consolidated_003

/-!
# Shared definitions for the cofinally Polish `C_p(X, [0, 1])` files

* `OmegaFull X`: the space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`,
  that is, every function from a countable subset of `X` to `[0, 1]` is the restriction of a
  continuous function `X → [0, 1]`. The target is given as a function on all of `X`, of which
  only the values on the countable set matter.
* `angleOf`: the map `[0, 1] → ℝ / 2πℤ`, `x ↦ 2πx`, which wraps the
  interval once around the circle.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

open Set

namespace TopologyByExample.CpIntervalPseudocompact

/-- The space `C(X, [0, 1])` is `ω`-full in `[0, 1]^X`: every function on a countable subset of
`X` extends to a continuous function `X → [0, 1]`. -/
def OmegaFull (X : Type) [TopologicalSpace X] : Prop :=
  ∀ A : Set X, A.Countable → ∀ s : X → Icc (0 : ℝ) 1,
    ∃ f : OpenProblems.QagtPartQ3.CpUnitInterval X, ∀ x ∈ A, f.val x = s x

/-- The map `[0, 1] → ℝ / 2πℤ` sending `x` to the angle `2πx`. -/
def angleOf (x : Icc (0 : ℝ) 1) : Real.Angle := ((2 * Real.pi * x : ℝ) : Real.Angle)

end TopologyByExample.CpIntervalPseudocompact

end
end

end _Consolidated_003

-- Source: LinearlyOrderedDisconnected.lean
section _Consolidated_004

/-!
# Linearly orderable spaces with an arc or a connected interval: four catalogue rows

A rigid linearly ordered space is totally path disconnected, and a linearly ordered space that is
meagre in itself is totally separated. This refutes

* TBE-OP-8322 (linearly orderable, rigid, not totally path disconnected);
* TBE-OP-9622, TBE-OP-9424, TBE-OP-9910 (linearly orderable, not of second category, not totally
  separated / totally disconnected / totally path disconnected).

The arguments are standard facts about ordered spaces; nothing here is claimed as new.

This file was written by Claude Fable 5.2 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected

open TopologyByExample TopologyByExample.OpenProblems.FrontierMined

/-- TBE-OP-8322 fails: a rigid linearly ordered space is totally path disconnected. -/
theorem disproved8322 : ¬ Curated100Frontier8322 := by
  rintro ⟨X, _, ⟨o, ho⟩, _, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn totallyPathDisconnectedSpace_of_rigidSpace

/-- TBE-OP-9622 fails: a linearly ordered space that is meagre in itself is totally
separated. -/
theorem disproved9622 : ¬ Curated100Frontier9622 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  exact hn (totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm))

/-- TBE-OP-9424 fails: a linearly ordered space that is meagre in itself is totally
disconnected. -/
theorem disproved9424 : ¬ Curated100Frontier9424 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

/-- TBE-OP-9910 fails: a linearly ordered space that is meagre in itself is totally path
disconnected. -/
theorem disproved9910 : ¬ Curated100Frontier9910 := by
  rintro ⟨X, _, ⟨o, ho⟩, hm, hn⟩
  let : LinearOrder X := o
  have : OrderTopology X := ho
  have := totallySeparatedSpace_of_isMeagre_univ (not_not.1 hm)
  exact hn inferInstance

end TopologyByExample.OpenProblems.Solutions.LinearlyOrderedDisconnected

end

end _Consolidated_004

-- Source: SharedPeak.lean
section _Consolidated_005

/-!
# Semiregular spaces with a common maximal point over every arm

For each arm take a minimal point with two maximal successors, one private
and one shared by all arms. The upper-set topology is semiregular because
the maximal successors distinguish the order. A monotone self-map either
fixes the shared point or fixes a point on the arm containing its image.
With two arms the minima cannot be separated. With countably many arms,
any refinement of the cover by arms has infinite multiplicity at the
shared point.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SharedPeak

open FrontierMined Topology.IsUpperSet

private inductive Crown (I : Type)
  | base (i : I)
  | leaf (i : I)
  | peak
  deriving Countable

open Crown

variable {I : Type}

private def below : Crown I → Crown I → Prop
  | base i, base j => i = j
  | base i, leaf j => i = j
  | base _, peak => True
  | leaf i, leaf j => i = j
  | peak, peak => True
  | _, _ => False

private instance : PartialOrder (Crown I) where
  le := below
  le_refl x := by cases x <;> simp [below]
  le_trans x y z h k := by
    cases x <;> cases y <;> cases z <;> simp only [below] at h k ⊢ <;> exact h.trans k
  le_antisymm x y h k := by
    cases x <;> cases y <;> simp only [below] at h k <;> simp [h]

private instance : TopologicalSpace (Crown I) := Topology.upperSet _
private instance : Topology.IsUpperSet (Crown I) := ⟨rfl⟩

private theorem peak_max : IsMax (peak : Crown I) := by
  intro x h
  cases x <;> first | exact le_rfl | exact False.elim h

private theorem leaf_max (i : I) : IsMax (leaf i) := by
  intro x h
  cases x with
  | leaf j => exact (show i = j from h).symm
  | _ => exact False.elim h

private theorem cone_open (x : Crown I) : IsOpen (Ici x) :=
  isOpen_iff_isUpperSet.mpr (IsUpperSet.Ici x)

private theorem cone_regular (x : Crown I) : interior (closure (Ici x)) = Ici x := by
  refine Subset.antisymm ?_ (interior_maximal subset_closure (cone_open x))
  intro y hy
  have h (z : Crown I) (hz : IsMax z) (hyz : y ≤ z) : x ≤ z := by
    have hcl := interior_subset (isOpen_iff_isUpperSet.mp isOpen_interior hyz hy)
    obtain ⟨w, hw, hx⟩ := mem_closure_iff.mp hcl _ (cone_open z) self_mem_Ici
    exact le_trans hx (hz hw)
  cases y with
  | peak => exact h _ peak_max le_rfl
  | leaf i => exact h _ (leaf_max i) le_rfl
  | base i =>
    have a := h _ (leaf_max i) rfl
    have b := h _ peak_max trivial
    cases x with
    | base j => exact a
    | leaf j => exact False.elim b
    | peak => exact False.elim a

private instance : SemiregularSpace (Crown I) where
  isTopologicalBasis :=
    isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h ▸ isOpen_interior)
      fun x _ hx ho ↦ ⟨Ici x, cone_regular x, self_mem_Ici,
        fun _ hy ↦ isOpen_iff_isUpperSet.mp ho hy hx⟩

private instance : FixedPointProperty (Crown I) where
  out f hf := by
    have hm : Monotone f := fun _ _ h ↦ specializes_iff_le.mp ((specializes_iff_le.mpr h).map hf)
    cases he : f peak with
    | peak => exact ⟨_, he⟩
    | base i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      refine ⟨base i, ?_⟩
      cases hx : f (base i) <;> rw [hx] at h
      · exact congrArg base h
      · exact False.elim h
      · exact False.elim h
    | leaf i =>
      have h := hm (show base i ≤ peak from trivial)
      rw [he] at h
      cases hx : f (base i) <;> rw [hx] at h
      · exact ⟨_, hx.trans (congrArg base h)⟩
      · have he' := hx.trans (congrArg leaf h)
        have h' := hm (show base i ≤ leaf i from rfl)
        rw [he'] at h'
        exact ⟨_, le_antisymm (leaf_max i h') h'⟩
      · exact False.elim h

private theorem arm_finite (i : I) : (Ici (base i)).Finite := by
  refine ((finite_singleton (peak : Crown I)).insert (leaf i) |>.insert (base i)).subset ?_
  intro x hx
  cases x with
  | base j => exact Or.inl (congrArg base (show i = j from hx).symm)
  | leaf j => exact Or.inr (Or.inl (congrArg leaf (show i = j from hx).symm))
  | peak => exact Or.inr (Or.inr rfl)

private theorem in_arm [Nonempty I] (x : Crown I) : ∃ i, x ∈ Ici (base i) := by
  cases x with
  | base i => exact ⟨i, self_mem_Ici⟩
  | leaf i => exact ⟨i, rfl⟩
  | peak => exact ⟨Classical.arbitrary I, trivial⟩

private instance [Nonempty I] : WeaklyLocallyCompactSpace (Crown I) where
  exists_compact_mem_nhds x := by
    obtain ⟨i, hi⟩ := in_arm x
    exact ⟨_, (arm_finite i).isCompact, (cone_open _).mem_nhds hi⟩

private abbrev Two := Crown Bool
private abbrev Many := Crown ℕ

private instance : Finite Two := by
  apply finite_univ_iff.mp
  exact (finite_iUnion (fun i : Bool ↦ arm_finite i)).subset fun x _ ↦ mem_iUnion.mpr (in_arm x)

private instance : HereditarilyParacompactSpace Two := ⟨fun _ ↦ inferInstance⟩

private theorem not_normal : ¬NormalSpace Two := by
  intro h
  have hc (i : Bool) : IsClosed ({base i} : Set Two) := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_isUpperSet.mpr
    rintro x y hxy hx he
    rw [show y = base i from he] at hxy
    cases x with
    | base j => exact hx (congrArg base hxy)
    | _ => exact False.elim hxy
  obtain ⟨U, V, hu, hv, h₁, h₂, hd⟩ := normal_separation (hc false) (hc true) (by simp)
  exact hd.notMem_of_mem_left (isOpen_iff_isUpperSet.mp hu
    (show base false ≤ peak from trivial) (h₁ rfl))
    (isOpen_iff_isUpperSet.mp hv (show base true ≤ peak from trivial) (h₂ rfl))

private theorem not_complete : ¬CompletelyNormalSpace Two := fun _ ↦ not_normal inferInstance
private theorem not_full : ¬FullyT4Space Two := fun _ ↦ not_normal inferInstance

private theorem not_countablyMeta : ¬CountablyMetacompactSpace Many := by
  intro h
  let U := range fun i : ℕ ↦ Ici (base i)
  have ho : ∀ u ∈ U, IsOpen u := by rintro _ ⟨i, rfl⟩; exact cone_open _
  have hc : ⋃₀ U = Set.univ := by
    rw [sUnion_range]
    exact eq_univ_of_forall fun x ↦ mem_iUnion.mpr (in_arm x)
  obtain ⟨V, hv, he, hf, hr⟩ := h.pointFinite_refinement U (countable_range _) ho hc
  have hchoose (i : ℕ) : ∃ v : V, base i ∈ v.val := by
    obtain ⟨v, h₁, h₂⟩ := mem_sUnion.mp (show base i ∈ ⋃₀ V by rw [he]; trivial)
    exact ⟨⟨v, h₁⟩, h₂⟩
  choose g hg using hchoose
  have hi : Function.Injective g := by
    intro i j e
    obtain ⟨_, ⟨k, rfl⟩, hsub⟩ := hr _ (g i).property
    have h₁ : k = i := hsub (hg i)
    have h₂ : k = j := hsub (by rw [e]; exact hg j : base j ∈ (g i).val)
    exact h₁.symm.trans h₂
  apply infinite_range_of_injective hi
  refine (hf peak).subset ?_
  rintro _ ⟨i, rfl⟩
  exact isOpen_iff_isUpperSet.mp (hv _ (g i).property) (show base i ≤ peak from trivial) (hg i)

private theorem not_meta : ¬MetacompactSpace Many := fun _ ↦ not_countablyMeta inferInstance
private theorem not_countablyPara : ¬CountablyParacompactSpace Many :=
  fun _ ↦ not_countablyMeta inferInstance

private theorem small : #Many < 𝔠 := mk_le_aleph0.trans_lt aleph0_lt_continuum

public section

/-- TBE-OP-8065. Countable, semiregular, not countably metacompact. -/
theorem op8065 : Curated100Frontier8065 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-8477. Semiregular, σ-compact, weakly locally compact, not countably metacompact. -/
theorem op8477 : Curated100Frontier8477 :=
  ⟨Many, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_countablyMeta⟩

/-- TBE-OP-8493. Semiregular, σ-compact, not countably metacompact. -/
theorem op8493 : Curated100Frontier8493 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-8622. Size below the continuum, semiregular, not metacompact. -/
theorem op8622 : Curated100Frontier8622 :=
  ⟨Many, inferInstance, small, inferInstance, not_meta⟩

/-- TBE-OP-8669. Size below the continuum, semiregular, not countably metacompact. -/
theorem op8669 : Curated100Frontier8669 :=
  ⟨Many, inferInstance, small, inferInstance, not_countablyMeta⟩

/-- TBE-OP-9212. Hereditarily paracompact, semiregular, not completely normal. -/
theorem op9212 : Curated100Frontier9212 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_complete⟩

/-- TBE-OP-9276. Finite, semiregular, not fully $T_4$. -/
theorem op9276 : Curated100Frontier9276 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_full⟩

/-- TBE-OP-9481. Semiregular, σ-compact, weakly locally compact, not countably paracompact. -/
theorem op9481 : Curated100Frontier9481 :=
  ⟨Many, inferInstance, inferInstance, ⟨inferInstance, inferInstance⟩, not_countablyPara⟩

/-- TBE-OP-9652. Hereditarily paracompact, semiregular, not normal. -/
theorem op9652 : Curated100Frontier9652 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-9815. Fixed-point property, semiregular, not countably paracompact. -/
theorem op9815 : Curated100Frontier9815 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyPara⟩

/-- TBE-OP-10221. Fixed-point property, semiregular, not normal. -/
theorem op10221 : Curated100Frontier10221 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_normal⟩

/-- TBE-OP-10381. Fixed-point property, semiregular, not countably metacompact. -/
theorem op10381 : Curated100Frontier10381 :=
  ⟨Many, inferInstance, inferInstance, inferInstance, not_countablyMeta⟩

/-- TBE-OP-10498. Finite, semiregular, not completely normal. -/
theorem op10498 : Curated100Frontier10498 :=
  ⟨Two, inferInstance, inferInstance, inferInstance, not_complete⟩

end

end TopologyByExample.OpenProblems.Solutions.SharedPeak

end _Consolidated_005

-- Source: TbeOp0223.lean
section _Consolidated_006

/-!
# Metacompactness of the pointwise function space on the compact ordinal interval

The finite cut tests give an open shrinking of each increasing open cover. Combined
with the σ-point-finite refinements for the ordinal space, they give metacompactness.
The initial segment indicators witness failure of the Lindelöf and realcompactness
conclusions, and also test the closed subspace of binary-valued functions.

The main result addresses Tkachuk's question on the ordinal interval. The mathematics is in
`TopologyByExample.Theorems.CpOmegaOnePlusOne`; this file applies it to the catalogue
statements. The proof uses the existing formalization of the Dow–Junnila–Pelant result.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Filter Topology
open TopologyByExample.CpOrdinal TopologyByExample.OpenProblems.TkachukCpOpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0223

open CpTheoryAndFunctionSpaces

/-- TBE-OP-0223. -/
theorem proved0223 : CpOmegaOnePlusOneMetacompact := metacompact_cp

/-- TBE-OP-3111. The identity is already the required embedding. -/
theorem proved3111 : OmegaOnePlusOneEmbedsInMetacompactCp :=
  ⟨OnePoint OmegaOne, inferInstance, id, inferInstance, IsEmbedding.id, metacompact_cp⟩

/-- TBE-OP-0111. The initial segment indicators form an uncountable closed discrete set. -/
theorem disproved0111 : ¬ CpMetacompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-0304. The same domain is compact Hausdorff. -/
theorem disproved0304 : ¬ CpMetacompactCompactImpliesLindelof :=
  fun h => not_lindelofSpace_cpSpace (h _ inferInstance inferInstance inferInstance metacompact_cp)

private theorem not_tight : ¬CountablyTightSpace (OnePoint OmegaOne) :=
  not_countablyTightSpace_onePoint_of_omegaBounded OmegaOne.omegaBounded OmegaOne.not_compactSpace

/-- TBE-OP-0628. No countable set of ordinals accumulates at the extra point. -/
theorem disproved0628 : ¬ CpMetacompactCompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance inferInstance inferInstance metacompact_cp)

/-- TBE-OP-1857. -/
theorem disproved1857 : ¬ CpMetacompactImpliesCountableTightness :=
  fun h => not_tight (h _ inferInstance metacompact_cp)

/-- TBE-OP-3196. Restrict to the closed subspace of binary-valued functions.
All the initial segment indicators remain in that subspace. -/
theorem disproved3196 : ¬ CompactZdCpBoolMetacompactImpliesLindelof := fun h =>
  not_lindelofSpace_cpBool (h (OnePoint OmegaOne) inferInstance inferInstance inferInstance
    inferInstance metacompactSpace_cpBool)

/-- TBE-OP-2718. -/
theorem disproved2718 : ¬ CpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace (h _ inferInstance metacompact_cp)

/-- TBE-OP-2747. -/
theorem disproved2747 : ¬ CompactCpMetacompactImpliesRealcompact :=
  fun h => not_realcompactSpace_cpSpace
    (h _ inferInstance inferInstance inferInstance metacompact_cp)

end TopologyByExample.OpenProblems.Solutions.TbeOp0223

end

end _Consolidated_006

-- Source: TbeOp2275.lean
section _Consolidated_007

/-!
# TBE-OP-2275: a meta-Lindelöf `C_p(X)` need not be Lindelöf

Problem TBE-OP-2275 (V. V. Tkachuk, *Sixteen years of `C_p`-theory*, Questions Answers Gen.
Topology 35 (2017); also *A `C_p`-Theory Problem Book*, Vol. 2) asks: if `C_p(X)` is meta-Lindelöf
for a Tychonoff space `X`, must `C_p(X)` be Lindelöf? The question is taken from the catalogue's
statement.

The answer is no. A point-finite open refinement is point-countable, so a metacompact space is
meta-Lindelöf (`TopologyByExample.meta_of_metacompact`), and `C_p([0, ω₁])` is metacompact
(`TopologyByExample.CpOrdinal.metacompact_cp`) but not Lindelöf
(`TopologyByExample.CpOrdinal.not_lindelofSpace_cpSpace`).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.CpTheoryAndFunctionSpaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2275

/-- A meta-Lindelöf function space need not be Lindelöf: `X = [0, ω₁]`. -/
theorem disproved : ¬ CpMetaLindelofImpliesLindelof := fun h ↦
  CpOrdinal.not_lindelofSpace_cpSpace (h (OnePoint OmegaOne) inferInstance
    (isMetaLindelof_iff_metaLindelofSpace.2
      (@meta_of_metacompact _ _ CpOrdinal.metacompact_cp)))

end TopologyByExample.OpenProblems.Solutions.TbeOp2275

end

end _Consolidated_007

-- Source: TbeOp6655/Crowded.lean
section _Consolidated_008

/-!
# Further properties of the finite support extension of a crowded ultrafilter space

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded

open FrontierMined FiniteSupportExtension

private theorem has_ultraconnected : UltraconnectedSpace CrowdedFilter := inferInstance

private theorem has_pathConnected : PathPreconnectedSpace CrowdedFilter :=
  inferInstance

/-- TBE-OP-8290 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op8290 : Curated100Frontier8290 :=
  ⟨CrowdedFilter, inferInstance, CrowdedFilter.anticompactSpace, has_ultraconnected,
    CrowdedFilter.not_baireSpace⟩

/-- TBE-OP-9254 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9254 : Curated100Frontier9254 :=
  ⟨CrowdedFilter, inferInstance, has_pathConnected, CrowdedFilter.not_baireSpace,
    CrowdedFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9283 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9283 : Curated100Frontier9283 :=
  ⟨CrowdedFilter, inferInstance, has_ultraconnected, CrowdedFilter.not_baireSpace,
    CrowdedFilter.not_hasNontrivialConvergentSequence⟩

/-- TBE-OP-9830 follows from the finite support extension of a crowded ultrafilter space. -/
theorem op9830 : Curated100Frontier9830 :=
  ⟨CrowdedFilter, inferInstance, CrowdedFilter.anticompactSpace, has_pathConnected,
    CrowdedFilter.not_baireSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6655.Crowded

end

end _Consolidated_008

-- Source: TbeOp6664/CoarserMetric.lean
section _Consolidated_009

/-!
# Further properties of the biconnected subgroup of a product of planes

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric

open FrontierMined BiconnectedGroups

private theorem closed_markers :
    ∃ s : Set Example, IsClosed s ∧ IsDiscrete s ∧ Cardinal.continuum ≤ Cardinal.mk s := by
  obtain ⟨p, hp, hcl, hd⟩ := closed_discrete_example
  exact ⟨range p, hcl, isDiscrete_iff_discreteTopology.mpr hd,
    by rw [Cardinal.mk_range_eq p hp, Cardinal.mk_real]⟩

private theorem has_biconnected : BiconnectedSpace Example := inferInstance

private theorem has_submetrizable : SubmetrizableSpace Example := inferInstance

private theorem no_metrizable : ¬(MetrizableSpace Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem has_separable : SeparableSpace Example := inferInstance

private theorem no_normal : ¬(NormalSpace Example) :=
  not_normalSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_fullyT4 : ¬(FullyT4Space Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_fullyNormal : ¬(FullyT4Space Example ∧ T1Space Example) := by
  intro h
  apply no_fullyT4
  exact fullyT4Space_of_fullyNormalSpace h

private theorem no_countablyParacompact : ¬(CountablyParacompactSpace Example) :=
  not_countablyParacompactSpace_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_paracompact : ¬(ParacompactSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact inferInstance

private theorem no_hereditarilyParacompact : ¬(HereditarilyParacompactSpace Example) := by
  intro h
  apply no_paracompact
  exact CompactHausdorff.hereditarilyParacompact_paracompact

private theorem has_admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure Example :=
  inferInstance

private theorem has_completelyRegular : CompletelyRegularSpace Example :=
  completelyRegularSpace_of_admitsGroup

private theorem has_cardinalityAtMost2ToC : Cardinal.mk Example ≤ 2 ^ Cardinal.continuum :=
  cardinalityContinuum_atMost cardinal_example

private theorem has_realcompact : RealcompactSpace Example := by
  have := has_completelyRegular
  exact realcompactSpace_of_submetrizableSpace_of_completelyRegularSpace_of_mk_le_two_pow_continuum
    has_cardinalityAtMost2ToC

private theorem no_perfectlyNormal : ¬(PerfectlyNormalSpace Example) := by
  intro h
  apply no_countablyParacompact
  exact countablyParacompactSpace_of_perfectlyNormalSpace

private theorem no_sigmaLocallyFiniteBase : ¬(SigmaLocallyFiniteBase Example) := by
  intro h
  apply not_firstCountable_example
  exact inferInstance

private theorem no_completelyNormal : ¬(CompletelyNormalSpace Example) := by
  intro h
  apply no_normal
  exact inferInstance

private theorem no_sequential : ¬(SequentialSpace Example) := by
  intro h
  apply not_countablyTight_example
  exact CompactHausdorff.sequential_countablyTight

private theorem no_frechetUrysohn : ¬(FrechetUrysohnSpace Example) := by
  intro h
  apply no_sequential
  exact inferInstance

private theorem no_countableExtent : ¬(∀ s : Set Example, ¬ s.Countable → ∃ x, AccPt x (𝓟 s)) :=
  not_countableExtent_of_exists_closed_discrete_continuum_le closed_markers

private theorem no_lindelof : ¬(LindelofSpace Example) := by
  intro h
  apply no_countableExtent
  exact countableExtent_of_lindelofSpace

private theorem no_metacompact : ¬(MetacompactSpace Example) := by
  intro h
  apply no_lindelof
  exact lindelofSpace_of_separableSpace_of_metacompactSpace

/-- TBE-OP-7900 follows from the biconnected subgroup of a product of planes. -/
theorem op7900 : Curated100Frontier7900 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_metrizable⟩

/-- TBE-OP-7987 follows from the biconnected subgroup of a product of planes. -/
theorem op7987 : Curated100Frontier7987 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_fullyNormal⟩

/-- TBE-OP-8134 follows from the biconnected subgroup of a product of planes. -/
theorem op8134 : Curated100Frontier8134 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_hereditarilyParacompact⟩

/-- TBE-OP-8225 follows from the biconnected subgroup of a product of planes. -/
theorem op8225 : Curated100Frontier8225 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_fullyNormal⟩

/-- TBE-OP-8339 follows from the biconnected subgroup of a product of planes. -/
theorem op8339 : Curated100Frontier8339 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_hereditarilyParacompact⟩

/-- TBE-OP-8550 follows from the biconnected subgroup of a product of planes. -/
theorem op8550 : Curated100Frontier8550 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_perfectlyNormal⟩

/-- TBE-OP-8668 follows from the biconnected subgroup of a product of planes. -/
theorem op8668 : Curated100Frontier8668 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_normal⟩

/-- TBE-OP-8790 follows from the biconnected subgroup of a product of planes. -/
theorem op8790 : Curated100Frontier8790 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_perfectlyNormal⟩

/-- TBE-OP-8792 follows from the biconnected subgroup of a product of planes. -/
theorem op8792 : Curated100Frontier8792 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_sigmaLocallyFiniteBase⟩

/-- TBE-OP-8853 follows from the biconnected subgroup of a product of planes. -/
theorem op8853 : Curated100Frontier8853 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_completelyNormal⟩

/-- TBE-OP-8854 follows from the biconnected subgroup of a product of planes. -/
theorem op8854 : Curated100Frontier8854 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, not_firstCountable_example⟩

/-- TBE-OP-8906 follows from the biconnected subgroup of a product of planes. -/
theorem op8906 : Curated100Frontier8906 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_frechetUrysohn⟩

/-- TBE-OP-9116 follows from the biconnected subgroup of a product of planes. -/
theorem op9116 : Curated100Frontier9116 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_countablyParacompact⟩

/-- TBE-OP-9272 follows from the biconnected subgroup of a product of planes. -/
theorem op9272 : Curated100Frontier9272 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_normal⟩

/-- TBE-OP-9319 follows from the biconnected subgroup of a product of planes. -/
theorem op9319 : Curated100Frontier9319 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_fullyNormal⟩

/-- TBE-OP-9321 follows from the biconnected subgroup of a product of planes. -/
theorem op9321 : Curated100Frontier9321 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_countablyParacompact⟩

/-- TBE-OP-9322 follows from the biconnected subgroup of a product of planes. -/
theorem op9322 : Curated100Frontier9322 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_metacompact⟩

/-- TBE-OP-9377 follows from the biconnected subgroup of a product of planes. -/
theorem op9377 : Curated100Frontier9377 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_completelyNormal⟩

/-- TBE-OP-9378 follows from the biconnected subgroup of a product of planes. -/
theorem op9378 : Curated100Frontier9378 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_metacompact⟩

/-- TBE-OP-9379 follows from the biconnected subgroup of a product of planes. -/
theorem op9379 : Curated100Frontier9379 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, no_sequential⟩

/-- TBE-OP-9516 follows from the biconnected subgroup of a product of planes. -/
theorem op9516 : Curated100Frontier9516 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_frechetUrysohn⟩

/-- TBE-OP-9555 follows from the biconnected subgroup of a product of planes. -/
theorem op9555 : Curated100Frontier9555 :=
  ⟨Example, inferInstance, has_biconnected, has_submetrizable, not_countablyTight_example⟩

/-- TBE-OP-9834 follows from the biconnected subgroup of a product of planes. -/
theorem op9834 : Curated100Frontier9834 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, no_sequential⟩

/-- TBE-OP-10004 follows from the biconnected subgroup of a product of planes. -/
theorem op10004 : Curated100Frontier10004 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_countablyParacompact⟩

/-- TBE-OP-10070 follows from the biconnected subgroup of a product of planes. -/
theorem op10070 : Curated100Frontier10070 :=
  ⟨Example, inferInstance, has_biconnected, has_realcompact, not_countablyTight_example⟩

/-- TBE-OP-10273 follows from the biconnected subgroup of a product of planes. -/
theorem op10273 : Curated100Frontier10273 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable,
    no_metacompact⟩

/-- TBE-OP-10421 follows from the biconnected subgroup of a product of planes. -/
theorem op10421 : Curated100Frontier10421 :=
  ⟨Example, inferInstance, has_admitsTopologicalGroupStructure, has_submetrizable, no_normal⟩

/-- TBE-OP-11049 follows from the biconnected subgroup of a product of planes. -/
theorem op11049 : Curated100Frontier11049 :=
  ⟨Example, inferInstance, has_separable, has_submetrizable, not_countablyTight_example⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp6664.CoarserMetric

end

end _Consolidated_009

-- Source: TbeOpBatch32.lean
section _Consolidated_010

/-!
# Batch 32 solutions: 34 fixed-point property frontier open problems

Both `CocountableInterval` (`[0, 1]` with Euclidean `⊓` cocountable) and `RationalRefinedInterval`
(`[0, 1]` with Euclidean refined by `ℚ ∩ [0, 1]`) are connected and admit a continuous bijection
onto `[0, 1]`, hence satisfy the fixed-point property by the intermediate value theorem applied to
`x ↦ val (f x) - val x`.

- **`RationalRefinedInterval` (8 problems: `TBE-OP-8147`, `8179`, `8324`, `8830`, `9026`, `9088`,
  `9312`, `9704`):** Fixed-point property, submetrizable (hence functionally Hausdorff, `T₂.₅`,
  `T₂`), not Baire, and not countably paracompact.
- **`CocountableInterval` (26 problems: `TBE-OP-8309`, `8319`, `8341`, `8358`, `8384`, `8532`,
  `8546`, `8593`, `8602`, `8766`, `8878`, `9063`, `9101`, `9300`, `9401`, `9447`, `9559`, `9647`,
  `9688`, `9717`, `9726`, `9813`, `9857`, `10088`, `10224`, `10592`):** Fixed-point property,
  submetrizable (hence functionally Hausdorff, `T₂.₅`, `T₂`), not regular (hence not completely
  regular, normal, completely normal, perfectly normal, realcompact, or metrizable), not
  semiregular, not sequential (hence not Fréchet–Urysohn, first countable, or having a `σ`-locally
  finite base), not countably tight, and not radial.

Problems `TBE-OP-10592`, `8319`, `8341`, `8358`, `8384`, `8532` and `8546` are credited to the
earlier pull request #709, as are `8593`, `8602`, `8830`, `8878`, `9026`, `9063`, `9088`, `9101`,
`9312`, `9401`, `9447`, `9559` and `9717`; the theorems here for all of those ids are alternative
proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions

namespace Batch32Sol

/-- Generic fixed-point property for any connected space admitting a continuous bijection to
`[0, 1]`. -/
private theorem fixedPointProperty_of_connected_Icc {X : Type*} [TopologicalSpace X]
    [ConnectedSpace X] (val : X → Set.Icc (0 : ℝ) 1) (hcont : Continuous val)
    (hinj : Function.Injective val) (hsurj : Function.Surjective val) :
    FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : X → ℝ := fun x ↦ (val (f x)).val - (val x).val
  have hg : Continuous g :=
    (continuous_subtypeVal.comp (hcont.comp hf)).sub (continuous_subtypeVal.comp hcont)
  obtain ⟨x₀, hx₀⟩ := hsurj ⟨0, le_rfl, zero_le_one⟩
  obtain ⟨x₁, hx₁⟩ := hsurj ⟨1, zero_le_one, le_rfl⟩
  have hg0 : 0 ≤ g x₀ := by
    have : (val x₀).val = 0 := congrArg Subtype.val hx₀
    dsimp [g]; rw [this, sub_zero]; exact (val (f x₀)).property.1
  have hg1 : g x₁ ≤ 0 := by
    have : (val x₁).val = 1 := congrArg Subtype.val hx₁
    dsimp [g]; rw [this]; linarith [(val (f x₁)).property.2]
  have h0_mem : (0 : ℝ) ∈ g '' Set.univ := by
    have hpre : IsPreconnected (g '' Set.univ) := isPreconnected_univ.image g hg.continuousOn
    exact hpre.Icc_subset ⟨x₁, mem_univ _, rfl⟩ ⟨x₀, mem_univ _, rfl⟩ ⟨hg1, hg0⟩
  obtain ⟨x, _, hgx⟩ := h0_mem
  have hval_eq : (val (f x)).val = (val x).val := sub_eq_zero.1 hgx
  exact ⟨x, hinj (Subtype.ext hval_eq)⟩

/-! ### Part 1: `RationalRefinedInterval` -/

@[ext]
private structure RRI where
  val : Set.Icc (0 : ℝ) 1

private def ratSet : Set RRI :=
  {x | ∃ q : ℚ, (q : ℝ) = x.val.val}

private instance instTopRRI : TopologicalSpace RRI where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    (∀ y : RRI, y.val ∈ V → (x ∈ ratSet → y ∈ ratSet) → y ∈ U)
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hy hrat ↦ ⟨hsub₁ y hy.1 hrat, hsub₂ y hy.2 hrat⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, fun y hy hrat ↦ ⟨U, hU𝒮, hsub y hy hrat⟩⟩

private theorem rri_val_injective : Function.Injective RRI.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem rri_val_surjective : Function.Surjective RRI.val := fun t ↦ ⟨⟨t⟩, rfl⟩

private theorem rri_continuous_val : Continuous RRI.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, fun _ hy _ ↦ hy⟩

private theorem rri_isOpen_ratSet : IsOpen ratSet := fun _ hx ↦
  ⟨univ, isOpen_univ, trivial, fun _ _ hrat ↦ hrat hx⟩

private theorem submetrizableSpace_rri : SubmetrizableSpace RRI := by
  let m : MetricSpace RRI := MetricSpace.induced RRI.val rri_val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact rri_continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace RRI := m
    infer_instance

private theorem exists_rat_mem_open {V : Set (Set.Icc (0 : ℝ) 1)} (hV : IsOpen V)
    (hVne : V.Nonempty) : ∃ y : RRI, y.val ∈ V ∧ y ∈ ratSet := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hpair : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Ioo a b,
        (⟨t, le_trans ha0 ht.1.le, le_trans ht.2.le hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hpair
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  exact ⟨⟨⟨q, le_trans ha0 hqa.le, le_trans hqb.le hb1⟩⟩, hmem q ⟨hqa, hqb⟩, ⟨q, rfl⟩⟩

private instance instConnectedSpaceRRI : ConnectedSpace RRI := by
  refine @ConnectedSpace.mk RRI _ ⟨?_⟩ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩⟩
  intro U V hUo hVo hcov hU hV
  have hclopen_eucl : ∀ W : Set RRI, IsOpen W → IsOpen Wᶜ →
      IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ W} := by
    intro W hWo hWco
    rw [isOpen_iff_forall_mem_open]
    intro t ht
    obtain ⟨O, hOo, htO, hsubO⟩ := hWo ⟨t⟩ ht
    refine ⟨O, fun s hs ↦ ?_, hOo, htO⟩
    by_contra hsW
    obtain ⟨O', hO'o, hsO', hsubO'⟩ := hWco ⟨s⟩ hsW
    obtain ⟨z, hzOO', hzrat⟩ := exists_rat_mem_open (hOo.inter hO'o) ⟨s, hs, hsO'⟩
    exact hsubO' z hzOO'.2 (fun _ ↦ hzrat) (hsubO z hzOO'.1 (fun _ ↦ hzrat))
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  have hdisj' : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa using hdisj
  have hVeq : V = Uᶜ := by
    ext x
    constructor
    · intro hxV hxU; exact Set.disjoint_left.1 hdisj' hxU hxV
    · intro hxU
      rcases hcov (mem_univ x) with h | h
      · exact (hxU h).elim
      · exact h
  have hU'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ U} :=
    hclopen_eucl U hUo (hVeq ▸ hVo)
  have hV'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ V} := by
    have hUeq : U = Vᶜ := by rw [hVeq, compl_compl]
    exact hclopen_eucl V hVo (hUeq ▸ hUo)
  have hpre : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) :=
    (isPreconnected_iff_preconnectedSpace.1
      (isPreconnected_Icc (a := (0 : ℝ)) (b := 1))).isPreconnected_univ
  obtain ⟨t, _, htU, htV⟩ := hpre _ _ hU'_open hV'_open
    (fun t _ ↦ hcov (mem_univ (⟨t⟩ : RRI)))
    (by obtain ⟨x, _, hxU⟩ := hU; exact ⟨x.val, mem_univ _, hxU⟩)
    (by obtain ⟨x, _, hxV⟩ := hV; exact ⟨x.val, mem_univ _, hxV⟩)
  exact Set.disjoint_left.1 hdisj' htU htV

private theorem fixedPointProperty_rri : FixedPointProperty RRI :=
  fixedPointProperty_of_connected_Icc RRI.val rri_continuous_val rri_val_injective
    rri_val_surjective

private theorem rri_not_isOpen_singleton (x : RRI) : ¬ IsOpen ({x} : Set RRI) := by
  intro ho
  obtain ⟨V, hV, hxV, hsub⟩ := ho x rfl
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x.val hxV
  have hpair : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      x.val.val ∉ Set.Ioo a b ∧
      ∀ t, ∀ ht : t ∈ Set.Ioo a b,
        (⟨t, le_trans ha0 ht.1.le, le_trans ht.2.le hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val.val < 1
    · refine ⟨x.val.val, min 1 (x.val.val + ε / 2), x.val.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun h ↦ lt_irrefl _ h.1, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val.val + ε / 2)]
    · have hx_eq : x.val.val = 1 := le_antisymm x.val.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun h ↦ by linarith [h.2, hx_eq], fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hxnot, hmem⟩ := hpair
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  let y : RRI := ⟨⟨q, le_trans ha0 hqa.le, le_trans hqb.le hb1⟩⟩
  have hyx : y = x := hsub y (hmem q ⟨hqa, hqb⟩) (fun _ ↦ ⟨q, rfl⟩)
  have hqeq : (q : ℝ) = x.val.val := congrArg (fun p : RRI ↦ p.val.val) hyx
  exact hxnot (hqeq ▸ ⟨hqa, hqb⟩)

private theorem not_baireSpace_rri : ¬ BaireSpace RRI := by
  intro hbaire
  have _ : T1Space RRI := by
    have _ : SubmetrizableSpace RRI := submetrizableSpace_rri
    infer_instance
  let U : ℚ → Set RRI := fun q ↦ {x | x.val.val ≠ (q : ℝ)}
  have hUo : ∀ q : ℚ, IsOpen (U q) := fun q ↦ by
    by_cases hq : (q : ℝ) ∈ Set.Icc (0 : ℝ) 1
    · have hEq : U q = ({⟨⟨q, hq⟩⟩} : Set RRI)ᶜ := by
        ext x; simp [U, RRI.ext_iff, Subtype.ext_iff]
      rw [hEq]; exact isClosed_singleton.isOpen_compl
    · have hEq : U q = Set.univ := by
        ext x; simp only [U, mem_ofPred_eq, mem_univ, iff_true]
        intro heq; exact hq (heq ▸ x.val.property)
      rw [hEq]; exact isOpen_univ
  have hUd : ∀ q : ℚ, Dense (U q) := fun q ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_cases hq : (q : ℝ) ∈ Set.Icc (0 : ℝ) 1
    · let xq : RRI := ⟨⟨q, hq⟩⟩
      by_contra hemp
      have hsub : W ⊆ {xq} := fun y hyW ↦ by
        by_contra hne
        exact hemp ⟨y, hyW, fun heq ↦ hne (by ext; exact heq)⟩
      have hWeq : W = {xq} := Subset.antisymm hsub (by
        obtain ⟨y, hyW⟩ := hWne
        rw [singleton_subset_iff, ← (mem_singleton_iff.1 (hsub hyW))]
        exact hyW)
      exact rri_not_isOpen_singleton xq (hWeq ▸ hWo)
    · obtain ⟨y, hyW⟩ := hWne
      exact ⟨y, hyW, fun heq ↦ hq (heq ▸ y.val.property)⟩
  have hdense : Dense (⋂ q : ℚ, U q) := dense_iInter_of_isOpen hUo hUd
  have hne : (ratSet ∩ ⋂ q : ℚ, U q).Nonempty :=
    dense_iff_inter_open.1 hdense ratSet rri_isOpen_ratSet
      ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩, ⟨0, by simp⟩⟩
  obtain ⟨x, ⟨q, hq⟩, hxU⟩ := hne
  exact (mem_iInter.1 hxU q) hq.symm

private theorem not_countablyParacompactSpace_rri : ¬ CountablyParacompactSpace RRI := by
  intro hcp
  let U : ℕ → Set RRI := fun n ↦
    match n with
    | 0 => ratSet
    | k + 1 => {x | 1 / ((k : ℝ) + 1) < x.val.val}
  let 𝒰 : Set (Set RRI) := range U
  have h𝒰c : 𝒰.Countable := countable_range U
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => exact rri_isOpen_ratSet
    | succ k =>
      exact (continuous_subtypeVal.comp rri_continuous_val).isOpen_preimage _ isOpen_Ioi
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x
    simp only [mem_sUnion, 𝒰, mem_range, mem_univ, iff_true]
    by_cases h0 : x.val.val = 0
    · exact ⟨U 0, ⟨0, rfl⟩, ⟨0, by simp [h0]⟩⟩
    · have hpos : 0 < x.val.val := lt_of_le_of_ne x.val.property.1 (Ne.symm h0)
      obtain ⟨k, hk⟩ := exists_nat_gt (1 / x.val.val)
      refine ⟨U (k + 1), ⟨k + 1, rfl⟩, ?_⟩
      change 1 / ((k : ℝ) + 1) < x.val.val
      have h1 : 1 / x.val.val < (k : ℝ) + 1 := by linarith
      have h2 : 1 < ((k : ℝ) + 1) * x.val.val := (div_lt_iff₀ hpos).1 h1
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (k : ℝ) + 1)).2 (by linarith)
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰c h𝒰o h𝒰cov
  let pt0 : RRI := ⟨⟨0, le_rfl, zero_le_one⟩⟩
  obtain ⟨N, hN0, hNfin⟩ := h𝒱lf pt0
  rw [mem_nhds_iff] at hN0
  obtain ⟨W, hWN, hWo, h0W⟩ := hN0
  obtain ⟨V, hV, h0V, hsubW⟩ := hWo pt0 h0W
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV pt0.val h0V
  have hpick_k : ∀ v : 𝒱, ∃ n : ℕ, (v : Set RRI) ⊆ U n := fun v ↦ by
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := h𝒱ref v.val v.property
    exact ⟨n, hvu⟩
  choose idx hidx using hpick_k
  let S : Set 𝒱 := {v : 𝒱 | ((v : Set RRI) ∩ N).Nonempty}
  have hSfin : S.Finite := hNfin
  let M : ℕ := hSfin.toFinset.sup idx
  let δ : ℝ := min (min 1 (ε / 2)) (1 / ((M : ℝ) + 1))
  have hδpos : 0 < δ := lt_min (lt_min zero_lt_one (by linarith)) (by positivity)
  obtain ⟨r, hr_irr, hr0, hrδ⟩ := exists_irrational_btwn hδpos
  have hr1 : r ≤ 1 := le_trans hrδ.le ((min_le_left _ _).trans (min_le_left _ _))
  let xr : RRI := ⟨⟨r, hr0.le, hr1⟩⟩
  obtain ⟨v, hv𝒱, hxr_v⟩ : xr ∈ ⋃₀ 𝒱 := h𝒱cov.symm ▸ mem_univ xr
  have hxr_not_rat : xr ∉ ratSet := by rintro ⟨q, hq⟩; exact hr_irr ⟨q, hq⟩
  have hidx_pos : idx ⟨v, hv𝒱⟩ ≠ 0 := by
    intro h0
    have hsub : v ⊆ U 0 := by rw [← h0]; exact hidx ⟨v, hv𝒱⟩
    exact hxr_not_rat (hsub hxr_v)
  have hvS : (⟨v, hv𝒱⟩ : 𝒱) ∈ S := by
    obtain ⟨V', hV', hxrV', hsubV'⟩ := h𝒱o v hv𝒱 xr hxr_v
    let B : Set (Set.Icc (0 : ℝ) 1) := {z | z.val < min 1 (ε / 2)}
    have hBo : IsOpen B := continuous_subtypeVal.isOpen_preimage _ isOpen_Iio
    have hxrB : xr.val ∈ B := lt_of_lt_of_le hrδ (min_le_left _ _)
    obtain ⟨qpt, hqBV', hqrat⟩ := exists_rat_mem_open (hBo.inter hV') ⟨xr.val, hxrB, hxrV'⟩
    have hq_v : qpt ∈ v := hsubV' qpt hqBV'.2 (fun h ↦ (hxr_not_rat h).elim)
    have hq_V : qpt.val ∈ V := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      change |qpt.val.val - 0| < ε
      rw [sub_zero, abs_of_nonneg qpt.val.property.1]
      have h1 : qpt.val.val < min 1 (ε / 2) := hqBV'.1
      linarith [min_le_right (1 : ℝ) (ε / 2)])
    exact ⟨qpt, hq_v, hWN (hsubW qpt hq_V (fun _ ↦ hqrat))⟩
  have hleM : idx ⟨v, hv𝒱⟩ ≤ M := Finset.le_sup (f := idx) (hSfin.mem_toFinset.2 hvS)
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hidx_pos
  have hk' : idx ⟨v, hv𝒱⟩ = k + 1 := hk
  have hxr_Uk : xr ∈ U (k + 1) := by
    have hsub : v ⊆ U (k + 1) := by rw [← hk']; exact hidx ⟨v, hv𝒱⟩
    exact hsub hxr_v
  have hk_le : (k : ℝ) + 1 ≤ (M : ℝ) + 1 := by
    have : k + 1 ≤ M := by rw [← hk']; exact hleM
    exact_mod_cast (show k + 1 ≤ M + 1 by omega)
  have hinv : 1 / ((M : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) hk_le
  have hr_lt : r < 1 / ((M : ℝ) + 1) := lt_of_lt_of_le hrδ (min_le_right _ _)
  have hxr_gt : 1 / ((k : ℝ) + 1) < r := hxr_Uk
  linarith

/-! ### Part 2: `CocountableInterval` -/

@[ext]
private structure CI where
  val : Set.Icc (0 : ℝ) 1

private instance instTopCI : TopologicalSpace CI where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧ ∀ y : CI, y.val ∈ V \ C → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, C₁, hC₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, C₂, hC₂, hsub₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, C, hC, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, C, hC, fun y hy ↦ ⟨U, hU𝒮, hsub y hy⟩⟩

private theorem ci_val_injective : Function.Injective CI.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem ci_val_surjective : Function.Surjective CI.val := fun t ↦ ⟨⟨t⟩, rfl⟩

private theorem ci_continuous_val : Continuous CI.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, ∅, countable_empty, fun _ hy ↦ hy.1⟩

private theorem submetrizableSpace_ci : SubmetrizableSpace CI := by
  let m : MetricSpace CI := MetricSpace.induced CI.val ci_val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact ci_continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace CI := m
    infer_instance

private theorem exists_mem_diff_countable {V C : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (hVne : V.Nonempty) (hC : C.Countable) : (V \ C).Nonempty := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hsub : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Icc a b,
        (⟨t, le_trans ha0 ht.1, le_trans ht.2 hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hsub
  have hunc : ¬ (V : Set (Set.Icc (0 : ℝ) 1)).Countable := by
    intro hVc
    let ι : Set.Icc a b → V := fun t ↦
      ⟨⟨t.val, le_trans ha0 t.property.1, le_trans t.property.2 hb1⟩, hmem t.val t.property⟩
    have hinj : Function.Injective ι := fun _ _ h ↦ by
      ext; exact congrArg (fun p : V ↦ p.val.val) h
    have hcard : #(Set.Icc a b) ≤ #V := Cardinal.mk_le_of_injective hinj
    rw [Cardinal.mk_Icc_real hab] at hcard
    exact not_lt_of_ge (hcard.trans (Cardinal.le_aleph0_iff_set_countable.2 hVc))
      Cardinal.aleph0_lt_continuum
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  exact hunc (hC.mono hemp)

private instance instConnectedSpaceCI : ConnectedSpace CI := by
  refine @ConnectedSpace.mk CI _ ⟨?_⟩ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩⟩
  intro U V hUo hVo hcov hU hV
  have hclopen_eucl : ∀ W : Set CI, IsOpen W → IsOpen Wᶜ →
      IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ W} := by
    intro W hWo hWco
    rw [isOpen_iff_forall_mem_open]
    intro t ht
    obtain ⟨O, hOo, htO, C, hC, hsubO⟩ := hWo ⟨t⟩ ht
    refine ⟨O, fun s hs ↦ ?_, hOo, htO⟩
    by_contra hsW
    obtain ⟨O', hO'o, hsO', C', hC', hsubO'⟩ := hWco ⟨s⟩ hsW
    obtain ⟨w, hwOO', hwCC'⟩ :=
      exists_mem_diff_countable (hOo.inter hO'o) ⟨s, hs, hsO'⟩ (hC.union hC')
    exact hsubO' ⟨w⟩ ⟨hwOO'.2, fun h ↦ hwCC' (Or.inr h)⟩
      (hsubO ⟨w⟩ ⟨hwOO'.1, fun h ↦ hwCC' (Or.inl h)⟩)
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  have hdisj' : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]; simpa using hdisj
  have hVeq : V = Uᶜ := by
    ext x
    constructor
    · intro hxV hxU; exact Set.disjoint_left.1 hdisj' hxU hxV
    · intro hxU
      rcases hcov (mem_univ x) with h | h
      · exact (hxU h).elim
      · exact h
  have hU'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ U} :=
    hclopen_eucl U hUo (hVeq ▸ hVo)
  have hV'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ V} := by
    have hUeq : U = Vᶜ := by rw [hVeq, compl_compl]
    exact hclopen_eucl V hVo (hUeq ▸ hUo)
  have hpre : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) :=
    (isPreconnected_iff_preconnectedSpace.1
      (isPreconnected_Icc (a := (0 : ℝ)) (b := 1))).isPreconnected_univ
  obtain ⟨t, _, htU, htV⟩ := hpre _ _ hU'_open hV'_open
    (fun t _ ↦ hcov (mem_univ (⟨t⟩ : CI)))
    (by obtain ⟨x, _, hxU⟩ := hU; exact ⟨x.val, mem_univ _, hxU⟩)
    (by obtain ⟨x, _, hxV⟩ := hV; exact ⟨x.val, mem_univ _, hxV⟩)
  exact Set.disjoint_left.1 hdisj' htU htV

private theorem fixedPointProperty_ci : FixedPointProperty CI :=
  fixedPointProperty_of_connected_Icc CI.val ci_continuous_val ci_val_injective ci_val_surjective

private theorem ci_isClosed_of_countable {S : Set CI} (hS : S.Countable) : IsClosed S := by
  rw [← isOpen_compl_iff]
  intro _ _
  refine ⟨univ, isOpen_univ, trivial, CI.val '' S, hS.image _, fun y hy hyS ↦ ?_⟩
  exact hy.2 ⟨y, hyS, rfl⟩

private instance instT1SpaceCI : T1Space CI :=
  ⟨fun x ↦ ci_isClosed_of_countable (countable_singleton x)⟩

private theorem ci_uncountable_of_isOpen_nonempty {U : Set CI}
    (hU : IsOpen U) (hUne : U.Nonempty) : ¬ U.Countable := by
  intro hUc
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨V, hV, hxV, C, hC, hsub⟩ := hU x hxU
  obtain ⟨w, hwV, hwC⟩ :=
    exists_mem_diff_countable hV ⟨x.val, hxV⟩ (hC.union (hUc.image CI.val))
  exact hwC (Or.inr ⟨⟨w⟩, hsub ⟨w⟩ ⟨hwV, fun h ↦ hwC (Or.inl h)⟩, rfl⟩)

private def ciPt0 : CI := ⟨⟨0, le_rfl, zero_le_one⟩⟩

private noncomputable def ciRecipSeq (n : ℕ) : CI :=
  ⟨⟨1 / ((n : ℝ) + 2), by positivity, (div_le_one (by positivity)).2 (by linarith)⟩⟩

private theorem ciRecipSeq_ne_zero (n : ℕ) : ciRecipSeq n ≠ ciPt0 := by
  intro h
  have hval : (1 : ℝ) / ((n : ℝ) + 2) = 0 := congrArg (fun p : CI ↦ p.val.val) h
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

private theorem ciRecipSeq_mem_open {V : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (h0 : ciPt0.val ∈ V) : ∃ n : ℕ, (ciRecipSeq n).val ∈ V := by
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV ciPt0.val h0
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |1 / ((n : ℝ) + 2) - 0| < ε
  rw [sub_zero, abs_of_pos (by positivity)]
  have h1 : 1 / ε < (n : ℝ) + 2 := by linarith
  have h2 : 1 < ((n : ℝ) + 2) * ε := (div_lt_iff₀ hε).1 h1
  exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)).2 (by linarith)

private theorem not_regularSpace_ci : ¬ RegularSpace CI := by
  intro hreg
  let K : Set CI := range ciRecipSeq
  have hKcl : IsClosed K := ci_isClosed_of_countable (countable_range ciRecipSeq)
  have h0K : ciPt0 ∉ K := by rintro ⟨n, hn⟩; exact ciRecipSeq_ne_zero n hn
  have hdisj : Disjoint (𝓝ˢ K) (𝓝 ciPt0) := hreg.regular hKcl h0K
  obtain ⟨A, hAU, B, hB0, hAB⟩ := Filter.disjoint_iff.1 hdisj
  obtain ⟨U, hUo, hKU, hUA⟩ := mem_nhdsSet_iff_exists.1 hAU
  obtain ⟨W, hWB, hWo, h0W⟩ := mem_nhds_iff.1 hB0
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo ciPt0 h0W
  obtain ⟨n, hnV⟩ := ciRecipSeq_mem_open hV h0V
  obtain ⟨V', hV', hnV', C', hC', hsubV'⟩ := hUo (ciRecipSeq n) (hKU ⟨n, rfl⟩)
  obtain ⟨w, hwVV', hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hV') ⟨(ciRecipSeq n).val, hnV, hnV'⟩ (hC.union hC')
  exact Set.disjoint_left.1 hAB
    (hUA (hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩))
    (hWB (hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩))

private theorem not_semiregularSpace_ci : ¬ SemiregularSpace CI := by
  intro hsr
  let K : Set CI := range ciRecipSeq
  have hKo : IsOpen Kᶜ := (ci_isClosed_of_countable (countable_range ciRecipSeq)).isOpen_compl
  have h0K : ciPt0 ∈ Kᶜ := by rintro ⟨n, hn⟩; exact ciRecipSeq_ne_zero n hn
  obtain ⟨W, hWreg, h0W, hWK⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0K hKo
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo ciPt0 h0W
  have hV_cl : CI.val ⁻¹' V ⊆ closure W := by
    intro y hyV
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', hV', hyV', C', hC', hsubV'⟩ := hOo y hyO
    obtain ⟨w, hwVV', hwCC'⟩ :=
      exists_mem_diff_countable (hV.inter hV') ⟨y.val, hyV, hyV'⟩ (hC.union hC')
    exact ⟨⟨w⟩, hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩,
      hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩⟩
  have hV_int : CI.val ⁻¹' V ⊆ interior (closure W) :=
    interior_maximal hV_cl (ci_continuous_val.isOpen_preimage V hV)
  rw [hWreg] at hV_int
  obtain ⟨n, hnV⟩ := ciRecipSeq_mem_open hV h0V
  exact hWK (hV_int hnV) ⟨n, rfl⟩

private theorem not_sequentialSpace_ci : ¬ SequentialSpace CI := by
  intro hseq
  have hev_eq : ∀ {u : ℕ → CI} {x : CI}, Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n = x := by
    intro u x hu
    let S : Set CI := {y | ∃ n, u n = y ∧ y ≠ x}
    have hSc : S.Countable := (countable_range u).mono fun y h ↦ by
      obtain ⟨n, hn, _⟩ := h; exact ⟨n, hn⟩
    have hxS : x ∈ Sᶜ := fun h ↦ by obtain ⟨_, _, hne⟩ := h; exact hne rfl
    filter_upwards [hu.eventually ((ci_isClosed_of_countable hSc).isOpen_compl.mem_nhds hxS)]
      with n hn
    by_contra hne
    exact hn ⟨n, rfl, hne⟩
  have hseqCl : IsSeqClosed ({ciPt0}ᶜ : Set CI) := by
    intro u x hu htend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hev_eq htend)
    rw [← hN N le_rfl]; exact hu N
  have hopen : IsOpen ({ciPt0} : Set CI) := by simpa using hseqCl.isClosed.isOpen_compl
  exact ci_uncountable_of_isOpen_nonempty hopen ⟨ciPt0, rfl⟩ (countable_singleton ciPt0)

private theorem ciPt0_mem_closure_compl : ciPt0 ∈ closure ({ciPt0}ᶜ : Set CI) := by
  rw [mem_closure_iff]
  intro U hUo h0U
  by_contra hnot
  have hsub : U ⊆ {ciPt0} := fun y hyU ↦ by
    by_contra hne; exact hnot ⟨y, hyU, hne⟩
  exact ci_uncountable_of_isOpen_nonempty hUo ⟨ciPt0, h0U⟩ ((countable_singleton ciPt0).mono hsub)

private theorem not_countablyTightSpace_ci : ¬ CountablyTightSpace CI := by
  intro hct
  obtain ⟨C, hCsub, hCc, h0C⟩ := hct.out ({ciPt0}ᶜ) ciPt0 ciPt0_mem_closure_compl
  rw [(ci_isClosed_of_countable hCc).closure_eq] at h0C
  exact hCsub h0C rfl

private theorem not_radialSpace_ci : ¬ RadialSpace CI := by
  intro hrad
  obtain ⟨S, hSne, hlin, hwf, hSsub, htend⟩ := hrad.out ({ciPt0}ᶜ) ciPt0 ciPt0_mem_closure_compl
  have hbound : ∀ n : ℕ, ∃ s : S, ∀ t : S, s ≤ t → t.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set CI := {y | y.val.val < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U :=
      (continuous_subtypeVal.comp ci_continuous_val).isOpen_preimage _ isOpen_Iio
    have h0U : ciPt0 ∈ U := by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity
    exact Filter.eventually_atTop.1 (htend.eventually (hUo.mem_nhds h0U))
  choose s hs using hbound
  let C : Set CI := range (fun n : ℕ ↦ (s n).val)
  have h0C : ciPt0 ∉ C := by rintro ⟨n, hn⟩; exact hSsub (s n).property hn
  obtain ⟨t₀, ht₀⟩ := Filter.eventually_atTop.1
    (htend.eventually ((ci_isClosed_of_countable (countable_range _)).isOpen_compl.mem_nhds h0C))
  have hlt_all : ∀ n : ℕ, t₀.val.val.val < 1 / ((n : ℝ) + 1) := fun n ↦ hs n t₀ (by
    by_contra hnot; exact ht₀ (s n) (le_of_not_ge hnot) ⟨n, rfl⟩)
  have hle0 : t₀.val.val.val ≤ 0 := by
    by_contra hpos; push Not at hpos
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t₀.val.val.val)
    have h1 : 1 / ((n : ℝ) + 1) < t₀.val.val.val := by
      have h2 : 1 / t₀.val.val.val < (n : ℝ) + 1 := by linarith
      have h3 : 1 < ((n : ℝ) + 1) * t₀.val.val.val := (div_lt_iff₀ hpos).1 h2
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2 (by linarith)
    linarith [hlt_all n]
  have heq0 : t₀.val = ciPt0 := by
    cases t₀ with
    | mk x _ => cases x with | mk v => ext; exact le_antisymm hle0 v.property.1
  exact hSsub t₀.property heq0

end Batch32Sol

open Batch32Sol

-- 8 problems via `RRI` (RationalRefinedInterval)

/-- `TBE-OP-8147`: `RRI` has the fixed-point property, is Urysohn, and is not Baire. -/
theorem tbe_op_8147 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8147 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8179`: `RRI` has the fixed-point property, is functionally Hausdorff, and is not
Baire. -/
theorem tbe_op_8179 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8179 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8324`: `RRI` has the fixed-point property, is Hausdorff, and is not Baire. -/
theorem tbe_op_8324 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8324 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8830`: `RRI` has the fixed-point property, is Urysohn, and is not countably
paracompact. -/
theorem tbe_op_8830 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8830 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9026`: `RRI` has the fixed-point property, is Hausdorff, and is not countably
paracompact. -/
theorem tbe_op_9026 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9026 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9088`: `RRI` has the fixed-point property, is submetrizable, and is not countably
paracompact. -/
theorem tbe_op_9088 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9088 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri, submetrizableSpace_rri,
    not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9312`: `RRI` has the fixed-point property, is functionally Hausdorff, and is not
countably paracompact. -/
theorem tbe_op_9312 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9312 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9704`: `RRI` has the fixed-point property, is submetrizable, and is not Baire. -/
theorem tbe_op_9704 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9704 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri, submetrizableSpace_rri, not_baireSpace_rri⟩

-- 26 problems via `CI` (CocountableInterval)

/-- `TBE-OP-8309`: `CI` has the fixed-point property, is submetrizable, and is not semiregular. -/
theorem tbe_op_8309 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8309 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_semiregularSpace_ci⟩

/-- `TBE-OP-8319`: `CI` has the fixed-point property, is Hausdorff, and is not normal. -/
theorem tbe_op_8319 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8319 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8341`: `CI` has the fixed-point property, is submetrizable, and is not regular. -/
theorem tbe_op_8341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8341 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_regularSpace_ci⟩

/-- `TBE-OP-8358`: `CI` has the fixed-point property, is Urysohn, and is not normal. -/
theorem tbe_op_8358 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8358 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8384`: `CI` has the fixed-point property, is submetrizable, and is not completely
regular. -/
theorem tbe_op_8384 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8384 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8532`: `CI` has the fixed-point property, is submetrizable, and is not metrizable. -/
theorem tbe_op_8532 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8532 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8546`: `CI` has the fixed-point property, is Hausdorff, and is not completely
regular. -/
theorem tbe_op_8546 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8546 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8593`: `CI` has the fixed-point property, is Urysohn, and is not completely
regular. -/
theorem tbe_op_8593 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8593 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8602`: `CI` has the fixed-point property, is submetrizable, and is not normal. -/
theorem tbe_op_8602 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8602 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8766`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
semiregular. -/
theorem tbe_op_8766 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8766 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-8878`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
regular. -/
theorem tbe_op_8878 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8878 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9063`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
normal. -/
theorem tbe_op_9063 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9063 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9101`: `CI` has the fixed-point property, is Hausdorff, and is not regular. -/
theorem tbe_op_9101 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9101 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9300`: `CI` has the fixed-point property, is Urysohn, and is not semiregular. -/
theorem tbe_op_9300 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9300 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-9401`: `CI` has the fixed-point property, is Urysohn, and is not regular. -/
theorem tbe_op_9401 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9401 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9447`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
completely regular. -/
theorem tbe_op_9447 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9447 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9559`: `CI` has the fixed-point property, is submetrizable, and is not perfectly
normal. -/
theorem tbe_op_9559 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9559 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9647`: `CI` has the fixed-point property, is submetrizable, and does not have a
`σ`-locally finite base. -/
theorem tbe_op_9647 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9647 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9688`: `CI` has the fixed-point property, is submetrizable, and is not
Fréchet–Urysohn. -/
theorem tbe_op_9688 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9688 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9717`: `CI` has the fixed-point property, is submetrizable, and is not completely
normal. -/
theorem tbe_op_9717 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9717 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9726`: `CI` has the fixed-point property, is submetrizable, and is not first
countable. -/
theorem tbe_op_9726 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9726 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9813`: `CI` has the fixed-point property, is submetrizable, and does not have countable
tightness. -/
theorem tbe_op_9813 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9813 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_countablyTightSpace_ci⟩

/-- `TBE-OP-9857`: `CI` has the fixed-point property, is submetrizable, and is not sequential. -/
theorem tbe_op_9857 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9857 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_sequentialSpace_ci⟩

/-- `TBE-OP-10088`: `CI` has the fixed-point property, is Hausdorff, and is not semiregular. -/
theorem tbe_op_10088 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10088 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-10224`: `CI` has the fixed-point property, is submetrizable, and is not radial. -/
theorem tbe_op_10224 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10224 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_radialSpace_ci⟩

/-- `TBE-OP-10592`: `CI` has the fixed-point property, is submetrizable, and is not
realcompact. -/
theorem tbe_op_10592 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10592 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

end TopologyByExample.OpenProblems.Solutions

end

end _Consolidated_010
