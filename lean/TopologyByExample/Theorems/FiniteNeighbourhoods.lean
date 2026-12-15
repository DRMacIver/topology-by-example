/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ParticularPointTopologies
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.Door
public import TopologyByExample.Theorems.PseudoProperties
public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Spaces.CocountableBouquet
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.CountableExtent

/-!
# Small neighbourhoods and the action of homeomorphisms

In an Alexandrov space the compact-open topology makes the homeomorphisms
a topological group whenever comparable points on one orbit are
indistinguishable. This applies to locally finite and Artinian spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The particular point and an ordinary point form an open set. -/
theorem ClosedExtension.locallyFinite_of_discrete [DiscreteTopology X] :
    LocallyFiniteSpace (ClosedExtension X) := by
  constructor
  intro z
  cases z with
  | point => exact ⟨_, isOpen_singleton_point.mem_nhds rfl, finite_singleton _⟩
  | coe x =>
    have ho : IsOpen (insert point (some '' {x}) : Set (ClosedExtension X)) :=
      isOpen_insert_point_image (isOpen_discrete _)
    exact ⟨_, ho.mem_nhds (mem_insert_of_mem _ ⟨x, rfl, rfl⟩),
      ((finite_singleton x).image some).insert point⟩

/-- Singletons are a locally finite k-network in a locally finite space. -/
theorem LocallyFiniteSpace.sigmaK [h : LocallyFiniteSpace X] : SigmaLocallyFiniteKNetwork X := by
  let N := range (fun x : X ↦ ({x} : Set X))
  have : AnticompactSpace X := anticompact
  refine ⟨fun _ ↦ N, IsKNetwork.of_anticompact ?_, fun n x ↦ ?_⟩
  · exact fun x U _ hx ↦ ⟨{x}, mem_iUnion.mpr ⟨0, mem_range_self _⟩, rfl,
      singleton_subset_iff.mpr hx⟩
  obtain ⟨s, hs, hf⟩ := h.out x
  refine ⟨s, hs, Set.Finite.of_injOn (f := Subtype.val) ?_ Subtype.val_injective.injOn
    (hf.image fun y ↦ {y})⟩
  rintro ⟨_, y, rfl⟩ ⟨z, hz, hz'⟩
  exact ⟨y, (show z = y from hz) ▸ hz', rfl⟩

/-- A closed discrete subspace cannot contain even one point in the absence of closed points. -/
theorem limitPointCompact_of_no_closedPoint (h : ¬HasClosedPoint X) :
    ∀ s : Set X, s.Infinite → ∃ x, AccPt x (𝓟 s) := by
  intro s hs
  obtain ⟨x, hx⟩ := hs.nonempty
  by_contra! hn
  apply h
  refine ⟨x, (isClosed_and_isDiscrete_iff_forall_not_accPt.mpr fun y hy ↦ ?_).1⟩
  exact hn y (hy.mono (principal_mono.mpr (singleton_subset_iff.mpr hx)))

/-- Every real-valued continuous function on an Artinian space has finite range. -/
theorem ArtinianSpace.pseudocompact [ArtinianSpace X] : PseudocompactSpace X := by
  constructor
  intro f
  obtain ⟨F, _, hf, hd⟩ := finite_dense (univ : Set X)
  have he : (range f).Finite := by
    apply (hf.image f).subset
    rintro _ ⟨x, rfl⟩
    have h := f.continuous.closure_preimage_subset (t := f '' F)
    have hm := h (closure_mono (subset_preimage_image (f := f) (s := F)) (hd (mem_univ x)))
    simpa only [mem_preimage, (hf.image f).isClosed.closure_eq] using hm
  exact ⟨he.bddAbove, he.bddBelow⟩

