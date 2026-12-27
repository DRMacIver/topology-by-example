/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Traces.Borel
public import TopologyByExample.Forcing.Capture.Frame.Vertices.Rectangles
public import TopologyByExample.Forcing.Sequence.Subtrees

/-!
# Meeting a dense set below a rectangle

A tuple which fails to refine the specified rectangle has a cylinder refinement
disjoint from it. Add these disjoint rectangles to make any dense set below a
condition predense in the whole order, then apply the joint meeting theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTraces

open TransitiveModel CaptureVertices

variable {V : Set ZFSet.{u}} [TransitiveModel V] {c : Construction V}
  {T x s m i p q r t α β : ZFSet.{u}}

/-- A branch in a cone extends the node defining that cone. -/
theorem extends_node (ht : IsSacksTree V T) (hs : s ∈ T)
    (hx : x ∈ cantorRealsIn V) (h : InTreeBody x (subtreeAt T s)) : s ⊆ x := by
  have hxf := (mem_cantorRealsIn.mp hx).2
  obtain ⟨k, hk⟩ := mem_omega_iff.mp (finSeqs_dom_mem_omega (ht.subset_finSeqs hs))
  have h' := (inTreeBody_iff_restrict hxf).mp h k
  have hd : zfNat.{u} k ⊆ dom x := by
    rw [dom_eq_of_isFunc hxf]
    exact fun _ he ↦ isOrdinal_omega.isTransitive.mem_trans he (zfNat_mem_omega k)
  obtain ⟨hu, hle | hle⟩ := ZFSet.mem_sep.mp h'
  · have he := finSeqs_eq_of_subset_dom_eq (ht.subset_finSeqs hu) (ht.subset_finSeqs hs)
      hle ((dom_restrict_of_subset hd).trans hk.symm)
    rw [← he]
    exact ZFSet.sep_subset
  exact fun _ h ↦ ZFSet.sep_subset (hle h)

/-- The tuple is distinct, belongs to the domain and uses only late vertices. -/
def Late (c : Construction V) (m α t : ZFSet.{u}) : Prop :=
  t ∈ tuples V c.X m ∧ Distinct m t ∧ Avoids m t (c.old α)

/-- Lateness is first-order. -/
theorem def_late (c : Construction V) : Definable3 V (Late c) := by
  have hx := c.mem_X
  have hr := c.all.mem
  unfold Late Construction.old
  zfdef [def_tuples, tuples_mem, definable_distinct, definable_avoids, def_gather 2, gather_mem 2]

/-- A later tuple meets every earlier threshold. -/
theorem Late.earlier (h : Late c m β t) (hα : α ⊆ β) : Late c m α t :=
  ⟨h.1, h.2.1, h.2.2.mono (c.old_mono hα)⟩

/-- A late tuple is a tuple of vertices. -/
theorem Late.func (h : Late c m α t) (hm : m ∈ ZFSet.omega) : ZFSet.IsFunc m c.X t :=
  (mem_tuples c.mem_X hm).mp h.1

