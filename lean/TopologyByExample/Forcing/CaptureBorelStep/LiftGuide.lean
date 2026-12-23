/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureBorelStep.Guides
public import TopologyByExample.Forcing.CaptureBorelStep.Step
public import TopologyByExample.Forcing.CaptureTheta.Extension

/-!
# Lift-covering `R(u, -)` guides for Case 2 (`C_l ↾ B`) steps

We formalize the `R(u, -)` guide construction from
`notes/forcing/eight-models/extensions.md` (lines 252–276):

1. `jointFiber R u`: the `z`-section `{ z ∈ B | (u, z) ∈ R }` of a joint
   Borel relation `R` on `X^k × X^l`.
2. `liftRequest V X k l B R D₀ z₀`: the family of positive Borel fibers
   `jointFiber B R u` indexed by distinct tuples `u ∈ tuples V X k` avoiding
   the countable model set `D₀` and satisfying `(u, z₀) ∈ R`.
3. `liftRequest_fip`: whenever every finite conjunction of fibers holding
   at `z₀` is positive in `X^l` (supplied by `ExtensionProp` at `M₀`),
   `filterOfFIP V X l B (liftRequest ...)` is a genuine `BorelFilter V X l B`
   containing every fiber `jointFiber B R u` with `(u, z₀) ∈ R`.
4. `exists_liftGuide_containing`: for any positive joint Borel test `R`
   restricted to `B`, given a witness `z₀ ∈ B` with `R(-, z₀)` positive and
   the finite-conjunction positivity hypothesis, we obtain a `BorelFilter`
   containing `jointFiber B R u` for every fresh `u` with `(u, z₀) ∈ R`.
5. `guide_covers_joint_test`: if a positive set `U` of tuples `u` satisfies
   `R(u, z₀)`, then the constructed `BorelFilter` contains `jointFiber B R u`
   for every fresh `u ∈ U`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureBorelStep

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureTheta

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {X k l B R D₀ z₀ u z : ZFSet.{u}}

/-- The `z`-fiber `{ z ∈ B | ZFSet.pair u z ∈ R }` of a joint relation `R`
restricted to a Borel cone `B`. -/
def jointFiber (B R u : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ZFSet.pair u z ∈ R) B

/-- Membership in `jointFiber`. -/
theorem mem_jointFiber : z ∈ jointFiber B R u ↔ z ∈ B ∧ ZFSet.pair u z ∈ R :=
  ZFSet.mem_sep

/-- `jointFiber` is a subset of `B`. -/
theorem jointFiber_sub : jointFiber B R u ⊆ B :=
  ZFSet.sep_subset

/-- `jointFiber` belongs to `V`. -/
theorem jointFiber_mem (hB : B ∈ V) (hR : R ∈ V) (hu : u ∈ V) :
    jointFiber B R u ∈ V :=
  sep_mem_of_definable (by zfdef) hB

/-- The family of `z`-fibers `jointFiber B R u` for fresh distinct `u ∈ X^k`
avoiding `D₀` and satisfying `ZFSet.pair u z₀ ∈ R` (`extensions.md`
lines 252–265). -/
def liftRequest (V : Set ZFSet.{u}) [TransitiveModel V]
    (X k B R D₀ z₀ : ZFSet.{u}) : Set ZFSet.{u} :=
  { A | ∃ u ∈ tuples V X k, Distinct k u ∧ CaptureVertices.Avoids k u D₀ ∧
      ZFSet.pair u z₀ ∈ R ∧ A = jointFiber B R u }

/-- Every member of `liftRequest` is a `jointFiber B R u` contained in `B`. -/
theorem liftRequest_sub_cone {A : ZFSet.{u}} (hA : A ∈ liftRequest V X k B R D₀ z₀) :
    A ⊆ B := by
  obtain ⟨_, -, -, -, -, rfl⟩ := hA
  exact jointFiber_sub

