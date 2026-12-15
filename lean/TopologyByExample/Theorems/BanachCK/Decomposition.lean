/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.C0Sum
public import TopologyByExample.Theorems.BanachCK.Complemented
public import Mathlib.Analysis.Normed.Module.Basic

/-!
# The Pełczyński decomposition method

If `X` and `Y` are normed spaces, each isomorphic to a complemented subspace of the other
(`X ◁ Y` and `Y ◁ X`), and `Y ≃L c₀(Y)` (where `c₀(Y) = C₀(ℕ, Y)` is the space of null sequences in
`Y`), then `X ≃L Y`.

The proof is Pełczyński's, in the `c₀` form: using `Y ≃ X × X'` and `X ≃ Y × Y'`, one shows
`Y × Y ≃ Y`, then `X × Y ≃ Y` by absorbing `X` into `c₀(X)` and unpacking `c₀(X × X')`, and finally
`X ≃ Y × Y' ≃ (Y × Y) × Y' ≃ Y × X ≃ X × Y ≃ Y`. All isomorphisms are explicit continuous linear
equivalences assembled from the `c₀` calculus of `TopologyByExample.Theorems.BanachCK.C0Sum`.

## Main declarations

* `BanachCK.doubleSelf`: `Y ≃L c₀(Y)` implies `Y × Y ≃L Y`.
* `BanachCK.prodSelf`: under the hypotheses of the method, `X × Y ≃L Y`.
* `BanachCK.nonempty_continuousLinearEquiv_of_decomposition`: the decomposition method.

## References

A. Pełczyński, *Projections in certain Banach spaces*, Studia Math. 19 (1960), 209–228; the
version with `c₀` used here is the one in F. Albiac and N. J. Kalton, *Topics in Banach Space
Theory*, Section 2.2.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped ZeroAtInfty

namespace TopologyByExample

namespace BanachCK

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜]
  {X Y : Type*} [NormedAddCommGroup X] [NormedSpace 𝕜 X]
  [NormedAddCommGroup Y] [NormedSpace 𝕜 Y]

/-- If `Y ≃L c₀(Y)` then `Y × Y ≃L Y`. -/
noncomputable def doubleSelf (cY : Y ≃L[𝕜] C₀(ℕ, Y)) : (Y × Y) ≃L[𝕜] Y :=
  ((cY.prodCongr cY).trans C0.doubleEquiv).trans cY.symm

/-- Under `X ◁ Y`-type hypotheses (here `Y ≃ X × X'` and `Y ≃ c₀(Y)`), `X × Y ≃L Y`. -/
noncomputable def prodSelf {X' : Type*} [NormedAddCommGroup X'] [NormedSpace 𝕜 X']
    (eY : Y ≃L[𝕜] (X × X')) (cY : Y ≃L[𝕜] C₀(ℕ, Y)) : (X × Y) ≃L[𝕜] Y :=
  let r := ContinuousLinearEquiv.refl 𝕜 X
  -- `X × Y ≃ X × c₀(X × X') ≃ X × (c₀(X) × c₀(X')) ≃ (X × c₀(X)) × c₀(X') ≃ c₀(X) × c₀(X')`
  let step1 : (X × Y) ≃L[𝕜] (X × (C₀(ℕ, X) × C₀(ℕ, X'))) :=
    ((r.prodCongr cY).trans (r.prodCongr (C0.mapEquiv eY))).trans (r.prodCongr C0.prodEquiv)
  let step2 : (X × (C₀(ℕ, X) × C₀(ℕ, X'))) ≃L[𝕜] (C₀(ℕ, X) × C₀(ℕ, X')) :=
    (ContinuousLinearEquiv.prodAssoc 𝕜 X C₀(ℕ, X) C₀(ℕ, X')).symm.trans
      (C0.shiftEquiv.prodCongr (ContinuousLinearEquiv.refl 𝕜 C₀(ℕ, X')))
  ((step1.trans step2).trans C0.prodEquiv.symm).trans ((C0.mapEquiv eY.symm).trans cY.symm)

/-- **The Pełczyński decomposition method** (`c₀` form). If `X ◁ Y`, `Y ◁ X` and `Y ≃L c₀(Y)`,
then `X ≃L Y`. -/
theorem nonempty_continuousLinearEquiv_of_decomposition
    (hXY : HasComplementedEmbedding 𝕜 X Y) (hYX : HasComplementedEmbedding 𝕜 Y X)
    (hY : Nonempty (Y ≃L[𝕜] C₀(ℕ, Y))) : Nonempty (X ≃L[𝕜] Y) := by
  obtain ⟨cXY⟩ := hXY
  obtain ⟨cYX⟩ := hYX
  obtain ⟨cY⟩ := hY
  let eY : Y ≃L[𝕜] (X × LinearMap.ker (cXY.proj : Y →ₗ[𝕜] X)) := cXY.splitEquiv
  let eX : X ≃L[𝕜] (Y × LinearMap.ker (cYX.proj : X →ₗ[𝕜] Y)) := cYX.splitEquiv
  -- `X ≃ Y × Y' ≃ (Y × Y) × Y' ≃ Y × (Y × Y') ≃ Y × X ≃ X × Y ≃ Y`
  let e1 : X ≃L[𝕜] ((Y × Y) × LinearMap.ker (cYX.proj : X →ₗ[𝕜] Y)) :=
    eX.trans ((doubleSelf cY).symm.prodCongr (ContinuousLinearEquiv.refl 𝕜 _))
  let e2 : X ≃L[𝕜] (Y × X) :=
    (e1.trans (ContinuousLinearEquiv.prodAssoc 𝕜 _ _ _)).trans
      ((ContinuousLinearEquiv.refl 𝕜 Y).prodCongr eX.symm)
  exact ⟨(e2.trans (ContinuousLinearEquiv.prodComm 𝕜 Y X)).trans (prodSelf eY cY)⟩

end BanachCK

end TopologyByExample
