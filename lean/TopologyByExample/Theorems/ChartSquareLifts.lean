/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LocallyFreeFundamentalGroups
import all TopologyByExample.Theorems.LocallyFreeFundamentalGroups

/-!
# Lifting a subgroup from a family of squares

Local increments can be read in any group G. All that is required of
the chosen loops is that their increments give the subgroup elements.
This allows the topology on the space of the squares to differ from
the topology used to define the fundamental group.

The path argument from CountableSubgroupLifts adapts the global freeness
proof written by Gemini (Google's AI model) under the direction of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.FreeCharts

variable {X G : Type*} [TopologicalSpace X] [Group G]

/-- Developing a system of paths and product homotopies in charts of order
two lifts the subgroup to the free group on the elements of G. -/
theorem free_of_squares {x : X} {H : Subgroup G} (p : H → Path x x)
    (F : ∀ a b, Path.Homotopy (p (a * b)) ((p b).trans (p a)))
    (v : ∀ {a b : X}, Path a b → G) (hp : ∀ a, v (p a) = a.val)
    (ht : ∀ {a b c : X} (p : Path a b) (q : Path b c), v (p.trans q) = v q * v p)
    (hh : ∀ {a b : X} (p q : Path a b), p.Homotopic q → v p = v q)
    (U : ℕ → Set X) (g : ℕ → X → G) (hu : ∀ i, IsOpen (U i))
    (hv : ∀ i {a b : X} (p : Path a b), (∀ t, p t ∈ U i) → (g i b)⁻¹ * g i a = v p)
    (hcov : ∀ a b z, ∃ i, F a b z ∈ U i)
    (hord : ∀ z i j k, z ∈ U i → z ∈ U j → z ∈ U k → i = j ∨ i = k ∨ j = k) :
    IsFreeGroup H := by
  have hpU (a : H) (t : I) : ∃ i, p a t ∈ U i := by
    have h := hcov a 1 (0, t)
    rwa [(F a 1).apply_zero, mul_one] at h
  obtain ⟨k, hk, hinc⟩ := liftCharts_of_order_two U g hord
  have ha (q : I → X) (hq : Continuous q) : FreeCharts.Agree U k q := by
    let γ : Path (q 0) (q 1) := ⟨⟨q, hq⟩, rfl, rfl⟩
    intro i j a b hab hi hj
    refine hinc i j _ _ (hi _ (left_mem_Icc.mpr hab)) (hj _ (left_mem_Icc.mpr hab))
      (hi _ (right_mem_Icc.mpr hab)) (hj _ (right_mem_Icc.mpr hab)) ?_
    exact (hv i _ (subpath_mem_global γ hab hi)).trans (hv j _ (subpath_mem_global γ hab hj)).symm
  choose D hz hd using fun a : H ↦
    FreeCharts.exists_development hu (p a).continuous (hpU a) (ha _ (p a).continuous)
  have hmul (a b : H) : D (a * b) 1 = D a 1 * D b 1 := by
    have hba (t : I) : ∃ i, ((p b).trans (p a)) t ∈ U i := by
      have h := hcov a b (1, t)
      rwa [(F a b).apply_one] at h
    obtain ⟨E, he₀, he'⟩ := FreeCharts.exists_development hu ((p b).trans (p a)).continuous
      hba (ha _ ((p b).trans (p a)).continuous)
    refine (same_endpoint_global hu ha (F a b) (hcov a b) (hd (a * b)) he'
      (hz (a * b)) he₀).trans ?_
    exact FreeCharts.develops_trans _ _ (hd b) (hd a) he' (hz b) (hz a) he₀ hu (hpU b) (hpU a)
  have h1 : D 1 1 = 1 := by
    apply mul_left_cancel (a := D 1 1)
    rw [← hmul 1 1, one_mul, mul_one]
  let L : H →* FreeGroup G :=
    { toFun := fun a ↦ D a 1, map_one' := h1, map_mul' := hmul }
  have hsec (a : H) : FreeGroup.lift id (L a) = a.val :=
    (project_global v ht hh hu hv hk (p a) (hpU a) (hd a) (hz a)).trans
      (hp a)
  have hi : Function.Injective L := fun a b h ↦ Subtype.ext <|
    (hsec a).symm.trans ((congrArg _ h).trans (hsec b))
  exact IsFreeGroup.ofMulEquiv (MonoidHom.ofInjective hi).symm

end TopologyByExample.FreeCharts
