/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HereditaryRows.FreeCopy
public import TopologyByExample.Forcing.CanjarIteration.Definable
import all TopologyByExample.Forcing.LindelofCones.Sentences
import TopologyByExample.Forcing.InternalForms.Alephs

/-!
# The poset of finite free sets is given by a formula

A relation is a coded copy of the poset of finite free sets for a thin relation `S` exactly if a
certain formula holds.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreePoset

open TransitiveModel CanjarIteration

/-- The set `A` is the set of all sets with the property `P`. -/
private def Lists (T : Set ZFSet.{u}) (A : ZFSet.{u}) (P : ZFSet.{u} → Prop) : Prop :=
  (∀ x ∈ T, x ∈ A → P x) ∧ ∀ x ∈ T, P x → x ∈ A

private theorem lists_iff {T : Set ZFSet.{u}} (hT : IsTransitiveClass T) {A B : ZFSet.{u}}
    (hA : A ∈ T) (hB : B ∈ T) {P : ZFSet.{u} → Prop} (hP : ∀ x ∈ T, x ∈ B ↔ P x) :
    Lists T A P ↔ A = B := by
  constructor
  · rintro ⟨h1, h2⟩
    ext x
    exact ⟨fun h ↦ (hP x (hT hA h)).mpr (h1 x (hT hA h) h),
      fun h ↦ h2 x (hT hB h) ((hP x (hT hB h)).mp h)⟩
  · rintro rfl
    exact ⟨fun x hx ↦ (hP x hx).mp, fun x hx ↦ (hP x hx).mpr⟩

private theorem pure_lists {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop} (hP : PureFormula P)
    (A : ℕ) : PureFormula fun T ρ ↦ Lists T (ρ A) fun x ↦ P T (envCons x ρ) :=
  ((((PureDelta0.mem 0 (A + 1)).toPureFormula.imp hP).all).and
    ((hP.imp (PureDelta0.mem 0 (A + 1)).toPureFormula).all)).of_iff fun _ _ _ _ ↦ Iff.rfl

/-- Being a thin relation, with the set `w` of natural numbers as a parameter. -/
private def ThinRaw (T : Set ZFSet.{u}) (S O w : ZFSet.{u}) : Prop :=
  (∀ p ∈ S, ∃ α ∈ O, ∃ β ∈ O, p = ZFSet.pair α β ∧ α ∈ β) ∧
  (∀ A ∈ T, A ⊆ O → (w = ZFSet.omega → BoundedSetIn T O S A) → HasInjectionIn T A w) ∧
  ∀ c ∈ T, FinitePartIn T O c → ∀ γ ∈ O, ∃ β ∈ O, γ ∈ β ∧ ∀ α ∈ c, ZFSet.pair α β ∉ S

private theorem pure_thinRaw : PureFormula.{u} fun T ρ ↦
    ρ 2 = ZFSet.omega → ThinRaw T (ρ 0) (ρ 1) (ρ 2) := by
  have h1 : PureFormula.{u} fun _ ρ ↦
      ∀ p ∈ ρ 0, ∃ α ∈ ρ 1, ∃ β ∈ ρ 1, p = ZFSet.pair α β ∧ α ∈ β :=
    (PureDelta0.ball 0 (PureDelta0.bex 2 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
      (PureDelta0.mem 1 0))))).toPureFormula
  have h2 : PureFormula.{u} fun T ρ ↦ ∀ A ∈ T, A ⊆ ρ 1 →
      (ρ 2 = ZFSet.omega → BoundedSetIn T (ρ 1) (ρ 0) A) → HasInjectionIn T A (ρ 2) :=
    PureFormula.all ((PureDelta0.subset 0 2).toPureFormula.imp
      ((BoundedSetIn.pureFormula 2 3 1 0).imp (PureFormula.hasInjectionIn 0 3)))
  have h3 : PureFormula.{u} fun T ρ ↦ ∀ c ∈ T, (c ⊆ ρ 1 ∧ ∃ n ∈ ρ 2, HasInjectionIn T c n) →
      ∀ γ ∈ ρ 1, ∃ β ∈ ρ 1, γ ∈ β ∧ ∀ α ∈ c, ZFSet.pair α β ∉ ρ 0 :=
    PureFormula.all ((PureFormula.finitePart 0 2 3).imp
      (PureDelta0.ball 2 (PureDelta0.bex 3 ((PureDelta0.mem 1 0).and
        (PureDelta0.ball 2 (PureDelta0.pair_mem 0 1 4).not)))).toPureFormula)
  refine ((PureDelta0.isOmega 2).toPureFormula.imp (h1.and (h2.and h3))).of_iff
    fun T _ ρ _ ↦ imp_congr_right fun hw ↦ ?_
  simp only [ThinRaw, hw]
  rfl

