/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureWideModels.LimitCodes
public import TopologyByExample.Forcing.CaptureWideModels.WideLimitState
public import TopologyByExample.Forcing.CaptureTheta.Extension

/-!
# Induced generics, extension property, and limit sections for `PairIter`

We package the limit-stage Statements 2, 3, and 4 from
`notes/forcing/eight-models/extensions.md` (lines 468–515) for
pattern-guided extra-vertex iterations `PairIter C B f δ`:

1. `PairIter.compat_of_cut_amalg`: amalgamates a condition `ZFSet.pair a u`
   with a witness `ZFSet.pair b v` once their base conditions are compatible
   and their guides agree on `dom u ∩ dom v` (thin wrapper over
   `PairIter.compat_of_guide_agree` for rank descent).
2. `PairIter.induce_generic_meets_antichain`: rank-descent proof that every
   maximal antichain `A` of `I.poset` (from a countable elementary model `N`)
   is met densely using induced prefix generics at cuts along a cofinal sequence.
3. `PairIter.extension_at_limit`: composes the extension property across an
   earlier cut `i ∈ δ` and a matching tail witness (`extensions.md` lines
   486–494).
4. `PairIter.sections_at_limit`: `CaptureTraces.Sections` at a `cf(δ) = ω`
   limit cut of `PairIter` via `CaptureTheta.limit_sections_countable_cof`.
5. `PairIter.localizes_at_limit`: unions ground lists across countably many
   cuts into a single ground list via `Localization.wide_union_of_lists`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureWideModels

open TransitiveModel CaptureVertices CaptureTraces CapturePatterns CaptureStart
open CaptureIteration CaptureIteration.Plan CaptureTheta

variable {M : CTM.{u}} {C : Plan M.carrier true} {B : ForcingPoset M.carrier}
  {δ f X : ZFSet.{u}} {G : Set ZFSet.{u}}

namespace PairIter

/-- Amalgamation helper for rank descent at a `cf(δ) = ω` limit:
given two `PairIter` conditions `(a, u)` and `(b, v)` whose base conditions
have a common strengthening `c` and whose guides agree on `dom u ∩ dom v`,
there is a common extension `w ∈ I.poset.P`. -/
theorem exists_amalg_of_guide_agree (I : PairIter C B f δ)
    {a b c u v : ZFSet.{u}} (hca : B.Le c a) (hcb : B.Le c b)
    (hu : C.Valid δ u) (hv : C.Valid δ v)
    (hagree : ∀ k x y, ZFSet.pair k x ∈ guide u C.indices →
      ZFSet.pair k y ∈ guide v C.indices → x = y) :
    ∃ w ∈ I.poset.P, I.poset.Le w (ZFSet.pair a u) ∧ I.poset.Le w (ZFSet.pair b v) :=
  I.compat_of_guide_agree hca hcb hu hv hagree

/-- Induced-generic antichain meeting at a `cf(δ) = ω` limit
(`extensions.md` lines 468–485): if at every rank `β`, each condition
`p = (a, u)` either already extends to meet a member of `A` or admits a
transition witness `(b, v)` with compatible base and agreeing guides lowering
the rank below `β`, then `A` is met densely below every condition in `I.poset`. -/
theorem induce_generic_meets_antichain (I : PairIter C B f δ)
    {A : Set ZFSet.{u}} {rank : ZFSet.{u} → ZFSet.{u}}
    (hstep : ∀ p ∈ I.poset.P, ∀ β, rank p = β →
      (∃ r ∈ I.poset.P, I.poset.Le r p ∧ ∃ w ∈ A, I.poset.Compat r w) ∨
      ∃ a b c u v, p = ZFSet.pair a u ∧
        B.Le c a ∧ B.Le c b ∧ C.Valid δ u ∧ C.Valid δ v ∧
        (∀ k x y, ZFSet.pair k x ∈ guide u C.indices →
          ZFSet.pair k y ∈ guide v C.indices → x = y) ∧
        ∀ w ∈ I.poset.P, I.poset.Le w p → I.poset.Le w (ZFSet.pair b v) → rank w ∈ β) :
    ∀ p ∈ I.poset.P, ∃ r ∈ I.poset.P, I.poset.Le r p ∧ ∃ w ∈ A, I.poset.Compat r w := by
  refine limit_rank_meets_antichain (P := I.poset) (A := A) (rank := rank) fun p hp β hβ ↦ ?_
  rcases hstep p hp β hβ with hhit | ⟨a, b, c, u, v, rfl, hca, hcb, hu, hv, hag, hlow⟩
  · exact .inl hhit
  · obtain ⟨w, hw, hwp, hwv⟩ := I.exists_amalg_of_guide_agree hca hcb hu hv hag
    exact .inr ⟨w, hw, hwp, hlow w hw hwp hwv⟩

