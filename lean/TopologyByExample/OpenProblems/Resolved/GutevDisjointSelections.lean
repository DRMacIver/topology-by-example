/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.Resolved.Opit2Ch57To70

/-!
# Two formulations of the disjoint usco selection problem

Over a metrizable C-space, the graph projection of a lower
semicontinuous compact-valued map with no isolated points in
its fibers has two disjoint open sections. Each can be shrunk
to a compact upper semicontinuous section. Thus the converse
alone is equivalent to the characterization.

The splitting and compact section lemmas come from Evgenii Pavlov's formalisation of
the work of Gutev and Valov.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.GutevSelections

open Solutions.Bula

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem crowded_iff (s : Set Y) :
    QagtPartQ2.IsCrowdedSpace s ↔
      ∀ y ∈ s, ∀ U : Set Y, IsOpen U → y ∈ U → ∃ z ∈ s ∩ U, z ≠ y := by
  constructor
  · intro h y hy U ho hu
    by_contra! hn
    have he : ({⟨y, hy⟩} : Set s) = Subtype.val ⁻¹' U := by
      ext z
      exact ⟨by rintro rfl; exact hu, fun hz ↦ Subtype.ext (hn z.val ⟨z.property, hz⟩)⟩
    exact h _ (he.symm ▸ ho.preimage continuous_subtypeVal)
  · intro h y ho
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp ho
    obtain ⟨z, ⟨hz, hz'⟩, hn⟩ := h y y.property U hu
      (show y ∈ Subtype.val ⁻¹' U from he.ge (mem_singleton y))
    exact hn (congrArg Subtype.val (mem_singleton_iff.mp
      (show (⟨z, hz⟩ : s) ∈ ({y} : Set s) from he.le hz')))

/-- Metrizable C-spaces admit pairs of disjoint upper semicontinuous
compact-valued selections for lower semicontinuous fields of nonempty
perfect compacta. -/
theorem exists_disjoint_usco [MetrizableSpace X] [MetrizableSpace Y]
    (hc : Opit2Ch57To70.IsCSpace X)
    {F : X → Set Y} (hf : Opit2Ch57To70.IsLscCompactValued F)
    (hp : ∀ x, QagtPartQ2.IsCrowdedSpace (F x)) :
    ∃ A B : X → Set Y, Opit2Ch57To70.IsUscCompactValued A ∧
      Opit2Ch57To70.IsUscCompactValued B ∧
      ∀ x, A x ⊆ F x ∧ B x ⊆ F x ∧ Disjoint (A x) (B x) := by
  classical
  let _ := metrizableSpaceMetric X
  let _ := metrizableSpaceMetric Y
  let G := {p : X × Y | p.2 ∈ F p.1}
  let p : G → X := Prod.fst ∘ Subtype.val
  let q : G → Y := Prod.snd ∘ Subtype.val
  have hq : Continuous q := continuous_snd.comp continuous_subtypeVal
  have hs : p '' univ = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨y, hy⟩ := (hf.1 x).2
    exact ⟨⟨(x, y), hy⟩, mem_univ _, rfl⟩
  have hk (x : X) : IsCompact (p ⁻¹' {x}) := by
    rw [IsInducing.subtypeVal.isCompact_iff]
    have he : Subtype.val '' (p ⁻¹' {x}) = Prod.mk x '' F x := by
      ext z
      constructor
      · rintro ⟨⟨⟨a, b⟩, hb⟩, (rfl : a = x), rfl⟩
        exact ⟨_, hb, rfl⟩
      · rintro ⟨w, hw, rfl⟩
        exact ⟨⟨(x, w), hw⟩, rfl, rfl⟩
    rw [he]
    exact (hf.1 x).1.image (continuous_const.prodMk continuous_id)
  have ho : IsOpenMap p := by
    intro O hO
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hO
    apply isOpen_iff_forall_mem_open.mpr
    rintro _ ⟨z, hz, rfl⟩
    obtain ⟨U, W, hu, hw, hu', hw', hs'⟩ := isOpen_prod_iff.mp hv _ _ hz
    refine ⟨U ∩ {x | (F x ∩ W).Nonempty}, ?_, hu.inter (hf.2 W hw),
      hu', q z, z.property, hw'⟩
    rintro x ⟨hx, y, hy, hy'⟩
    exact ⟨⟨(x, y), hy⟩, hs' ⟨hx, hy'⟩, rfl⟩
  have hfib : CrowdedFibers p := by
    intro z O hO hz
    obtain ⟨V, hv, rfl⟩ := isOpen_induced_iff.mp hO
    let W := (Prod.mk (p z)) ⁻¹' V
    have hw : IsOpen W := hv.preimage (continuous_const.prodMk continuous_id)
    obtain ⟨y, ⟨hy, hmem⟩, hne⟩ :=
      (crowded_iff _).mp (hp (p z)) (q z) z.property W hw hz
    exact ⟨⟨(p z, y), hy⟩, hmem, rfl, fun e ↦ hne (congrArg q e)⟩
  have hcont : Continuous p := continuous_fst.comp continuous_subtypeVal
  obtain ⟨V, hv, hdis⟩ := split_open_onto hc hcont ho hfib isOpen_univ hs
  choose K hmem hu using fun i ↦ compact_section hcont ho hk (hv i).1 (hv i).2.1
  let A (i : Bool) (x : X) := q '' K i x
  have husc (i) : Opit2Ch57To70.IsUscCompactValued (A i) := by
    refine ⟨fun x ↦ ⟨(hmem i x).1.image hq, (hmem i x).2.1.image q⟩, fun W hw ↦ ?_⟩
    simpa only [A, image_subset_iff] using hu i _ (hw.preimage hq)
  have hsub (i x) : A i x ⊆ F x := by
    rintro _ ⟨z, hz, rfl⟩
    have he : p z = x := ((hmem i x).2.2 hz).2
    exact he ▸ z.property
  refine ⟨A false, A true, husc _, husc _, fun x ↦ ⟨hsub _ _, hsub _ _, ?_⟩⟩
  apply disjoint_left.mpr
  rintro _ ⟨a, ha, rfl⟩ ⟨b, hb, he⟩
  have ha' := (hmem false x).2.2 ha
  have hb' := (hmem true x).2.2 hb
  have heq : b = a := Subtype.ext (Prod.ext
    ((show p b = x from hb'.2).trans (show p a = x from ha'.2).symm) he)
  exact disjoint_left.mp hdis (subset_closure ha'.1) (heq ▸ subset_closure hb'.1)

/-- TBE-OP-2089 and TBE-OP-3352 are equivalent. -/
theorem op2089_iff_op3352 :
    QagtPartQ2.GutevDisjointUscoSelectionsImplyCSpace ↔
      Opit2Ch57To70.NorthBayMetrizableCSpaceDisjointUscSelectionCharacterization := by
  constructor
  · intro h X _ hm
    constructor
    · intro hc Y _ _ F hf hp
      exact exists_disjoint_usco hc hf (fun x ↦ (crowded_iff _).mpr (hp x))
    · intro hsel U ho hn
      apply hn
      apply h X hm _ U ho
      intro Y _ hm' F hf hp
      obtain ⟨A, B, ha, hb, hs⟩ := hsel Y hm' F
        ⟨fun x ↦ ⟨(hp x).2.1, (hp x).1⟩, hf⟩ (fun x ↦ (crowded_iff _).mp (hp x).2.2)
      exact ⟨A, B, ha.2, hb.2, fun x ↦ ⟨(ha.1 x).2, (ha.1 x).1, (hs x).1⟩,
        fun x ↦ ⟨(hb.1 x).2, (hb.1 x).1, (hs x).2.1⟩, fun x ↦ (hs x).2.2⟩
  · intro h X _ hm hsel U ho
    apply not_not.mp
    apply (h X hm).mpr _ U ho
    intro Y _ hm' F hf hp
    obtain ⟨A, B, ha, hb, hA, hB, hd⟩ := hsel Y hm' F hf.2
      (fun x ↦ ⟨(hf.1 x).2, (hf.1 x).1, (crowded_iff _).mpr (hp x)⟩)
    exact ⟨A, B, ⟨fun x ↦ ⟨(hA x).2.1, (hA x).1⟩, ha⟩,
      ⟨fun x ↦ ⟨(hB x).2.1, (hB x).1⟩, hb⟩, fun x ↦ ⟨(hA x).2.2, (hB x).2.2, hd x⟩⟩

end TopologyByExample.OpenProblems.Resolved.GutevSelections
