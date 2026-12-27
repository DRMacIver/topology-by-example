/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeftExtraLayers

/-!
# An ordinary open neighbourhood modulo a nowhere dense set

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function Filter

namespace TopologyByExample.LeftDeletion.Line

variable {I : Rule}

/-- Under a thin rule each point of a refined open set belongs to the
ordinary interior of the closure of the ordinary interior. -/
theorem open_envelope (h : Thin I) {U : Set (Line I)} (hu : IsOpen U) :
    val '' U ⊆ interior (closure (interior (val '' U))) := by
  rintro _ ⟨x, hx, rfl⟩
  obtain ⟨a, b, hab, F, hf, hs⟩ := around (hu.mem_nhds hx)
  have ht : I.small x.val (insert x.val F) :=
    I.union (I.countable (countable_singleton _)) hf.small
  have hd : Ioo a b \ insert x.val F ⊆ interior (val '' U) := by
    apply (isOpen_Ioo.sdiff hf.closed).subset_interior_iff.mpr
    rintro y ⟨hy, hn⟩
    exact ⟨⟨y⟩, hs ⟨hy, fun he ↦ hn (mem_insert_of_mem _ he)⟩, rfl⟩
  refine isOpen_Ioo.subset_interior_iff.mpr ?_ hab
  intro y hy
  refine mem_closure_iff.mpr fun V hv hV ↦ ?_
  obtain ⟨z, hz, hz'⟩ := not_subset.mp fun hs' ↦
    h ht (hv.inter isOpen_Ioo) hs' ⟨y, hV, hy⟩
  exact ⟨z, hz.1, hd ⟨hz.2, hz'⟩⟩

/-- A common point of finitely many such envelopes guarantees a common
point of the original sets. -/
theorem meet_envelopes {n : ℕ} {U : Fin n → Set (Line I)} {t : ℝ}
    (ht : ∀ i, t ∈ interior (closure (interior (val '' U i)))) :
    ∃ x, ∀ i, x ∈ U i := by
  let O (i) := interior (val '' U i)
  let F (i) := closure (O i) \ O i
  have hF (i) : IsNowhereDense (F i) := by
    have hclosed : IsClosed (F i) := isClosed_closure.sdiff (show IsOpen (O i) from isOpen_interior)
    rw [IsNowhereDense, show closure (F i) = F i from hclosed.closure_eq]
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨y, hy, hy'⟩ := mem_closure_iff.mp (show x ∈ closure (O i) from
      (interior_subset hx).1) _ isOpen_interior hx
    exact (interior_subset hy).2 hy'
  obtain ⟨y, hy, hy'⟩ := not_subset.mp fun he ↦
    not_isMeagre_of_isOpen (isOpen_iInter_of_finite
      (fun i ↦ isOpen_interior (s := closure (O i)))) ⟨t, mem_iInter.mpr ht⟩
      ((isMeagre_iUnion fun i ↦ (hF i).isMeagre).mono he)
  refine ⟨⟨y⟩, fun i ↦ ?_⟩
  have ho : y ∈ O i :=
    by_contra fun hn ↦ hy' (mem_iUnion.mpr ⟨i, interior_subset (mem_iInter.mp hy i), hn⟩)
  obtain ⟨z, hz, rfl⟩ := interior_subset ho
  exact hz

end TopologyByExample.LeftDeletion.Line
