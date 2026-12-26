/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Mixed.Symmetry.ProfileFormula
public import TopologyByExample.Forcing.Capture.Iteration.Basic.PatternFormula
public import TopologyByExample.Forcing.FormulaMeta.HTheta

/-!
# A formula for the iterations

An iteration of length `κ` is determined by a system `B` of assignments on `κ` and a book `f`.
One formula, the same for all transitive models, says that `f` is the book of an iteration of
length `κ` over `B` (`uniform_iter`, `iterAt_iff`). The conditions of the iteration and their order
are given by formulas as well (`uniform_valid`, `mem_iter_iff`, `mem_iter_le_iff`).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section
universe u
namespace TopologyByExample.Forcing.CaptureSymmetry

open TransitiveModel TreePoset CaptureFormula FormulaMeta CapturePatterns
open CaptureIteration CaptureIteration.Plan

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- The conditions of length at most `i`, for the iteration determined by the length `D` and the
system of assignments `B`. -/
def ValidAt (V : Set ZFSet.{u}) [TransitiveModel V] (D B i p : ZFSet.{u}) : Prop :=
  p ⊆ ZFSet.prod D (entries V false) ∧ IsFunction p ∧ dom p ⊆ i ∧
    guide p ZFSet.omega ∈ patterns V D B false

/-- Validity of a condition is uniformly definable. -/
theorem uniform_valid : Uniform.{u} fun V _ ρ ↦ ValidAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  have h : Uniform.{u} fun V _ ρ ↦ guide (ρ 3) ZFSet.omega ∈ patterns V (ρ 0) (ρ 1) false :=
    app₃ (R := fun V _ g D B ↦ g ∈ patterns V D B false) (uniform_patterns false)
      (guide_term (.var 3) .omega) (.var 0) (.var 1)
  unfold ValidAt
  uform_auto [entries_term false, h]

/-- The formula for validity has its intended meaning. -/
theorem validAt_iff {C : Plan V false} {i p : ZFSet.{u}} (hp : p ∈ V) :
    ValidAt V C.κ C.B i p ↔ C.Valid i p :=
  ⟨fun ⟨h₁, h₂, h₃, h₄⟩ ↦ ⟨hp, h₁, h₂, h₃, h₄⟩, fun h ↦ ⟨h.sub, h.fn, h.bound, h.pattern⟩⟩

/-- The comparison of entries is uniformly definable. -/
theorem uniform_test : Uniform.{u} fun _ _ ρ ↦ Test (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  unfold Test
  uform_auto

/-- The laws of an iteration at the coordinate `j`. -/
def LawAt (V : Set ZFSet.{u}) [TransitiveModel V] (D B f j : ZFSet.{u}) : Prop :=
  (∀ u ∈ V, ValidAt V D B j u → ∀ e ∈ entries V false, Test f j u e e) ∧
  (∀ u ∈ V, ValidAt V D B j u → ∀ e ∈ entries V false, ∀ e' ∈ entries V false,
    ∀ e'' ∈ entries V false, Test f j u e e' → Test f j u e' e'' → Test f j u e e'') ∧
  (∀ u ∈ V, ∀ v ∈ V, ValidAt V D B j u → ValidAt V D B j v → Extends f u v →
    ∀ e ∈ entries V false, ∀ e' ∈ entries V false, Test f j v e e' → Test f j u e e') ∧
  ∀ n ∈ ZFSet.omega, ∀ ξ ∈ aleph1In V, ∀ η ∈ aleph1In V, ∃ ζ ∈ aleph1In V,
    ∀ u ∈ V, ValidAt V D B j u → Test f j u (ZFSet.pair n ζ) (ZFSet.pair n ξ) ∧
      Test f j u (ZFSet.pair n ζ) (ZFSet.pair n η)

/-- The laws are uniformly definable. -/
theorem uniform_law : Uniform.{u} fun V _ ρ ↦ LawAt V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  unfold LawAt
  uform_auto [entries_term false, uniform_valid, uniform_test, uniform_extends]

/-- The formula for the laws has its intended meaning. -/
theorem lawAt_iff {C : Plan V false} {f j : ZFSet.{u}} :
    LawAt V C.κ C.B f j ↔ C.Law f j := by
  have hv {u} (hu : u ∈ V) := validAt_iff (C := C) (i := j) hu
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    refine ⟨fun u e hu he ↦ h₁ u hu.mem ((hv hu.mem).mpr hu) e he,
      fun u e e' e'' hu he he' he'' ↦ h₂ u hu.mem ((hv hu.mem).mpr hu) e he e' he' e'' he'',
      fun u v e e' hu hw hx he he' ↦ h₃ u hu.mem v hw.mem ((hv hu.mem).mpr hu)
        ((hv hw.mem).mpr hw) hx e he e' he', fun n ξ η hn hξ hη ↦ ?_⟩
    obtain ⟨ζ, hζ, h⟩ := h₄ n hn ξ hξ η hη
    exact ⟨ζ, hζ, fun u hu ↦ h u (mem_pool.mp hu).mem ((hv (mem_pool.mp hu).mem).mpr
      (mem_pool.mp hu))⟩
  · intro L
    refine ⟨fun u hu h e he ↦ L.refl ((hv hu).mp h) he,
      fun u hu h e he e' he' e'' he'' ↦ L.trans ((hv hu).mp h) he he' he'',
      fun u hu v hw h h' hx e he e' he' ↦ L.mono ((hv hu).mp h) ((hv hw).mp h') hx he he',
      fun n hn ξ hξ η hη ↦ ?_⟩
    obtain ⟨ζ, hζ, h⟩ := L.meet hn hξ hη
    exact ⟨ζ, hζ, fun u hu h' ↦ h u (mem_pool.mpr ((hv hu).mp h'))⟩

