/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ClopenTransversalSeed
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar

/-!
# Unthinned upper seed over a copy of Baire space

Remove the entire fibres over countably many dense nonjump coordinates
of the completed rows. The remaining base is a copy of Baire space.
The upper points over all boundary coordinates remain, and a continuous
section avoids the marked boundary ports.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.ConnectedUpper

open Conj5ThinSeed ClopenTransversalSeed

/-- A countable dense deletion of horizontal coordinates sparing all jumps. -/
structure Plan where
  /-- The coordinates whose whole fibres are removed. -/
  E : Set Horizontal
  /-- Countability of the horizontal deletion. -/
  countable : E.Countable
  /-- The removed coordinates are dense. -/
  dense : Dense E
  /-- All jump coordinates survive. -/
  spare : ∀ j, data.coordinate j ∉ E

/-- Countable dense deletions avoiding every jump exist. -/
theorem exists_plan : Nonempty Plan := by
  obtain ⟨E, hs, hc, hd⟩ :=
    (data.dense_genericCoordinates countable_empty).exists_countable_dense_subset
  exact ⟨⟨E, hc, hd, fun j h ↦ hs h (.inl (mem_range_self j))⟩⟩

namespace Plan

variable (p : Plan)

/-- The remaining base. -/
abbrev Base := ↥(p.Eᶜ)

/-- The full unthinned seed restricted to the remaining base. -/
abbrev Block := ↥(carrier \ Prod.fst ⁻¹' p.E)

/-- The projection. -/
def project (x : p.Block) : p.Base := ⟨x.val.1, x.property.2⟩

lemma continuous_project : Continuous p.project :=
  (continuous_fst.comp continuous_subtypeVal).subtype_mk _

/-- Boundary marks of the unthinned seed. -/
def mark (k : ℕ) : p.Block :=
  ⟨data.port (0, k), .inl ⟨k, rfl⟩, p.spare (0, k)⟩

lemma injective_labels : Injective (p.project ∘ p.mark) :=
  fun _ _ he ↦ congrArg Prod.snd (data.coordinate_injective (congrArg Subtype.val he))

lemma dense_labels : DenseRange (p.project ∘ p.mark) := by
  apply IsInducing.subtypeVal.dense_iff.mpr
  rw [← range_comp]
  exact fun x ↦ data.dense_coordinate 0 x.val

lemma dense_base : Dense p.Eᶜ :=
  (data.dense_coordinate 0).mono (by rintro _ ⟨k, rfl⟩; exact p.spare (0, k))

instance : Nonempty p.Base := ⟨p.project (p.mark 0)⟩

instance : PolishSpace p.Base := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact p.countable.isGδ_compl.polishSpace

instance : ZeroDimensionalSpace p.Base := by
  have : ZeroDimensionalSpace Horizontal :=
    (Homeomorph.zeroDimensionalSpace_iff cantorSetHomeomorphNatToBool).mpr inferInstance
  exact zeroDimensionalSpace_of_isInducing IsInducing.subtypeVal

instance : NowhereLocallyCompactSpace p.Base where
  out K hk := by
    apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨U, hu, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
    have hx' : x.val ∈ U := by
      change x ∈ Subtype.val ⁻¹' U
      rwa [he]
    obtain ⟨z, hz, hzu⟩ := p.dense.exists_mem_open hu ⟨x.val, hx'⟩
    have hsub : U ∩ p.Eᶜ ⊆ Subtype.val '' K := by
      rintro w ⟨hw, hwe⟩
      refine ⟨⟨w, hwe⟩, interior_subset ?_, rfl⟩
      rw [← he]
      exact hw
    have hmem := closure_minimal hsub (hk.image continuous_subtypeVal).isClosed
      (hu.inter_closure ⟨hzu, p.dense_base z⟩)
    obtain ⟨w, -, rfl⟩ := hmem
    exact w.property hz

/-- The unthinned seed has Baire space as its remaining horizontal base. -/
theorem baire : Nonempty (p.Base ≃ₜ (ℕ → ℕ)) :=
  PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

instance : PolishSpace p.Block := by
  have : PolishSpace Horizontal := isClosed_cantorSet.polishSpace
  exact (isGδ_carrier.inter (p.countable.isGδ_compl.preimage continuous_fst)).polishSpace

instance : TotallyDisconnectedSpace p.Block :=
  totallyDisconnectedSpace_subtype_iff.mpr
    (fun S hS ↦ data.isTotallyDisconnected_strip S (hS.trans
      (sdiff_subset.trans carrier_subset_strip)))

lemma marks_eq : range p.mark = (Subtype.val : p.Block → Ambient) ⁻¹' data.ports 0 := by
  ext x
  exact ⟨by rintro ⟨k, rfl⟩; exact ⟨k, rfl⟩, by rintro ⟨k, hk⟩; exact ⟨k, Subtype.ext hk⟩⟩

lemma closed_marks : IsClosed (range p.mark) := by
  have he : range p.mark = (Subtype.val : p.Block → Ambient) ⁻¹' data.row 0 := by
    rw [marks_eq]
    ext x
    refine ⟨?_, fun h ↦ x.property.1.resolve_right fun ht ↦ (not_lt_of_ge h.2) ht.2⟩
    rintro ⟨k, hk⟩
    change x.val ∈ data.row 0
    rw [← hk]
    exact data.port_mem_row (0, k)
  rw [he]
  exact (data.compact_band 0).isClosed.preimage continuous_subtypeVal

lemma discrete_marks : IsDiscrete (range p.mark) := by
  rw [marks_eq]
  exact (data.isDiscrete_ports 0).preimage continuous_subtypeVal.continuousOn Subtype.val_injective

/-- A continuous section of the projection avoiding every mark. -/
def lift (x : p.Base) : p.Block :=
  ⟨(x.val, sectionHeight x.val), .inr (section_mem_upper _), x.property⟩

lemma continuous_lift : Continuous p.lift :=
  (continuous_subtypeVal.prodMk (continuous_sectionHeight.comp continuous_subtypeVal)).subtype_mk _

lemma right_inverse : RightInverse p.lift p.project := fun _ ↦ rfl

lemma lift_avoids (x : p.Base) : p.lift x ∉ range p.mark := by
  rintro ⟨k, h⟩
  have he := congrArg Subtype.val h
  apply section_notMem_row x.val 0
  rw [← show data.port (0, k) = (x.val, sectionHeight x.val) from he]
  exact data.port_mem_row (0, k)

lemma mark_fibre_nontrivial (k : ℕ) :
    (p.project ⁻¹' {p.project (p.mark k)}).Nontrivial :=
  ⟨_, p.right_inverse (p.project (p.mark k)), _, rfl,
    fun h ↦ p.lift_avoids _ ⟨k, h.symm⟩⟩

end Plan

end TopologyByExample.ConnectedUpper
