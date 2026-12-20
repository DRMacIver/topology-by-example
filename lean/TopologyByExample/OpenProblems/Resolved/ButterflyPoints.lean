/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Cardinals.TinyBundle006
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Spaces.StoneCechNaturals

/-!
# Butterfly points and normality after deleting a point

In a normal extremally disconnected T₁ space a puncture fails to be normal exactly
at a butterfly point. Deleting isolated points other than the distinguished point leaves
this criterion unchanged. In particular the criterion for a puncture of βℕ can be
checked in ℕ*.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.ButterflyPoints

variable {X : Type*} [TopologicalSpace X]

/-- A point where the closures of two disjoint sets missing it meet only at that point. -/
def IsButterflyPoint (p : X) : Prop :=
  ∃ A B : Set X, Disjoint A B ∧ p ∉ A ∧ p ∉ B ∧ closure A ∩ closure B = {p}

variable [ExtremallyDisconnected X]

omit [ExtremallyDisconnected X] in
private theorem mem_lifted_closure {p : X} {A : Set X} (ha : p ∉ A)
    (hp : p ∈ closure A) {U : Set {x : X // x ≠ p}}
    (h : Subtype.val ⁻¹' closure A ⊆ U) : p ∈ closure (Subtype.val '' U) := by
  refine closure_mono (fun x hx => ?_) hp
  have hn : x ≠ p := fun he => ha (he ▸ hx)
  exact ⟨⟨x, hn⟩, h (subset_closure hx), rfl⟩

/-- A puncture of a normal extremally disconnected T₁ space is normal precisely at a
point that is not a butterfly point. -/
theorem normal_puncture_iff [T1Space X] [NormalSpace X] (p : X) :
    NormalSpace {x : X // x ≠ p} ↔ ¬ IsButterflyPoint p := by
  let e : {x : X // x ≠ p} → X := Subtype.val
  have he : Continuous e := continuous_subtypeVal
  constructor
  · rintro hn ⟨A, B, -, ha, hb, hi⟩
    have hd : Disjoint (e ⁻¹' closure A) (e ⁻¹' closure B) := by
      refine disjoint_left.2 fun x hx hy => x.property ?_
      exact (show e x ∈ {p} from hi ▸ (show e x ∈ closure A ∩ closure B from ⟨hx, hy⟩))
    obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
      normal_separation (isClosed_closure.preimage he) (isClosed_closure.preimage he) hd
    have eo : IsOpenMap e := (isClosed_singleton (x := p)).isOpen_compl.isOpenMap_subtypeVal
    have dis := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen
      (disjoint_image_of_injective (show Function.Injective e from Subtype.val_injective) huv)
      (eo _ hu) (eo _ hv)
    have hp : p ∈ closure A ∩ closure B := hi.symm ▸ mem_singleton p
    exact disjoint_left.1 dis (mem_lifted_closure ha hp.1 hU) (mem_lifted_closure hb hp.2 hV)
  · intro h
    refine ⟨fun A B ha hb hd => ?_⟩
    have hdis : Disjoint (closure (e '' A)) (closure (e '' B)) := by
      by_contra hno
      obtain ⟨q, hq, hq'⟩ := not_disjoint_iff.1 hno
      have hsub : closure (e '' A) ∩ closure (e '' B) ⊆ {p} := by
        rintro x ⟨hx, hy⟩
        by_contra hx'
        let y : {x : X // x ≠ p} := ⟨x, hx'⟩
        have hyA : y ∈ closure A := closure_subtype.2 hx
        have hyB : y ∈ closure B := closure_subtype.2 hy
        exact disjoint_left.1 hd (ha.closure_subset hyA) (hb.closure_subset hyB)
      have heq : q = p := hsub ⟨hq, hq'⟩
      subst q
      exact h ⟨e '' A, e '' B, disjoint_image_of_injective Subtype.val_injective hd,
        fun ⟨x, _, hx⟩ => x.property hx, fun ⟨x, _, hx⟩ => x.property hx,
        subset_antisymm hsub (singleton_subset_iff.2 ⟨hq, hq'⟩)⟩
    obtain ⟨U, V, hu, hv, hU, hV, huv⟩ :=
      normal_separation isClosed_closure isClosed_closure hdis
    exact ⟨e ⁻¹' U, e ⁻¹' V, hu.preimage he, hv.preimage he,
      fun _ hx => hU (subset_closure (mem_image_of_mem _ hx)),
      fun _ hx => hV (subset_closure (mem_image_of_mem _ hx)), huv.preimage e⟩

omit [ExtremallyDisconnected X] in
private theorem open_off {S : Set X} (hi : ∀ x ∉ S, IsOpen ({x} : Set X))
    {A : Set X} (ha : ∀ x ∈ A, x ∉ S) : IsOpen A :=
  isOpen_iff_mem_nhds.2 fun x hx =>
    Filter.mem_of_superset ((hi x (ha x hx)).mem_nhds (mem_singleton x)) (singleton_subset_iff.2 hx)

private theorem restrict_wing {S : Set X} (hi : ∀ x ∉ S, IsOpen ({x} : Set X))
    {p : S} {A B : Set X} (hb : p.val ∉ B) (h : closure A ∩ closure B = {p.val}) :
    p ∈ closure (Subtype.val ⁻¹' A) := by
  have hp : p.val ∈ closure A ∩ closure B := h.symm ▸ mem_singleton _
  have hd : Disjoint (closure (A \ S)) B := by
    refine disjoint_left.2 fun x hx hy => hb ?_
    have heq : x = p.val := by
      rw [← mem_singleton_iff, ← h]
      exact ⟨closure_mono sdiff_subset hx, subset_closure hy⟩
    exact heq ▸ hy
  have ho : IsOpen (A \ S) := open_off hi fun _ hx => hx.2
  have hn := hd.closure_right (ExtremallyDisconnected.open_closure _ ho)
  have hcov : p.val ∈ closure (A ∩ S) ∪ closure (A \ S) := by
    rw [← closure_union, inter_union_sdiff]
    exact hp.1
  rw [closure_subtype, image_preimage_eq_inter_range, Subtype.range_coe]
  exact hcov.resolve_right fun hx => disjoint_left.1 hn hx hp.2

/-- Butterfly points are preserved in either direction when passing to a subspace
whose complement consists of isolated points. -/
theorem butterfly_subspace_iff {S : Set X} (hi : ∀ x ∉ S, IsOpen ({x} : Set X)) (p : S) :
    IsButterflyPoint p ↔ IsButterflyPoint p.val := by
  let e : S → X := Subtype.val
  have hei : Function.Injective e := Subtype.val_injective
  constructor
  · rintro ⟨A, B, hd, ha, hb, h⟩
    have hs : IsClosed S := isOpen_compl_iff.1 (open_off hi fun _ hx => hx)
    have hcl : ∀ C : Set S, closure (e '' C) = e '' closure C :=
      hs.isClosedMap_subtypeVal.closure_image_eq_of_continuous continuous_subtypeVal
    refine ⟨e '' A, e '' B, disjoint_image_of_injective hei hd,
      fun ⟨x, hx, he⟩ => ha ((show x = p from hei he) ▸ hx),
      fun ⟨x, hx, he⟩ => hb ((show x = p from hei he) ▸ hx), ?_⟩
    rw [hcl, hcl, ← image_inter hei, h, image_singleton]
  · rintro ⟨A, B, hd, ha, hb, h⟩
    refine ⟨e ⁻¹' A, e ⁻¹' B, hd.preimage e, ha, hb, subset_antisymm ?_
      (singleton_subset_iff.2 ⟨restrict_wing hi hb h,
        restrict_wing hi ha ((inter_comm _ _).trans h)⟩)⟩
    rintro x ⟨hx, hy⟩
    apply Subtype.ext
    rw [← mem_singleton_iff, ← h]
    exact ⟨closure_mono (image_preimage_subset _ _) (closure_subtype.1 hx),
      closure_mono (image_preimage_subset _ _) (closure_subtype.1 hy)⟩

open BetaNatAndUltrafilters

/-- TBE-OP-1732 is the negation of TBE-OP-0136. -/
theorem existsNonButterflyPoint_iff_not_puncturedBetaNatAlwaysNonNormal :
    ExistsNonButterflyPointBetaNatRemainder ↔ ¬ PuncturedBetaNatAlwaysNonNormal := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  let S := {q : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter q}
  have hi (q : Ultrafilter ℕ) (hq : q ∉ S) : IsOpen ({q} : Set (Ultrafilter ℕ)) := by
    obtain ⟨n, rfl⟩ := q.le_cofinite_or_eq_pure.resolve_left hq
    exact Cardinals.Standard.isOpen_singleton_pure ℕ n
  change (∃ p : S, ¬ IsButterflyPoint p) ↔ ¬ (∀ p : S, ¬ NormalSpace {q // q ≠ p.val})
  rw [not_forall]
  exact exists_congr fun p =>
    (not_congr (butterfly_subspace_iff hi p)).trans ((normal_puncture_iff p.val).symm.trans
      not_not.symm)

end TopologyByExample.OpenProblems.Resolved.ButterflyPoints
