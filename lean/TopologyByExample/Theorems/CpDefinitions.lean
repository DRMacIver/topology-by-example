/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Operators.PointwiseFunctionSpace

/-!
# `C_p`-spaces as subtypes and `l`-equivalence

The pointwise function space `C_p(X, Y)` is `TopologyByExample.PointwiseFunctionSpace X Y`. It is
often convenient to work instead with the subtype `{f : X → Y // Continuous f}` of the product
`X → Y`, with the subspace topology. `PointwiseFunctionSpace.homeomorphSubtype` identifies the two.

`TopologyByExample.LEquivalent X Y` says that `C_p(X)` and `C_p(Y)` (real-valued functions, in
the subtype presentation) are linearly homeomorphic.

The definition of `l`-equivalence was written by Antigravity (Google's AI model); it was
factored out, and the homeomorphism added, by Claude (Anthropic's AI model) under the direction
of David R. MacIver, who reviews this file and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

universe u v

namespace PointwiseFunctionSpace

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- `C_p(X, Y)` is homeomorphic to the subspace of continuous functions in the product
`X → Y`. -/
def homeomorphSubtype : PointwiseFunctionSpace X Y ≃ₜ {f : X → Y // Continuous f} where
  toFun f := ⟨f.toFun, f.toContinuousMap.continuous⟩
  invFun f := ⟨⟨f.val, f.property⟩⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (isEmbedding_toFun.continuous).subtype_mk _
  continuous_invFun := by
    rw [isEmbedding_toFun.isInducing.continuous_iff]
    exact continuous_subtypeVal

/-- The function underlying the image of `f` is `f` itself. -/
@[simp]
theorem homeomorphSubtype_apply_coe (f : PointwiseFunctionSpace X Y) :
    (homeomorphSubtype f : X → Y) = f.toFun :=
  rfl

end PointwiseFunctionSpace

/-- The space `C_p(X)` of continuous real-valued functions on `X` equipped with the topology of
pointwise convergence (induced from `X → ℝ`). -/
def CpSpace (X : Type u) [TopologicalSpace X] : Type u :=
  {f : X → ℝ // Continuous f}

/-- Pointwise convergence topology on `C_p(X)`. -/
instance instTopologicalSpaceCpSpace (X : Type u) [TopologicalSpace X] :
    TopologicalSpace (CpSpace X) :=
  instTopologicalSpaceSubtype

/-- `C_p(X)` is Tychonoff, as a subspace of the product `X → ℝ`. -/
instance instT35SpaceCpSpace (X : Type u) [TopologicalSpace X] : T35Space (CpSpace X) :=
  inferInstanceAs (T35Space {f : X → ℝ // Continuous f})

/-- Two spaces `X` and `Y` are *`l`-equivalent* if there is a linear homeomorphism between
`C_p(X)` and `C_p(Y)`, presented as spaces of continuous real-valued functions with the topology
of pointwise convergence. -/
def LEquivalent (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  ∃ h : {f : X → ℝ // Continuous f} ≃ₜ {f : Y → ℝ // Continuous f},
    (∀ f g : {f : X → ℝ // Continuous f}, ∀ x : Y,
      (h ⟨fun t => f.val t + g.val t, f.property.add g.property⟩).val x =
      (h f).val x + (h g).val x) ∧
    (∀ (c : ℝ) (f : {f : X → ℝ // Continuous f}) (x : Y),
      (h ⟨fun t => c * f.val t,
        (continuous_const : Continuous fun _ : X => c).mul f.property⟩).val x =
      c * (h f).val x)

end TopologyByExample
