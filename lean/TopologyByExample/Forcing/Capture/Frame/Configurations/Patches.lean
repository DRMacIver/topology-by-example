/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Occurs
public import TopologyByExample.Forcing.Capture.Frame.Configurations.Order
public import TopologyByExample.Forcing.Model.FunctionValues

/-!
# Singling out a member of the support

A finite set of coordinate requirements can distinguish any given vertex
from finitely many others. Apply such a patch to a support, returning the
selected vertex when it is unique and the empty configuration otherwise.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Binary)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S C a x y : ZFSet.{u}}

/-- The countable set of finite tests for vertices. -/
def patches (V : Set ZFSet.{u}) [TransitiveModel V] : ZFSet.{u} :=
  finSubsetsIn V (ZFSet.prod ZFSet.omega ZFSet.omega)

/-- The patches form a set in the model. -/
theorem patches_mem : patches V ∈ V :=
  finSubsetsIn_mem (prod_mem omega_mem omega_mem)

/-- The patch family is internally countable. -/
theorem patches_count : IsCountableIn V (patches V) :=
  Capture.Coding.fin_countable (prod_mem omega_mem omega_mem) hasInjectionIn_omega_prod_omega

/-- Each patch is a configuration. -/
theorem patch_mem (h : Domain S) (hc : C ∈ patches V) : C ∈ S := by
  obtain ⟨hf, hs⟩ := (Capture.Coding.fin_iff (prod_mem omega_mem omega_mem)).mp hc
  refine h.finite hf fun z hz ↦ ?_
  obtain ⟨i, hi, j, hj, rfl⟩ := ZFSet.mem_prod.mp (hs hz)
  exact h.pair (h.nat hi) (h.nat hj)

/-- Distinct reals have a coordinate requirement distinguishing them. -/
theorem separate (hx : x ∈ omegaFunsIn V) (hy : y ∈ omegaFunsIn V) (hne : x ≠ y) :
    ∃ p ∈ x, p ∉ y := by
  have hxf := (mem_omegaFunsIn.mp hx).2
  have hyf := (mem_omegaFunsIn.mp hy).2
  obtain ⟨i, hi, -, hne⟩ := first_difference hxf hyf hne
  exact ⟨_, pair_apply_mem_of_isFunc hxf hi, fun he ↦
    hne (apply_eq_of_mem (isFunction_of_isFunc hyf) he).symm⟩

/-- A single finite patch isolates a prescribed real from a finite set of reals. -/
theorem isolate {H : Set ZFSet.{u}} (hf : H.Finite) (hr : ∀ y ∈ H, y ∈ omegaFunsIn V)
    (hx : x ∈ omegaFunsIn V) :
    ∃ C ∈ patches V, C ⊆ x ∧ ∀ y ∈ H, C ⊆ y → y = x := by
  induction H, hf using Set.Finite.induction_on with
  | empty =>
    exact ⟨_, (Capture.Coding.fin_iff (prod_mem omega_mem omega_mem)).mpr Small.empty,
      ZFSet.empty_subset _, fun _ h ↦ h.elim⟩
  | @insert y H _ _ ih =>
    obtain ⟨C, hc, hs, h⟩ := ih fun _ he ↦ hr _ (.inr he)
    by_cases he : y = x
    · refine ⟨_, hc, hs, fun z hz ↦ ?_⟩
      rcases hz with rfl | hz
      · exact fun _ ↦ he
      exact h _ hz
    obtain ⟨p, hp, hn⟩ := separate hx (hr _ (.inl rfl)) (Ne.symm he)
    have hv := prod_mem (omega_mem (M := V)) omega_mem
    have hi := ((Capture.Coding.fin_iff hv).mp hc).insert ((mem_omegaFunsIn.mp hx).2.1 hp)
    refine ⟨_, (Capture.Coding.fin_iff hv).mpr hi, fun _ hz ↦
      (ZFSet.mem_insert_iff.mp hz).elim (fun e ↦ e.symm ▸ hp) (fun h ↦ hs h), fun z hz ht ↦ ?_⟩
    rcases hz with rfl | hz
    · exact (hn (ht (ZFSet.mem_insert _ _))).elim
    exact h _ hz fun _ h ↦ ht (ZFSet.mem_insert_of_mem _ h)

/-- A vertex isolated by a patch in a support. -/
def Isolated (X S C a x : ZFSet.{u}) : Prop :=
  (a ∈ S ∧ x ∈ supp X a) ∧ (∀ p ∈ C, p ∈ x) ∧
    ∀ y ∈ S, (a ∈ S ∧ y ∈ supp X a) → (∀ p ∈ C, p ∈ y) → y = x

/-- Read the uniquely selected vertex, returning the empty set otherwise. -/
def Pick (X S C a x : ZFSet.{u}) : Prop :=
  Isolated X S C a x ∨ ((¬ ∃ y ∈ S, Isolated X S C a y) ∧ x = ∅)

namespace Base

variable (h : Base V X S)
include h

/-- The selection relation is first-order. -/
theorem def_pick : Definable3 V (Pick X S) := by
  have hs := h.mem_S
  have hi : Definable3 V (Isolated X S) := by
    unfold Isolated
    zfdef [h.def_occurs]
  unfold Pick
  zfdef [hi]

/-- Selection with a fixed patch gives a binary test. -/
theorem pick_test (hsec : Sections V X) (hc : C ∈ patches V) :
    Binary S (tests V X S) (Pick X S C) := by
  have alg := h.algebra hsec
  have hs := h.closed.full
  have hp := patch_mem h.domain hc
  have hi : Binary S (tests V X S) (Isolated X S C) := by
    unfold Isolated
    trace_def alg [h.occurs]
  unfold Pick
  trace_def alg [hi]

/-- Every supporting vertex is selected by some patch. -/
theorem selected (ha : a ∈ S) (hx : x ∈ supp X a) :
    ∃ C ∈ patches V, ∀ y ∈ S, Pick X S C a y → y = x := by
  obtain ⟨C, hc, hs, he⟩ := isolate (h.finite ha) (fun _ hy ↦ h.reals (h.atom ha hy))
    (h.reals (h.atom ha hx))
  have hi : Isolated X S C a x :=
    ⟨⟨ha, hx⟩, fun _ hp ↦ hs hp, fun _ _ hy hy' ↦ he _ hy.2 fun _ hp ↦ hy' _ hp⟩
  refine ⟨_, hc, fun y hy hp ↦ ?_⟩
  rcases hp with hp | hp
  · exact hi.2.2 _ hy hp.1 hp.2.1
  exact (hp.1 ⟨_, h.vertex (h.atom ha hx), hi⟩).elim

/-- Every patch gives a unique output. -/
theorem pick_unique (C a : ZFSet.{u}) : ∃! x, x ∈ S ∧ Pick X S C a x := by
  by_cases he : ∃ y ∈ S, Isolated X S C a y
  · obtain ⟨y, hy, hi⟩ := he
    refine ⟨_, ⟨hy, .inl hi⟩, fun x hx ↦ ?_⟩
    rcases hx.2 with h | h
    · exact hi.2.2 _ hx.1 h.1 h.2.1
    exact (h.1 ⟨_, hy, hi⟩).elim
  exact ⟨_, ⟨h.domain.empty, .inr ⟨he, rfl⟩⟩, fun x hx ↦
    (hx.2.resolve_left fun hi ↦ he ⟨_, hx.1, hi⟩).2⟩

end Base

end TopologyByExample.Forcing.CaptureFrame
