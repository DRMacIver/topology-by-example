/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FibreInterpolation.Projection
public import TopologyByExample.Theorems.TreeDeformation.Components

/-!
# Placing the frontier of a change of homeomorphism

Nesting forces any continuum joining the two outer regions to contain a whole
fibre above the overlap. It therefore meets every open set hitting each of
those fibres. Compact separation puts the frontier in that open set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibreInterpolation

open Set Filter Topology TopologicalSpace

variable {X : Type*} [MetricSpace X] [CompactSpace X]

/-- Separate two compact sets by a frontier missing a closed set on which no component
joins them. Only the left compactum needs to be contained in the closed set. -/
theorem separate_on {S A D : Set X} (hs : IsClosed S) (ha : IsCompact A) (hd : IsClosed D)
    (has : A ⊆ S) (h : ∀ K : Set X, IsClosed K → IsPreconnected K → K ⊆ S →
      (K ∩ A).Nonempty → Disjoint K D) :
    ∃ U : Set X, IsOpen U ∧ A ⊆ U ∧ Disjoint (closure U) D ∧
      ∀ x ∈ S, x ∈ closure U → x ∈ U := by
  choose L hl hx hl' he using fun x : A ↦ TreeDeformation.open_cut hs hd (has x.property)
    (fun K hk hc hK hsub ↦ h K hk hc hsub ⟨x, hK, x.property⟩)
  obtain ⟨s, hcov⟩ := ha.elim_finite_subcover L hl
    (fun x hx' ↦ mem_iUnion.mpr ⟨⟨x, hx'⟩, hx _⟩)
  refine ⟨⋃ i ∈ s, L i, isOpen_biUnion fun i _ ↦ hl i, hcov, ?_, ?_⟩
  · rw [s.closure_biUnion]
    refine disjoint_left.mpr fun x hu hd' ↦ ?_
    obtain ⟨i, -, hi⟩ := mem_iUnion₂.mp hu
    exact disjoint_left.mp (hl' i) hi hd'
  · rw [s.closure_biUnion]
    intro x hx' hu
    obtain ⟨i, hi, hu'⟩ := mem_iUnion₂.mp hu
    by_contra h'
    exact he i ⟨fun h ↦ h' (mem_iUnion₂.mpr ⟨i, hi, h⟩), hu'⟩ hx'

variable {B : Type*} [MetricSpace B] (d : Projection X B)

/-- Place a cut inside a prescribed open set above the overlap of two closed subsets
of the quotient. Its left closure can also be kept off a later piece. -/
theorem Projection.cut (hn : HasNestedSubcontinua X) {A D E W : Set B} {O : Set X}
    (ha : IsClosed A) (hd : IsClosed D) (he : IsClosed E) (hw : IsOpen W) (ho : IsOpen O)
    (hae : Disjoint A E) (hwe : Disjoint W E) (had : A ∩ D ⊆ W)
    (hit : ∀ b ∈ W, ((d.part b : Set X) ∩ O).Nonempty) :
    ∃ L : Set X, IsOpen L ∧ (d.q ⁻¹' (A \ W)) ⊆ L ∧
      Disjoint (closure L) (d.q ⁻¹' ((D \ W) ∪ E)) ∧
      ∀ x, d.q x ∈ A ∪ D → x ∈ closure L → x ∉ L → d.q x ∈ W ∧ x ∈ O := by
  let S := (d.q ⁻¹' (A ∪ D)) \ ((d.q ⁻¹' W) ∩ O)
  have hS : IsClosed S :=
    ((ha.union hd).preimage d.cont).sdiff ((hw.preimage d.cont).inter ho)
  have hleft : d.q ⁻¹' (A \ W) ⊆ S :=
    fun _ hx ↦ ⟨Or.inl hx.1, fun h ↦ hx.2 h.1⟩
  have hsep (K : Set X) (hk : IsClosed K) (hc : IsPreconnected K) (hs : K ⊆ S)
      (hl : (K ∩ d.q ⁻¹' (A \ W)).Nonempty) :
      Disjoint K (d.q ⁻¹' ((D \ W) ∪ E)) := by
    obtain ⟨x, hx, hxa, hxw⟩ := hl
    refine disjoint_left.mpr fun y hy hy' ↦ ?_
    have hyr : d.q y ∈ D \ W := by
      rcases hy' with h | h
      · exact h
      exact ⟨(hs hy).1.resolve_left (fun a ↦ disjoint_left.mp hae a h),
        fun w ↦ disjoint_left.mp hwe w h⟩
    obtain ⟨z, hz, hza, hzd⟩ := isPreconnected_closed_iff.mp hc
      (d.q ⁻¹' A) (d.q ⁻¹' D) (ha.preimage d.cont) (hd.preimage d.cont)
      (fun _ h ↦ (hs h).1) ⟨x, hx, hxa⟩ ⟨y, hy, hyr.1⟩
    have hwz : d.q z ∈ W := had ⟨hza, hzd⟩
    rcases hn K _ hk.isCompact hc (d.part (d.q z)).isCompact (d.good (d.q z)).connected.2
        ⟨z, hz, d.own z⟩ with h | h
    · exact hxw ((d.mem x _).mp (h hx) ▸ hwz)
    · obtain ⟨u, hu, huo⟩ := hit (d.q z) hwz
      exact (hs (h hu)).2 ⟨show d.q u ∈ W by rwa [(d.mem u _).mp hu], huo⟩
  obtain ⟨L, hl, hl₁, hl₂, hl₃⟩ := separate_on hS ((ha.sdiff hw).preimage d.cont).isCompact
    (((hd.sdiff hw).union he).preimage d.cont) hleft hsep
  refine ⟨L, hl, hl₁, hl₂, fun x hx hc h' ↦ ?_⟩
  by_contra h
  exact h' (hl₃ x ⟨hx, h⟩ hc)

end TopologyByExample.FibreInterpolation
