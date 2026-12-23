/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureSmallTransfer.LabelProjection
public import TopologyByExample.Forcing.CaptureSmall.CertifiedGuide
public import TopologyByExample.Forcing.CaptureSmall.Origin
public import TopologyByExample.Forcing.CaptureBorelStep.LiftGuide

/-!
# Signed Case 2 (`C_l ↾ B`) guides and initial sign-row preparation

For Case 2 Borel stages `restrictBelow hx hl hB` (as opposed to coding fan
stages handled by `CaptureSmall.Levels.columns`), the guide is a positive
`CaptureBorelStep.BorelFilter` extending the `liftRequest` family of joint
fibers `jointFiber B R u` (`notes/forcing/eight-models/extensions.md`
lines 252–276), accompanied by a `CaptureSmall.Rule.Signed` certificate
carrying its club-indexed `AtRow` commitments.

We also provide a concise wrapper around `CaptureSmall.Origin.prepare`
preparing the initial ground rows from `CHIn V`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureSmallTransfer

open TransitiveModel PartitionForcing Capture.Trace Filter
open CaptureSmall CaptureSmall.Rule CaptureSmall.Program CaptureSmall.Levels
open CaptureVertices CaptureFrame CaptureStart CaptureTheta
open CaptureBorelStep CaptureGuides CaptureTraces

/-- A Case 2 `C_l ↾ B` lift-covering Borel filter paired with a certified
`Rule.Signed` guide record and its unpacked single-level `LevelData`. -/
structure SignedBorelStage (V : Set ZFSet.{u}) [TransitiveModel V]
    (N : Device.{u}) (S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}) where
  /-- The positive Borel filter on `restrictBelow` extending `liftRequest`. -/
  filter : ZFSet.{u}
  /-- `filter` is a `BorelFilter V X l B`. -/
  isBorelFilter : BorelFilter V X l B filter
  /-- Every fresh distinct `u ∈ X^k` avoiding `D₀` with `(u, z₀) ∈ R` has its
  fiber `jointFiber B R u` inside `filter`. -/
  covers_lift : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
    ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ filter
  /-- The raw signed guide graph carrying its certificate at `aleph1In V`. -/
  guide : ZFSet.{u}
  /-- `guide` belongs to `V`. -/
  guide_mem : guide ∈ V
  /-- `guide` satisfies `Rule.Signed`. -/
  signed : Signed N S B_t (aleph1In V) Ω π w q J guide
  /-- Unpacked single-level certificate extracted via `Rule.stamped_iff`. -/
  level : LevelData V N S B_t Ω π w q J (restrict guide Ω)

namespace SignedBorelStage

/-- The Borel filter underlying a `SignedBorelStage` is an `IsFilter` on
`restrictBelow hx hl hB`. -/
theorem toIsFilter {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}}
    {hx : X ∈ V} {hl : l ∈ V} {hB : B ∈ positives V X l}
    (s : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J) :
    IsFilter (restrictBelow hx hl hB) s.filter.toSet :=
  s.isBorelFilter.toIsFilter

/-- The row commitments extracted from `s` hold eventually along `clubs V`. -/
theorem atRow_eventually {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J : ZFSet.{u}}
    (s : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J) :
    ∀ᶠ δ in CaptureSmall.clubs V,
      AtRow N S B_t (indices S B_t Ω) s.level.r s.level.s w q J
        (restrict s.guide Ω) s.level.E s.level.Q s.level.c δ :=
  s.level.atRow_eventually

end SignedBorelStage

/-- Assemble a `SignedBorelStage` from the `CaptureBorelStep.LiftGuide`
finite-intersection positivity hypothesis and an accompanying `Rule.Signed`
guide record. -/
theorem exists_signed_borel_stage {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J G : ZFSet.{u}}
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (hG : G ∈ V) (hBt : B_t ∈ V) (hn : N.Correct q)
    (hsig : Signed N S B_t (aleph1In V) Ω π w q J G) :
    Nonempty (SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J) := by
  obtain ⟨F, hF, hcov⟩ := exists_liftGuide_containing hx hl hB hfib_pos hpos
  obtain ⟨lvl⟩ := extract_signed hG hBt hn hsig
  exact ⟨⟨F, hF, hcov, G, hG, hsig, lvl⟩⟩

