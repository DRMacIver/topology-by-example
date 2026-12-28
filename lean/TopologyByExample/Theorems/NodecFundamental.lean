/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.NodecLoops
public import TopologyByExample.Theorems.CommonOverlap
import all TopologyByExample.Theorems.NodecLoops
import all Mathlib.Topology.Compactness.CompactlyCoherentSpace
import Mathlib.Topology.Subpath
import Mathlib.Tactic.TypeStar

/-!
# Free fundamental groups of nodec spaces

Adjoin one point at a time to the union of all open hyperconnected
subspaces. These sets are relatively open on compact subsets, so after
compact coherentification they form an open cover with common overlap.
Any two paths with the same endpoints in one member of this cover are
homotopic relative to endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] {a b : X}

private theorem null_in_part (h : NodecSpace X) (p : Path a a)
    (hp : ∀ t, p t ∈ hyperconnectedPart X) : p.Homotopic (Path.refl a) := by
  by_cases hc : IsClosed ({a} : Set X)
  · exact h.null_of_closed hc p fun t _ ↦ hp t
  have ha : a ∈ interior (closure ({a} : Set X)) := by
    rw [mem_interior_iff_mem_nhds]
    by_contra hn
    exact hc (h _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by rintro _ rfl; exact hn)))
  have hk := subset_closure_of_part (range_subset_iff.mpr hp) (isPreconnected_range p.continuous)
    isOpen_interior ⟨a, ⟨0, p.source⟩, ha⟩
  have hs := hk.trans (closure_minimal interior_subset isClosed_closure)
  refine null_of_aux p (fun _ ↦ a) continuous_const (fun _ ↦ rfl)
    (fun _ _ ↦ rfl) fun s V ho hv ↦ ?_
  exact Filter.Eventually.of_forall fun _ _ ↦
    (specializes_iff_mem_closure.mpr (hs (mem_range_self s))).mem_open ho hv

open Path.Homotopic.Quotient in
private theorem parallel {U : Set X} {x : X} (ha : JoinedIn U x a)
    (h : ∀ p : Path x x, (∀ t, p t ∈ U) → p.Homotopic (Path.refl x))
    (p q : Path a b) (hp : ∀ t, p t ∈ U) (hq : ∀ t, q t ∈ U) : p.Homotopic q := by
  have hb : JoinedIn U x b := ha.trans ⟨p, hp⟩
  obtain ⟨r, hr⟩ := ha
  obtain ⟨s, hs⟩ := hb
  have he (t : Path a b) (ht : ∀ u, t u ∈ U) :
      ((mk r).trans (mk t)).trans (mk s).symm = .refl x := by
    rw [← mk_trans, ← mk_symm, ← mk_trans, ← mk_refl]
    apply Path.Homotopic.Quotient.eq.mpr
    apply h
    intro u
    rw [Path.trans_apply]
    split
    · rw [Path.trans_apply]
      split
      · exact hr _
      exact ht _
    exact hs _
  have he' (t : Path a b) (ht : ∀ u, t u ∈ U) :
      mk t = (mk r).symm.trans (mk s) := by
    have e := congrArg (fun l ↦ (mk r).symm.trans (l.trans (mk s))) (he t ht)
    rw [trans_assoc _ (mk s).symm, symm_trans, trans_refl, ← trans_assoc,
      symm_trans, refl_trans, refl_trans] at e
    exact e
  exact Path.Homotopic.Quotient.eq.mp ((he' p hp).trans (he' q hq).symm)

/-- Parallel paths in the hyperconnected part with one additional point
are homotopic relative to their endpoints in the whole space. -/
theorem parallel_in_part (h : NodecSpace X) (i : X) (p q : Path a b)
    (hp : ∀ t, p t ∈ insert i (hyperconnectedPart X))
    (hq : ∀ t, q t ∈ insert i (hyperconnectedPart X)) : p.Homotopic q := by
  let U := insert i (hyperconnectedPart X)
  by_cases hi : i ∉ hyperconnectedPart X ∧ JoinedIn U i a
  · refine parallel hi.2 (fun r hr ↦ ?_) p q hp hq
    exact h.null_of_closed (h.singleton_closed hi.1) r fun t ht ↦ (hr t).resolve_left ht
  have ha : a ∈ U := p.source ▸ hp 0
  refine parallel (JoinedIn.refl ha) (fun r hr ↦ h.null_in_part r ?_) p q hp hq
  intro t
  rcases hr t with he | he
  · by_contra hn
    apply hi
    have hj : JoinedIn U (r t) (r 0) := ⟨r.subpath t 0, fun s ↦ hr _⟩
    rw [r.source, he] at hj
    exact ⟨he ▸ hn, hj⟩
  exact he

