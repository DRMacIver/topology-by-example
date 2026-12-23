/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.TowerStep
public import TopologyByExample.Forcing.CaptureBorelStep.LiftGuide
public import TopologyByExample.Forcing.CaptureBorelStep.Link
public import TopologyByExample.Forcing.CaptureBorelStep.Step

/-!
# Case 2 (`C_l ↾ B`) successor verification for `StrongThetaTower`

We wire `StrongThetaTower.shift_borel` (`CaptureTheta/TowerStep.lean`) to
`CaptureBorelStep/Link.lean`, `CaptureBorelStep/LiftGuide.lean`,
`CaptureBorelStep/Step.lean`, and `CaptureTheta/Extension.lean`
(`notes/forcing/eight-models/extensions.md` lines 252–276, 290–310):

1. `borel_step_tower`: shifting `T : StrongThetaTower M X` below any
   `q₀ ∈ (T.order l).P` produces a `StrongThetaTower M X` whose base order
   `belowPoset (T.order l) q₀` satisfies `TraceCCC` and preserves `ω₁`.
2. `borel_step_extension`: two-model witness composition at a `C_l ↾ B` step
   (`extension_step_borel` specialized to `Positive V X (zfNat l)`).
3. `borel_step_lift_guide`: produces a `BorelFilter V X (zfNat l) B`
   covering every fresh distinct `u ∈ tuples V X k` avoiding `D₀` with
   `ZFSet.pair u z₀ ∈ R`, from finite-conjunction positivity in `C_l ↾ B`.
4. `borel_step_sections`: transfers `CaptureTraces.Sections` through a
   `C_l ↾ B` step from ground countable hitting sets.
5. `borel_step_link_ccc`: a Case 2 `CaptureBorelStep.Link` row preserves
   `HasCCC M.carrier`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureBorelStep
open CaptureIteration CaptureIteration.Plan

variable {M : CTM.{u}} {V : Set ZFSet.{u}} [TransitiveModel V] {G : Set ZFSet.{u}}
  {X k B R D₀ z₀ q₀ : ZFSet.{u}} {l : ℕ}

/-- Shifting a `StrongThetaTower M X` across a Case 2 `C_l ↾ B` step yields a
new `StrongThetaTower M X` whose base order `belowPoset (T.order l) q₀`
preserves `ω₁` and satisfies `TraceCCC`. -/
theorem borel_step_tower (T : StrongThetaTower M X) (hX : X ∈ M.carrier) (l : ℕ)
    (hq₀ : q₀ ∈ (T.order l).P) :
    let T' := T.shift_borel hX l hq₀
    (∀ (G : Set ZFSet.{u}) (hG : IsGeneric (T'.order 0) G),
      aleph1In (M.extend (T'.order 0) hG).carrier = aleph1In M.carrier ∧
      TraceCCC (M.extend (T'.order 0) hG).carrier X) := by
  intro T' G hG
  exact ⟨T'.toThetaTower.aleph1_eq hG, T'.toThetaTower.traceCCC hG⟩

/-- Two-model witness composition for the extension property at a `C_l ↾ B` step
(`extensions.md` lines 290–300): given a positive condition `A(z)` forcing
`D(z)`, picking fresh `z₀ ∈ A` gives `D(z₀)`, the first extension property over
`M` gives fresh `y` with `R(y, z₀)`, and the second extension property over
`M'` shows `{ z ∈ A | R(y, z) }` is positive in `X^l`. -/
theorem borel_step_extension {Y : Type*}
    {A : ZFSet.{u}} {D : ZFSet.{u} → Prop} {R' : Y → ZFSet.{u} → Prop}
    {M'Y : Set Y} {M'Z : Set ZFSet.{u}}
    (hA_gives_z₀ : ∃ z₀ ∉ M'Z, z₀ ∈ A ∧ D z₀)
    (hext_M : ∀ z₀, D z₀ → ∃ y ∉ M'Y, R' y z₀)
    (hext_M' : ∀ y ∉ M'Y, (∃ z₀ ∉ M'Z, z₀ ∈ A ∧ R' y z₀) →
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦ R' y z) A)) :
    ∃ y ∉ M'Y, Positive V X (zfNat l) (ZFSet.sep (fun z ↦ R' y z) A) := by
  obtain ⟨y, hy, hpos⟩ := extension_step_borel
    (A := fun z ↦ z ∈ A) (D := D) (R := R')
    (PosZ := fun P ↦ Positive V X (zfNat l) (ZFSet.sep P (ZFSet.sep (fun _ ↦ True) A)))
    (M'Y := M'Y) (M'Z := M'Z) hA_gives_z₀ hext_M
    (fun y hy hw ↦ by
      have heq : ZFSet.sep (fun z ↦ z ∈ A ∧ R' y z) (ZFSet.sep (fun _ ↦ True) A) =
          ZFSet.sep (fun z ↦ R' y z) A :=
        ZFSet.ext fun z ↦ by simp only [ZFSet.mem_sep]; tauto
      rw [heq]
      exact hext_M' y hy hw)
  have heq : ZFSet.sep (fun z ↦ z ∈ A ∧ R' y z) (ZFSet.sep (fun _ ↦ True) A) =
      ZFSet.sep (fun z ↦ R' y z) A :=
    ZFSet.ext fun z ↦ by simp only [ZFSet.mem_sep]; tauto
  exact ⟨y, hy, heq ▸ hpos⟩

/-- Construct a Case 2 `R(u, -)` lift-covering guide `BorelFilter` containing
`jointFiber B R u` for every fresh distinct `u ∈ tuples V X k` avoiding `D₀`
with `ZFSet.pair u z₀ ∈ R` (`extensions.md` lines 252–276). -/
theorem borel_step_lift_guide (hx : X ∈ V) (hB : B ∈ positives V X (zfNat l))
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X (zfNat l))
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X (zfNat l) (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B)) :
    ∃ F : ZFSet.{u}, BorelFilter V X (zfNat l) B F ∧
      ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
        ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ F :=
  exists_liftGuide_containing hx (trans omega_mem (zfNat_mem_omega l)) hB hfib_pos hpos

/-- `CaptureTraces.Sections` passes across a `C_l ↾ B` extension whenever every
Borel relation `A ∈ borel M[G] X (more n)` admits a ground countable hitting set
`Y ∈ M.carrier` (`extensions.md` lines 302–310). -/
theorem borel_step_sections {hx : X ∈ M.carrier} {hm : B ∈ positives M.carrier X (zfNat l)}
    (hG : IsGeneric (restrictBelow hx (trans omega_mem (zfNat_mem_omega l)) hm) G)
    (hhit : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend _ hG).carrier X (more n),
        ∃ Y ∈ M.carrier, Y ⊆ X ∧ IsCountableIn M.carrier Y ∧ Hits n A Y) :
    CaptureTraces.Sections (M.extend _ hG).carrier X := by
  intro n hn A hA
  obtain ⟨Y, hYm, hYX, hYc, hH⟩ := hhit n hn A hA
  exact hits_of_ground_witness hG hYm hYX hYc hH

/-- A Case 2 `CaptureBorelStep.Link` row preserves `HasCCC M.carrier`. -/
theorem borel_step_link_ccc {C : Plan M.carrier true} {f j l' B' T : ZFSet.{u}}
    {I : C.Iter f (insert j j)} (L : CaptureBorelStep.Link I X l' B' T) :
    HasCCC M.carrier I.poset :=
  L.ccc

end TopologyByExample.Forcing.CaptureTheta
