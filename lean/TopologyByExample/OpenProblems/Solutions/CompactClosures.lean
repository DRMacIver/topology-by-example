/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactnessVariants
import TopologyByExample.Theorems.DomainTheoryCore
import TopologyByExample.Theorems.FullNormality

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