/-- The book `f` determines an iteration of length `κ` over the system of assignments `B`. -/
def IterAt (V : Set ZFSet.{u}) [TransitiveModel V] (κ B f : ZFSet.{u}) : Prop :=
  κ.IsOrdinal ∧ (∀ s ∈ B, s ∈ patterns V κ B false) ∧
  (∀ X ∈ V, X ⊆ κ → IsCountableIn V X → ∃ s ∈ B, X ⊆ dom s) ∧
  IsFunction f ∧ κ ⊆ dom f ∧ ∀ j ∈ κ, LawAt V κ B f j

/-- Being the book of an iteration is uniformly definable. -/
theorem uniform_iter : Uniform.{u} fun V _ ρ ↦ IterAt V (ρ 0) (ρ 1) (ρ 2) := by
  have h : Uniform.{u} fun V _ ρ ↦ ∀ s ∈ ρ 1, s ∈ patterns V (ρ 0) (ρ 1) false :=
    ball (.var 1) ((uniform_patterns false).reindex fun | 0 => 0 | 1 => 1 | _ => 2)
  unfold IterAt
  uform_auto [h, uniform_law]

/-- The formula for iterations has its intended meaning. -/
theorem iterAt_iff {κ B f : ZFSet.{u}} (hκ : κ ∈ V) (hB : B ∈ V) (hf : f ∈ V) :
    IterAt V κ B f ↔ ∃ (S : System V κ B false) (ho : κ.IsOrdinal),
      (⟨κ, B, S, ho⟩ : Plan V false).Iter f κ := by
  constructor
  · rintro ⟨ho, hc, hv, hf', hd, hl⟩
    have hs : B ⊆ assignments V κ false := fun s hs ↦ (ZFSet.mem_sep.mp (hc s hs)).1
    let S : System V κ B false := ⟨hκ, hB, hs, fun s h t h' ↦
      (coherentIn_iff hκ (hs h) (hs h')).mp ((ZFSet.mem_sep.mp (hc s h)).2 t h'), hv⟩
    exact ⟨S, ho, hκ, ho, fun _ h ↦ h, hf, hf', hd, fun j hj ↦
      (lawAt_iff (C := ⟨κ, B, S, ho⟩)).mp (hl j hj)⟩
  · rintro ⟨S, ho, I⟩
    exact ⟨ho, fun s hs ↦ S.mem_patterns.mpr ⟨S.sub hs, S.coh s hs⟩, S.cover, I.fn, I.domain,
      fun j hj ↦ (lawAt_iff (C := ⟨κ, B, S, ho⟩)).mpr (I.laws j hj)⟩

/-- The conditions of an iteration. -/
theorem mem_iter_iff {C : Plan V false} {f i p : ZFSet.{u}} (I : C.Iter f i) (hp : p ∈ V) :
    p ∈ I.poset.P ↔ ValidAt V C.κ C.B i p :=
  I.mem_iff.trans (validAt_iff hp).symm

/-- The order of an iteration, in terms of its conditions. -/
theorem mem_iter_le_iff {C : Plan V false} {f i z : ZFSet.{u}} (I : C.Iter f i) :
    z ∈ I.poset.le ↔ ∃ p ∈ I.poset.P, ∃ q ∈ I.poset.P, z = ZFSet.pair p q ∧ Extends f p q :=
  ZFSet.mem_pairSep

end TopologyByExample.Forcing.CaptureSymmetry
