/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaProductsCompact

/-!
# From one productive factor to all finite subproducts

A common induction handles sequentiality, Fréchet selection and
countable tightness. It suffices that each factor preserves the
property under multiplication.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.Alpha.CompactProducts

universe u

variable {I : Type}

private def split (Y : Option I → Type u) [∀ i, TopologicalSpace (Y i)] :
    (∀ i, Y i) ≃ₜ Y none × (∀ i, Y (some i)) where
  toEquiv := Equiv.piOptionEquivProd
  continuous_toFun := (continuous_apply none).prodMk (continuous_pi fun i ↦ continuous_apply _)
  continuous_invFun := by
    apply continuous_pi
    intro i
    cases i with
    | none => exact continuous_fst
    | some i => exact (continuous_apply i).comp continuous_snd

/-- An induction principle for finite products where each single factor
preserves the property on the right. -/
theorem finite_products (P : ∀ Z : Type u, [TopologicalSpace Z] → Prop)
    (base : ∀ (Z : Type u) [TopologicalSpace Z] [Subsingleton Z], P Z)
    (congr : ∀ {Z W : Type u} [TopologicalSpace Z] [TopologicalSpace W],
      (Z ≃ₜ W) → P Z → P W)
    [Finite I] {Y : I → Type u} [∀ i, TopologicalSpace (Y i)]
    (step : ∀ i (Z : Type u) [TopologicalSpace Z], P Z → P (Y i × Z)) :
    P (∀ i, Y i) := by
  induction I using Finite.induction_empty_option with
  | of_equiv e ih =>
    exact congr (Homeomorph.piCongrLeft e)
      (ih (Y := fun i ↦ Y (e i)) fun i ↦ step (e i))
  | h_empty => exact base _
  | @h_option I _ ih =>
    exact congr (split Y).symm (step none _ (ih (Y := fun i ↦ Y (some i))
      fun i ↦ step (some i)))

/-- A finite product of regular countably compact sequential spaces is sequential. -/
theorem finite_sequential [Finite I] {Y : I → Type u} [∀ i, TopologicalSpace (Y i)]
    [∀ i, RegularSpace (Y i)] [∀ i, CountablyCompactSpace (Y i)]
    [∀ i, SequentialSpace (Y i)] : SequentialSpace (∀ i, Y i) := by
  refine finite_products (fun Z [_] ↦ SequentialSpace Z) ?_
    (fun e ↦ (Homeomorph.sequentialSpace_iff e).mp) (Y := Y) ?_
  · intro Z _ _
    infer_instance
  intro i Z _ h
  exact sequential

end TopologyByExample.Alpha.CompactProducts