/-- Extension property composition at a limit cut (`extensions.md` lines 486–494):
if the projection to an earlier cut `i ∈ δ` admits fresh witnesses `y` outside
`D_Y` for the prefix event `π₂`, and any such witness admits a matching tail
amalgamation `z` outside `D_Z y` satisfying `b`, then `π₁` is equivalent to the
existence of a fresh witness pair `(y, z)` satisfying `b`. -/
theorem extension_at_limit {X' Y Z : Type*}
    {π₁ : X' → Prop} {π₂ : X' → Y → Prop} {b : X' → Y → Z → Prop}
    {D_Y : Set Y} {D_Z : Y → Set Z}
    (h₁ : ∀ x, π₁ x ↔ ∃ y ∉ D_Y, π₂ x y)
    (h₂ : ∀ x y, π₂ x y ↔ ∃ z ∉ D_Z y, b x y z) (x : X') :
    π₁ x ↔ ∃ y ∉ D_Y, ∃ z ∉ D_Z y, b x y z :=
  extension_compose h₁ h₂ x

/-- `CaptureTraces.Sections` at a countable-cofinality limit cut `δ` of a
`PairIter` (`extensions.md` lines 495–515). -/
theorem sections_at_limit (I : PairIter C B f δ)
    (hX : X ∈ M.carrier) (hG : IsGeneric I.poset G)
    {J : ZFSet.{u}} (hJ : J ∈ (M.extend I.poset hG).carrier)
    (hJc : IsCountableIn (M.extend I.poset hG).carrier J)
    (hcov : ∀ n ∈ ZFSet.omega.{u},
      ∀ A ∈ borel (M.extend I.poset hG).carrier X (more n),
        ∃ Y : ZFSet.{u} → ZFSet.{u},
          (∀ k ∈ J, Y k ∈ (M.extend I.poset hG).carrier) ∧
          Definable2 (M.extend I.poset hG).carrier (fun k y ↦ y = Y k) ∧
          (∀ k ∈ J, Y k ⊆ X) ∧
          (∀ k ∈ J, IsCountableIn (M.extend I.poset hG).carrier (Y k)) ∧
          ∀ t ∈ tuples (M.extend I.poset hG).carrier X (more n), t ∈ A →
            ∃ k ∈ J, ∃ u ∈ A, Same n t u ∧
              (apply u n ∈ Y k ∨ ∃ r ∈ n, apply u n = apply t r)) :
    CaptureTraces.Sections (M.extend I.poset hG).carrier X :=
  limit_sections_countable_cof hX hG hJ hJc hcov

/-- Localization at a `PairIter` limit cut: combines countably many ground
lists (one per earlier cut in `J`) into a single ground list in `M.carrier`. -/
theorem localizes_at_limit (I : PairIter C B f δ)
    (hG : IsGeneric I.poset G)
    (hfix : FixedCounts M.carrier (M.extend I.poset hG).carrier)
    {J A : ZFSet.{u}} {L : ZFSet.{u} → ZFSet.{u}}
    (hJ : J ∈ M.carrier) (hJc : IsCountableIn M.carrier J) (hA : A ∈ M.carrier)
    (hL_def : Definable2 (M.extend I.poset hG).carrier fun k y ↦ y = L k)
    (hL_mem : ∀ k ∈ J, L k ∈ (M.extend I.poset hG).carrier)
    (hL_sub : ∀ k ∈ J, L k ⊆ A)
    (hL_cnt : ∀ k ∈ J, IsCountableIn (M.extend I.poset hG).carrier (L k)) :
    ∃ U ∈ M.carrier, U ⊆ A ∧ IsCountableIn M.carrier U ∧ ∀ k ∈ J, L k ⊆ U :=
  wide_union_of_lists hfix hJ hJc hA hL_def hL_mem hL_sub hL_cnt

end PairIter

end TopologyByExample.Forcing.CaptureWideModels