/-- The compact-open group criterion for Alexandrov spaces with no strict specializations
within an orbit. -/
theorem compactOpen_of_comparable_orbits [AlexandrovDiscrete X]
    (h : ∀ (e : X ≃ₜ X) (x : X), e x ⤳ x → x ⤳ e x) : CompactOpenHomeoGroup X := by
  let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
  constructor
  · rw [continuous_induced_rng]
    have hc : Continuous (fun p : (X ≃ₜ X) × (X ≃ₜ X) ↦
        (p.1.toContinuousMap, p.2.toContinuousMap)) :=
      (continuous_induced_dom.comp continuous_fst).prodMk
        (continuous_induced_dom.comp continuous_snd)
    exact ContinuousMap.continuous_comp'.comp hc
  rw [continuous_induced_rng]
  apply ContinuousMap.continuous_of_continuous_uncurry
  change Continuous (fun p : (X ≃ₜ X) × X ↦ p.1.symm p.2)
  rw [continuous_def]
  intro U hu
  rw [isOpen_iff_forall_mem_open]
  rintro ⟨f, x⟩ hx
  let V := nhdsKer ({x} : Set X)
  have ho : IsOpen V := isOpen_nhdsKer
  have hm : x ∈ V := mem_nhdsKer_singleton.mpr specializes_rfl
  have hc : Continuous fun e : X ≃ₜ X ↦ e (f.symm x) :=
    (continuous_eval_const (f.symm x) (F := C(X, X))).comp
      (show Continuous (Homeomorph.toContinuousMap : (X ≃ₜ X) → C(X, X)) from
        continuous_induced_dom)
  refine ⟨{e : X ≃ₜ X | e (f.symm x) ∈ V} ×ˢ V, ?_, (ho.preimage hc).prod ho,
    by exact ⟨by simpa using hm, hm⟩⟩
  rintro ⟨g, y⟩ ⟨hg, hy⟩
  have hs := h (f.symm.trans g) x (mem_nhdsKer_singleton.mp hg)
  have ht := ((mem_nhdsKer_singleton.mp hy).trans hs).map g.symm.continuous
  simp only [Homeomorph.trans_apply, Homeomorph.symm_apply_apply] at ht
  exact ht.mem_open hu hx

/-- A point cannot move strictly up inside its finite least neighbourhood. -/
theorem LocallyFiniteSpace.compactOpen [h : LocallyFiniteSpace X] : CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  let A := nhdsKer ({x} : Set X)
  obtain ⟨s, hs, hf⟩ := h.out x
  have ha : A.Finite := hf.subset (nhdsKer_singleton_subset_iff_mem_nhds.mpr hs)
  have hs : e '' A ⊆ A := by
    rintro _ ⟨y, hy, rfl⟩
    exact mem_nhdsKer_singleton.mpr (((mem_nhdsKer_singleton.mp hy).map e.continuous).trans hx)
  have he := eq_of_subset_of_ncard_le hs (ncard_image_of_injective A e.injective).symm.le ha
  obtain ⟨y, hy, he⟩ := show x ∈ e '' A by rw [he]; exact mem_nhdsKer_singleton.mpr specializes_rfl
  exact he ▸ (mem_nhdsKer_singleton.mp hy).map e.continuous

/-- An automorphism of an Artinian space cannot strictly shrink a least neighbourhood. -/
theorem ArtinianSpace.compactOpen [h : ArtinianSpace X] : CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  have mono (U : Opens X) : e.opensCongr U ≤ U → U ≤ e.opensCongr U := by
    induction U using h.induction with
    | ind U ih =>
      intro he
      by_contra hn
      have hl : e.opensCongr U < U := lt_of_le_not_ge he hn
      exact (e.opensCongr.strictMono hl).not_ge (ih _ hl (e.opensCongr.monotone he))
  let U : Opens X := ⟨nhdsKer {x}, isOpen_nhdsKer⟩
  have hU : e.opensCongr U ≤ U := by
    intro y hy
    have ht := ((mem_nhdsKer_singleton.mp (show e.symm y ∈ nhdsKer {x} from hy)).map
      e.continuous).trans hx
    rw [e.apply_symm_apply] at ht
    exact mem_nhdsKer_singleton.mpr ht
  have hm : e.symm x ⤳ x := mem_nhdsKer_singleton.mp
    (show e.symm x ∈ nhdsKer {x} from mono U hU (mem_nhdsKer_singleton.mpr specializes_rfl))
  simpa using hm.map e.continuous

/-- A partition space admits no strict specialization. -/
theorem PartitionTopologySpace.compactOpen [PartitionTopologySpace X] :
    CompactOpenHomeoGroup X := by
  have : AlexandrovDiscrete X := alexandrov
  apply compactOpen_of_comparable_orbits
  intro e x hx
  rw [specializes_iff_forall_open]
  exact fun U hu he ↦ by_contra fun hn ↦ hx.mem_open (closed U hu).isOpen_compl hn he

end TopologyByExample
