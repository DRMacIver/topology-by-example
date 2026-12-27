/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Resolvability
public import TopologyByExample.Theorems.LocalVolterra
public import TopologyByExample.Theorems.VolterraPairCriteria
public import TopologyByExample.Theorems.SeparationMore
import Mathlib.Tactic.TypeStar

/-!
# Meagre open sets in nodec spaces

In a meagre nodec space every subset is a Gδ set, and hence weak Volterra
is equivalent to irresolvability. Volterra then gives submaximality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A meagre space has no isolated point. -/
theorem no_isolated_of_meagre (hm : IsMeagre (univ : Set X)) : ¬ HasIsolatedPoint X := by
  rintro ⟨x, ho⟩
  obtain ⟨S, hn, _, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  obtain ⟨N, hN, hx⟩ := mem_sUnion.mp (hs (mem_univ x))
  exact isNowhereDense_iff_forall_notMem_nhds.mp (hn N hN) x hx
    (Filter.mem_of_superset (ho.mem_nhds rfl) (singleton_subset_iff.mpr (subset_closure hx)))

/-- A space is Baire when each of its nonempty open subspaces is nonmeagre in itself. -/
theorem baire_of_open_secondCategory
    (h : ∀ U : Set X, IsOpen U → U.Nonempty → ¬ IsMeagre (univ : Set U)) :
    BaireSpace X := by
  refine baireSpace_iff_interior_iUnion_eq_empty.mpr fun F hc hf ↦ ?_
  let U := interior (⋃ n, F n)
  have ho : IsOpen U := isOpen_interior
  refine not_nonempty_iff_eq_empty.mp fun hn ↦ h U ho hn ?_
  let G n := (Subtype.val : U → X) ⁻¹' F n
  have hgn (n : ℕ) : IsNowhereDense (G n) := by
    have hgc : IsClosed (G n) := (hc n).preimage continuous_subtypeVal
    rw [hgc.isNowhereDense_iff]
    unfold G
    rw [← ho.isOpenMap_subtypeVal.preimage_interior_eq_interior_preimage continuous_subtypeVal,
      (hc n).isNowhereDense_iff.mp (hf n), preimage_empty]
  refine (isMeagre_iUnion (fun n ↦ (hgn n).isMeagre)).mono fun x _ ↦ ?_
  obtain ⟨n, hn⟩ := mem_iUnion.mp (show x.val ∈ ⋃ n, F n from interior_subset x.property)
  exact mem_iUnion.mpr ⟨n, hn⟩

namespace NodecSpace

/-- Every subset of a meagre nodec space is a Gδ set. -/
theorem isGδ_of_meagre (h : NodecSpace X) (hm : IsMeagre (univ : Set X)) (A : Set X) :
    IsGδ A := by
  obtain ⟨S, hn, hc, hs⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have he : A = ⋂ N ∈ S, (N \ A)ᶜ := by
    ext x
    refine ⟨fun hx ↦ mem_iInter₂.mpr fun _ _ hh ↦ hh.2 hx, fun hx ↦ by_contra fun he ↦ ?_⟩
    obtain ⟨N, hN, hxN⟩ := mem_sUnion.mp (hs (mem_univ x))
    exact mem_iInter₂.mp hx N hN ⟨hxN, he⟩
  rw [he]
  exact IsGδ.biInter_of_isOpen hc fun N hN ↦ (h _ ((hn N hN).mono sdiff_subset)).isOpen_compl

/-- In particular a meagre nodec space is a Gδ space. -/
theorem gDeltaSpace (h : NodecSpace X) (hm : IsMeagre (univ : Set X)) :
    GDeltaSpace X :=
  ⟨fun {_} _ ↦ h.isGδ_of_meagre hm _⟩

/-- A nodec space is weakly Volterra if and only if it is nonmeagre or irresolvable. -/
theorem weaklyVolterra_iff (h : NodecSpace X) : WeaklyVolterraSpace X ↔
    ¬ IsMeagre (univ : Set X) ∨ ¬ ResolvableSpace X := by
  constructor
  · intro hw
    refine or_iff_not_imp_left.mpr fun hm ↦ ?_
    obtain hm := not_not.mp hm
    rintro ⟨A, B, da, db, hd⟩
    obtain ⟨x, hx, hy⟩ := hw A B da (h.isGδ_of_meagre hm A) db (h.isGδ_of_meagre hm B)
    exact disjoint_left.mp hd hx hy
  rintro (hm | hr)
  · exact WeaklyVolterraSpace.of_secondCategory hm
  exact by_contra fun hw ↦ hr (ResolvableSpace.of_not_weaklyVolterra hw)

