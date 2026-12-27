/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Frame.Formula.Guide
public import TopologyByExample.Forcing.Capture.Frame.Formula.Operations
public import TopologyByExample.Forcing.Capture.Iteration.Basic.Terms
public import TopologyByExample.Forcing.Capture.Steps.Fan.Basic

/-!
# Uniform codes for node-dependent ultrafilters

A single ultrafilter is its own code when used at every node. For a
varying assignment use its graph. Membership of the entire set of
natural numbers distinguishes the two representations.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureIteration

open TransitiveModel

open TreePoset CaptureFormula

variable {V : Set ZFSet.{u}} [TransitiveModel V] {U t A : ZFSet.{u}}

/-- Decode the ultrafilter at one node. -/
def fanAt (U t : ZFSet.{u}) : ZFSet.{u} := by
  classical
  exact if ZFSet.omega ∈ U then U else apply U t

/-- A code supplies a nonprincipal ultrafilter at every node. -/
def IsFamily (V : Set ZFSet.{u}) [TransitiveModel V] (U : ZFSet.{u}) :=
  ∀ t ∈ finSeqs ZFSet.omega, Narrow.IsUltra V (fanAt U t)

/-- Reading an ordinary ultrafilter always gives that same ultrafilter. -/
theorem fanAt_const (h : Narrow.IsUltra V U) : fanAt U t = U := by
  rw [fanAt, ite_eq_left h.top]

/-- An ordinary ultrafilter can serve as a constant assignment. -/
theorem IsFamily.const (h : Narrow.IsUltra V U) : IsFamily V U := by
  intro t _
  rw [fanAt_const h]
  exact h

/-- No graph of ordered pairs contains the ordinal `ω` itself. -/
theorem not_mem_graph (h : IsFunction U) : ZFSet.omega ∉ U := by
  intro hw
  obtain ⟨a, b, he⟩ := h.1 _ hw
  have hz : (∅ : ZFSet.{u}) ∈ ZFSet.omega := zfNat_mem_omega 0
  rw [he, ZFSet.pair, ZFSet.mem_pair] at hz
  rcases hz with hz | hz
  · exact ZFSet.notMem_empty a (hz.symm ▸ ZFSet.mem_singleton.mpr rfl)
  exact ZFSet.notMem_empty a (hz.symm ▸ ZFSet.mem_pair.mpr (.inl rfl))

/-- Reading a graph of ultrafilters is evaluation of the graph. -/
theorem fanAt_graph (h : IsFunction U) : fanAt U t = apply U t := by
  rw [fanAt, ite_eq_right (not_mem_graph h)]

/-- A graph of ultrafilters can serve as a varying assignment. -/
theorem IsFamily.graph (h : IsFunction U)
    (hf : ∀ t ∈ finSeqs ZFSet.omega, Narrow.IsUltra V (apply U t)) : IsFamily V U := by
  intro t ht
  rw [fanAt_graph h]
  exact hf t ht

/-- Decoding is internal. -/
theorem fanAt_mem (hU : U ∈ V) (ht : t ∈ V) : fanAt U t ∈ V := by
  unfold fanAt
  split
  · exact hU
  exact apply_mem hU ht

/-- Uniform term for the node ultrafilter. -/
theorem fan_term {x y : ∀ (V : Set ZFSet.{u}) [TransitiveModel V],
    (ℕ → ZFSet.{u}) → ZFSet.{u}} (hx : Term x) (hy : Term y) :
    Term fun V _ ρ ↦ fanAt (x V ρ) (y V ρ) := by
  have hd : Uniform.{u} fun _ _ ρ ↦ (ZFSet.omega ∈ ρ 1 → ρ 0 = ρ 1) ∧
      (ZFSet.omega ∉ ρ 1 → ρ 0 = apply (ρ 1) (ρ 2)) := by
    uform [Term.value]
  have h : Uniform.{u} fun _ _ ρ ↦ ρ 0 = fanAt (ρ 1) (ρ 2) :=
    hd.of_iff fun _ _ ρ _ ↦ by
      by_cases hs : ZFSet.omega ∈ ρ 1 <;> simp [fanAt, hs]
  exact ⟨fun V _ ρ h ↦ fanAt_mem (hx.mem V ρ h) (hy.mem V ρ h),
    app₃ (R := fun _ _ y x z ↦ y = fanAt x z) h (.var 0) hx.shift hy.shift⟩

/-- Being a code for a family of ultrafilters is uniform. -/
theorem family_uniform : Uniform.{u} fun V _ ρ ↦ IsFamily V (ρ 0) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ t ∈ V, (∃ n ∈ ZFSet.omega, ZFSet.IsFunc n ZFSet.omega t) →
      Narrow.IsUltra V (fanAt (ρ 0) t) := by
    uform [CaptureFormula.ultra, fan_term]
  exact h.of_iff fun _ _ _ _ ↦
    ⟨fun hf t ht ↦ hf t (trans (finSeqs_mem_of_mem omega_mem) ht) (mem_finSeqs.mp ht),
      fun hf t _ ht ↦ hf t (mem_finSeqs.mpr ht)⟩

/-- The system attached to a family code. -/
def familySystem (hU : U ∈ V) (h : IsFamily V U) : CaptureFan.System V where
  fan := fanAt U
  mem := fun _ ht ↦ fanAt_mem hU ht
  defn := by
    by_cases hu : ZFSet.omega ∈ U
    · simp only [fanAt, ite_eq_left hu]
      zfdef
    simp only [fanAt, ite_eq_right hu]
    zfdef [apply_def (V := V), apply_internal (V := V)]
  ultra := h

/-- From a constant code we recover the constant system. -/
theorem family_const (hU : U ∈ V) (h : IsFamily V U) (hu : Narrow.IsUltra V U) :
    familySystem hU h = CaptureFan.const hU hu := by
  have he : fanAt U = fun _ ↦ U := funext fun _ ↦ fanAt_const hu
  generalize h₀ : familySystem hU h = F
  have he' : F.fan = fun _ ↦ U := by rw [← h₀]; exact he
  cases F with
  | mk f hm hd hf =>
    change f = _ at he'
    subst f
    rfl

end TopologyByExample.Forcing.CaptureIteration
