/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra
public import TopologyByExample.Forcing.Cardinals.AlephOneBounds
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Countable families of measurable maps

Choose the map for each entry of a countable collection of single-valued
relations. The pointwise finite-set operation preserves measurability of
their graphs, so the resulting closure is again a countable family of
measurable maps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Binary Read row)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S I A U K E a x f : ZFSet.{u}} {R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- A countable collection of total maps with measurable graphs. -/
structure Maps (V : Set ZFSet.{u}) [TransitiveModel V] (X S A : ZFSet.{u}) : Prop where
  mem : A ∈ V
  count : IsCountableIn V A
  sub : A ⊆ tuples V S S
  meas : ∀ f ∈ A, Binary S (tests V X S) (row f)

/-- Take the union of two countable collections. -/
theorem Maps.union (h : Maps V X S A) (h' : Maps V X S K) : Maps V X S (A ∪ K) :=
  ⟨union_mem h.mem h'.mem, isCountableIn_union h.mem h'.mem h.count h'.count,
    fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h₁ ↦ h.sub h₁) (fun h₂ ↦ h'.sub h₂),
    fun _ he ↦ (ZFSet.mem_union.mp he).elim (fun h₁ ↦ h.meas _ h₁) (fun h₂ ↦ h'.meas _ h₂)⟩

/-- Read a function through its graph. -/
theorem row_iff (hf : ZFSet.IsFunc S U f) (ha : a ∈ S) : row f a x ↔ apply f a = x :=
  ⟨fun h ↦ apply_eq_of_mem (isFunction_of_isFunc hf) h, fun h ↦ h ▸ pair_apply_mem_of_isFunc hf ha⟩

namespace Base

variable (h : Base V X S)
include h

/-- Collect the maps described by a uniform sequence of tests. -/
theorem maps (hi : I ∈ V) (hc : IsCountableIn V I) (hd : Definable3 V R)
    (ht : ∀ i ∈ I, Binary S (tests V X S) (R i))
    (hu : ∀ i ∈ I, ∀ a ∈ S, ∃! x, x ∈ S ∧ R i a x) :
    ∃ A, Maps V X S A ∧ ∀ i ∈ I, ∃ f ∈ A, ∀ a ∈ S, R i a (apply f a) := by
  have hs := h.mem_S
  have hr : Definable2 V fun i f ↦ ∀ a ∈ S, R i a (apply f a) := by
    zfdef [hd]
  obtain ⟨F, hF, hff, h'⟩ := exists_selector_of_definable hi (tuples_mem _ hs _ hs) hr
    fun i hii ↦ by
      have hiv := trans hi hii
      have hd' : Definable2 V (R i) := by zfdef [hd]
      obtain ⟨f, hf, hff, h⟩ := exists_selector_of_definable hs hs hd'
        fun _ ha ↦ (hu _ hii _ ha).exists
      exact ⟨_, (mem_funsIn hs hs).mpr ⟨hf, hff⟩, h⟩
  have hsub : ran F ⊆ tuples V S S := by
    intro f hf
    obtain ⟨i, hi⟩ := mem_ran.mp hf
    exact (ZFSet.pair_mem_prod.mp (hff.1 hi)).2
  refine ⟨_, ⟨ran_mem hF, isCountableIn_ran hi hc hF hff, hsub, fun f hf ↦ ?_⟩,
    fun _ he ↦ ⟨_, mem_ran.mpr ⟨_, pair_apply_mem_of_isFunc hff he⟩, h' _ he⟩⟩
  have hfun := ((mem_funsIn hs hs).mp (hsub hf)).2
  obtain ⟨i, hii, rfl⟩ := (CohenSymmetry.range_iff hff).mp hf
  refine Read.of_iff h.domain (ht _ hii) fun ρ hρ ↦ ?_
  rw [row_iff hfun (hρ 0)]
  exact ⟨fun hr ↦ (hu _ hii _ (hρ 0)).unique
    ⟨apply_mem_codomain hfun (hρ 0), h' _ hii _ (hρ 0)⟩ ⟨hρ 1, hr⟩,
    fun he ↦ he ▸ h' _ hii _ (hρ 0)⟩

/-- A countable union of readable binary relations is readable. -/
theorem union_rows (he : E ∈ V) (hc : IsCountableIn V E)
    (ht : ∀ f ∈ E, Binary S (tests V X S) (row f)) :
    Binary S (tests V X S) (fun a x ↦ ∃ f ∈ E, row f a x) := by
  intro e hh
  have h₁ := expr_internal h.mem_S (hh 0)
  have h₂ := expr_internal h.mem_S (hh 1)
  have hd : Definable2 V fun f z ↦ row f (e 0 z) (e 1 z) := by
    unfold row
    zfdef [h₁.mem, h₁.defn, h₂.mem, h₂.defn]
  exact h.closed.indexed h.mem_S he hc hd fun _ hf ↦ ht _ hf e hh

/-- A finite set of maps with measurable graphs gives another such map. -/
theorem bundle_meas (hsec : Sections V X) (he : E ∈ V) (hc : IsCountableIn V E)
    (hs : E ⊆ tuples V S S) (ht : ∀ f ∈ E, Binary S (tests V X S) (row f))
    (hf : f ∈ tuples V S S) (hb : Bundle S E f) :
    Binary S (tests V X S) (row f) := by
  have alg := h.algebra hsec
  have hu := h.union_rows he hc ht
  have hr : Binary S (tests V X S) (fun a x ↦ ∀ y ∈ S, y ∈ x ↔ ∃ g ∈ E, row g a y) := by
    trace_def alg [hu]
  have hff := ((mem_funsIn h.mem_S h.mem_S).mp hf).2
  refine Read.of_iff h.domain hr fun ρ hρ ↦ ?_
  change (∀ y ∈ S, y ∈ ρ 1 ↔ ∃ g ∈ E, row g (ρ 0) y) ↔ row f (ρ 0) (ρ 1)
  rw [row_iff hff (hρ 0)]
  have h₁ (y) : y ∈ apply f (ρ 0) ↔ ∃ g ∈ E, row g (ρ 0) y :=
    (hb.mem (hρ 0)).trans (exists_congr fun g ↦ and_congr_right fun hg ↦
      (row_iff ((mem_funsIn h.mem_S h.mem_S).mp (hs hg)).2 (hρ 0)).symm)
  refine ⟨fun h' ↦ ZFSet.ext fun y ↦ ?_, fun e y _ ↦ e ▸ h₁ y⟩
  by_cases hy : y ∈ S
  · exact (h₁ y).trans (h' y hy).symm
  exact iff_of_false (fun he ↦ hy (h.domain.trans (apply_mem_codomain hff (hρ 0)) he))
    (fun he ↦ hy (h.domain.trans (hρ 1) he))

/-- Close a collection of maps under pointwise formation of finite sets. -/
theorem close_maps (hsec : Sections V X) (hk : Maps V X S K) :
    ∃ A, Maps V X S A ∧ K ⊆ A ∧
      ∀ E, Small A E → ∃ f ∈ A, Bundle S E f := by
  have hs := h.mem_S
  have ho := bundle_operation h.domain hs hs
  have hd : Definable2 V (Bundle S) := by zfdef [def_bundle]
  obtain ⟨A, ha, hb, hc⟩ := build (tuples_mem _ hs _ hs) hd ho hk.mem hk.sub
  have hsub := hb.closed.2.1
  refine ⟨A, ⟨ha, hc hk.count, hsub, ?_⟩, hb.closed.1, fun E he ↦ ?_⟩
  · refine hb.ind (fun f ↦ Binary S (tests V X S) (row f)) hk.meas
      fun E he ih _ hf hB ↦ ?_
    have hv := small_mem ha he
    exact h.bundle_meas hsec hv (isCountableIn_of_isFiniteIn hv (isFiniteIn_of_finite hv he.1))
      (fun _ h ↦ hsub (he.2 h)) ih hf hB
  obtain ⟨f, hf, hB⟩ := (ho E ⟨he.1, fun _ h ↦ hsub (he.2 h)⟩).exists
  exact ⟨_, hb.closed.2.2 E he _ hf hB, hB⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
