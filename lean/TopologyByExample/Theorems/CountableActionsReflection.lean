/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Compact-open topology on actions on a single coordinate

Extending a homeomorphism by the identity on a second factor is continuous
without any separation condition. A finite cover by rectangles gives one
compact-open test for each subset of the finite index set. The compacta for
these tests come from deleting all the rectangles with undesired indices
in the fixed coordinate before projecting.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomeoGroups.ProductAction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Extension by the identity in the first coordinate is continuous for the
compact-open topologies. No separation hypothesis is required. -/
theorem continuous_extend (X Y : Type*) [TopologicalSpace X] [TopologicalSpace Y] :
    let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
    let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
    Continuous (fun g : Y ≃ₜ Y ↦ (Homeomorph.refl X).prodCongr g) := by
  classical
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  let E (g : Y ≃ₜ Y) := (Homeomorph.refl X).prodCongr g
  rw [continuous_induced_rng, ContinuousMap.continuous_compactOpen]
  intro K hK U hu
  change IsOpen {g : Y ≃ₜ Y | MapsTo (E g) K U}
  apply isOpen_iff_mem_nhds.mpr
  intro g hg
  have boxes (p : K) : ∃ A : Set X, ∃ B : Set Y,
      IsOpen A ∧ IsOpen B ∧ p.val.1 ∈ A ∧ g p.val.2 ∈ B ∧ A ×ˢ B ⊆ U :=
    isOpen_prod_iff.mp hu _ _ (hg p.property)
  choose A B ha hb hx hy hsub using boxes
  obtain ⟨s, hs⟩ := hK.elim_finite_subcover (fun i ↦ A i ×ˢ (g ⁻¹' B i))
    (fun i ↦ (ha i).prod ((hb i).preimage g.continuous))
    (fun p hp ↦ mem_iUnion.mpr ⟨⟨p, hp⟩, hx _, hy _⟩)
  let C (J : Set s) :=
    Prod.snd '' (K ∩ (Prod.fst ⁻¹' (⋃ i : s, ⋃ _ : i ∉ J, A i.val)ᶜ))
  let V (J : Set s) := ⋃ i : s, ⋃ _ : i ∈ J, B i.val
  have hc (J : Set s) : IsCompact (C J) := by
    have ho : IsOpen (⋃ i : s, ⋃ _ : i ∉ J, A i.val) :=
      isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ ha i
    exact (hK.inter_right (ho.isClosed_compl.preimage continuous_fst)).image continuous_snd
  have hv (J : Set s) : IsOpen (V J) :=
    isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hb i
  have hm (J : Set s) : MapsTo g (C J) (V J) := by
    rintro _ ⟨p, ⟨hp, hn⟩, rfl⟩
    obtain ⟨i, hi, hk, hl⟩ := mem_iUnion₂.mp (hs hp)
    have hij : (⟨i, hi⟩ : s) ∈ J := by
      by_contra h
      exact hn (mem_iUnion₂.mpr ⟨⟨i, hi⟩, h, hk⟩)
    exact mem_iUnion₂.mpr ⟨⟨i, hi⟩, hij, hl⟩
  have he : ∀ᶠ f : Y ≃ₜ Y in 𝓝 g, ∀ J, MapsTo f (C J) (V J) := by
    refine eventually_all.mpr fun J ↦ ?_
    have ho : IsOpen {f : Y ≃ₜ Y | MapsTo f (C J) (V J)} :=
      (ContinuousMap.isOpen_setOfPred_mapsTo (hc J) (hv J)).preimage continuous_induced_dom
    exact ho.mem_nhds (hm J)
  refine mem_of_superset he (fun f hf p hp ↦ ?_)
  let J : Set s := {i | p.1 ∈ A i.val}
  have hmem : p.2 ∈ C J := by
    refine ⟨p, ⟨hp, ?_⟩, rfl⟩
    intro h
    obtain ⟨i, hi, hin⟩ := mem_iUnion₂.mp h
    exact hi hin
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hf J hmem)
  exact hsub i ⟨hi, hyi⟩

/-- A continuous family acting by the identity on the first coordinate
gives a continuous family on the second coordinate by restriction. -/
theorem continuous_restrict [Nonempty X] {Z : Type*} [TopologicalSpace Z] {f : Z → Y ≃ₜ Y}
    (h : @Continuous _ _ _ (compactOpenHomeoTopology (X × Y))
      (fun z ↦ (Homeomorph.refl X).prodCongr (f z))) :
    @Continuous _ _ _ (compactOpenHomeoTopology Y) f := by
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  obtain ⟨x⟩ := ‹Nonempty X›
  let i : C(Y, X × Y) := ⟨Prod.mk x, continuous_const.prodMk continuous_id⟩
  let p : C(X × Y, Y) := ⟨Prod.snd, continuous_snd⟩
  apply continuous_induced_rng.mpr
  exact (ContinuousMap.continuous_postcomp p).comp
    ((ContinuousMap.continuous_precomp i).comp (continuous_induced_dom.comp h))

/-- The compact-open group property passes to the second factor if the
first is nonempty. -/
theorem right [Nonempty X] [CompactOpenHomeoGroup (X × Y)] : CompactOpenHomeoGroup Y := by
  let : TopologicalSpace (Y ≃ₜ Y) := compactOpenHomeoTopology Y
  let : TopologicalSpace (X × Y ≃ₜ X × Y) := compactOpenHomeoTopology (X × Y)
  have he := continuous_extend X Y
  constructor
  · exact continuous_restrict (X := X)
      (CompactOpenHomeoGroup.continuous_comp.comp (he.prodMap he))
  · exact continuous_restrict (X := X) (CompactOpenHomeoGroup.continuous_symm.comp he)

/-- The compact-open group property passes to the first factor if the
second is nonempty. -/
theorem left [Nonempty Y] [CompactOpenHomeoGroup (X × Y)] : CompactOpenHomeoGroup X := by
  have : CompactOpenHomeoGroup (Y × X) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.prodComm X Y)).mp inferInstance
  exact right (X := Y)

/-- Splitting off a single coordinate gives reflection from every nonempty power. -/
theorem power {ι : Type*} [Nonempty ι] [CompactOpenHomeoGroup (ι → X)] :
    CompactOpenHomeoGroup X := by
  classical
  rcases isEmpty_or_nonempty X with hempty | hx
  · let : TopologicalSpace (X ≃ₜ X) := compactOpenHomeoTopology X
    have : Subsingleton (X ≃ₜ X) := ⟨fun _ _ ↦ Homeomorph.ext fun x ↦ isEmptyElim x⟩
    exact ⟨continuous_of_const (fun _ _ ↦ Subsingleton.elim _ _),
      continuous_of_const (fun _ _ ↦ Subsingleton.elim _ _)⟩
  obtain ⟨i⟩ := ‹Nonempty ι›
  have : CompactOpenHomeoGroup (X × ({j // j ≠ i} → X)) :=
    (Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.funSplitAt X i)).mp inferInstance
  exact left (Y := {j // j ≠ i} → X)

end TopologyByExample.HomeoGroups.ProductAction