/-- Construct a `SignedBorelStage` directly from a `CaptureGuides.Context` via
`Levels.certified` together with `CaptureBorelStep.exists_liftGuide_containing`. -/
theorem exists_signed_borel_stage_certified
    {V : Set ZFSet.{u}} [TransitiveModel V]
    {M : Set ZFSet.{u}} [TransitiveModel M]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J I C : ZFSet.{u}}
    {P : Size.{u}} {J₀ : Size.{u}} {Mask : Columns.{u}}
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (K : Context V S X B_t Ω π P I) (hmv : M ⊆ V)
    (hL : AddsLists M V S B_t P) (hC : C ∈ states V S B_t Ω π P)
    (hq : q ∈ V) (hn : N.Correct q) (hJ : J ∈ V) (hw : w ∈ V)
    (hw' : IsInjection (aleph1In V) X w)
    (h₀ : Reserve V P J₀ Mask)
    (h₁ : Selects V (CaptureSmall.language K.frame) J₀ Mask) :
    ∃ s : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J,
      Family V S B_t Ω π P (restrict s.guide Ω) ∧
      HasLists M V S B_t Ω (restrict s.guide Ω) ∧
      Contains S (restrict s.guide Ω) C := by
  obtain ⟨F, hF, hcov⟩ := exists_liftGuide_containing hx hl hB hfib_pos hpos
  obtain ⟨G, hG, hfam, hlists, hcont, hsig⟩ :=
    Levels.certified K hmv hL hC hq hn hJ hw hw' h₀ h₁
  obtain ⟨lvl⟩ := extract_signed hG K.stored.tests hn hsig
  exact ⟨⟨F, hF, hcov, G, hG, hsig, lvl⟩, hfam, hlists, hcont⟩

/-- Construct a `SignedBorelStage` covering a prescribed set `S_u ⊆ X^k` of
tuples whose fibers all hold at `z₀`. -/
theorem exists_signed_borel_stage_covering_set {V : Set ZFSet.{u}} [TransitiveModel V]
    {N : Device.{u}} {S X k l B R D₀ z₀ B_t Ω π w q J G S_u : ZFSet.{u}}
    (hx : X ∈ V) (hl : l ∈ V) (hB : B ∈ positives V X l)
    (hfib_pos : ∀ u ∈ tuples V X k, Distinct k u → CaptureVertices.Avoids k u D₀ →
      ZFSet.pair u z₀ ∈ R → jointFiber B R u ∈ positives V X l)
    (hpos : ∀ (U : Finset ZFSet.{u}),
      (∀ u ∈ U, u ∈ tuples V X k ∧ Distinct k u ∧
        CaptureVertices.Avoids k u D₀ ∧ ZFSet.pair u z₀ ∈ R) →
      Positive V X l (ZFSet.sep (fun z ↦ ∀ u ∈ U, ZFSet.pair u z ∈ R) B))
    (hSu : ∀ u ∈ S_u, ZFSet.pair u z₀ ∈ R)
    (hG : G ∈ V) (hBt : B_t ∈ V) (hn : N.Correct q)
    (hsig : Signed N S B_t (aleph1In V) Ω π w q J G) :
    ∃ s : SignedBorelStage V N S X k l B R D₀ z₀ B_t Ω π w q J,
      ∀ u ∈ S_u, u ∈ tuples V X k → Distinct k u → CaptureVertices.Avoids k u D₀ →
        jointFiber B R u ∈ s.filter := by
  obtain ⟨s⟩ := exists_signed_borel_stage hx hl hB hfib_pos hpos hG hBt hn hsig
  exact ⟨s, fun u huS hu hd ha ↦ s.covers_lift u hu hd ha (hSu u huS)⟩

/-- Ground-level preparation helper connecting `CHIn V` to `Origin.Rows` and
yielding `Check.Graded` at every countable ordinal row `δ ∈ aleph1In V`. -/
theorem prepare_origin_rows {V : Set ZFSet.{u}} [TransitiveModel V]
    {c : Construction V} {S : ZFSet.{u}}
    (h : Base V c.X S) (f : Frame V S c.X (tests V c.X S)) (hCH : CHIn V) :
    ∃ r Z, Origin.Rows V S (tests V c.X S) r Z ∧
      ∀ δ ∈ aleph1In V,
        Check.Graded S (tests V c.X S) (early (tests V c.X S) r δ) S (apply Z δ) := by
  obtain ⟨r, Z, hrows⟩ := Origin.prepare h f hCH
  exact ⟨r, Z, hrows, fun δ hδ ↦ hrows.graded δ hδ⟩

end TopologyByExample.Forcing.CaptureSmallTransfer
