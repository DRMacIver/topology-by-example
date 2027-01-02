/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.BasicFormula
public import TopologyByExample.Forcing.Internal.Sequences
public import TopologyByExample.Forcing.Internal.Compacta.Cluster
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Closures of images of index sets

Use the condition that each neighborhood meets a selected term directly, without
first computing the image as a set. It agrees with adherence to the range when
all indices are allowed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveZF M] {S : Space M}
  {τ f A B U x n : ZFSet.{u}}

/-- A point lies in the closure of the terms selected by `A`. -/
def TraceAdherent (τ f A x : ZFSet.{u}) : Prop :=
  ∀ U ∈ τ, x ∈ U → ∃ n ∈ A, apply f n ∈ U

derive_zf TraceAdherent

theorem ClusterAlong.traceAdherent (h : ClusterAlong τ f A x) : TraceAdherent τ f A x := by
  intro U hu hx
  obtain ⟨n, hn, -, he⟩ := h U hu hx _ ZFSet.omega_zero
  exact ⟨n, hn, he⟩

theorem TraceAdherent.mono (h : TraceAdherent τ f A x) (hs : A ⊆ B) : TraceAdherent τ f B x := by
  intro U hu hx
  obtain ⟨n, hn, h⟩ := h U hu hx
  exact ⟨n, hs hn, h⟩

theorem TraceAdherent.of_mem (hn : n ∈ A) : TraceAdherent τ f A (apply f n) :=
  fun _ _ h ↦ ⟨n, hn, h⟩

theorem TraceAdherent.adherent (h : TraceAdherent τ f A x) (hs : ∀ n ∈ A, apply f n ∈ U) :
    Adherent τ U x := by
  intro V hv hx
  obtain ⟨n, hn, h⟩ := h V hv hx
  exact ⟨_, hs n hn, h⟩

theorem missing_trace (h : ¬ TraceAdherent τ f A x) :
    ∃ U ∈ τ, x ∈ U ∧ ∀ n ∈ A, apply f n ∉ U := by
  unfold TraceAdherent at h
  push Not at h
  exact h

theorem TraceAdherent.union {X : ZFSet.{u}} (h : TraceAdherent τ f (A ∪ B) x)
    (ht : IsTopology M X τ) : TraceAdherent τ f A x ∨ TraceAdherent τ f B x := by
  by_contra! hn
  obtain ⟨U, hu, hux, ha⟩ := missing_trace hn.1
  obtain ⟨V, hv, hvx, hb⟩ := missing_trace hn.2
  obtain ⟨n, hn, h⟩ := h _ (ht.inter hu hv) (ZFSet.mem_inter.mpr ⟨hux, hvx⟩)
  exact (ZFSet.mem_union.mp hn).elim (fun h' ↦ ha n h' (ZFSet.mem_inter.mp h).1)
    (fun h' ↦ hb n h' (ZFSet.mem_inter.mp h).2)

namespace Space.Sequence

variable (d : S.Sequence)

/-- The set of indices whose values lie in a given set. -/
def trace (U : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun n ↦ apply d.graph n ∈ U) ZFSet.omega

theorem trace_mem (hu : U ∈ M) : d.trace U ∈ powersetIn M ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨by unfold trace; in_model, ZFSet.sep_subset⟩

theorem mem_trace : n ∈ d.trace U ↔ n ∈ ZFSet.omega ∧ apply d.graph n ∈ U := ZFSet.mem_sep

theorem trace_adherent_iff :
    TraceAdherent S.opens d.graph ZFSet.omega x ↔ Adherent S.opens d.range.val x := by
  refine ⟨fun h ↦ h.adherent fun _ hn ↦ d.mem_range hn, fun h U hu hx ↦ ?_⟩
  obtain ⟨y, hy, h⟩ := h U hu hx
  obtain ⟨n, hn, rfl⟩ := d.mem_range_iff.mp hy
  exact ⟨n, hn, h⟩

/-- The closure of a set of terms of an internal sequence. -/
def traceClosure (ha : A ∈ M) : S.Part where
  val := ZFSet.sep (TraceAdherent S.opens d.graph A) S.carrier
  mem := by in_model
  subset := ZFSet.sep_subset

theorem mem_traceClosure (ha : A ∈ M) :
    x ∈ (d.traceClosure ha).val ↔ x ∈ S.carrier ∧ TraceAdherent S.opens d.graph A x :=
  ZFSet.mem_sep

theorem traceClosure_closed (ha : A ∈ M) : (d.traceClosure ha).IsClosed := by
  refine S.open_of_nhds (d.traceClosure ha)ᶜ.mem fun x hx ↦ ?_
  obtain ⟨hx, hn⟩ := ZFSet.mem_sdiff.mp hx
  obtain ⟨U, hu, hxu, h⟩ := missing_trace fun h ↦ hn ((d.mem_traceClosure ha).mpr ⟨hx, h⟩)
  refine ⟨U, hu, hxu, fun y hy ↦ ZFSet.mem_sdiff.mpr ⟨S.topology.subset hu hy, fun h' ↦ ?_⟩⟩
  obtain ⟨n, hn, he⟩ := ((d.mem_traceClosure ha).mp h').2 U hu hy
  exact h n hn he

end Space.Sequence

end TopologyByExample.Forcing.Internal
