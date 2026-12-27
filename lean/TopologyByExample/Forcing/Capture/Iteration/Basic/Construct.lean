/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Iteration.Basic.Built
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Chain
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Size

/-!
# Constructing the iteration inside the ground model

Given a schedule and a uniform formula for the requirements, it
suffices to supply a family of ultrafilters in each relevant prefix extension.
The recursion itself, including the enumeration of the available
tree names, takes place inside the ground model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

namespace Plan

variable {M : CTM.{u}} {C : Plan M.carrier} {R : Requirement.{u}}
variable {i j k f g p q r e e' n ξ η Z d m y U X : ZFSet.{u}}

/-- Readiness for the next step asks only for actual ultrafilters in the
extensions by prefixes already satisfying the requirements. -/
def Ready (C : Plan M.carrier) (R : Requirement.{u}) (Z d : ZFSet.{u}) : Prop :=
  ∀ j ∈ C.κ, ∀ f, ∀ B : C.Built R Z d f j, ∀ G, ∀ hG : IsGeneric B.iter.poset G,
    ∃ U ∈ (M.extend _ hG).carrier, Narrow.IsUltra (M.extend _ hG).carrier U ∧
      R.test (M.extend _ hG).carrier U Z j (val G (apply d j))

/-- Readiness allowing the ultrafilter to vary between nodes. -/
def ReadyFamily (C : Plan M.carrier) (R : Requirement.{u}) (Z d : ZFSet.{u}) : Prop :=
  ∀ j ∈ C.κ, ∀ f, ∀ B : C.Built R Z d f j, ∀ G, ∀ hG : IsGeneric B.iter.poset G,
    ∃ U ∈ (M.extend _ hG).carrier, IsFamily (M.extend _ hG).carrier U ∧
      R.test (M.extend _ hG).carrier U Z j (val G (apply d j))

/-- A constant ultrafilter can be used as an assignment of ultrafilters. -/
theorem Ready.family (h : C.Ready R Z d) : C.ReadyFamily R Z d := by
  intro j hj f B G hG
  obtain ⟨U, hU, hu, ht⟩ := h j hj f B G hG
  exact ⟨U, hU, IsFamily.const hu, ht⟩

/-- The step relation is total on completed prefixes. -/
theorem Schedule.step_family (S : C.Schedule Z d) (hm : Numbering M.carrier m)
    (hCH : CHIn M.carrier) (hκ : C.κ ⊆ aleph2In M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hr : C.ReadyFamily R Z d)
    (hj : j ∈ C.κ) (B : C.Built R Z d f j) :
    ∃ y ∈ C.rows, C.Step R Z d m j f y := by
  have J := B.iter
  obtain ⟨U, hu⟩ := Requirement.exists_serves (R := R) rfl S.param J.mem (S.name J hj)
    (hr j hj f B)
  obtain ⟨X, hx⟩ := exists_table rfl hm hu.toFanName hCH (J.ccc hc) (C.size_stage hCH (hκ hj))
  exact ⟨_, C.row_mem_rows J.mem J.book hx.mem, (J.step_iff S hm hj).mpr ⟨U, X, hu, hx, rfl⟩⟩

/-- Internal construction with a prescribed numbering of the stems. -/
theorem Schedule.construct_family_with (S : C.Schedule Z d) (hm : Numbering M.carrier m)
    (hCH : CHIn M.carrier) (hκ : C.κ ⊆ aleph2In M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hr : C.ReadyFamily R Z d) :
    ∃ f ∈ funsIn M.carrier C.κ C.rows, ∃ I : C.Iter f C.κ, I.Realizes R Z d m := by
  obtain ⟨f, hf, hs⟩ := exists_ord_seq_of_step C.sys.coords C.ord C.rows_mem C.rows_empty
    (C.step_def R S.param S.slots hm.mem) (fun j hj g hg hgf hsteps ↦ by
      have hjm := trans C.sys.coords hj
      have hdom : j ⊆ dom g := by rw [dom_eq_of_isFunc hgf]
      obtain ⟨J, hj'⟩ := S.realizes R hm hjm (C.ord.mem hj) (C.ord.isTransitive j hj) hg
        (isFunction_of_isFunc hgf) hdom hsteps
      exact S.step_family hm hCH hκ hc hr hj ⟨J, m, hm, hj'⟩)
  obtain ⟨hfm, hff⟩ := (mem_funsIn C.sys.coords C.rows_mem).mp hf
  exact ⟨f, hf, S.realizes R hm C.sys.coords C.ord (fun _ h ↦ h) hfm (isFunction_of_isFunc hff)
    (by rw [dom_eq_of_isFunc hff]) hs⟩

/-- A coherent iteration of length at most `ω₂` serving all the scheduled requests. -/
theorem Schedule.construct_family (S : C.Schedule Z d) (hCH : CHIn M.carrier)
    (hκ : C.κ ⊆ aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hr : C.ReadyFamily R Z d) : ∃ f, C.Built R Z d f C.κ := by
  obtain ⟨m, hm⟩ := exists_numbering M.carrier
  obtain ⟨f, -, I, h⟩ := S.construct_family_with hm hCH hκ hc hr
  exact ⟨f, I, m, hm, h⟩

/-- Internal construction with a prescribed numbering, given a constant choice at each step. -/
theorem Schedule.construct_with (S : C.Schedule Z d) (hm : Numbering M.carrier m)
    (hCH : CHIn M.carrier) (hκ : C.κ ⊆ aleph2In M.carrier)
    (hc : HasCCC M.carrier (C.sys.poset C.sys.coords)) (hr : C.Ready R Z d) :
    ∃ f ∈ funsIn M.carrier C.κ C.rows, ∃ I : C.Iter f C.κ, I.Realizes R Z d m :=
  S.construct_family_with hm hCH hκ hc hr.family

/-- The construction when one ultrafilter can serve all nodes at each stage. -/
theorem Schedule.construct (S : C.Schedule Z d) (hCH : CHIn M.carrier)
    (hκ : C.κ ⊆ aleph2In M.carrier) (hc : HasCCC M.carrier (C.sys.poset C.sys.coords))
    (hr : C.Ready R Z d) : ∃ f, C.Built R Z d f C.κ :=
  S.construct_family hCH hκ hc hr.family

end Plan

end TopologyByExample.Forcing.CaptureIteration
