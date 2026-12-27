/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Patterns.Generic
public import TopologyByExample.Forcing.Capture.Frame.Patterns.Restriction
public import TopologyByExample.Forcing.SouslinPair.Coherent

/-!
# Restricting the preparation

Restrict each assignment of a condition to the smaller set of coordinates.
An extension of the resulting family can be adjoined to the original one,
so the inclusion of the smaller order is a complete embedding.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CapturePatterns

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
variable {D E a b s t : ZFSet.{u}} {hD : D ∈ V} {hE : E ∈ V}
variable {wide : Bool}

/-- Conditions remain conditions on any larger set of coordinates. -/
theorem prep_mono (hD : D ∈ V) (h : E ⊆ D) (ha : a ∈ (prep hE wide).P) : a ∈ (prep hD wide).P := by
  obtain ⟨hm, hs, hc, hco⟩ := mem_prep.mp ha
  exact mem_prep.mpr ⟨hm, fun _ h' ↦ assignments_mono hE hD h (hs h'), hc, hco⟩

/-- The family of all restrictions to the coordinates in `E`. -/
def trim (V : Set ZFSet.{u}) [TransitiveModel V] (a E : ZFSet.{u}) (wide : Bool := false) :=
  ZFSet.sep (fun t ↦ ∃ s ∈ a, t = restrict s E) (assignments V E wide)

/-- Membership in the family of restrictions. -/
theorem mem_trim (ha : a ∈ (prep hD wide).P) (hE : E ∈ V) :
    t ∈ trim V a E wide ↔ ∃ s ∈ a, t = restrict s E := by
  rw [trim, ZFSet.mem_sep]
  exact ⟨And.right, fun h ↦ ⟨by
    obtain ⟨s, hs, rfl⟩ := h
    exact restrict_assignment hD hE ((mem_prep.mp ha).2.1 hs), h⟩⟩

/-- The family of restrictions is a condition on the smaller coordinates. -/
theorem trim_prep (ha : a ∈ (prep hD wide).P) (hE : E ∈ V) :
    trim V a E wide ∈ (prep hE wide).P := by
  obtain ⟨hm, -, hc, hco⟩ := mem_prep.mp ha
  have ht : trim V a E wide ∈ V := sep_mem_of_definable (by zfdef) (assignments_mem hE)
  refine mem_prep.mpr ⟨ht, ZFSet.sep_subset, ?_, ?_⟩
  · exact SouslinPair.countable_of_relation ht hm hc
      (R := fun t s ↦ t = restrict s E) (by zfdef) (fun _ ht ↦ (mem_trim ha hE).mp ht)
      (fun _ _ _ _ _ _ he he' ↦ he.trans he'.symm)
  · intro s hs t ht
    obtain ⟨p, hp, rfl⟩ := (mem_trim ha hE).mp hs
    obtain ⟨q, hq, rfl⟩ := (mem_trim ha hE).mp ht
    exact (hco p hp q hq).mono (fun _ h ↦ (mem_restrict.mp h).1)
      (fun _ h ↦ (mem_restrict.mp h).1)

/-- Coherence against a graph on `E` is determined by the restriction to `E`. -/
theorem coherent_restrict (ht : dom t ⊆ E) : Coherent (restrict s E) t ↔ Coherent s t := by
  constructor
  · intro h
    refine h.subset ?_
    rintro i ⟨j, k, hj, hk, hn⟩
    exact ⟨j, k, pair_mem_restrict.mpr ⟨hj, ht (mem_dom.mpr ⟨_, hk⟩)⟩, hk, hn⟩
  · exact fun h ↦ h.mono (fun _ h ↦ (mem_restrict.mp h).1) (fun _ h ↦ h)

/-- Restricting all assignments gives a reduction of the original condition. -/
theorem trim_compat (ha : a ∈ (prep hD wide).P) (h : E ⊆ D)
    (hl : (prep hE wide).Le b (trim V a E wide)) : (prep hD wide).Compat b a := by
  refine (prep_compat (prep_mono hD h hl.mem_left) ha).mpr ?_
  intro t ht s hs
  have he := (mem_prep.mp hl.mem_left).2.1 ht
  refine ((coherent_restrict (dom_sub hE he)).mp ?_).symm
  exact (mem_prep.mp hl.mem_left).2.2.2 _
    ((prep_le.mp hl).2.2 ((mem_trim ha hE).mpr ⟨s, hs, rfl⟩)) t ht

