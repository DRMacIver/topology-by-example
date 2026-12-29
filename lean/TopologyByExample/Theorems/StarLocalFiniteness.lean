/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FeebleCompactness
public import TopologyByExample.Theorems.SigmaLocallyFinitePiBase
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Star selections and locally finite families

When each nonempty open set contains the closure of a point, a star selection can
be made to meet every nonempty member of a locally finite family of open sets.
The size of the selection then bounds the number of nonempty members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.StarCover

variable {X ι : Type*} [TopologicalSpace X] {b : ClosureCoverSize}

/-- Refine a neighbourhood so that meeting a prescribed closed set forces
containment in the corresponding open set. -/
private theorem exists_refinement {U K : ι → Set X} (hl : LocallyFinite U)
    (ho : ∀ i, IsOpen (U i)) (hc : ∀ i, IsClosed (K i)) (hs : ∀ i, K i ⊆ U i) (x : X) :
    ∃ W : Set X, IsOpen W ∧ x ∈ W ∧ {i | (U i ∩ W).Nonempty}.Finite ∧
      ∀ i, (K i ∩ W).Nonempty → W ⊆ U i := by
  obtain ⟨V, hv, hf⟩ := hl x
  have aux (i : ι) : ∃ A : Set X, IsOpen A ∧ x ∈ A ∧ ((K i ∩ A).Nonempty → A ⊆ U i) := by
    by_cases hx : x ∈ K i
    · exact ⟨U i, ho i, hs i hx, fun _ ↦ Subset.rfl⟩
    exact ⟨(K i)ᶜ, (hc i).isOpen_compl, hx, fun ⟨_, hy, hy'⟩ ↦ (hy' hy).elim⟩
  choose A ha hxa hsub using aux
  let W := interior V ∩ ⋂ i ∈ {i | (U i ∩ V).Nonempty}, A i
  have hw : W ⊆ V := fun _ h ↦ interior_subset h.1
  refine ⟨W, isOpen_interior.inter (hf.isOpen_biInter fun i _ ↦ ha i),
    ⟨mem_interior_iff_mem_nhds.mpr hv, mem_iInter₂.mpr fun i _ ↦ hxa i⟩,
    hf.subset (fun i ⟨y, hy, hy'⟩ ↦ ⟨y, hy, hw hy'⟩), ?_⟩
  rintro i ⟨y, hy, hy'⟩
  have hi : W ⊆ A i := fun _ h ↦ mem_iInter₂.mp h.2 i ⟨y, hs i hy, hw hy'⟩
  exact hi.trans (hsub i ⟨y, hy, hi hy'⟩)

/-- A star selection bounds a locally finite family of open sets each containing
the closure of some point. -/
theorem FamilyStar.small_univ_of_pointClosure (h : FamilyStar b X)
    {U : ι → Set X} (hl : LocallyFinite U) (ho : ∀ i, IsOpen (U i))
    (hp : ∀ i, ∃ x, closure {x} ⊆ U i) : b.Small (univ : Set ι) := by
  choose p hs using hp
  choose W hw hm hf hr using
    exists_refinement hl ho (fun i ↦ isClosed_closure (s := {p i})) hs
  obtain ⟨s, hsmall, he⟩ := h.elim W hw fun x ↦ ⟨x, hm x⟩
  have heq : (⋃ x ∈ s, {i | (U i ∩ W x).Nonempty}) = univ := by
    refine eq_univ_of_forall fun i ↦ ?_
    obtain ⟨x, hx, z, hz, w, hwx, hwz⟩ := he (p i)
    have hi : W x ⊆ U i := hr x i ⟨p i, subset_closure rfl, hx⟩
    exact mem_iUnion₂.mpr ⟨z, hz, w, hi hwx, hwz⟩
  rw [← heq]
  exact hsmall.biUnion_finite hf

/-- A finite or countable star selection bounds the nonempty terms of every
locally finite open family if each nonempty open set contains a point closure. -/
theorem FamilyStar.small_nonempty (h : FamilyStar b X)
    (hp : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ x, closure {x} ⊆ V)
    {U : ι → Set X} (hl : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) :
    b.Small {i | (U i).Nonempty} := by
  let S := {i | (U i).Nonempty}
  have hl' : LocallyFinite (fun i : S ↦ U i) := hl.comp_injective Subtype.val_injective
  have hs := h.small_univ_of_pointClosure hl' (fun i ↦ ho i)
    (fun i ↦ hp _ (ho i) i.property)
  simpa only [image_univ, Subtype.range_val] using hs.image Subtype.val

private theorem pointClosure_of_quasiRegular (hq : QuasiRegularSpace X)
    (V : Set X) (ho : IsOpen V) (hn : V.Nonempty) : ∃ x, closure {x} ⊆ V := by
  obtain ⟨_, _, ⟨x, hx⟩, hs⟩ := hq V ho hn
  exact ⟨x, (closure_mono (singleton_subset_iff.mpr hx)).trans hs⟩

private theorem pointClosure_of_r0 [R0Space X] (V : Set X) (ho : IsOpen V)
    (hn : V.Nonempty) : ∃ x, closure {x} ⊆ V := by
  obtain ⟨x, hx⟩ := hn
  exact ⟨x, fun _ hy ↦ (specializes_iff_mem_closure.mpr hy).symm.mem_open ho hx⟩

/-- Every quasi-regular star-compact space is feebly compact. -/
theorem StarCompact.feeblyCompact_of_quasiRegular (h : StarCompact X) (hq : QuasiRegularSpace X) :
    FeeblyCompactSpace X :=
  FeeblyCompactSpace.iff_locallyFinite.mpr fun _ ↦
    FamilyStar.small_nonempty (b := .finite) h (pointClosure_of_quasiRegular hq)

/-- Every R₀ star-compact space is feebly compact. -/
theorem StarCompact.feeblyCompact_of_r0 [R0Space X] (h : StarCompact X) :
    FeeblyCompactSpace X :=
  FeeblyCompactSpace.iff_locallyFinite.mpr fun _ ↦
    FamilyStar.small_nonempty (b := .finite) h pointClosure_of_r0

private theorem countablePiWeight (h : StarLindelof X)
    (hp : ∀ V : Set X, IsOpen V → V.Nonempty → ∃ x, closure {x} ⊆ V)
    (hb : SigmaLocallyFinitePiBase X) : CountablePiWeight X := by
  obtain ⟨B, hb, hl⟩ := hb
  refine ⟨⋃ n, B n, hb, countable_iUnion fun n ↦ ?_⟩
  have hc : {b : B n | (b : Set X).Nonempty}.Countable :=
    FamilyStar.small_nonempty (b := .countable) h hp (hl n)
      (fun b ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).1)
  exact countable_univ_iff.mp (hc.mono fun b _ ↦ (hb.1 _ (mem_iUnion.mpr ⟨n, b.property⟩)).2)

/-- A σ-locally finite π-base in a quasi-regular star-Lindelöf space is countable. -/
theorem StarLindelof.countablePiWeight_of_quasiRegular (h : StarLindelof X)
    (hq : QuasiRegularSpace X) (hb : SigmaLocallyFinitePiBase X) : CountablePiWeight X :=
  countablePiWeight h (pointClosure_of_quasiRegular hq) hb

/-- A σ-locally finite π-base in an R₀ star-Lindelöf space is countable. -/
theorem StarLindelof.countablePiWeight_of_r0 [R0Space X] (h : StarLindelof X)
    (hb : SigmaLocallyFinitePiBase X) : CountablePiWeight X :=
  countablePiWeight h pointClosure_of_r0 hb

end TopologyByExample.StarCover
