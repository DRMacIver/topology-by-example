/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Trees

/-!
# Adding an isolated greatest point

An isolated greatest point will allow trivial descendants of a choice
tree. This separates the final compact-intersection issue from the
existence of finite refinements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

/-- The new greatest point lies in every nonempty open set. -/
inductive Cap (X : Type) where
  /-- An original point. -/
  | old : X → Cap X
  /-- The isolated greatest point. -/
  | peak : Cap X

namespace Cap

variable {X : Type} [TopologicalSpace X]

instance : TopologicalSpace (Cap X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ z ∈ U, peak ∈ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ mem_univ _⟩
  isOpen_inter _ _ hu hv :=
    ⟨hu.1.inter hv.1, fun z hz ↦ ⟨hu.2 z hz.1, hv.2 z hz.2⟩⟩
  isOpen_sUnion S h := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    rintro z ⟨U, hu, hz⟩
    exact ⟨U, hu, (h U hu).2 z hz⟩

theorem continuous_old : Continuous (old : X → Cap X) :=
  continuous_def.mpr fun _ hu ↦ hu.1

theorem open_old {U : Set X} (hu : IsOpen U) :
    IsOpen (insert peak (old '' U)) := by
  refine ⟨?_, fun _ _ ↦ mem_insert _ _⟩
  convert hu using 1
  ext
  simp

theorem open_peak : IsOpen ({peak} : Set (Cap X)) := by
  simpa using open_old (isOpen_empty (X := X))

theorem greatest (x : Cap X) : SpecLE x peak :=
  specLE_iff_forall_isOpen.mpr fun _ h ↦ h.2 x

theorem maximal {z : Cap X} (h : SpecLE peak z) : z = peak :=
  specLE_iff_forall_isOpen.mp h _ open_peak (mem_singleton _)

theorem old_old {x y : X} : SpecLE (old x) (old y) ↔ SpecLE x y := by
  refine ⟨?_, fun h ↦ h.map continuous_old⟩
  intro h
  refine specLE_iff_forall_isOpen.mpr fun U hu hx ↦ ?_
  have he := specLE_iff_forall_isOpen.mp h _ (open_old hu)
    (Or.inr (mem_image_of_mem _ hx))
  simpa using he

instance [T0Space X] : T0Space (Cap X) := by
  apply (t0Space_iff_or_notMem_closure _).mpr
  intro z w hne
  apply or_iff_not_imp_left.mpr
  intro h h'
  apply hne
  have he : SpecLE z w := not_not.mp h
  cases z with
  | peak => exact (maximal he).symm
  | old x =>
    cases w with
    | peak => exact maximal h'
    | old y => exact congrArg old ((old_old.mp he).antisymm (old_old.mp h'))

theorem lub {D : Set X} {x : X} (h : IsSpecLUB D x) :
    IsSpecLUB (old '' D) (old x) := by
  constructor
  · rintro _ ⟨y, hy, rfl⟩
    exact old_old.mpr (h.1 y hy)
  rintro (y | _) hu
  · exact old_old.mpr (h.2 _ fun _ hz ↦ old_old.mp (hu _ (mem_image_of_mem _ hz)))
  exact greatest _

instance [DSpace X] : DSpace (Cap X) where
  t0 := by
    have : T0Space X := DSpace.t0
    infer_instance
  exists_lub_and_mem_closure D hn hd := by
    by_cases hp : peak ∈ D
    · exact ⟨peak, ⟨fun z _ ↦ greatest z, fun _ hu ↦ hu _ hp⟩, subset_closure hp⟩
    let A := old ⁻¹' D
    have he : old '' A = D := by
      refine le_antisymm (image_preimage_subset _ _) ?_
      rintro (x | _) hx
      · exact ⟨x, hx, rfl⟩
      exact (hp hx).elim
    have hdir : DirectedOn SpecLE A := by
      intro x hx y hy
      obtain ⟨z, hz, hxz, hyz⟩ := hd (old x) hx (old y) hy
      cases z with
      | peak => exact (hp hz).elim
      | old z => exact ⟨z, hz, old_old.mp hxz, old_old.mp hyz⟩
    obtain ⟨x, hs, hc⟩ := DSpace.exists_lub_and_mem_closure A
      (by rw [← he] at hn; obtain ⟨_, ⟨y, hy, rfl⟩⟩ := hn; exact ⟨y, hy⟩) hdir
    rw [← he]
    exact ⟨old x, lub hs, image_closure_subset_closure_image continuous_old
      (mem_image_of_mem _ hc)⟩

instance [DSpace X] [ScottTopologySpace X] : ScottTopologySpace (Cap X) where
  isOpen_iff_isScottOpenSpec U := by
    constructor
    · intro h
      refine ⟨IsOpen.isSaturated h, ?_⟩
      intro D hn hd x hs hx
      have : T0Space (Cap X) := DSpace.t0
      obtain ⟨y, hy, hc⟩ := DSpace.exists_lub_and_mem_closure D hn hd
      obtain rfl := hs.eq hy
      exact (mem_closure_iff.mp hc _ h hx).mono (inter_comm _ _).subset
    intro h
    have ht := isSaturated_iff_forall_specLE.mp h.1
    refine ⟨(ScottTopologySpace.isOpen_iff_isScottOpenSpec _).mpr ?_,
      fun z hz ↦ ht _ hz _ (greatest z)⟩
    refine ⟨isSaturated_iff_forall_specLE.mpr fun x hx y hxy ↦
      ht (old x) hx (old y) (old_old.mpr hxy), ?_⟩
    intro D hn hd x hs hx
    have hdir : DirectedOn SpecLE (old '' D) := by
      rintro _ ⟨y, hy, rfl⟩ _ ⟨z, hz, rfl⟩
      obtain ⟨w, hw, h1, h2⟩ := hd _ hy _ hz
      exact ⟨_, mem_image_of_mem _ hw, old_old.mpr h1, old_old.mpr h2⟩
    obtain ⟨_, ⟨y, hy, rfl⟩, hm⟩ := h.2 _ (hn.image _) hdir _ (lub hs) hx
    exact ⟨y, hy, hm⟩

instance [LocallyCompactSpace X] : LocallyCompactSpace (Cap X) where
  local_compact_nhds z V hv := by
    obtain ⟨U, hu, ho, hz⟩ := mem_nhds_iff.mp hv
    cases z with
    | peak => exact ⟨{peak}, open_peak.mem_nhds (mem_singleton _),
        singleton_subset_iff.mpr (hu hz), isCompact_singleton⟩
    | old x =>
      obtain ⟨K, hK, hi, hs⟩ := exists_compact_between (isCompact_singleton (x := x))
        ho.1 (singleton_subset_iff.mpr hz)
      exact ⟨insert peak (old '' K), mem_of_superset
        ((open_old isOpen_interior).mem_nhds (Or.inr (mem_image_of_mem _ (hi (mem_singleton _)))))
        (insert_subset_insert (image_mono interior_subset)),
        (insert_subset (ho.2 _ hz) (image_subset_iff.mpr hs)).trans hu,
        (hK.image continuous_old).insert _⟩

instance [FrechetUrysohnSpace X] : FrechetUrysohnSpace (Cap X) where
  closure_subset_seqClosure := by
    intro A z hz
    by_cases h : peak ∈ A
    · exact ⟨fun _ ↦ peak, fun _ ↦ h, tendsto_const_nhds.mono_right
        (specLE_iff_specializes.mp (greatest z)).nhds_le_nhds⟩
    cases z with
    | peak =>
      obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hz _ open_peak (mem_singleton _)
      exact (h ((mem_singleton_iff.mp hy) ▸ hy')).elim
    | old x =>
      have hc : x ∈ closure (old ⁻¹' A) := by
        apply mem_closure_iff.mpr
        intro U hu hx
        obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp hz _ (open_old hu)
          (Or.inr (mem_image_of_mem _ hx))
        obtain ⟨w, hw, rfl⟩ := Or.resolve_left hy (fun e ↦ h (e ▸ hy'))
        exact ⟨w, hw, hy'⟩
      obtain ⟨r, hr, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hc
      exact ⟨old ∘ r, hr, continuous_old.continuousAt.tendsto.comp ht⟩

end Cap

end TopologyByExample.WAnchors
