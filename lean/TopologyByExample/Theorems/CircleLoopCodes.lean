/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LoopLifting
public import Mathlib.GroupTheory.Abelianization.Defs
import TopologyByExample.Spaces.Circle
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Loop classes separated by winding numbers

When circle-valued maps have no common neighbourhood for their
arguments, the fundamental group contains a copy of the set of binary
sequences. Even after abelianisation and multiplication by an arbitrary
nonzero integer, these elements remain distinct.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Semilocal simple connectivity descends along a surjective local homeomorphism. -/
theorem LocalHomotopy.SemiSimple.of_surjective_localHomeomorph
    {q : X → Y} (hq : IsLocalHomeomorph q) (hs : Surjective q)
    (hx : LocalHomotopy.SemiSimple X) : LocalHomotopy.SemiSimple Y := by
  intro y
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨e, he, rfl⟩ := hq x
  have hy := e.map_source he
  obtain ⟨U, hu, h⟩ := hx (e.symm (e x))
  refine ⟨_, inter_mem (e.open_target.mem_nhds hy)
    ((e.continuousAt_symm hy).preimage_mem_nhds hu), fun p hp ↦ ?_⟩
  have hr : range p ⊆ e.target := range_subset_iff.mpr fun t ↦ (hp t).1
  exact LocalHomotopy.loop_map _ _ ⟨e, hq.continuous⟩ (e.right_inv hy).symm
    (h (p.map' (e.continuousOn_symm.mono hr)) (fun t ↦ (hp t).2))
    (fun t ↦ (e.right_inv (hp t).1).symm)

/-- The real line covers the circle, so small loops on the circle contract. -/
theorem semiSimple_circle : LocalHomotopy.SemiSimple Circle := by
  apply LocalHomotopy.SemiSimple.of_surjective_localHomeomorph
    Circle.isCoveringMap_exp.isLocalHomeomorph Circle.exp_surjective
  exact fun x ↦ ⟨univ, univ_mem, fun p _ ↦ SimplyConnectedSpace.paths_homotopic p _⟩

variable [FirstCountableTopology X] [LocallyPathConnectedSpace X]

/-- The abelianised loop classes admit integer-valued separating homomorphisms. -/
theorem exists_integer_separated_loops (h : ¬HasLocalArguments X) :
    ∃ x : X, ∃ c : (ℕ → Bool) → FundamentalGroup X x,
      ∀ a b, a ≠ b → ∃ χ : Group.Abelianization (FundamentalGroup X x) →* Multiplicative ℤ,
        χ (Group.Abelianization.of (c a)) ≠ χ (Group.Abelianization.of (c b)) := by
  obtain ⟨x, hx⟩ := not_forall.mp h
  obtain ⟨c, hc⟩ := exists_loop_codes_of_not_common_local_lifts Circle.isCoveringMap_exp
    Circle.exp_surjective semiSimple_circle hx
  refine ⟨x, c, fun a b hab ↦ ?_⟩
  by_contra! hn
  apply hab
  apply hc
  funext f
  obtain ⟨e⟩ := Circle.nonempty_fundamentalGroup_mulEquiv_int (f x)
  exact e.injective (hn (Group.Abelianization.lift
    (e.toMonoidHom.comp (FundamentalGroup.map f x))))

/-- The abelianised classes stay distinct after taking any positive power. -/
theorem exists_injective_abelianized_loops (h : ¬HasLocalArguments X) :
    ∃ x : X, ∃ c : (ℕ → Bool) → FundamentalGroup X x,
      ∀ n : ℕ, n ≠ 0 → Injective (fun b ↦ Group.Abelianization.of (c b) ^ n) := by
  obtain ⟨x, c, hc⟩ := exists_integer_separated_loops h
  refine ⟨x, c, fun n hn a b he ↦ ?_⟩
  by_contra hab
  obtain ⟨χ, hχ⟩ := hc a b hab
  have hh := congrArg (fun u ↦ (χ u).toAdd) he
  simp only [map_pow, toAdd_pow, nsmul_eq_mul] at hh
  exact hχ (Multiplicative.toAdd.injective (mul_left_cancel₀ (by exact_mod_cast hn) hh))

end TopologyByExample
