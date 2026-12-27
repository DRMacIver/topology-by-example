/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteIsolation.Alignment
public import TopologyByExample.Theorems.DendriteC2.Reassembly

/-!
# Lifting edges through a monotone map

A branch in the interior of an image arc lifts to a branch in the
interior of the original arc. This identifies the incidences of edges
with branches on lifting a regular point in each edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteIsolation

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [DendriteC2.Tree X] [DendriteC2.Tree Y] {x y p : X} {f : X → Y} {g : Y → X}

/-- A regular point and a branch are incident when the arc from that
point to the branch contains no other branch. -/
theorem closure_edge_iff (hb : (branches X).Finite) {E : Edge X}
    (hx : x ∈ E.val) :
    p ∈ closure E.val ↔ ∀ q ∈ branches X, q ∈ arcHull x p → q = p := by
  constructor
  · intro h q hq hqp
    by_contra hn
    have hne : q ≠ x := fun e ↦ regular_not_branch (E.subset hx) (e ▸ hq)
    exact regular_not_branch
      (E.subset (E.interior (subset_closure hx) h hqp hne hn)) hq
  · intro h
    apply closure_of_punctured (arc_connected x p).isPreconnected (right_mem_arcHull _ _)
      ⟨x, left_mem_arcHull _ _, hx⟩
    intro z hz hzp
    apply Edge.contains hx (arc_connected x z).isPreconnected
      (left_mem_arcHull _ _) _ (right_mem_arcHull _ _)
    intro q hq
    change q ∉ closure (branches X)
    rw [hb.isClosed.closure_eq]
    intro hqb
    have he := h q hqb (subarc (left_mem_arcHull _ _) hz hq)
    subst q
    exact hzp (first_last hz hq (right_mem_arcHull _ _)).symm

namespace Aligned

/-- A regular preimage of a regular point carries exactly the corresponding
edge incidences with branch points. -/
theorem incidence (h : Aligned f g) (hb : (branches X).Finite)
    (hb' : (branches Y).Finite) {E : Edge X} {D : Edge Y} (hx : x ∈ E.val)
    (hy : f x ∈ D.val) (hp : p ∈ branches X) :
    p ∈ closure E.val ↔ f p ∈ closure D.val := by
  rw [closure_edge_iff hb hx, closure_edge_iff hb' hy]
  constructor
  · intro he q hq hbet
    by_contra hn
    obtain ⟨z, hz, rfl⟩ := branch_surj h.forward hq
    have hzx : f z ≠ f x := fun he ↦ regular_not_branch (D.subset hy) (he ▸ hq)
    exact hn (congrArg f (he z hz (lift_between h.forward h.inj hz hzx hn hbet)))
  · intro he q hq hbet
    exact h.inj hq hp (he _ (h.map hq) (h.forward.between hbet))

private theorem same_edge (h : Aligned f g) (hb' : (branches Y).Finite)
    {E : Edge X} {D D' : Edge Y} (hx : x ∈ E.val) (hy : y ∈ E.val)
    (hu : f x ∈ D.val) (hv : f y ∈ D'.val) : D = D' := by
  apply Edge.eq (p := f y) _ hv
  apply Edge.contains hu (arc_connected _ _).isPreconnected
    (left_mem_arcHull _ _) _ (right_mem_arcHull _ _)
  intro q hq
  change q ∉ closure (branches Y)
  rw [hb'.isClosed.closure_eq]
  intro hqb
  obtain ⟨z, hz, rfl⟩ := branch_surj h.forward hqb
  have hn : f z ≠ f x := fun e ↦ regular_not_branch (D.subset hu) (e ▸ hqb)
  have hn' : f z ≠ f y := fun e ↦ regular_not_branch (D'.subset hv) (e ▸ hqb)
  have he := lift_between h.forward h.inj hz hn hn' hq
  exact regular_not_branch (E.subset (arcHull_subset E.connected.isPreconnected hx hy he)) hz

/-- Lift one point per edge. Distinct edges lift to distinct edges and
branch incidences are preserved and reflected. -/
theorem edge_injection (h : Aligned f g) (hb : (branches X).Finite)
    (hb' : (branches Y).Finite) :
    ∃ σ : Edge Y → Edge X, Injective σ ∧ ∀ D p, p ∈ branches X →
      (p ∈ closure (σ D).val ↔ f p ∈ closure D.val) := by
  have hlift (D : Edge Y) : ∃ x, x ∈ regular X ∧ f x ∈ D.val := by
    obtain ⟨z, hz⟩ := D.connected.nonempty
    obtain ⟨x, rfl⟩ := h.forward.surjective z
    refine ⟨x, ?_, hz⟩
    change x ∉ closure (branches X)
    rw [hb.isClosed.closure_eq]
    exact fun hx ↦ regular_not_branch (D.subset hz) (h.map hx)
  choose x hx he using hlift
  refine ⟨fun D ↦ edgeAt (hx D), ?_, fun D _ hp ↦
    h.incidence hb hb' (mem_edgeAt (hx D)) (he D) hp⟩
  intro D D' hdd
  change edgeAt (hx D) = edgeAt (hx D') at hdd
  exact h.same_edge hb' (mem_edgeAt (hx D)) (hdd.symm ▸ mem_edgeAt (hx D')) (he D) (he D')

end Aligned

end TopologyByExample.DendriteIsolation
