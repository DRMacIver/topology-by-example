/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.FundamentalGroupoid.FundamentalGroup
public import Mathlib.Topology.Homotopy.Product

/-!
# Fundamental group of an arbitrary product

The component maps are induced by evaluation. Their joint inverse is the
product of a family of loops, taken modulo homotopy relative to endpoints.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample

variable {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)] (x : ∀ i, X i)

/-- The fundamental group of a product is the product of the fundamental groups. -/
def fundamentalGroupPi :
    FundamentalGroup (∀ i, X i) x ≃* ∀ i, FundamentalGroup (X i) (x i) where
  toFun p i := FundamentalGroup.map (⟨_, continuous_apply i⟩ : C((∀ i, X i), X i)) x p
  invFun p := FundamentalGroup.fromPath (Path.Homotopic.pi fun i ↦ FundamentalGroup.toPath (p i))
  left_inv p := congrArg FundamentalGroup.fromPath (Path.Homotopic.pi_proj
    (FundamentalGroup.toPath p))
  right_inv p := funext fun i ↦ congrArg FundamentalGroup.fromPath
    (Path.Homotopic.proj_pi i fun j ↦ FundamentalGroup.toPath (p j))
  map_mul' p q := funext fun i ↦ map_mul (FundamentalGroup.map
    (⟨_, continuous_apply i⟩ : C((∀ i, X i), X i)) x) p q

@[simp]
theorem fundamentalGroupPi_apply (p : FundamentalGroup (∀ i, X i) x) (i : ι) :
    fundamentalGroupPi x p i =
      FundamentalGroup.map (⟨_, continuous_apply i⟩ : C((∀ i, X i), X i)) x p := rfl

end TopologyByExample