private theorem thin_iff {N : Set ZFSet.{u}} [TransitiveModel N] {S : ZFSet.{u}} (hS : S ∈ N) :
    ThinRaw N S (aleph1In N) ZFSet.omega ↔ Thin N S :=
  ⟨fun ⟨h1, h2, h3⟩ ↦ ⟨hS, h1, fun A hA hs hb ↦ h2 A hA hs fun _ ↦ hb, h3⟩,
    fun h ↦ ⟨h.sub, fun A hA hs hb ↦ h.bounded A hA hs (hb rfl), h.above⟩⟩

/-- The relation `R` is a copy of the poset for `S`. The set `w` of natural numbers is a
parameter. -/
private def CopyRaw (T : Set ZFSet.{u}) (R S O w : ZFSet.{u}) : Prop :=
  ∃ A ∈ T, ∃ D ∈ T, ∃ P ∈ T, ∃ e ∈ T,
    Lists T A (fun s ↦ FinitePartIn T O s ∧ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ S) ∧
    Lists T D (fun x ↦ x ⊆ O ∧ (w = ZFSet.omega → BoundedSetIn T O S x)) ∧
    Lists T P (fun F ↦ FinitePartIn T D F) ∧ IsCopy A P R O e

private theorem pure_isCopy : PureFormula.{u} fun _ ρ ↦
    IsCopy (ρ 3) (ρ 1) (ρ 4) (ρ 6) (ρ 0) := by
  have h1 : PureFormula.{u} (fun _ ρ ↦ ∀ ξ ∈ ρ 6, ∃ s ∈ ρ 3, ∃ F ∈ ρ 1,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 0) := by pure_terms
  have h2 : PureFormula.{u} (fun _ ρ ↦ ∀ s ∈ ρ 3, ∀ F ∈ ρ 1, ∃ ξ ∈ ρ 6,
      ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 0) := by pure_terms
  have h3 : PureFormula.{u} (fun _ ρ ↦ ∃ z ∈ ρ 6, z = ∅ ∧ z ∈ ρ 3 ∧ z ∈ ρ 1 ∧
      ZFSet.pair z (ZFSet.pair z z) ∈ ρ 0) := by pure_terms
  have h4 : PureFormula.{u} (fun _ ρ ↦ ∀ ξ ∈ ρ 6, ∀ η ∈ ρ 6, ∀ s ∈ ρ 3, ∀ t ∈ ρ 3, ∀ F ∈ ρ 1,
      ∀ H ∈ ρ 1, ZFSet.pair ξ (ZFSet.pair s F) ∈ ρ 0 → ZFSet.pair η (ZFSet.pair t H) ∈ ρ 0 →
        (ZFSet.pair ξ η ∈ ρ 4 → FLe s F t H) ∧ (FLe s F t H → ZFSet.pair ξ η ∈ ρ 4)) := by
    unfold FLe
    pure_terms
  refine (h1.and (h2.and (h3.and h4))).of_iff fun T _ ρ _ ↦
    ⟨fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c, fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h9 h10 ↦
      iff_def.mpr (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h9 h10)⟩, fun ⟨a, b, c, d⟩ ↦ ⟨a, b, c,
        fun ξ h1 η h2 s h3 t h4 Y h5 Z h6 h9 h10 ↦
          iff_def.mp (d ξ h1 η h2 s h3 t h4 Y h5 Z h6 h9 h10)⟩⟩

