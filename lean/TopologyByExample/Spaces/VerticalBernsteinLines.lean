/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VerticalBernsteinResult
public import TopologyByExample.Spaces.BernsteinGroupSigma
public import Mathlib.LinearAlgebra.Complex.FiniteDimensional

/-!
# Traces on complex lines

The Bernstein trace on each nonconstant complex line remains Bernstein after
countable deletion.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.VerticalBernstein

open Cardinal CDHBernstein

variable {X : Set V} {u v : V}

theorem line_injective (hne : u ≠ v) : Injective (line u v) := by
  intro z w h
  exact smul_left_injective ℂ (sub_ne_zero.mpr (Ne.symm hne)) (add_left_cancel h)

theorem line_trace (hX : Bernstein X) (hne : u ≠ v) :
    Bernstein (line u v ⁻¹' X) :=
  hX.preimage (diff_line _ _).continuous (line_injective hne)

theorem trace_sigma {A : Set ℂ} (hA : Bernstein A) : RadialMore.SigmaConnected A :=
  BernsteinGroup.sigma hA (by rw [Complex.rank_real_complex]; exact one_lt_two)

theorem line_off (hX : Bernstein X) (hu : u ∈ H) (hne : u ≠ v) :
    Bernstein (line u v ⁻¹' off X) := by
  have hc : {z | (line u v z).1 = 0}.Countable :=
    countable_eq (f := fun z ↦ (line u v z).1) (g := fun _ ↦ (0 : ℂ))
      (diff_line _ _).fst (differentiable_const _) (z := 0)
      (by simpa only [line_zero] using (show u.1 ≠ 0 from hu))
  exact (line_trace hX hne).delete ((le_aleph0_iff_set_countable.mpr hc).trans_lt
    aleph0_lt_continuum)

theorem off_sigma (hX : Bernstein X) : RadialMore.SigmaConnected (off X) := by
  constructor
  intro f hf x y
  by_cases he : x.val = y.val
  · exact congrArg f (Subtype.ext he)
  let L := line x.val y.val ⁻¹' off X
  let e : L → off X := fun z ↦ ⟨_, z.property⟩
  have hc : Continuous e :=
    ((diff_line x.val y.val).continuous.comp continuous_subtypeVal).subtype_mk _
  let z : L := ⟨0, by simp [L]⟩
  let w : L := ⟨1, by simp [L]⟩
  have ez : e z = x := Subtype.ext (line_zero _ _)
  have ew : e w = y := Subtype.ext (line_one _ _)
  have h := (trace_sigma (line_off hX x.property.2 he)).out (f ∘ e)
    (fun n ↦ (hf n).preimage hc) z w
  rw [← ez, ← ew]
  exact h

end TopologyByExample.VerticalBernstein
