/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Tychonoff cubes have the fixed-point property

Every continuous self-map of a Tychonoff cube `[0, 1]^J`, for an arbitrary index type `J`, has a
fixed point (`fixedPointProperty_pi_unitInterval`).

This is the classical fixed-point property of Tychonoff cubes; it is Theorem 4 in P. Koszmider,
Canad. Math. Bull. 35 (1992), derived there from Schauder's theorem for finite subproducts and a
compactness argument for which E. Dyer (1956) is cited. The proof here is the standard reduction
to Brouwer's theorem. Given `f`, for a finite set `S` of coordinates let
`C S` be the closed set of points `x` with `f x i = x i` for every `i ∈ S`. Identifying `[0, 1]^S`
with `[0, 1]^n`, Brouwer's theorem applied to `u ↦ (i ↦ f (ext u) i)`, where `ext u` extends `u`
by `0` off `S`, shows that `C S` is nonempty. The sets `C S` form a family directed by reverse
inclusion (`C (S ∪ T) ⊆ C S ∩ C T`) in a compact space, so they have a common point, which is a
fixed point of `f`. The result is classical and not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.CompleteInvariance

open Set

/-- Brouwer's theorem for `[0, 1]^S` with `S` a finite set of coordinates. -/
theorem fixedPointProperty_finset_unitInterval {J : Type*} (S : Finset J) :
    FixedPointProperty (S → unitInterval) := by
  have := PolishSpaces.fixedPointProperty_fin_unitInterval S.card
  exact Homeomorph.fixedPointProperty_of_homeomorph
    (Homeomorph.piCongrLeft (Y := fun _ : S ↦ unitInterval) S.equivFin.symm)

/-- **Tychonoff cubes have the fixed-point property** (Dyer): every continuous self-map of
`[0, 1]^J` has a fixed point. -/
theorem fixedPointProperty_pi_unitInterval (J : Type*) :
    FixedPointProperty (J → unitInterval) := by
  classical
  refine ⟨fun f hf ↦ ?_⟩
  let C : Finset J → Set (J → unitInterval) := fun S ↦ {x | ∀ i ∈ S, f x i = x i}
  have hCcl : ∀ S, IsClosed (C S) := fun S ↦ by
    simp only [C, ofPred_forall]
    exact isClosed_biInter fun i _ ↦
      isClosed_eq ((continuous_apply i).comp hf) (continuous_apply i)
  have hCne : ∀ S, (C S).Nonempty := by
    intro S
    let ext : (S → unitInterval) → J → unitInterval :=
      fun u j ↦ if h : j ∈ S then u ⟨j, h⟩ else 0
    have hext : Continuous ext := continuous_pi fun j ↦ by
      by_cases h : j ∈ S
      · simpa [ext, h] using continuous_apply (⟨j, h⟩ : S)
      · simpa [ext, h] using continuous_const
    obtain ⟨u, hu⟩ := (fixedPointProperty_finset_unitInterval S).out
      (fun u i ↦ f (ext u) i)
      (continuous_pi fun i ↦ (continuous_apply (i : J)).comp (hf.comp hext))
    refine ⟨ext u, fun i hi ↦ ?_⟩
    have := congrFun hu ⟨i, hi⟩
    simpa [ext, hi] using this
  have hdir : Directed (· ⊇ ·) C := fun S T ↦
    ⟨S ∪ T, fun x hx i hi ↦ hx i (Finset.mem_union_left T hi),
      fun x hx i hi ↦ hx i (Finset.mem_union_right S hi)⟩
  obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed C hdir hCne
    (fun S ↦ (hCcl S).isCompact) hCcl
  refine ⟨x, funext fun i ↦ ?_⟩
  exact (mem_iInter.1 hx {i}) i (Finset.mem_singleton_self i)

end TopologyByExample.CompleteInvariance
