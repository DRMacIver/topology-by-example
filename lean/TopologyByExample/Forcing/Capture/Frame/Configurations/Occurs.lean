/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Configurations.Algebra

/-!
# Tests for the vertices and their occurrence

Every configuration has a presentation whose variables enumerate its
support without repetitions. Conversely, each supporting vertex occurs
in every presentation. This characterizes occurrence by an internal test.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureFrame

open TransitiveModel CaptureVertices CaptureTraces
open Capture.Trace (Domain Small)

open Capture.Trace (Binary Read Constants)

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X S a m t f x D : ZFSet.{u}}

namespace Base

variable (h : Base V X S)
include h

/-- Every countable internal subset of the domain is a test. -/
theorem countable (hd : D ∈ V) (hs : D ⊆ S) (hc : IsCountableIn V D) :
    D ∈ tests V X S := by
  refine h.mem_tests.mpr ⟨hd, hs, fun m hm f hf ↦ ?_⟩
  have hv := trans (omega_mem (M := V)) hm
  have hfv := trans (charts_mem h.mem_X h.mem_S _ hv) hf
  have he : Definable2 V fun x t ↦ apply f t = x := by zfdef [def_app, app_mem]
  refine (Test.ex h.mem_X hv hd hc he fun x hx ↦ ?_).of_iff fun _ _ ↦ ?_
  · exact h.reduce hm hf .var (fun _ z ↦ z = x) fun e ↦ h.eq_const hv e (hs hx)
  exact ⟨fun ⟨_, hy, e⟩ ↦ e.symm ▸ hy, fun he ↦ ⟨_, he, rfl⟩⟩

/-- The natural numbers form a test. -/
theorem naturals : ZFSet.omega ∈ tests V X S :=
  h.countable omega_mem h.domain.nat isCountableIn_omega

/-- Any internal countable set of vertices supplies constants. -/
theorem constants (hd : D ∈ V) (hs : D ⊆ X) (hc : IsCountableIn V D) :
    Constants V X (tests V X S) D :=
  ⟨hs, h.countable hd (fun _ he ↦ h.vertex (hs he)) hc, hc⟩

/-- Whether a family gives a vertex is determined by its outer constructor. -/
theorem is_vertex (hm : m ∈ V) (e : Family V X m) :
    Test V X m fun t ↦ run e t ∈ X := by
  cases e with
  | label v =>
    exact (Test.const h.mem_X hm True).of_iff fun _ ht ↦ iff_of_true trivial (v.vertex ht)
  | node n g =>
    exact (Test.const h.mem_X hm False).of_iff fun _ ht ↦
      (iff_false_intro fun he ↦ h.infinite he (h.run_small g ht).1).symm

/-- The vertices form a test. -/
theorem vertices : X ∈ tests V X S :=
  h.mem_tests.mpr ⟨h.mem_X, h.vertex, fun _ hm _ hf ↦
    h.reduce hm hf .var (fun _ z ↦ z ∈ X) (h.is_vertex (trans omega_mem hm))⟩

/-- The support of a chart value is contained in the entries of the tuple. -/
theorem chart_support (hm : m ∈ ZFSet.omega) (hf : f ∈ charts V X S m)
    (ht : t ∈ tuples V X m) (hx : x ∈ supp X (apply f t)) :
    ∃ i ∈ m, apply t i = x := by
  obtain ⟨e, he⟩ := h.expression hm hf
  rw [he _ ht, CaptureFrame.value, h.supp_eval e (h.entry_mem hm ht)] at hx
  obtain ⟨i, -, rfl⟩ := hx
  exact ⟨_, i.property, rfl⟩

/-- A tuple listing a support exactly admits a chart for the configuration.
Such a tuple can always be chosen without repetitions. -/
theorem exact_cover (ha : a ∈ S) :
    ∃ m ∈ ZFSet.omega.{u}, ∃ f ∈ charts V X S m, ∃ t ∈ tuples V X m,
      apply f t = a ∧ Distinct m t ∧ ∀ i ∈ m, apply t i ∈ supp X a := by
  obtain ⟨n, g, hi, he⟩ := enumerate (h.finite ha)
  have hm := zfNat_mem_omega.{u} n
  have hg (i) : g i ∈ supp X a := he ▸ Set.mem_range_self i
  have ht := (mem_tuples h.mem_X hm).mpr (tuple_func fun i ↦ h.atom ha (hg i))
  obtain ⟨f, hf, hh⟩ := h.chart_at hm ht ha fun x hx ↦ by
    rw [← he] at hx
    obtain ⟨i, rfl⟩ := hx
    exact ⟨_, index_mem i, tuple_apply _ _⟩
  refine ⟨_, hm, _, hf, _, ht, hh, fun i hi' j hj he ↦ ?_, fun i hi ↦ ?_⟩
  · obtain ⟨i, rfl⟩ := index_cases hi'
    obtain ⟨j, rfl⟩ := index_cases hj
    rw [tuple_apply, tuple_apply] at he
    rw [hi he]
  obtain ⟨i, rfl⟩ := index_cases hi
  rw [tuple_apply]
  exact hg i

/-- Support membership on configurations is definable. -/
theorem def_occurs : Definable2 V fun x a ↦ a ∈ S ∧ x ∈ supp X a := by
  have hs := h.mem_S
  have hx := h.mem_X
  have hd : Definable2 V fun x a ↦ a ∈ S ∧ ∀ m ∈ ZFSet.omega.{u},
      ∀ f ∈ charts V X S m, ∀ t ∈ tuples V X m, apply f t = a → ∃ i ∈ m, apply t i = x := by
    zfdef [def_charts hx hs, charts_mem hx hs, def_tuples, tuples_mem, def_app, app_mem]
  refine hd.of_iff fun ρ _ ↦ and_congr_right fun ha ↦ ⟨fun hr ↦ ?_, ?_⟩
  · obtain ⟨m, hm, f, hf, t, ht, he, -, hs⟩ := h.exact_cover ha
    obtain ⟨i, hi, e⟩ := hr _ hm _ hf _ ht he
    exact e ▸ hs _ hi
  intro hx m hm f hf t ht he
  exact h.chart_support hm hf ht (he.symm ▸ hx)

/-- The support membership test is Borel along each pair of families. -/
theorem family_occurs (hm : m ∈ V) (a b : Family V X m) :
    Test V X m fun t ↦ run a t ∈ supp X (run b t) := by
  refine (finite_ex h.mem_X hm b.finite fun v _ ↦ h.eq_families hm (.label v) a).of_iff
    fun t ht ↦ ?_
  change _ ↔ run a t ∈ supp X (b.eval (fun v ↦ v.get t))
  rw [h.supp_eval b (fun v ↦ v.vertex ht)]
  rfl

/-- Support membership is readable on configurations. -/
theorem occurs : Binary S (tests V X S) fun x z ↦ x ∈ supp X z := by
  have hb := h.binary h.def_occurs fun _ hm a b ↦
    (h.family_occurs (trans omega_mem hm) a b).of_iff fun _ ht ↦
      (and_iff_right (h.run_mem b ht)).symm
  exact Read.of_iff h.domain hb fun _ hρ ↦ and_iff_right (hρ 1)

end Base

end TopologyByExample.Forcing.CaptureFrame