/-- Positive finite intersection property for `liftRequest`: given a finite
subset `s ⊆ liftRequest`, if every finite set of fresh tuples `u_j` with
`(u_j, z₀) ∈ R` has positive joint `z`-section in `B` (from `ExtensionProp`),
then `finsetInterBelow B s` is positive in `X^l`. -/
theorem liftRequest_fip
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (s : Finset ZFSet.{u}) (hs : ∀ A ∈ s, A ∈ liftRequest V X k B R D₀ z₀) :
    Positive V X l (finsetInterBelow B s) := by
  classical
  have hpick : ∀ A : s, ∃ u ∈ tuples V X k, Distinct k u ∧
      CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R ∧ A.val = jointFiber B R u :=
    fun A ↦ hs A.val A.property
  let uOf : s → ZFSet.{u} := fun A ↦ (hpick A).choose
  let U : Finset ZFSet.{u} := Finset.univ.image uOf
  have hU : ∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
      CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R := by
    intro u hu
    obtain ⟨A, -, rfl⟩ := Finset.mem_image.mp hu
    exact ⟨(hpick A).choose_spec.1, (hpick A).choose_spec.2.1,
      (hpick A).choose_spec.2.2.1, (hpick A).choose_spec.2.2.2.1⟩
  have heq : finsetInterBelow B s = ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B := by
    ext z
    rw [mem_finsetInterBelow, ZFSet.mem_sep]
    refine and_congr_right fun hzB ↦ ?_
    constructor
    · intro h u hu
      obtain ⟨A, -, rfl⟩ := Finset.mem_image.mp hu
      have hA := h A.val A.property
      rw [(hpick A).choose_spec.2.2.2.2] at hA
      exact (mem_jointFiber.mp hA).2
    · intro h A hA
      have hspec : A = jointFiber B R (uOf ⟨A, hA⟩) :=
        (hpick ⟨A, hA⟩).choose_spec.2.2.2.2
      rw [hspec, mem_jointFiber]
      exact ⟨hzB, h (uOf ⟨A, hA⟩) (Finset.mem_image.mpr ⟨⟨A, hA⟩, Finset.mem_univ _, rfl⟩)⟩
  rw [heq]
  exact hpos U hU

/-- Construct a genuine `BorelFilter V X l B` containing `jointFiber B R u`
for every fresh distinct `u ∈ tuples V X k` avoiding `D₀` with `(u, z₀) ∈ R`
(`extensions.md` lines 252–276). -/
theorem exists_liftGuide_containing (hx : X ∈ V) (hl : l ∈ V)
    (hB : B ∈ positives V X l)
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B)) :
    ∃ F : ZFSet.{u}, BorelFilter V X l B F ∧
      ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
        ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ F := by
  let ℱ := liftRequest V X k B R D₀ z₀
  refine ⟨filterOfFIP V X l B ℱ,
    filterOfFIP_isBorelFilter hx hl hB (liftRequest_fip hpos), ?_⟩
  intro u hu hdist hav hRuz
  refine subset_filterOfFIP (fun A hA ↦ ?_) ⟨u, hu, hdist, hav, hRuz, rfl⟩
  obtain ⟨u', hu', hd', ha', hR', rfl⟩ := hA
  exact ⟨hfib_pos u' hu' hd' ha' hR', jointFiber_sub⟩

/-- Variant for a single positive set `S ⊆ X^k` of parameter tuples whose
fibers all hold at `z₀`: every fresh `u ∈ S` has its fiber `jointFiber B R u`
inside the guide. -/
theorem liftGuide_covers_set (hx : X ∈ V) (hl : l ∈ V)
    (hB : B ∈ positives V X l) {S : ZFSet.{u}}
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (hS : ∀ u ∈ S, ZFSet.pair u z₀ ∈ R) :
    ∃ F : ZFSet.{u}, BorelFilter V X l B F ∧
      ∀ u ∈ S, u ∈ tuples V X k → Distinct k u → CaptureVertices.Avoids k u D₀ →
        jointFiber B R u ∈ F := by
  obtain ⟨F, hF, hcov⟩ := exists_liftGuide_containing hx hl hB hfib_pos hpos
  exact ⟨F, hF, fun u huS hu hd ha ↦ hcov u hu hd ha (hS u huS)⟩

end TopologyByExample.Forcing.CaptureBorelStep
