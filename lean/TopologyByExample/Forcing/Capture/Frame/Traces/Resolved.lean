/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Decision

/-!
# Borel sets have dense deciding rectangles

Cylinders are decided by restrictions of trees. For a countable union,
either a refinement ensures one member of the family, or the starting
rectangle ensures the complement of each member. In the second case one
common countable threshold works for all members.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {A C m i j k p : ZFSet.{u}}

/-- Taking a complement interchanges the two decisions. -/
theorem Resolved.compl (h : Resolved c m A) :
    Resolved c m (neg (tuples V c.X m) A) := by
  intro p hp
  obtain ⟨q, hq, hle, h⟩ := h p hp
  refine ⟨_, hq, hle, h.symm.imp_right ?_⟩
  rintro ⟨α, hα, h⟩
  exact ⟨_, hα, fun t ht ho ↦ mem_neg.mpr ⟨ht.1,
    fun h' ↦ (mem_neg.mp h').2 (h t ht ho)⟩⟩

/-- Countably many guaranteed omissions can be combined. -/
theorem omit_union (c : Construction V) (hm : m ∈ V) (hp : p ∈ V)
    (hc : C ∈ V) (hcc : IsCountableIn V C)
    (h : ∀ A ∈ C, Ensures c m p (neg (tuples V c.X m) A)) :
    Ensures c m p (neg (tuples V c.X m) (ZFSet.sUnion C)) := by
  have ht := tuples_mem _ c.mem_X _ hm
  have hd : Definable2 V fun A ξ ↦ Inside c m p (neg (tuples V c.X m) A) ξ := by
    zfdef [def_neg, neg_mem, def_inside c hm]
  obtain ⟨β, hβ, hb⟩ := exists_countable_bound hc hcc hd h
  refine ⟨_, hβ, fun t ht ho ↦ mem_neg.mpr ⟨ht.1, fun he ↦ ?_⟩⟩
  obtain ⟨A, ha, hta⟩ := ZFSet.mem_sUnion.mp he
  obtain ⟨ξ, hξ, h'⟩ := hb _ ha
  exact (mem_neg.mp (h'.later (sub_stage hβ hξ) t ht ho)).2 hta

/-- A countable union of resolved tests is resolved. -/
theorem resolved_union (c : Construction V) (hm : m ∈ ZFSet.omega)
    (hc : C ∈ V) (hcc : IsCountableIn V C) (h : ∀ A ∈ C, Resolved c m A) :
    Resolved c m (ZFSet.sUnion C) := by
  intro p hp
  by_cases hex : ∃ A ∈ C, ∃ q, ZFSet.IsFunc m c.J q ∧ Below m q p ∧ Ensures c m q A
  · obtain ⟨A, ha, q, hq, hle, h⟩ := hex
    exact ⟨q, hq, hle, .inl (h.mono fun _ ht ↦ ZFSet.mem_sUnion.mpr ⟨_, ha, ht⟩)⟩
  refine ⟨p, hp, .refl _ _, .inr (omit_union c (trans omega_mem hm)
    (func_mem hm c.forest.mem hp) hc hcc fun A ha ↦ ?_)⟩
  exact (h _ ha).omit hm hp (trans hc ha) fun _ hq he h' ↦ hex ⟨_, ha, _, hq, he, h'⟩

/-- Every cylinder has a deciding refinement in every rectangle. -/
theorem resolved_cylinder (c : Construction V) (hm : m ∈ ZFSet.omega)
    (hi : i ∈ m) (hj : j ∈ ZFSet.omega) (h : Cylinder (tuples V c.X m) A i j k) :
    Resolved c m A := by
  intro p hp
  have ht := c.forest.tree (apply_mem_codomain hp hi)
  obtain ⟨s, hs, he⟩ := node_length ht (ZFSet.omega_succ hj)
  obtain ⟨q, hq, hle, h'⟩ := narrow c hm hp hi hs
  have hjs : j ∈ dom s := he.symm ▸ ZFSet.mem_insert _ _
  have hbit := pair_apply_mem (finSeqs_isFunction (ht.subset_finSeqs hs)) hjs
  have hf (t) (ht : Late c m ZFSet.omega t) (ho : On m t q) : apply (apply t i) j = apply s j :=
    apply_eq_of_mem (isFunction_of_isFunc
      (mem_cantorRealsIn.mp (c.points (apply_mem_codomain (ht.func hm) hi))).2)
      (h' t ht.1 ho hbit)
  refine ⟨q, hq, hle, ?_⟩
  by_cases e : apply s j = k
  · exact .inl ⟨_, omega_mem_aleph1In, fun _ ht ho ↦ (h _ ht.1).mpr ((hf _ ht ho).trans e)⟩
  exact .inr ⟨_, omega_mem_aleph1In, fun _ ht ho ↦ mem_neg.mpr
    ⟨ht.1, fun hev ↦ e ((hf _ ht ho).symm.trans ((h _ ht.1).mp hev))⟩⟩

/-- Every Borel subset of the finite power has dense deciding rectangles. -/
theorem resolved (c : Construction V) (hm : m ∈ ZFSet.omega) (ha : A ∈ borel V c.X m) :
    Resolved c m A := by
  have hv := trans (omega_mem (M := V)) hm
  have ht := tuples_mem _ c.mem_X _ hv
  have hb := sep_mem_of_definable (def_resolved c hm) (powersetIn_mem ht)
  have hc : SigmaClosed V (tuples V c.X m) (ZFSet.sep (Resolved c m)
      (powersetIn V (tuples V c.X m))) := by
    have hs {a} (he : a ∈ ZFSet.sep (Resolved c m) (powersetIn V (tuples V c.X m))) :=
      (mem_powersetIn ht).mp (ZFSet.mem_sep.mp he).1
    refine ⟨fun _ h ↦ (hs h).2, fun _ h ↦ ?_, fun C hc he hcc ↦ ?_⟩
    · exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn ht).mpr
        ⟨neg_mem _ ht _ (hs h).1, ZFSet.sep_subset⟩, (ZFSet.mem_sep.mp h).2.compl⟩
    refine ZFSet.mem_sep.mpr ⟨(mem_powersetIn ht).mpr ⟨sUnion_mem hc, fun t h ↦ ?_⟩,
      resolved_union c hm hc hcc fun _ h ↦ (ZFSet.mem_sep.mp (he h)).2⟩
    obtain ⟨a, ha, h⟩ := ZFSet.mem_sUnion.mp h
    exact (hs (he ha)).2 h
  refine (ZFSet.mem_sep.mp (borel_le c.mem_X hv hb hc ?_ ha)).2
  intro a h
  obtain ⟨h₁, h₂, i, hi, j, hj, k, -, h⟩ := (mem_cylinders c.mem_X hv).mp h
  exact ZFSet.mem_sep.mpr ⟨(mem_powersetIn ht).mpr ⟨h₁, h₂⟩, resolved_cylinder c hm hi hj h⟩

end TopologyByExample.Forcing.CaptureTraces