/-- Complete embedding of a smaller preparation into a larger one. -/
@[nolint defsWithUnderscore]
def prep_inclusion (hE : E ∈ V) (hD : D ∈ V) (h : E ⊆ D) (wide : Bool := false) :
    CompleteEmbedding (prep hE wide) (prep hD wide) where
  fn := idFunc (prep hE wide).P
  fn_mem := idFunc_mem (prep hE wide).P_mem
  isFunc := by
    have hf := (isBijection_idFunc (prep hE wide).P).1.1
    refine ⟨fun x hx ↦ ?_, hf.2⟩
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hx)
    exact ZFSet.pair_mem_prod.mpr ⟨hp, prep_mono hD h hq⟩
  map_one := System.eval_id (prep hE wide).one_mem_P
  mono := by
    intro a ha b hb hl
    rw [System.eval_id ha, System.eval_id hb]
    exact prep_le.mpr ⟨prep_mono hD h ha, prep_mono hD h hb, (prep_le.mp hl).2.2⟩
  incompat := by
    intro a ha b hb hn
    rw [System.eval_id ha, System.eval_id hb]
    exact fun hc ↦ hn ((prep_compat ha hb).mpr
      ((prep_compat (prep_mono hD h ha) (prep_mono hD h hb)).mp hc))
  reduction := by
    intro a ha
    refine ⟨_, trim_prep ha hE, fun b hb hl ↦ ?_⟩
    rw [System.eval_id hb]
    exact trim_compat ha h hl

/-- The restriction of a preparation filter. -/
@[nolint defsWithUnderscore]
def prep_project (hE : E ∈ V) (G : Set ZFSet.{u}) (wide : Bool := false) :=
  {a | a ∈ (prep hE wide).P ∧ a ∈ G}

/-- Projection equals pullback along the complete embedding. -/
theorem prep_project_eq (hE : E ∈ V) (hD : D ∈ V) (h : E ⊆ D) (wide : Bool := false) :
    prep_project hE G wide = (prep_inclusion hE hD h wide).preimage G := by
  ext a
  change a ∈ (prep hE wide).P ∧ a ∈ G ↔ a ∈ (prep hE wide).P ∧ apply (idFunc (prep hE wide).P) a ∈ G
  exact and_congr_right fun ha ↦ by rw [System.eval_id ha]

/-- The projected filter is generic. -/
theorem prep_project_generic (hG : IsGeneric (prep hD wide) G) (hE : E ∈ V) (h : E ⊆ D) :
    IsGeneric (prep hE wide) (prep_project hE G wide) := by
  rw [prep_project_eq hE hD h wide]
  exact (prep_inclusion hE hD h wide).preimage_isGeneric hG

/-- The projection gives an intermediate extension. -/
theorem prep_project_subset (_hG : IsGeneric (prep hD wide) G) (hE : E ∈ V) (h : E ⊆ D) :
    genericExtension V (prep hE wide).P (prep_project hE G wide) ⊆
      genericExtension V (prep hD wide).P G := by
  rw [prep_project_eq hE hD h wide]
  exact (prep_inclusion hE hD h wide).genericExtension_subset G

/-- The generic family for the smaller preparation consists of assignments
in the full family which use only the smaller coordinates. -/
theorem mem_anchors_project (hG : IsGeneric (prep hD wide) G) (hE : E ∈ V) (h : E ⊆ D) :
    t ∈ anchors (prep_project_generic hG hE h) ↔ t ∈ anchors hG ∧ t ∈ assignments V E wide := by
  constructor
  · intro ht
    obtain ⟨a, ha, hta⟩ := mem_anchors.mp ht
    exact ⟨mem_anchors.mpr ⟨_, ha.2, hta⟩, (mem_prep.mp ha.1).2.1 hta⟩
  · rintro ⟨ht, he⟩
    have ha := (insert_prep (hD := hE) (empty_mem_families hE) he
      (fun _ h ↦ (ZFSet.notMem_empty _ h).elim)).mem_left
    have hag := (mem_generic_iff (hG := hG) (prep_mono hD h ha)).mpr
      (fun _ h ↦ ZFSet.mem_singleton.mp h ▸ ht)
    exact mem_anchors.mpr ⟨_, ⟨ha, hag⟩, ZFSet.mem_insert _ _⟩

end TopologyByExample.Forcing.CapturePatterns