/-- Weak Volterra and countable π-character imply second category for nodec spaces. -/
theorem secondCategory [CountablePiCharacter X] (h : NodecSpace X) (hw : WeaklyVolterraSpace X) :
    ¬ IsMeagre (univ : Set X) := fun hm ↦
  ((h.weaklyVolterra_iff.mp hw).resolve_left (not_not.mpr hm))
    (ResolvableSpace.of_countablePiCharacter (no_isolated_of_meagre hm))

/-- In a meagre nodec space the Volterra property implies submaximality. -/
theorem submaximal_of_volterra (h : NodecSpace X) (hm : IsMeagre (univ : Set X))
    (hv : VolterraSpace X) : SubmaximalSpace X := by
  intro A ha
  have hb : Dense (interior A ∪ Aᶜ) := by
    refine dense_iff_inter_open.mpr fun U hu hn ↦ ?_
    by_cases hs : U ⊆ A
    · obtain ⟨x, hx⟩ := hn
      exact ⟨x, hx, Or.inl (interior_maximal hs hu hx)⟩
    obtain ⟨x, hx, hxa⟩ := not_subset.mp hs
    exact ⟨x, hx, Or.inr hxa⟩
  have hd : Dense (interior A) := by
    refine (hv _ _ ha (h.isGδ_of_meagre hm _) hb (h.isGδ_of_meagre hm _)).mono ?_
    exact fun _ hx ↦ hx.2.resolve_right (not_not.mpr hx.1)
  refine isClosed_compl_iff.mp (h _ ?_)
  rw [IsNowhereDense, closure_compl, interior_eq_empty_iff_dense_compl, compl_compl]
  exact hd

/-- In nodec spaces the almost P property implies the Baire property. -/
theorem baire_of_almostP (h : NodecSpace X) (hp : AlmostPSpace X) : BaireSpace X := by
  refine baire_of_open_secondCategory fun U ho hn hm ↦ ?_
  have g := (h.of_isEmbedding IsEmbedding.subtypeVal).isGδ_of_meagre hm
  have := (hp.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal).discrete (fun _ ↦ g _)
  exact no_isolated_of_meagre hm ⟨hn.to_subtype.some, isOpen_discrete _⟩

/-- Countable π-character upgrades Volterra to Baire in nodec spaces. -/
theorem baire_of_volterra [CountablePiCharacter X] (h : NodecSpace X) (hv : VolterraSpace X) :
    BaireSpace X := by
  refine baire_of_open_secondCategory fun U ho hn hm ↦ ?_
  have : Nonempty U := hn.to_subtype
  have h' := (h.of_isEmbedding IsEmbedding.subtypeVal).submaximal_of_volterra hm
    (hv.of_isOpenEmbedding ho.isOpenEmbedding_subtypeVal)
  have : CountablePiCharacter U := by
    constructor
    intro x
    obtain ⟨B, ⟨hb, hr⟩, hc⟩ := CountablePiCharacter.out x.val
    let C := {V ∈ B | V ⊆ U}
    refine ⟨_, ⟨?_, ?_⟩, (hc.mono (show C ⊆ B from fun _ h ↦ h.1)).image
      (preimage (Subtype.val : U → X))⟩
    · rintro _ ⟨V, hv, rfl⟩
      obtain ⟨y, hy⟩ := (hb V hv.1).2
      exact ⟨(hb V hv.1).1.preimage continuous_subtypeVal, ⟨y, hv.2 hy⟩, hy⟩
    intro W hw hx
    obtain ⟨V, hv, hs⟩ := hr _ (ho.isOpenMap_subtypeVal W hw) (mem_image_of_mem _ hx)
    have hVU : V ⊆ U := by
      intro y hy
      obtain ⟨z, _, rfl⟩ := hs hy
      exact z.property
    refine ⟨_, mem_image_of_mem _ (show V ∈ C from ⟨hv, hVU⟩), ?_⟩
    rw [← preimage_image_eq W (Subtype.val_injective (p := fun x ↦ x ∈ U))]
    exact preimage_mono hs
  exact no_isolated_of_meagre hm h'.denseIsolated_of_countablePiCharacter.hasIsolatedPoint

end NodecSpace

end TopologyByExample
