/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.TuningSymmetry
public import TopologyByExample.Spaces.MandelbrotSet
import TopologyByExample.Theorems.CantorAvoidance

/-!
# Cantor sets on the real trace

Two reflection-invariant tuning maps produce a closed Cantor set on
the real line once every infinite tuning word shrinks to one point.
The construction allows countably many prescribed exceptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology Function Metric MLC MLC.Crossing

namespace TopologyByExample.Tuning

variable {T : TuningData}

/-- The real part identifies a compact family of real parameters with
a closed subset of the real line. -/
theorem isClosedEmbedding_re_of_real {A : Type*} [TopologicalSpace A] [CompactSpace A]
    {F : A → M} (hf : IsClosedEmbedding F) (hr : ∀ x, conjM (F x) = F x) :
    IsClosedEmbedding (fun x ↦ (F x : ℂ).re) := by
  have he (x : A) : ((F x : ℂ).re : ℂ) = (F x : ℂ) :=
    Complex.conj_eq_iff_re.mp (congrArg Subtype.val (hr x))
  refine (Complex.continuous_re.comp (continuous_subtypeVal.comp hf.continuous)).isClosedEmbedding
    fun x y h ↦ hf.injective (Subtype.ext ?_)
  exact (he x).symm.trans ((congrArg Complex.ofReal h).trans (he y))

/-- A closed copy of the binary sequence space on the real line made
up of infinitely renormalisable parameters, avoiding countably many values. -/
theorem exists_real_cantor
    (hs : ∀ l, Tendsto (fun n ↦ diam (levels T l n)) atTop (𝓝 0))
    {i j : T.P} (hij : i ≠ j) (hi : Function.Commute (T.τ i) conjM)
    (hj : Function.Commute (T.τ j) conjM) {D : Set ℝ} (hd : D.Countable) :
    ∃ f : (ℕ → Bool) → ℝ, IsClosedEmbedding f ∧
      ∀ x, f x ∉ D ∧ ∃ z : M, T.InfRen z ∧ (z : ℂ) = f x := by
  let ι : Bool → T.P := fun b ↦ if b then i else j
  have hin : Injective ι := Bool.injective_iff.mpr hij.symm
  have hsym (b : Bool) : Function.Commute (T.τ (ι b)) conjM := by
    cases b
    · exact hj
    · exact hi
  obtain ⟨F, hf, hr, hc, -⟩ := exists_real_coding hs hin hsym
  obtain ⟨f, he, hm⟩ := exists_closedEmbedding_in_range_sdiff_countable
    (isClosedEmbedding_re_of_real hf hc) (x := fun _ ↦ false) univ_mem hd
  refine ⟨f, he, fun x ↦ ?_⟩
  obtain ⟨⟨⟨y, hy⟩, -⟩, hx⟩ := hm (mem_range_self x)
  refine ⟨hx, F y, hr y, ?_⟩
  rw [← hy]
  exact (Complex.conj_eq_iff_re.mp (congrArg Subtype.val (hc y))).symm

end TopologyByExample.Tuning