/-- Every rectangle contains arbitrarily late tuples. -/
theorem late_rectangle (c : Construction V) (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    (hα : α ∈ aleph1In V) : ∃ t, Late c m α t ∧ On m t p := by
  obtain ⟨t, ht, hd, he, h⟩ := c.rectangle hm hp hα
  exact ⟨t, ⟨(mem_tuples c.mem_X hm).mpr ht, hd, he⟩, h⟩

/-- Restrict a single entry of a tuple to the given cylinder. -/
theorem narrow (c : Construction V) (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    (hi : i ∈ m) (hs : s ∈ apply p i) :
    ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r p ∧
      ∀ t ∈ tuples V c.X m, On m t r → s ⊆ apply t i := by
  have ht := apply_mem_codomain hp hi
  obtain ⟨r, hr, he, h⟩ := replace_entry hm hp hi (c.forest.cone _ ht _ hs)
  refine ⟨r, hr, fun k hk ↦ ?_, fun t htt hon ↦ ?_⟩
  · by_cases e : k = i
    · rw [e, he]
      exact subtreeAt_subset
    rw [h k hk e]
  exact extends_node (c.forest.tree ht) hs
    (c.points (apply_mem_codomain ((mem_tuples c.mem_X hm).mp htt) hi)) (he ▸ hon _ hi)

/-- Body disjointness on the vertex tuples. -/
def Off (c : Construction V) (m p q : ZFSet.{u}) : Prop :=
  ∀ t ∈ tuples V c.X m, On m t p → ¬ On m t q

/-- Body disjointness is definable. -/
theorem def_off (c : Construction V) : Definable3 V (Off c) := by
  have hx := c.mem_X
  unfold Off
  zfdef [def_tuples, tuples_mem, definable_on]

/-- Every tuple is either below the specified one or can be narrowed to miss it. -/
theorem below_or_off (c : Construction V) (hm : m ∈ ZFSet.omega) (hq : ZFSet.IsFunc m c.J q)
    (p : ZFSet.{u}) :
    Below m q p ∨ ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r q ∧ Off c m p r := by
  by_cases h : Below m q p
  · exact .inl h
  unfold Below at h
  push Not at h
  obtain ⟨i, hi, h⟩ := h
  have hex : ∃ s ∈ apply q i, s ∉ apply p i := by
    by_contra! he
    exact h fun _ hs ↦ he _ hs
  obtain ⟨s, hs, hne⟩ := hex
  obtain ⟨r, hr, hle, h⟩ := narrow c hm hq hi hs
  exact .inr ⟨_, hr, hle, fun _ ht hp hq' ↦ hne (hp _ hi _
    ((c.forest.tree (apply_mem_codomain hq hi)).2.1 hs) (h _ ht hq'))⟩

/-- A definable dense class below one tuple has a countable subfamily that
covers every sufficiently late tuple in its rectangle. -/
theorem cover_dense (c : Construction V) (hm : m ∈ ZFSet.omega) (hp : ZFSet.IsFunc m c.J p)
    {R : ZFSet.{u} → Prop} (hr : Definable1 V R)
    (h : ∀ q, ZFSet.IsFunc m c.J q → Below m q p → ∃ r, ZFSet.IsFunc m c.J r ∧
      Below m r q ∧ R r) :
    ∃ E ∈ V, IsCountableIn V E ∧ (∀ d ∈ E, ZFSet.IsFunc m c.J d ∧ R d) ∧
      ∃ β ∈ aleph1In V, ∀ t, Late c m β t → On m t p → ∃ d ∈ E, On m t d := by
  have hv := trans (omega_mem (M := V)) hm
  have hpv := func_mem hm c.forest.mem hp
  let D := ZFSet.sep (fun q ↦ R q ∨ Off c m p q) (ZFSet.funs m c.J)
  have hd : D ∈ V := sep_mem_of_definable (by zfdef [hr, def_off c]) (funs_mem hm c.forest.mem)
  have hD : Predense c.J m D := by
    refine ⟨fun _ h ↦ ZFSet.mem_funs.mp (ZFSet.mem_sep.mp h).1, fun q hq ↦ ?_⟩
    have hex : ∃ r, ZFSet.IsFunc m c.J r ∧ Below m r q ∧ (R r ∨ Off c m p r) := by
      rcases below_or_off c hm hq p with he | ⟨r, hr, hle, h⟩
      · obtain ⟨r, hr, hle, h⟩ := h q hq he
        exact ⟨_, hr, hle, .inl h⟩
      exact ⟨_, hr, hle, .inr h⟩
    obtain ⟨r, hr, hle, h⟩ := hex
    exact ⟨r, ZFSet.mem_sep.mpr ⟨ZFSet.mem_funs.mpr hr, h⟩,
      fun _ hi ↦ ⟨_, apply_mem_codomain hr hi, hle _ hi, fun _ h ↦ h⟩⟩
  obtain ⟨E, he, hs, hc, hE⟩ := c.countable_predense hm hd hD
  obtain ⟨β, hβ, hh⟩ := c.meeting hm he hE
  have hv' := sep_mem_of_definable hr he
  refine ⟨_, hv', isCountableIn_of_subset hv' he ZFSet.sep_subset hc,
    fun _ h ↦ ⟨hE.1 _ (ZFSet.mem_sep.mp h).1, (ZFSet.mem_sep.mp h).2⟩,
    _, hβ, fun t ht htp ↦ ?_⟩
  obtain ⟨d, hd, htd⟩ := hh t (ht.func hm) ht.2.1 ht.2.2
  have hr := (ZFSet.mem_sep.mp (hs hd)).2.resolve_right fun h ↦ h _ ht.1 htp htd
  exact ⟨d, ZFSet.mem_sep.mpr ⟨hd, hr⟩, htd⟩

end TopologyByExample.Forcing.CaptureTraces