open CompactCoherentification

/-- Every fundamental group of a nodec space is free. -/
theorem free_fundamentalGroup (h : NodecSpace X) (x : X) :
    IsFreeGroup (FundamentalGroup X x) := by
  let e := CompactCoherentification.mk X
  let d : C(𝐤X, X) := ⟨e.symm, continuous_mk_symm⟩
  have hh {y z : 𝐤X} (p q : Path y z)
      (H : Path.Homotopy (p.map d.continuous) (q.map d.continuous)) : p.Homotopic q := by
    exact ⟨{
      toFun w := e (H w)
      continuous_toFun := continuous_mk_comp_iff_of_compactSpace.mpr H.continuous
      map_zero_left := fun t ↦ congrArg e (H.map_zero_left t)
      map_one_left := fun t ↦ congrArg e (H.map_one_left t)
      prop' := fun t s hs ↦ congrArg e (H.prop t s hs) }⟩
  let U (i : 𝐤X) := d ⁻¹' insert (d i) (hyperconnectedPart X)
  have ho (i : 𝐤X) : IsOpen (U i) := by
    refine isClosed_compl_iff.mp (CompactCoherentification.isClosed_iff.mpr ?_)
    intro K hk
    let F := (K \ hyperconnectedPart X) \ {d i}
    have hf : F.Finite := (h.finite_outside_part hk).subset sdiff_subset
    have hc : IsClosed F := by
      simpa using hf.isClosed_biUnion (f := fun z ↦ ({z} : Set X))
        (fun z hz ↦ h.singleton_closed hz.1.2)
    have he : (Subtype.val : K → X) ⁻¹' F = Subtype.val ⁻¹' (e ⁻¹' (U i)ᶜ) := by
      ext z
      change (z.val ∈ K ∧ z.val ∉ hyperconnectedPart X) ∧ z.val ≠ d i ↔
        z.val ∉ insert (d i) (hyperconnectedPart X)
      simp [z.property, and_comm]
    exact he ▸ (hc.preimage (continuous_subtypeVal (p := (· ∈ K))))
  have hu (i : 𝐤X) : i ∈ U i := mem_insert _ _
  have hi (i j : 𝐤X) (hne : i ≠ j) : U i ∩ U j ⊆ U (e x) := by
    intro z hz
    apply Or.inr
    by_contra hn
    exact hne (e.symm.injective (((hz.1).resolve_right hn).symm.trans ((hz.2).resolve_right hn)))
  have hU (i : 𝐤X) {y z : 𝐤X} (p q : Path y z)
      (hp : ∀ t, p t ∈ U i) (hq : ∀ t, q t ∈ U i) : p.Homotopic q := by
    obtain ⟨H⟩ := h.parallel_in_part (d i) (p.map d.continuous) (q.map d.continuous) hp hq
    exact hh p q H
  have := FreeCharts.free_of_common_overlap ho hu hU (e x) hi (e x)
  have hbij : Function.Bijective (FundamentalGroup.map d (e x)) := by
    constructor
    · rintro ⟨p⟩ ⟨q⟩
      refine Quotient.inductionOn₂ p q fun a b he ↦ ?_
      obtain ⟨H⟩ : (a.map d.continuous).Homotopic (b.map d.continuous) :=
        Quotient.exact (congrArg CategoryTheory.End.asHom he)
      exact congrArg CategoryTheory.End.of (Quotient.sound (hh a b H))
    rintro ⟨p⟩
    refine Quotient.inductionOn p fun a ↦ ?_
    let q : Path (e x) (e x) :=
      { toFun t := e (a t)
        continuous_toFun := continuous_mk_comp_iff_of_compactSpace.mpr a.continuous
        source' := congrArg e a.source
        target' := congrArg e a.target }
    exact ⟨FundamentalGroup.fromPath ⟦q⟧, rfl⟩
  exact IsFreeGroup.ofMulEquiv (MulEquiv.ofBijective _ hbij)

end TopologyByExample.NodecSpace
