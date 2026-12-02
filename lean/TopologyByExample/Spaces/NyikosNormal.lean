/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenEnvelopes
public import TopologyByExample.Spaces.NyikosCovering

/-!
# Normality of the Nyikos space and its finite-height strips

The fixed Z records contain every countable closed set in a countable clopen
set. The W records give the same property within every finite-height strip.
The upper-right closure property prevents disjoint closed sets from both being
uncountable, so these envelopes prove normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- The globally preserved Z record is clopen. -/
theorem isClopen_z (a : OmegaOne) :
    IsClopen (show Set (BlockSpace E G) from (stageFamily E G a).record zIndex |>.carrier) := by
  have hv := global_record_valid E G a zIndex
  refine ⟨?_, hv.isOpen⟩
  have hc := hv.closed
  rw [(stageFamily_good E G a).z_cut] at hc
  exact hc

/-- Every countable closed set is captured by its scheduled Z record. -/
theorem countableClopenEnvelopes : HasCountableClopenEnvelopes (BlockSpace E G) := by
  intro F hF hc
  obtain ⟨a, ha, he⟩ := exists_scheduled E F hc
  have hs : IsClosed ((stageFamily E G a).point ⁻¹' scheduled E a ha) := by
    rw [he]
    exact hF.preimage (isOpenEmbedding_stageInclusion E G a).continuous
  refine ⟨(stageFamily E G a).record zIndex |>.carrier, isClopen_z E G a,
    Record.countable _, ?_⟩
  exact he ▸ (stageFamily_selected E G a).closed_cover ha hs

/-- Two disjoint closed sets in the full space have a countable member. -/
theorem countable_or_countable_of_disjoint_closed {A B : Set (BlockSpace E G)}
    (hA : IsClosed A) (hB : IsClosed B) (hd : Disjoint A B) :
    A.Countable ∨ B.Countable := by
  by_contra hn
  push Not at hn
  obtain ⟨a, j, ha⟩ := uncountable_closure E G A hn.1
  obtain ⟨b, k, hb⟩ := uncountable_closure E G B hn.2
  let x := rowPoint E G (max j k) (max (blockCoordinate a 0) (blockCoordinate b 0))
  have hxA : x ∈ closure A := ha ⟨by
    rw [physicalEquiv_rowPoint]; exact le_max_left _ _, by
    rw [rowPoint_height]; exact le_max_left _ _⟩
  have hxB : x ∈ closure B := hb ⟨by
    rw [physicalEquiv_rowPoint]; exact le_max_right _ _, by
    rw [rowPoint_height]; exact le_max_right _ _⟩
  rw [hA.closure_eq] at hxA
  rw [hB.closure_eq] at hxB
  exact disjoint_left.1 hd hxA hxB

instance : NormalSpace (BlockSpace E G) :=
  normalSpace_of_countable_clopen_envelopes (countableClopenEnvelopes E G)
    (fun _ _ ↦ countable_or_countable_of_disjoint_closed E G)

/-- The open subspace below a finite vertical height. -/
def HeightSpace (k : ℕ) := {x : BlockSpace E G // x.2.2 < k}

instance (k : ℕ) : TopologicalSpace (HeightSpace E G k) := inferInstanceAs
  (TopologicalSpace {x : BlockSpace E G // x.2.2 < k})

instance (k : ℕ) : T2Space (HeightSpace E G k) := inferInstanceAs
  (T2Space {x : BlockSpace E G // x.2.2 < k})

instance (k : ℕ) : ZeroDimensionalSpace (HeightSpace E G k) :=
  zeroDimensionalSpace_of_isInducing
    (show IsEmbedding (Subtype.val : HeightSpace E G k → BlockSpace E G) from
      IsEmbedding.subtypeVal).isInducing

instance (k : ℕ) : LocallyCompactSpace (HeightSpace E G k) :=
  (isOpen_global_height_lt E G k).isOpenEmbedding_subtypeVal.locallyCompactSpace

/-- Both the Z and the W record supply countable clopen envelopes in a strip. -/
theorem height_countableClopenEnvelopes (k : ℕ) :
    HasCountableClopenEnvelopes (HeightSpace E G k) := by
  intro F hF hc
  let A : Set (BlockSpace E G) := Subtype.val '' F
  obtain ⟨a, ha, he⟩ := exists_scheduled E A (hc.image Subtype.val)
  have hheight : scheduled E a ha ⊆ {x | x.2.2 < k} := by
    rw [he]
    rintro _ ⟨x, _, rfl⟩
    exact x.property
  have hclosed : IsClosed ((fun x : {x : (stageFamily E G a).Space | x.val.2.2 < k} ↦
      x.val.val) ⁻¹' scheduled E a ha) := by
    let f : {x : (stageFamily E G a).Space | x.val.2.2 < k} → HeightSpace E G k :=
      fun x ↦ ⟨stageInclusion E G a x.val, x.property⟩
    have hf : Continuous f := ((isOpenEmbedding_stageInclusion E G a).continuous.comp
      continuous_subtypeVal).subtype_mk _
    have hp : f ⁻¹' F = (fun x : {x : (stageFamily E G a).Space | x.val.2.2 < k} ↦
        x.val.val) ⁻¹' A := by
      ext x
      change f x ∈ F ↔ (f x).val ∈ Subtype.val '' F
      exact (Subtype.val_injective.mem_set_image).symm
    rw [he, ← hp]
    exact hF.preimage hf
  have hz : ∀ (r : Record), r.carrier.Countable →
      IsClopen ((Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹' r.carrier) →
      A ⊆ r.carrier → ∃ Z : Set (HeightSpace E G k),
        IsClopen Z ∧ Z.Countable ∧ F ⊆ Z := by
    intro r hr hro hAr
    refine ⟨Subtype.val ⁻¹' r.carrier, hro, hr.preimage Subtype.val_injective, ?_⟩
    exact fun x hx ↦ hAr ⟨x, hx, rfl⟩
  rcases (stageFamily_selected E G a).relative_cover ha k hheight hclosed with h | h
  · apply hz ((stageFamily E G a).record zIndex) (Record.countable _)
      ((isClopen_z E G a).preimage continuous_subtypeVal)
    exact he ▸ h
  · apply hz ((stageFamily E G a).record (wIndex k)) (Record.countable _)
    · have hv := global_record_valid E G a (wIndex k)
      refine ⟨?_, hv.isOpen.preimage continuous_subtypeVal⟩
      rw [← isOpen_compl_iff]
      have ho : IsOpen {x : BlockSpace E G | x.2.2 < k ∧
          x ∉ ((stageFamily E G a).record (wIndex k)).carrier} := by
        have hc := hv.closed
        rw [(stageFamily_good E G a).w_cut k] at hc
        exact hc
      convert ho.preimage (continuous_subtypeVal (p := fun x : BlockSpace E G ↦ x.2.2 < k))
        using 1
      ext x
      exact ⟨fun hx ↦ ⟨x.property, hx⟩, fun hx ↦ hx.2⟩
    · exact he ▸ h

/-- Two disjoint relatively closed sets in a finite-height strip have a countable member. -/
theorem height_countable_or_countable_of_disjoint_closed (k : ℕ)
    {A B : Set (HeightSpace E G k)} (hA : IsClosed A) (hB : IsClosed B)
    (hd : Disjoint A B) : A.Countable ∨ B.Countable := by
  have rect {S : Set (HeightSpace E G k)} (hS : ¬ S.Countable) :
      ∃ a : OmegaOne, ∃ j < k,
        {x : BlockSpace E G | blockCoordinate a 0 ≤ (physicalEquiv x).1 ∧ j ≤ x.2.2} ⊆
          closure (Subtype.val '' S) := by
    have hi : ¬ (Subtype.val '' S).Countable := fun h ↦
      hS (countable_of_injective_of_countable_image Subtype.val_injective.injOn h)
    obtain ⟨j, hj⟩ := exists_uncountable_row E G (Subtype.val '' S) hi
    have hne : {x : BlockSpace E G | x ∈ Subtype.val '' S ∧ x.2.2 = j}.Nonempty :=
      Set.ne_empty_iff_nonempty.1 (fun he ↦ hj (he ▸ countable_empty))
    obtain ⟨x, ⟨y, hy, rfl⟩, hxy⟩ := hne
    obtain ⟨a, _, ha⟩ := uncountable_row_closure E G
      {x | x ∈ Subtype.val '' S ∧ x.2.2 = j} j (fun _ hx ↦ hx.2) hj
    exact ⟨a, j, hxy ▸ y.property, ha.trans (closure_mono (fun _ hx ↦ hx.1))⟩
  by_contra hn
  push Not at hn
  obtain ⟨a, j, hj, ha⟩ := rect hn.1
  obtain ⟨b, l, hl, hb⟩ := rect hn.2
  let x : HeightSpace E G k := ⟨rowPoint E G (max j l)
    (max (blockCoordinate a 0) (blockCoordinate b 0)), by
      rw [rowPoint_height]; exact max_lt hj hl⟩
  have hi : IsEmbedding (Subtype.val : HeightSpace E G k → BlockSpace E G) :=
    IsEmbedding.subtypeVal
  have hxA : x ∈ closure A := by
    have he : closure A = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        closure (Subtype.val '' A) := hi.closure_eq_preimage_closure_image A
    rw [he]
    apply ha
    exact ⟨by rw [physicalEquiv_rowPoint]; exact le_max_left _ _, by
      rw [rowPoint_height]; exact le_max_left _ _⟩
  have hxB : x ∈ closure B := by
    have he : closure B = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        closure (Subtype.val '' B) := hi.closure_eq_preimage_closure_image B
    rw [he]
    apply hb
    exact ⟨by rw [physicalEquiv_rowPoint]; exact le_max_right _ _, by
      rw [rowPoint_height]; exact le_max_right _ _⟩
  rw [hA.closure_eq] at hxA
  rw [hB.closure_eq] at hxB
  exact disjoint_left.1 hd hxA hxB

instance (k : ℕ) : NormalSpace (HeightSpace E G k) :=
  normalSpace_of_countable_clopen_envelopes (height_countableClopenEnvelopes E G k)
    (fun _ _ ↦ height_countable_or_countable_of_disjoint_closed E G k)

end TopologyByExample.NyikosDowker