private theorem pure_copyRaw : PureFormula.{u} fun T ρ ↦
    ρ 3 = ZFSet.omega → CopyRaw T (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  -- the variables are `e, P, D, A, R, S, O, w`
  have h1 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 3) (fun s ↦ (s ⊆ ρ 6 ∧
      ∃ n ∈ ρ 7, HasInjectionIn T s n) ∧ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ ρ 5) :=
    pure_lists ((PureFormula.finitePart 0 7 8).and (PureDelta0.ball 0 (PureDelta0.ball 1
      ((PureDelta0.mem 1 0).imp (PureDelta0.pair_mem 1 0 8).not))).toPureFormula) 3
  have h2 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 2) (fun x ↦ x ⊆ ρ 6 ∧
      (ρ 7 = ZFSet.omega → BoundedSetIn T (ρ 6) (ρ 5) x)) :=
    pure_lists ((PureDelta0.subset 0 7).toPureFormula.and (BoundedSetIn.pureFormula 7 8 6 0)) 2
  have h3 : PureFormula.{u} fun T ρ ↦ Lists T (ρ 1) (fun F ↦ F ⊆ ρ 2 ∧
      ∃ n ∈ ρ 7, HasInjectionIn T F n) := pure_lists (PureFormula.finitePart 0 3 8) 1
  refine ((PureDelta0.isOmega 3).toPureFormula.imp
    (h1.and (h2.and (h3.and pure_isCopy))).ex.ex.ex.ex).of_iff
      fun T _ ρ _ ↦ imp_congr_right fun hw ↦ ?_
  simp only [CopyRaw, envCons_zero, envCons_succ, hw]
  rfl

private theorem copy_iff {N : Set ZFSet.{u}} [TransitiveModel N] {R S : ZFSet.{u}} (hS : S ∈ N) :
    CopyRaw N R S (aleph1In N) ZFSet.omega ↔
      ∃ e ∈ N, IsCopy (freeParts N S) (promises N S) R (aleph1In N) e := by
  have hA := freeParts_mem hS
  have hD := boundedSets_mem hS
  have hP := promises_mem hS
  have h1 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hA (P := fun s ↦
    FinitePartIn N (aleph1In N) s ∧ ∀ α ∈ s, ∀ β ∈ s, α ∈ β → ZFSet.pair α β ∉ S) fun s hs ↦ by
      rw [finitePartIn_iff hs, mem_freeParts, and_assoc]
      exact and_iff_right hs
  have h2 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hD (P := fun x ↦ x ⊆ aleph1In N ∧
    (ZFSet.omega.{u} = ZFSet.omega → BoundedSetIn N (aleph1In N) S x)) fun x hx ↦ by
      rw [boundedSets, ZFSet.mem_sep, mem_powersetIn aleph1In_mem]
      exact ⟨fun h ↦ ⟨h.1.2, fun _ ↦ h.2⟩, fun h ↦ ⟨⟨hx, h.1⟩, h.2 rfl⟩⟩
  have h3 {A : ZFSet.{u}} (h : A ∈ N) := lists_iff trans h hP
    (P := fun F ↦ FinitePartIn N (boundedSets N S) F) fun x hx ↦ by
      rw [finitePartIn_iff hx, mem_promises hD]
      exact and_iff_right hx
  constructor
  · rintro ⟨A, hA', D, hD', P, hP', e, he, h, h', h'', hc⟩
    obtain rfl := (h1 hA').mp h
    obtain rfl := (h2 hD').mp h'
    obtain rfl := (h3 hP').mp h''
    exact ⟨e, he, hc⟩
  · rintro ⟨e, he, hc⟩
    exact ⟨_, hA, _, hD, _, hP, e, he, (h1 hA).mpr rfl, (h2 hD).mpr rfl, (h3 hP).mpr rfl, hc⟩

/-- A formula in the variables `R, S, O, w` expresses that `S` is thin and that `R` is a copy of
the poset for `S`, if `O` is the first uncountable cardinal of a transitive model and `w` is the set
of natural numbers. -/
theorem exists_property : ∃ Φ Ψ : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop, PureFormula Φ ∧
    PureFormula Ψ ∧ ∀ (N : Set ZFSet.{u}) [TransitiveModel N] (ρ : ℕ → ZFSet.{u}), ρ 1 ∈ N →
      ρ 2 = aleph1In N → ρ 3 = ZFSet.omega → (Φ N ρ ↔ Thin N (ρ 1)) ∧
        (Ψ N ρ ↔ ∃ e ∈ N, IsCopy (freeParts N (ρ 1)) (promises N (ρ 1)) (ρ 0) (aleph1In N) e) := by
  refine ⟨_, _, pure_thinRaw.reindex (· + 1), pure_copyRaw, fun N _ ρ hS h1 hw ↦ ⟨?_, ?_⟩⟩
  · refine Iff.trans ?_ (thin_iff hS)
    change (ρ 3 = _ → ThinRaw N (ρ 1) (ρ 2) (ρ 3)) ↔ _
    rw [h1, hw]
    exact forall_prop_of_true rfl
  · refine Iff.trans ?_ (copy_iff hS)
    rw [h1, hw]
    exact forall_prop_of_true rfl

end TopologyByExample.Forcing.FreePoset
