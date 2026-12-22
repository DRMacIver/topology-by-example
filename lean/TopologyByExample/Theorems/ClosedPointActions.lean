/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.InseparableActions
import all TopologyByExample.Theorems.CountableOpenOrbits
public import TopologyByExample.Theorems.HasClosedPoint

/-!
# Closed points and homeomorphisms of R₀ spaces

In an R₀ space, the fibres of the neighbourhood filter map are the closures
of singletons. Without closed points, each fibre admits a derangement and
each point belongs to the support of a transposition.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.HomeoGroups

open Set Topology Function

variable {X : Type*} [TopologicalSpace X] [R0Space X]

private theorem partner_of_no_closed (h : ¬ HasClosedPoint X) (x : X) :
    ∃ y ≠ x, Inseparable x y := by
  by_contra! hn
  apply h
  refine ⟨x, closure_eq_iff_isClosed.mp (subset_antisymm ?_ subset_closure)⟩
  intro y hy
  by_contra hne
  exact hn y hne (specializes_iff_mem_closure.mpr hy).inseparable

/-- In an R₀ space without closed points, countably many homeomorphisms force finiteness. -/
theorem finite_of_r0_countableHomeo_noClosed [CountableHomeomorphismGroup X]
    (h : ¬ HasClosedPoint X) : Finite X :=
  finite_univ_iff.mp (finite_inseparable_points.subset fun x _ ↦ partner_of_no_closed h x)

/-- In an R₀ space the homeomorphism fixed-point property forces a closed point. -/
theorem hasClosedPoint_of_r0_hfpp [HomeomorphismFixedPointProperty X] :
    HasClosedPoint X := by
  by_contra h
  have aux (q : Filter X) : ∃ e : Equiv.Perm (Fiber q), ∀ x, e x ≠ x := by
    cases isEmpty_or_nonempty (Fiber q) with
    | inl he => exact ⟨Equiv.refl _, fun x ↦ isEmptyElim x⟩
    | inr hne =>
      obtain ⟨⟨x, rfl⟩⟩ := hne
      obtain ⟨y, hy, hxy⟩ := partner_of_no_closed h x
      have : Nontrivial (Fiber (𝓝 x)) :=
        ⟨⟨⟨y, hxy.symm⟩, ⟨x, rfl⟩, fun e ↦ hy (congrArg Subtype.val e)⟩⟩
      exact exists_derangement _
  choose e he using aux
  obtain ⟨x, hx⟩ := HomeomorphismFixedPointProperty.out (fiberPerm e)
  exact he (𝓝 x) ⟨x, rfl⟩ (Subtype.ext hx)

/-- Every homeomorphism preserves each transposition's support when the group is abelian.
In an R₀ space with no closed point these supports cover the space. -/
theorem torsion_of_r0_abelian_noClosed [AbelianHomeomorphismGroup X]
    (h : ¬ HasClosedPoint X) : TorsionHomeomorphismGroup X := by
  classical
  constructor
  intro f
  refine ⟨2, by decide, funext fun x ↦ ?_⟩
  change f (f x) = x
  obtain ⟨y, hy, hxy⟩ := partner_of_no_closed h x
  have hs (z : X) : 𝓝 (Equiv.swap x y z) = 𝓝 z := by
    by_cases hx : z = x
    · rw [hx, Equiv.swap_apply_left]
      exact hxy.symm
    by_cases hz : z = y
    · rw [hz, Equiv.swap_apply_right]
      exact hxy
    rw [Equiv.swap_apply_of_ne_of_ne hx hz]
  have hc := continuous_same_nhds hs
  let g : X ≃ₜ X := ⟨Equiv.swap x y, hc, by simpa using hc⟩
  have hfx : f (Equiv.swap x y x) = Equiv.swap x y (f x) :=
    congrArg (fun u : X ≃ₜ X ↦ u x) (AbelianHomeomorphismGroup.out g f)
  rw [Equiv.swap_apply_left] at hfx
  by_cases he : f x = x
  · rw [he, he]
  have he' : f x = y := by
    by_contra hn
    rw [Equiv.swap_apply_of_ne_of_ne he hn] at hfx
    exact hy (f.injective hfx)
  rw [he', Equiv.swap_apply_right] at hfx
  rw [he', hfx]

end TopologyByExample.HomeoGroups
