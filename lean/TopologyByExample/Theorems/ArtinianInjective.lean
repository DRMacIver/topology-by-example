/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ArtinianPaths
public import TopologyByExample.Theorems.Door
import TopologyByExample.Theorems.IsolatedInjectivePaths
import TopologyByExample.Theorems.TriageBatch4Theorems

/-!
# Local injective path connectedness of Artinian spaces

The minimal nonempty open sets are indiscrete. Local injective path connectedness
holds exactly when each such set is a clopen singleton or has at least continuum
many points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- In a locally injectively path connected space a small open neighbourhood
forces the point to be isolated and closed. -/
theorem LocallyInjectivelyPathConnectedSpace.isClopen_singleton_of_small_open
    [LocallyInjectivelyPathConnectedSpace X] {U : Set X} (ho : IsOpen U)
    (hs : #U < 𝔠) {x : X} (hx : x ∈ U) : IsClopen ({x} : Set X) := by
  obtain ⟨V, hV, hxV, hsub, hpath⟩ :=
    LocallyInjectivelyPathConnectedSpace.exists_open x U ho hx
  have : Subsingleton V :=
    subsingleton_of_injectivelyPathConnectedSpace_of_cardinalityLessThanContinuum
      ((mk_le_mk_of_subset hsub).trans_lt hs)
  have he : V = {x} := Subset.antisymm
    (fun y hy ↦ congrArg Subtype.val (Subsingleton.elim (⟨y, hy⟩ : V) ⟨x, hxV⟩))
    (singleton_subset_iff.mpr hxV)
  rw [he] at hV
  exact ⟨isClosed_singleton_of_locallyInjectivelyPathConnected hV, hV⟩

/-- A small open set containing a point whose singleton is not clopen
obstructs local injective path connectedness. -/
theorem not_locallyInjectivelyPathConnected_of_small_open {U : Set X} (ho : IsOpen U)
    (hs : #U < 𝔠) {x : X} (hx : x ∈ U) (hn : ¬IsClopen ({x} : Set X)) :
    ¬LocallyInjectivelyPathConnectedSpace X := by
  intro h
  exact hn (h.isClopen_singleton_of_small_open ho hs hx)

namespace ArtinianSpace

/-- Every nonempty open set in an Artinian space contains a nonempty
open indiscrete subspace. -/
theorem exists_open_indiscrete [h : ArtinianSpace X] {U : Set X}
    (ho : IsOpen U) (hne : U.Nonempty) :
    ∃ V ⊆ U, IsOpen V ∧ V.Nonempty ∧ IndiscreteTopology V := by
  obtain ⟨V, ⟨hsub, hn⟩, hm⟩ := h.exists_minimal
    {V : Opens X | (V : Set X) ⊆ U ∧ (V : Set X).Nonempty}
    ⟨⟨U, ho⟩, subset_rfl, hne⟩
  have hs (x y : V) : x ⤳ y := by
    apply (subtype_specializes_iff x y).mpr
    refine specializes_iff_forall_open.mpr fun W hW hy ↦ ?_
    have hle : V ≤ V ⊓ ⟨W, hW⟩ :=
      hm ⟨fun _ hw ↦ hsub hw.1, y, y.property, hy⟩ inf_le_left
    exact (hle x.property).2
  exact ⟨V, hsub, V.isOpen, hn, IndiscreteTopology.of_forall_inseparable fun x y ↦
    inseparable_iff_specializes_and.mpr ⟨hs x y, hs y x⟩⟩

end ArtinianSpace

/-- In a P-space two common specialisations of a large indiscrete
subspace can be joined by an injective path if distinct. -/
private theorem arcJoined_of_specializes [PSpace X] {V : Type*} [TopologicalSpace V]
    [IndiscreteTopology V] (hV : 𝔠 ≤ #V) {f : V → X} (hf : Continuous f)
    (hi : Function.Injective f) {x y : X} (hx : ∀ v, f v ⤳ x) (hy : ∀ v, f v ⤳ y) :
    ArcJoined x y := by
  have he : Nonempty (I ↪ V) := lift_mk_le'.mp (by
    simpa only [mk_unitInterval, lift_continuum, lift_id'] using hV)
  let e := he.some
  let p : Path (f (e 0)) (f (e 1)) :=
    ⟨⟨f ∘ e, hf.comp continuous_of_indiscreteTopology⟩, rfl, rfl⟩
  have hp : Function.Injective p := hi.comp e.injective
  have step {z : X} (hz : f (e 0) ⤳ z) : ArcJoined (f (e 0)) z := by
    intro hne
    have hz' : z ∈ closure (range p) :=
      closure_mono (singleton_subset_iff.mpr (show f (e 0) ∈ range p from ⟨0, rfl⟩))
        hz.mem_closure
    obtain ⟨q, hq, -⟩ := PSpace.injective_path_to_closure p hp hz' hne
    exact ⟨q, hq⟩
  exact (step (hx (e 0))).symm.trans_of_pSpace (step (hy (e 0)))

/-- In an Alexandrov space it suffices for each point without a clopen
singleton to have a large indiscrete set of generalisations. -/
theorem locallyInjectivelyPathConnected_of_indiscrete_generizations [AlexandrovDiscrete X]
    (h : ∀ x : X, ¬IsClopen ({x} : Set X) →
      ∃ V ⊆ nhdsKer {x}, IndiscreteTopology V ∧ 𝔠 ≤ #V) :
    LocallyInjectivelyPathConnectedSpace X := by
  have : PSpace X := alexandrov_pSpace
  refine ⟨fun x U ho hx ↦ ?_⟩
  let K := nhdsKer ({x} : Set X)
  have hxK : x ∈ K := subset_nhdsKer (mem_singleton x)
  refine ⟨K, isOpen_nhdsKer, hxK, nhdsKer_minimal (singleton_subset_iff.mpr hx) ho, ?_⟩
  let a : K := ⟨x, hxK⟩
  have hj (y : K) : ArcJoined y a := by
    by_cases he : y = a
    · exact fun hn ↦ (hn he).elim
    have hyx : (y : X) ⤳ x := mem_nhdsKer_singleton.mp y.property
    have hnc : ¬IsClopen ({(y : X)} : Set X) :=
      fun hc ↦ he (Subtype.ext (mem_singleton_iff.mp
        (hyx.mem_closed hc.1 (mem_singleton (y : X)))).symm)
    obtain ⟨V, hsub, hi, hb⟩ := h y hnc
    have hV (v : V) : (v : X) ⤳ (y : X) := mem_nhdsKer_singleton.mp (hsub v.property)
    have hVK : V ⊆ K := fun v hv ↦ mem_nhdsKer_singleton.mpr ((hV ⟨v, hv⟩).trans hyx)
    exact arcJoined_of_specializes hb (continuous_inclusion hVK) (inclusion_injective hVK)
      (fun v ↦ (subtype_specializes_iff _ _).mpr (hV v))
      (fun v ↦ (subtype_specializes_iff _ _).mpr ((hV v).trans hyx))
  exact ⟨fun y z ↦ (hj y).trans_of_pSpace (hj z).symm⟩

namespace ArtinianSpace

variable [ArtinianSpace X]

/-- A small open indiscrete set of generalisations would have to be a
clopen singleton, in which case its point has no other specialisations. -/
private theorem large_indiscrete_of_small_open_condition
    (h : ∀ V : Set X, IsOpen V → V.Nonempty → IndiscreteTopology V →
      #V < 𝔠 → ∃ y : X, V = {y} ∧ IsClosed ({y} : Set X))
    {x : X} (hx : ¬IsClopen ({x} : Set X)) :
    ∃ V ⊆ nhdsKer {x}, IsOpen V ∧ IndiscreteTopology V ∧ 𝔠 ≤ #V := by
  have : AlexandrovDiscrete X := alexandrov
  obtain ⟨V, hsub, ho, hn, hi⟩ := exists_open_indiscrete
    (show IsOpen (nhdsKer {x}) from isOpen_nhdsKer) ⟨x, subset_nhdsKer (mem_singleton x)⟩
  refine ⟨V, hsub, ho, hi, le_of_not_gt fun hs ↦ ?_⟩
  obtain ⟨y, rfl, hc⟩ := h V ho hn hi hs
  have hyx : y ⤳ x := mem_nhdsKer_singleton.mp (hsub (mem_singleton y))
  have he : x = y := hyx.mem_closed hc (mem_singleton y)
  exact hx (he.symm ▸ (show IsClopen ({y} : Set X) from ⟨hc, ho⟩))

/-- An Artinian space is locally injectively path connected exactly when each
nonempty open indiscrete subspace smaller than the continuum is a clopen singleton. -/
theorem locallyInjectivelyPathConnected_iff :
    LocallyInjectivelyPathConnectedSpace X ↔
      ∀ V : Set X, IsOpen V → V.Nonempty → IndiscreteTopology V →
        #V < 𝔠 → ∃ y : X, V = {y} ∧ IsClosed ({y} : Set X) := by
  constructor
  · intro h V ho hn hi hs
    obtain ⟨y, hy⟩ := hn
    have hc := h.isClopen_singleton_of_small_open ho hs hy
    refine ⟨y, Subset.antisymm ?_ (singleton_subset_iff.mpr hy), hc.1⟩
    intro z hz
    have hzy : Inseparable z y := (subtype_inseparable_iff (⟨z, hz⟩ : V) ⟨y, hy⟩).mp
      (Inseparable.all _ _)
    exact (hzy.mem_open_iff hc.2).mpr (mem_singleton y)
  · intro h
    have : AlexandrovDiscrete X := alexandrov
    apply locallyInjectivelyPathConnected_of_indiscrete_generizations
    intro x hx
    obtain ⟨V, hsub, -, hi, hb⟩ := large_indiscrete_of_small_open_condition h hx
    exact ⟨V, hsub, hi, hb⟩

/-- The least neighbourhood of each point without a clopen singleton contains
an open indiscrete subspace of cardinality at least continuum. -/
theorem exists_large_open_indiscrete [h : LocallyInjectivelyPathConnectedSpace X]
    {x : X} (hx : ¬IsClopen ({x} : Set X)) :
    ∃ V ⊆ nhdsKer {x}, IsOpen V ∧ IndiscreteTopology V ∧ 𝔠 ≤ #V :=
  large_indiscrete_of_small_open_condition (locallyInjectivelyPathConnected_iff.mp h) hx

/-- Every nonempty open set of a nontrivial injectively path connected Artinian
space contains an indiscrete subspace of size exactly continuum. -/
theorem exists_indiscrete_continuum [InjectivelyPathConnectedSpace X] [Nontrivial X]
    {U : Set X} (ho : IsOpen U) (hn : U.Nonempty) :
    ∃ S ⊆ U, IndiscreteTopology S ∧ #S = 𝔠 := by
  have : AlexandrovDiscrete X := alexandrov
  have : LocallyInjectivelyPathConnectedSpace X :=
    locallyInjectivelyPathConnectedSpace_of_alexandrovDiscrete
  obtain ⟨x, hx⟩ := hn
  have hx' : ¬IsClopen ({x} : Set X) := by
    intro hc
    have : HasIsolatedPoint X := ⟨x, hc.2⟩
    have : Subsingleton X := subsingleton_of_injectivelyPathConnected_isolated
    exact not_nontrivial X inferInstance
  obtain ⟨V, hV, -, hi, hb⟩ := exists_large_open_indiscrete hx'
  obtain ⟨S, hS, he⟩ := le_mk_iff_exists_subset.mp hb
  refine ⟨S, hS.trans (hV.trans (nhdsKer_minimal (singleton_subset_iff.mpr hx) ho)), ?_, he⟩
  exact IndiscreteTopology.of_forall_inseparable fun s t ↦
    (IsEmbedding.inclusion hS).isInducing.inseparable_iff.mp (Inseparable.all _ _)

end ArtinianSpace

end TopologyByExample
