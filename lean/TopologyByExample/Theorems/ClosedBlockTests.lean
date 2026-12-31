/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClosedBlocks
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Sequential closure on almost disjoint blocks

An infinite trace of a sequentially closed set fills an entire block.
With a maximal family off one point this reduces the compact tests
to the case of a set containing infinitely many blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set TopologicalSpace Topology Filter OnePoint

namespace TopologyByExample.ClosedBlocks

variable {X : Type} [TopologicalSpace X] {A : Set X}

/-- Sequential limits are already detected by the compact Hausdorff tests. -/
theorem seqClosed_of_tests
    (h : ∀ (K : Type) [TopologicalSpace K] [CompactSpace K] [T2Space K],
      ∀ f : K → X, Continuous f → IsClosed (f ⁻¹' A)) : IsSeqClosed A := by
  intro u p hu ht
  let g := continuousMapMkNat u p ht
  have hd : Tendsto (@OnePoint.some ℕ) atTop (𝓝 ∞) := by
    rw [← Nat.cofinite_eq_atTop, ← cocompact_eq_cofinite, ← coclosedCompact_eq_cocompact]
    exact tendsto_coe_infty
  exact (h _ g g.continuous).mem_of_tendsto hd (Eventually.of_forall hu)

variable {I : Type} {B : I → Set X}

/-- Any infinite subset avoiding a distinguished point has an infinite
trace on a block avoiding the point. -/
def MaximalOff (B : I → Set X) (p : X) : Prop :=
  ∀ S : Set X, p ∉ S → S.Infinite → ∃ i, p ∉ B i ∧ (S ∩ B i).Infinite

namespace Presentation

variable (h : Presentation B)

include h

/-- Every infinite part of a block converges to every point in it. -/
theorem converges {x : X} {S : Set X} {i : I} (hx : x ∈ B i)
    (hs : S ⊆ B i) : Alpha.Converges x S := by
  intro U hu
  obtain ⟨V, hv, ho, hxv⟩ := mem_nhds_iff.mp hu
  exact (h.finite_sdiff ho hxv hx).subset (sdiff_subset_sdiff hs hv)

/-- An infinite trace of a sequentially closed set contains a sequence
converging to each point of the block. -/
theorem fills (ha : IsSeqClosed A) {i : I} (hi : (A ∩ B i).Infinite) :
    B i ⊆ A := by
  intro x hx
  let e := hi.natEmbedding _
  let u := Subtype.val ∘ e
  have hu : Function.Injective u := Subtype.val_injective.comp e.injective
  refine ha (x := u) (fun n ↦ (e n).property.1) ?_
  rw [← Nat.cofinite_eq_atTop]
  intro V hv
  have hf := h.converges hx (S := A ∩ B i) inter_subset_right V hv
  exact mem_cofinite.mpr ((hf.preimage hu.injOn).subset fun n hn ↦ ⟨(e n).property, hn⟩)

variable [T1Space X] {p : X}

/-- If the blocks form a maximal family away from a point, a sequence
cannot reach that point from its complement. -/
theorem complement_seqClosed (hm : MaximalOff B p) : IsSeqClosed ({p}ᶜ : Set X) := by
  intro u x hu ht
  by_contra hx
  have he : x = p := by simpa using hx
  subst x
  have hmiss : p ∉ range u := by
    rintro ⟨n, rfl⟩
    exact hu n rfl
  have hi : (range u).Infinite :=
    fun hf ↦ hmiss (hf.isClosed.mem_of_tendsto ht (.of_forall fun n ↦ mem_range_self n))
  obtain ⟨i, hi, ht'⟩ := hm _ hmiss hi
  obtain ⟨n, hn⟩ := eventually_atTop.mp
    (ht.eventually ((h.closed i).isOpen_compl.mem_nhds hi))
  refine ht' (((finite_lt_nat n).image u).subset ?_)
  rintro _ ⟨⟨m, rfl⟩, hb⟩
  exact ⟨m, lt_of_not_ge (fun hle ↦ hn m hle hb), rfl⟩

/-- If only finitely many blocks are filled, the set differs from
their union by just a finite set. -/
theorem closed_of_finite (hm : MaximalOff B p) (ha : IsSeqClosed A)
    (hf : {i | B i ⊆ A ∧ (B i).Infinite}.Finite) : IsClosed A := by
  let S := {i | B i ⊆ A ∧ (B i).Infinite}
  let C := ⋃ i ∈ S, B i
  have hc : C ⊆ A := iUnion₂_subset fun _ hi ↦ hi.1
  have hfin : (A \ C).Finite := by
    by_contra hn
    obtain ⟨i, -, hi⟩ := hm ((A \ C) \ {p}) (fun h ↦ h.2 rfl)
      (Infinite.sdiff hn (finite_singleton _))
    have hia : (A ∩ B i).Infinite :=
      hi.mono (inter_subset_inter (sdiff_subset.trans sdiff_subset) Subset.rfl)
    have his : i ∈ S := ⟨h.fills ha hia, hi.mono inter_subset_right⟩
    obtain ⟨x, hx, hxi⟩ := hi.nonempty
    exact hx.1.2 (mem_iUnion₂.mpr ⟨i, his, hxi⟩)
  have he : A = C ∪ (A \ C) := (union_sdiff_cancel hc).symm
  exact he.symm ▸ (hf.isClosed_biUnion fun i _ ↦ h.closed i).union hfin.isClosed

end Presentation

end TopologyByExample.ClosedBlocks
