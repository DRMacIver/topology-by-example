/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaRigidity.Derived
public import TopologyByExample.Spaces.WideDiscreteBounds
public import TopologyByExample.Cardinals.Basic
import all TopologyByExample.Theorems.CantorBendixsonRank
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaThreeSmall

/-!
# Lifting below the bounding number

At a point x of a fibre, puncture the non-isolated part of the
fibre at x. If this subspace has Lindelöf degree less than 𝔟, the
image and fibre tests suffice for all α-properties except α₁.₅.
A common eventual bound trims each input row by a finite set, so that
the remaining points outside the fibre have closure meeting the fibre
only at the prescribed point. This reduces to the singleton-fibre case.

Compact fibres below this bound always have α₁, eliminating the fibre
test altogether.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha

open CardinalCharacteristics Cardinals

universe u

variable {X : Type u} [TopologicalSpace X] [T2Space X] {x : X} {F : Set X}
    {s : ℕ → Set X} {k : Kind}

/-- If the non-isolated part of F, punctured at x, has Lindelöf
degree less than 𝔟, almost amalgamate the rows so the result meets
some neighbourhood of each other point of F only finitely. -/
theorem Rows.thin_near (hs : Rows x s)
    (hsmall : lindelofDegree ↥((F ∩ cbDerivedSet univ) \ {x}) <
      Cardinal.lift.{u} boundingNumber) :
    ∃ A ⊆ ⋃ n, s n, (∀ n, (s n \ A).Finite) ∧
      ∀ z ∈ F, z ≠ x → ∃ U : Set X, IsOpen U ∧ z ∈ U ∧ (A ∩ U).Finite := by
  let D := (F ∩ cbDerivedSet univ) \ {x}
  choose U V ho hv hu hx hd using fun z : D ↦ t2_separation
    (show z.val ≠ x from z.property.2)
  let W (z : D) := (Subtype.val : D → X) ⁻¹' U z
  have hw : ⋃ z, W z = univ := eq_univ_of_forall fun z ↦ mem_iUnion.mpr ⟨z, hu z⟩
  obtain ⟨B, hb, hB⟩ := exists_indexed_subcover_of_lindelofDegree_le
    le_rfl (fun z ↦ (ho z).preimage continuous_subtypeVal) hw
  have hb' : #B < Cardinal.lift.{u} boundingNumber := (Cardinal.lift_le.mp hb).trans_lt hsmall
  have : _root_.Small.{0} B := small_of_lift_mk_le_lift (c := boundingNumber)
    (by rw [Cardinal.lift_uzero]; exact hb'.le)
  have hD : #(Shrink.{0} B) < boundingNumber := by
    apply Cardinal.lift_lt.{0, u}.mp
    rwa [Cardinal.lift_mk_shrink'']
  let e := (equivShrink.{0} B).symm
  have hf (z : D) (n : ℕ) : (s n ∩ U z).Finite :=
    ((hs n).2.2 _ ((hv z).mem_nhds (hx z))).subset
      (fun _ h ↦ ⟨h.1, disjoint_left.mp (hd z) h.2⟩)
  obtain ⟨A, ha, hc, hA⟩ := WideDiscrete.thin (s := s) (fun n ↦ (hs n).1)
    (fun i ↦ (U (e i).val)ᶜ)
    (fun i n ↦ by simpa only [Set.sdiff_compl] using hf (e i).val n) hD
  refine ⟨A, ha, hc, fun z hz hne ↦ ?_⟩
  by_cases h : z ∈ cbDerivedSet (univ : Set X)
  · let d : D := ⟨z, ⟨hz, h⟩, hne⟩
    obtain ⟨w, hw, hzw⟩ := mem_iUnion₂.mp (hB.symm ▸ mem_univ d : d ∈ ⋃ i ∈ B, W i)
    refine ⟨U w, ho w, hzw, ?_⟩
    simpa only [Set.sdiff_compl, Equiv.apply_symm_apply] using hA (e.symm ⟨w, hw⟩)
  exact ⟨{z}, not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mp h, mem_singleton _,
    (finite_singleton z).inter_of_right A⟩

/-- A compact subspace has α₁ when all punctures of its intersection
with the first derivative have Lindelöf degree less than 𝔟. -/
theorem one_of_compact_punctures (hc : IsCompact F)
    (hsmall : ∀ x ∈ F, lindelofDegree ↥((F ∩ cbDerivedSet univ) \ {x}) <
      Cardinal.lift.{u} boundingNumber) :
    Space .one F := by
  constructor
  intro y t ht _
  let r (n) := Subtype.val '' t n
  have hr : Rows y.val r := fun n ↦ ⟨(ht n).1.image _, (ht n).2.1.image
    Subtype.val_injective.injOn, (ht n).2.2.map continuous_subtypeVal⟩
  obtain ⟨A, ha, hf, hu⟩ := hr.thin_near (hsmall y.val y.property)
  have hsub : A ⊆ F := ha.trans (iUnion_subset fun _ ↦ image_subset_iff.mpr fun z _ ↦ z.property)
  have hw : WayBelowOpen F univ := by
    refine ⟨subset_univ _, fun U hU hh ↦ ?_⟩
    simp_rw [sUnion_eq_biUnion] at hh ⊢
    exact hc.elim_finite_subcover_image hU ((subset_univ F).trans hh)
  have hconv : Converges y.val A := by
    apply converges_of_locally_finite hsub hw
    exact fun z hz ↦ hu z.val (hc.isClosed.closure_subset z.property) hz
  let B := (Subtype.val : F → X) ⁻¹' A
  have hB : B ⊆ ⋃ n, t n := by
    intro z hz
    obtain ⟨n, w, hw, he⟩ := mem_iUnion.mp (ha hz)
    exact mem_iUnion.mpr ⟨n, (show w = z from Subtype.ext he) ▸ hw⟩
  have hfin (n) : (t n \ B).Finite :=
    ((hf n).preimage Subtype.val_injective.injOn).subset fun z hz ↦
      ⟨mem_image_of_mem _ hz.1, hz.2⟩
  exact ⟨B, hB, (countable_iUnion fun n ↦ (ht n).1).mono hB,
    fun h ↦ (ht 0).2.1 (.of_sdiff (hfin 0) h), hconv.trace IsEmbedding.subtypeVal,
    hfin⟩

variable {Y : Type*} [TopologicalSpace Y] {f : X → Y}

/-- A small fibre can be handled by its internal selection property and
the property of the image point. Only globally non-isolated points count
toward the bound. -/
theorem Selects.lift_puncture (h : Selects k (f x)) (hk : k ≠ .half)
    (hf : Continuous f) (hc : IsClosedMap f)
    (hsmall : lindelofDegree ↥(((f ⁻¹' {f x}) ∩ cbDerivedSet univ) \ {x}) <
      Cardinal.lift.{u} boundingNumber)
    (hF : Selects k (⟨x, rfl⟩ : f ⁻¹' {f x})) : Selects k x := by
  apply Selects.of_almost_support
  intro s hs
  let F := f ⁻¹' {f x}
  obtain ⟨A, _, ha, hA⟩ := hs.thin_near hsmall
  let B := insert x (A \ F)
  let C := closure B
  have hx : x ∈ C := subset_closure (mem_insert _ _)
  have he : ∀ z ∈ C, f z = f x → z = x := by
    intro z hz hzF
    by_contra hn
    obtain ⟨U, ho, hu, hfin⟩ := hA z hzF hn
    have hbu : (B ∩ U).Finite := (hfin.insert x).subset fun _ h' ↦
      h'.1.imp id (fun h'' ↦ ⟨h''.1, h'.2⟩)
    have hm : z ∈ B ∩ U := hbu.isClosed.closure_subset (ho.closure_inter ⟨hz, hu⟩)
    exact (hm.1.resolve_left hn).2 hzF
  let g : C → Y := f ∘ Subtype.val
  have hC : Selects k (⟨x, hx⟩ : C) := Selects.lift_singleton (f := g) h hk
    (hf.comp continuous_subtypeVal) (hc.comp isClosed_closure.isClosedMap_subtypeVal)
    (fun z hz ↦ Subtype.ext (he z.val z.property hz))
  let D := C ∪ F
  have hd : x ∈ D := .inl hx
  have hsD : Selects k (⟨x, hd⟩ : D) := by
    let P := (Subtype.val : D → X) ⁻¹' C
    let Q := (Subtype.val : D → X) ⁻¹' F
    have hp : (⟨x, hd⟩ : D) ∈ P := hx
    have hq : (⟨x, hd⟩ : D) ∈ Q := rfl
    have he' : P ∪ Q = univ := eq_univ_of_forall fun z ↦ z.property
    have ib (S : Set X) :
        IsEmbedding (fun z : (Subtype.val : D → X) ⁻¹' S ↦ (⟨z.val.val, z.property⟩ : S)) := by
      apply IsEmbedding.subtypeVal.of_comp_iff.mp
      change IsEmbedding ((Subtype.val : D → X) ∘
        (Subtype.val : (Subtype.val : D → X) ⁻¹' S → D))
      exact IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
    exact Selects.of_pair (hp := hp) (hq := hq) (hC.of_embedding (ib C) rfl)
      (hF.of_embedding (ib F) rfl) (by rw [he']; exact univ_mem)
  refine ⟨D, hd, hsD, fun n ↦ (ha n).subset fun z hz ↦ ⟨hz.1, fun h' ↦ hz.2 ?_⟩⟩
  by_cases hm : z ∈ F
  · exact .inr hm
  exact .inl (subset_closure (.inr ⟨h', hm⟩))

end TopologyByExample.Alpha
