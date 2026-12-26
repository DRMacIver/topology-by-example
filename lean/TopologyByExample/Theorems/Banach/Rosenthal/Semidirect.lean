/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rosenthal.StrongAction
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.Topology.MetricSpace.Polish

/-!
# Topological semidirect products

The product topology makes a semidirect product a topological group if the
action is jointly continuous. In particular, a strongly continuous isometric
representation on a separable Banach space gives a Polish semidirect product
whenever the acting group is Polish.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

noncomputable section

open SemidirectProduct Topology TopologicalSpace

namespace TopologyByExample.Banach

namespace Semidirect

variable {G H : Type*} [Group G] [TopologicalSpace G] [Group H] [TopologicalSpace H]
  {ρ : G →* MulAut H}

/-- The product topology on a semidirect product. -/
scoped instance instTopology : TopologicalSpace (H ⋊[ρ] G) :=
  TopologicalSpace.induced equivProd inferInstance

/-- The identification with a product as topological spaces. -/
def coordinates : (H ⋊[ρ] G) ≃ₜ H × G :=
  { equivProd with
    continuous_toFun := continuous_induced_dom
    continuous_invFun := continuous_induced_rng.mpr continuous_id }

/-- The normal factor embeds in the product. -/
theorem continuous_inl : Continuous (inl : H → H ⋊[ρ] G) :=
  coordinates.isEmbedding.continuous_iff.mpr (continuous_id.prodMk continuous_const)

/-- The acting group embeds in the product. -/
theorem continuous_inr : Continuous (inr : G → H ⋊[ρ] G) :=
  coordinates.isEmbedding.continuous_iff.mpr (continuous_const.prodMk continuous_id)

/-- A product of Polish factors is Polish. -/
scoped instance instPolishSpace [PolishSpace H] [PolishSpace G] :
    PolishSpace (H ⋊[ρ] G) :=
  coordinates.isClosedEmbedding.polishSpace

/-- Joint continuity of the action suffices for the group laws to be continuous. -/
theorem isTopologicalGroup [IsTopologicalGroup G] [IsTopologicalGroup H]
    (hc : Continuous fun p : G × H ↦ ρ p.1 p.2) : IsTopologicalGroup (H ⋊[ρ] G) := by
  have hl : Continuous (left : H ⋊[ρ] G → H) := continuous_fst.comp coordinates.continuous
  have hr : Continuous (right : H ⋊[ρ] G → G) := continuous_snd.comp coordinates.continuous
  refine { continuous_mul := coordinates.isEmbedding.continuous_iff.mpr ?_,
           continuous_inv := coordinates.isEmbedding.continuous_iff.mpr ?_ }
  · exact ((hl.comp continuous_fst).mul (hc.comp
      ((hr.comp continuous_fst).prodMk (hl.comp continuous_snd)))).prodMk
        ((hr.comp continuous_fst).mul (hr.comp continuous_snd))
  · exact (hc.comp (hr.inv.prodMk hl.inv)).prodMk hr.inv

end Semidirect

namespace StrongLinearAction

open scoped Semidirect

variable {G E : Type*} [Group G] [TopologicalSpace G]
  [NormedAddCommGroup E] [NormedSpace ℝ E] (π : StrongLinearAction G E)

/-- The action by group automorphisms of the underlying additive group. -/
def toMulAut : G →* MulAut (Multiplicative E) where
  toFun g :=
    { toFun x := .ofAdd (π.act g x.toAdd)
      invFun x := .ofAdd (π.act g⁻¹ x.toAdd)
      left_inv x := by
        change Multiplicative.ofAdd (π.act g⁻¹ (π.act g x.toAdd)) = _
        rw [← π.mul_act, inv_mul_cancel, π.one_act]
        rfl
      right_inv x := by
        change Multiplicative.ofAdd (π.act g (π.act g⁻¹ x.toAdd)) = _
        rw [← π.mul_act, mul_inv_cancel, π.one_act]
        rfl
      map_mul' x y := congrArg Multiplicative.ofAdd (map_add (π.act g) x.toAdd y.toAdd) }
  map_one' := MulEquiv.ext fun x ↦ congrArg Multiplicative.ofAdd (π.one_act x.toAdd)
  map_mul' g h := MulEquiv.ext fun x ↦ congrArg Multiplicative.ofAdd (π.mul_act g h x.toAdd)

/-- Semidirect product by a strongly continuous isometric representation. -/
abbrev AffineGroup := Multiplicative E ⋊[π.toMulAut] G

/-- The group operations are continuous on the semidirect product. -/
theorem isTopologicalGroup_affineGroup [IsTopologicalGroup G] :
    IsTopologicalGroup π.AffineGroup :=
  Semidirect.isTopologicalGroup π.continuous

/-- The translation by a vector as an element of the semidirect product. -/
def translation (x : E) : π.AffineGroup := inl (.ofAdd x)

/-- Translations compose by addition. -/
theorem translation_add (x y : E) :
    π.translation (x + y) = π.translation x * π.translation y :=
  map_mul (inl : Multiplicative E →* π.AffineGroup) (.ofAdd x) (.ofAdd y)

/-- Translations depend continuously on the vector. -/
theorem continuous_translation : Continuous π.translation :=
  Semidirect.continuous_inl (ρ := π.toMulAut)

/-- Moving a translation across a linear transformation applies it to the vector. -/
theorem inr_translation (g : G) (x : E) :
    inr g * π.translation x = π.translation (π.act g x) * inr g := by
  change inr g * π.translation x =
    (inl (π.toMulAut g (.ofAdd x)) : π.AffineGroup) * inr g
  rw [inl_aut, map_inv, mul_assoc, inv_mul_cancel, mul_one]
  rfl

end StrongLinearAction

end TopologyByExample.Banach
