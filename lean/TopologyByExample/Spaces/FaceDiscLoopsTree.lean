/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.PromotedCorePart02
public import Mathlib.GroupTheory.SpecificGroups.Cyclic

/-!
# Two tests for the edge-path group of a poset

Changing the labels at vertices lets one test generation using any convenient
system of routes. An integer cocycle whose sum around a circuit is nonzero
detects an infinite fundamental group.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public noncomputable section

open CategoryTheory

namespace TopologyByExample.FinitePoset.EdgePath

variable {X : Type*} [PartialOrder X] {x₀ : X} (T : RootedTree x₀)

section Generation

variable [DecidableLT X]

/-- When the generator labels, changed by vertex factors trivial at the root,
belong to a subgroup, the subgroup contains the whole edge-path group. -/
theorem eq_top_of_vertex_factors (H : Subgroup (EdgePathGroup T))
    (F : X → EdgePathGroup T) (h0 : F x₀ = 1)
    (h : ∀ a b : X, a ≤ b → F a * eps (gen T) a b * (F b)⁻¹ ∈ H) : H = ⊤ := by
  have hF (v : X) : F v ∈ H := by
    induction hd : T.depth v using Nat.strong_induction_on generalizing v with
    | _ n ih =>
      by_cases hv : v = x₀
      · rw [hv, h0]
        exact H.one_mem
      have hp := ih _ (hd ▸ T.depth_lt v hv) _ rfl
      have he := gen_edge T v hv
      unfold RootedTree.edge at he
      split_ifs at he with hl
      · have hm := h _ _ hl.le
        rw [eps_of_lt _ hl, he, mul_one] at hm
        simpa using H.inv_mem (H.mul_mem (H.inv_mem hp) hm)
      · have hl' := (T.comparable v hv).resolve_left hl
        have hm := h _ _ hl'.le
        rw [eps_of_lt _ hl', he, mul_one] at hm
        simpa [mul_assoc] using H.mul_mem hm hp
  apply top_unique
  rw [← PresentedGroup.closure_range_of T.relators]
  apply (Subgroup.closure_le _).mpr
  rintro _ ⟨⟨⟨a, b⟩, hab⟩, rfl⟩
  have hm := h _ _ hab.le
  rw [eps_of_lt _ hab] at hm
  simpa [mul_assoc] using H.mul_mem (H.inv_mem (hF a)) (H.mul_mem hm (hF b))

end Generation

section Exactness

variable [TopologicalSpace X] [Topology.IsUpperSet X]

include T in
/-- An integer cocycle is a difference of vertex potentials if the fundamental
group is finite. The potentials are holonomies along the tree routes. -/
theorem exact_of_finite [Finite (FundamentalGroup X x₀)]
    {L : Edge X → Multiplicative ℤ} (hL : IsCocycle L) :
    ∃ F : X → ℤ, ∀ a b : X, a ≤ b → (eps L a b).toAdd = F a - F b := by
  let M : FundamentalGroup X x₀ →* Multiplicative ℤ :=
    { toFun := fun g ↦ (holonomy hL).map g.asHom
      map_one' := (holonomy hL).map_id _
      map_mul' := fun g h ↦ (holonomy hL).map_comp h.asHom g.asHom }
  have hz (g : FundamentalGroup X x₀) : M g = 1 := by
    obtain ⟨n, hn, he⟩ := isOfFinOrder_iff_pow_eq_one.mp (isOfFinOrder_of_finite g)
    exact (isOfFinOrder_iff_eq_one _).mp
      (isOfFinOrder_iff_pow_eq_one.mpr ⟨n, hn, by rw [← map_pow, he, map_one]⟩)
  let R (v : X) : Multiplicative ℤ := (holonomy hL).map (T.route v)
  refine ⟨fun v ↦ (R v).toAdd, fun a b hab ↦ ?_⟩
  have he := hz (End.of (T.route b ≫ chartArrow a hab le_rfl ≫ inv (T.route a)))
  change ((holonomy hL).map
    (T.route b ≫ chartArrow a hab le_rfl ≫ inv (T.route a)) : Multiplicative ℤ) = 1 at he
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, SingleObj.comp_as_mul,
    SingleObj.comp_as_mul, SingleObj.inv_as_inv, holonomy_map_chartArrow, eps_self,
    inv_one, one_mul] at he
  change (R a)⁻¹ * eps L a b * R b = 1 at he
  have hh : -(R a).toAdd + (eps L a b).toAdd + (R b).toAdd = 0 :=
    congrArg Multiplicative.toAdd he
  change (eps L a b).toAdd = (R a).toAdd - (R b).toAdd
  omega

end Exactness

end TopologyByExample.FinitePoset.EdgePath
