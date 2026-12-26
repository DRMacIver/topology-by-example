/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.HechlerSouslin.Colour
public import TopologyByExample.Forcing.HechlerIteration.Book
public import TopologyByExample.Forcing.GenericLSpace.KeepsTight
import all TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import all TopologyByExample.Forcing.Iteration.FiniteSupport

/-!
# The class of orders which keep a set of approximation systems

Let `Y` be a set of approximation systems with labels in `J`. A preorder on `ω₁` with greatest
element `∅` belongs to the class if it is ccc, has countable traces and keeps all systems in `Y`.
The chain condition is stated for indexed families, so that the class is given by a first-order
property which passes to smaller models with the same `ω₁`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel Runs Approximation

/-- Each family of members of `O` whose index set is unbounded in `O` has two members with different
indices and a common lower bound. -/
@[expose] def FamilyLinked (T : Set ZFSet.{u}) (O R : ZFSet.{u}) : Prop :=
  ∀ W ∈ T, (∀ γ ∈ O, ∃ ξ ∈ O, γ ∈ ξ ∧ ∃ η ∈ O, ZFSet.pair ξ η ∈ W) →
    ∃ ξ ∈ O, ∃ ξ' ∈ O, ξ ≠ ξ' ∧ ∃ η ∈ O, ∃ η' ∈ O,
      ZFSet.pair ξ η ∈ W ∧ ZFSet.pair ξ' η' ∈ W ∧ Meets O R η η'

/-- A preorder on `O` with greatest element `∅` which is ccc, has countable traces, and keeps the
systems in `Y` with labels in `J`. -/
structure KeepingOrder (T : Set ZFSet.{u}) (J Y O R : ZFSet.{u}) : Prop where
  nonempty : ∃ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  refl : ∀ ξ ∈ O, ZFSet.pair ξ ξ ∈ R
  top : ∀ ξ ∈ O, ∀ e ∈ O, e = ∅ → ZFSet.pair ξ e ∈ R
  trans : ∀ ξ ∈ O, ∀ η ∈ O, ∀ ζ ∈ O, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
    ZFSet.pair ξ ζ ∈ R
  linked : FamilyLinked T O R
  traces : CountableTraces O R
  keeps : ∀ U ∈ T, ∀ w ∈ T, ZFSet.pair U w ∈ Y → ∀ A ∈ T, ∀ P ∈ T, w = ZFSet.pair A P →
    KeepsSequences T O R J U A P

/-- The class as a property of assignments: the relation, its field, and the pair of the set of
labels and the set of systems. -/
@[expose] def InClass (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  (∃ ξ ∈ ρ 1, ZFSet.pair ξ ξ ∈ ρ 0) ∧
    ∀ J ∈ T, ∀ Y ∈ T, ρ 2 = ZFSet.pair J Y → KeepingOrder T J Y (ρ 1) (ρ 0)

/-- The class is given by a first-order property. -/
theorem pureFormula_inClass : PureFormula (InClass.{u}) := by
  have h0 := PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 0 0 1)
  -- first `Y, J, R, O`
  have h1 := PureDelta0.bex.{u} 3 (PureDelta0.pair_mem 0 0 3)
  have h2 := PureDelta0.ball.{u} 3 (PureDelta0.pair_mem 0 0 3)
  have h3 := PureDelta0.ball.{u} 3 (PureDelta0.ball 4 ((PureDelta0.isEmpty 0).imp
    (PureDelta0.pair_mem 1 0 4)))
  have h4 := PureDelta0.ball.{u} 3 (PureDelta0.ball 4 (PureDelta0.ball 5
    ((PureDelta0.pair_mem 2 1 5).imp ((PureDelta0.pair_mem 1 0 5).imp
      (PureDelta0.pair_mem 2 0 5)))))
  have h5 := (PureDelta0.ball 4 (PureDelta0.bex 5 ((PureDelta0.mem 1 0).and
    (PureDelta0.bex 6 (PureDelta0.pair_mem 1 0 3))))).imp (PureDelta0.bex 4 (PureDelta0.bex 5
      ((PureDelta0.eq 1 0).not.and (PureDelta0.bex 6 (PureDelta0.bex 7
        ((PureDelta0.pair_mem 3 1 4).and ((PureDelta0.pair_mem 2 0 4).and
          (pureDelta0_meets 8 7 1 0))))))))
  have h6 := pureDelta0_countableTraces.{u} 3 2
  -- `D, P, A, w, U, Y, J, R, O`
  have h7 := PureDelta0.bex.{u} 8 (PureDelta0.ball 9 (PureDelta0.ball 6 (PureDelta0.ball 9
    ((PureDelta0.pair_mem 2 1 4).imp ((delta0_tr 5 1 3 0).imp (PureDelta0.bex 12
      (PureDelta0.bex 9 ((PureDelta0.pair_mem 1 0 6).and ((delta0_tr 8 0 5 2).and
        (pureDelta0_meets 14 13 4 1))))))))))
  have h8 := ((PureDelta0.pair_mem 1 0 2).toPureFormula.imp
    (((PureDelta0.isPair 1 0 2).toPureFormula.imp h7.toPureFormula.all).all.all)).all.all
  refine (h0.toPureFormula.and ((PureDelta0.isPair 1 0 4).toPureFormula.imp (h1.toPureFormula.and
    (h2.toPureFormula.and (h3.toPureFormula.and (h4.toPureFormula.and (h5.toPureFormula.all.and
      (h6.toPureFormula.and h8))))))).all.all).of_iff fun _ _ _ _ ↦
        ⟨fun ⟨h, h'⟩ ↦ ⟨h, fun J hJ Y hY he ↦
          let ⟨a, b, c, d, e, f, g⟩ := h' J hJ Y hY he
          ⟨a, b, c, d, e, f, g⟩⟩, fun ⟨h, h'⟩ ↦ ⟨h, fun J hJ Y hY he ↦
            let ⟨a, b, c, d, e, f, g⟩ := h' J hJ Y hY he
            ⟨a, b, c, d, e, f, g⟩⟩⟩

/-- The empty relation does not belong to the class. -/
theorem not_inClass_empty {T : Set ZFSet.{u}} {O p : ZFSet.{u}} :
    ¬ InClass T (FSBook.env ∅ O p) := by
  rintro ⟨⟨ξ, -, h⟩, -⟩
  exact ZFSet.notMem_empty _ h

/-- The class passes to smaller models. -/
theorem KeepingOrder.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {J Y O R : ZFSet.{u}}
    (h : KeepingOrder T' J Y O R) : KeepingOrder T J Y O R :=
  ⟨h.nonempty, h.refl, h.top, h.trans, fun W hW ↦ h.linked W (hs hW), h.traces,
    fun U hU w hw hUw A hA P hP e ↦ (h.keeps U (hs hU) w (hs hw) hUw A (hs hA) P (hs hP) e).anti hs⟩

/-- The first-order property of the class passes to smaller models. -/
theorem InClass.anti {T T' : Set ZFSet.{u}} (hs : T ⊆ T') {ρ : ℕ → ZFSet.{u}}
    (h : InClass T' ρ) : InClass T ρ :=
  ⟨h.1, fun J hJ Y hY he ↦ (h.2 J (hs hJ) Y (hs hY) he).anti hs⟩

/-- An order in the class has the first-order property. -/
theorem KeepingOrder.inClass {T : Set ZFSet.{u}} {J Y O R : ZFSet.{u}}
    (h : KeepingOrder T J Y O R) : InClass T (FSBook.env R O (ZFSet.pair J Y)) := by
  refine ⟨h.nonempty, fun J' _ Y' _ he ↦ ?_⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact h

/-- Every system in `Y` is tight in `N`. -/
@[expose] def AllTight (N : Set ZFSet.{u}) [TransitiveModel N] (J Y : ZFSet.{u}) : Prop :=
  ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → IsTight N J U A P

/-- The members of `Y` are approximation systems. -/
structure IsSystems (N : Set ZFSet.{u}) [TransitiveModel N] (J Y : ZFSet.{u}) : Prop where
  mem_label : J ∈ N
  mem : Y ∈ N
  shape : ∀ y ∈ Y, ∃ U A P, y = ZFSet.pair U (ZFSet.pair A P)
  approx : ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → ∃ C, IsApprox N J U C A P

/-- Systems of a model are systems of its extensions with the same `ω₁`. -/
theorem IsSystems.mono {N N' : Set ZFSet.{u}} [TransitiveModel N] [TransitiveModel N']
    {J Y : ZFSet.{u}} (h : IsSystems N J Y) (hs : N ⊆ N') (h1 : aleph1In N' = aleph1In N) :
    IsSystems N' J Y :=
  ⟨hs h.mem_label, hs h.mem, h.shape, fun U A P hy ↦ (h.approx U A P hy).imp
    fun _ h ↦ h.mono hs h1⟩

section Posets

variable {N : Set ZFSet.{u}} [TransitiveModel N] {J Y U A P W : ZFSet.{u}}

/-- An order on `ω₁` with linked families is ccc. -/
theorem FamilyLinked.hasCCC {Q : ForcingPoset N} (hQP : Q.P = aleph1In N)
    (h : FamilyLinked N (aleph1In N) Q.le) : HasCCC N Q := by
  intro A hA hAa
  by_contra hu
  obtain ⟨i, hi, hif, hii⟩ := hasInjectionIn_aleph1_of_not_isCountableIn hA hu
  have hAs {a : ZFSet.{u}} (ha : a ∈ A) : a ∈ aleph1In N := hQP ▸ hAa.1 ha
  obtain ⟨ξ, hξ, ξ', hξ', hne, η, hη, η', hη', h1, h2, ρ, hρ, h3, h4⟩ := h i hi fun γ hγ ↦ by
    have hs := isLimitOrdinal_aleph1In.2.2 γ hγ
    obtain ⟨a, ha, -⟩ := hif.2 _ hs
    exact ⟨_, hs, ZFSet.mem_insert _ _, a, hAs (ZFSet.pair_mem_prod.mp (hif.1 ha)).2, ha⟩
  have ha := (ZFSet.pair_mem_prod.mp (hif.1 h1)).2
  have ha' := (ZFSet.pair_mem_prod.mp (hif.1 h2)).2
  exact hAa.2 _ ha _ ha' (fun he ↦ hne (hii ξ hξ ξ' hξ' _ ha h1 (he ▸ h2))) ⟨ρ, hQP ▸ hρ, h3, h4⟩

/-- The order on `ω₁` induced by a map onto a ccc poset has linked families. -/
theorem familyLinked_of_hasCCC {Q : ForcingPoset N} (hQ : HasCCC N Q) {π l : ZFSet.{u}}
    (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : FamilyLinked N (aleph1In N) l := by
  intro W hW hu
  by_contra hno
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  let V := ZFSet.sep (fun ξ ↦ ∃ η ∈ aleph1In N, ZFSet.pair ξ η ∈ W) (aleph1In N)
  have hV : V ∈ N := sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3))
    |>.toDefinable1 (M := N) [aleph1In N, W] (by simp [h1, hW])).of_iff fun _ _ ↦ Iff.rfl) h1
  let S (ξ a : ZFSet.{u}) := ∃ η ∈ aleph1In N, ZFSet.pair ξ η ∈ W ∧ ZFSet.pair η a ∈ π
  have hS : Definable2 N S := ((PureDelta0.bex 2 ((PureDelta0.pair_mem 1 0 4).and
    (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := N) [aleph1In N, W, π]
      (by simp [h1, hW, hπ])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hV Q.P_mem hS fun ξ hξ ↦ by
    obtain ⟨hξ, η, hη, h⟩ := ZFSet.mem_sep.mp hξ
    exact ⟨_, apply_mem_codomain hπf hη, η, hη, h,
      pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hη)⟩
  have hfi := isFunction_of_isFunc hff
  -- values with different indices are incompatible
  have hinc {ξ ξ' : ZFSet.{u}} (hξ : ξ ∈ V) (hξ' : ξ' ∈ V) (hne : ξ ≠ ξ') :
      ¬ Q.Compat (apply f ξ) (apply f ξ') := by
    rintro ⟨r, hr, h2, h3⟩
    obtain ⟨η, hη, hWη, hηp⟩ := hfs ξ hξ
    obtain ⟨η', hη', hWη', hηp'⟩ := hfs ξ' hξ'
    obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
    refine hno ⟨ξ, (ZFSet.mem_sep.mp hξ).1, ξ', (ZFSet.mem_sep.mp hξ').1, hne, η, hη, η', hη',
      hWη, hWη', ρ, hρ, (hl ρ hρ η hη).mpr ?_, (hl ρ hρ η' hη').mpr ?_⟩
    · rwa [apply_eq_of_mem hπi hηp]
    · rwa [apply_eq_of_mem hπi hηp']
  have hA : ran f ∈ N := ran_mem hf
  have hVc : ¬ IsCountableIn N V := fun hc ↦ by
    obtain ⟨β, hβ, hb⟩ := exists_bound_of_isCountableIn_aleph1 hV ZFSet.sep_subset hc
    obtain ⟨ξ, hξ, hβξ, η, hη, h⟩ := hu β hβ
    exact ZFSet.mem_asymm hβξ (hb ξ (ZFSet.mem_sep.mpr ⟨hξ, η, hη, h⟩))
  refine hVc (isCountableIn_of_hasInjectionIn hV hA ⟨f, hf, ⟨fun z hz ↦ ?_, hff.2⟩,
    fun ξ hξ ξ' hξ' a _ h h' ↦ ?_⟩ (hQ (ran f) hA ⟨fun a ha ↦ ?_, fun a ha a' ha' hne hcomp ↦ ?_⟩))
  · obtain ⟨x, hx, a, -, rfl⟩ := ZFSet.mem_prod.mp (hff.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩
  · by_contra hne
    have haP : apply f ξ ∈ Q.P := apply_mem_codomain hff hξ
    refine hinc hξ hξ' hne ⟨apply f ξ, haP, Q.le_refl _ haP, ?_⟩
    rw [apply_eq_of_mem hfi h', apply_eq_of_mem hfi h]
    exact Q.le_refl _ (apply_eq_of_mem hfi h ▸ haP)
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    exact (ZFSet.pair_mem_prod.mp (hff.1 hx)).2
  · obtain ⟨x, hx⟩ := mem_ran.mp ha
    obtain ⟨x', hx'⟩ := mem_ran.mp ha'
    have hxU := (ZFSet.pair_mem_prod.mp (hff.1 hx)).1
    have hxU' := (ZFSet.pair_mem_prod.mp (hff.1 hx')).1
    refine hinc hxU hxU' (fun he ↦ hne ?_) ?_
    · subst he
      exact hfi.2 _ _ _ hx hx'
    · rwa [apply_eq_of_mem hfi hx, apply_eq_of_mem hfi hx']

/-- The poset `Q` keeps an approximation system: for each set `D` of pairs of a condition and an
object there is a countable ordinal `β` such that if `(r, o) ∈ D` and `o` passes through `(β, t)`,
then `r` is compatible with some `s` for which `(s, o') ∈ D`, where `o'` approximates `(β, t)`. -/
@[expose] def KeepsSystem (Q : ForcingPoset N) (J U A P : ZFSet.{u}) : Prop :=
  ∀ D ∈ N, ∃ β ∈ aleph1In N, ∀ r ∈ Q.P, ∀ o ∈ U, ∀ t ∈ J, ZFSet.pair r o ∈ D → Tr P o β t →
    ∃ s ∈ Q.P, ∃ o' ∈ U, ZFSet.pair s o' ∈ D ∧ Tr A o' β t ∧ Q.Compat r s

/-- The order on `ω₁` induced by a map onto a poset which keeps a system keeps it as well. -/
theorem KeepsSystem.keeps {Q : ForcingPoset N} (hQ : KeepsSystem Q J U A P) (hU : U ∈ N)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) :
    KeepsSequences N (aleph1In N) l J U A P := by
  intro D hD
  have h1 := aleph1In_mem (M := N)
  have hπi := isFunction_of_isFunc hπf
  have hπa {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπi ((dom_eq_of_isFunc hπf).symm ▸ hξ)
  obtain ⟨β, hβ, h⟩ := hQ (ZFSet.pairSep (fun r o ↦ ∃ ξ ∈ aleph1In N, ZFSet.pair ξ r ∈ π ∧
    ZFSet.pair ξ o ∈ D) Q.P U) (pairSep_mem (((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 1 4).and
      (PureDelta0.pair_mem 0 2 5))).toDefinable2 (M := N) [aleph1In N, π, D]
        (by simp [h1, hπ, hD])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem hU)
  refine ⟨β, hβ, fun ξ hξ o ho t ht hoD hoP ↦ ?_⟩
  obtain ⟨s, hs, o', ho', hso, hoA, r, hr, h2, h3⟩ := h _ (apply_mem_codomain hπf hξ) o ho t ht
    (ZFSet.mem_pairSep.mpr ⟨_, apply_mem_codomain hπf hξ, o, ho, rfl, ξ, hξ, hπa hξ, hoD⟩) hoP
  obtain ⟨_, -, _, -, he, ξ', hξ', hπξ, hξD⟩ := ZFSet.mem_pairSep.mp hso
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  obtain ⟨ρ, hρ, rfl⟩ := hπs r hr
  obtain rfl := apply_eq_of_mem hπi hπξ
  exact ⟨ξ', hξ', o', ho', hξD, hoA, ρ, hρ, (hl ρ hρ ξ hξ).mpr h2, (hl ρ hρ ξ' hξ').mpr h3⟩

/-- The order on `ω₁` induced by a map onto a ccc poset with countable traces which keeps the
systems belongs to the class. -/
theorem keepingOrder_of_poset {Q : ForcingPoset N} (hQ : HasCCC N Q)
    (hQt : HasCountableTraces N Q)
    (hQk : ∀ U A P, ZFSet.pair U (ZFSet.pair A P) ∈ Y → KeepsSystem Q J U A P)
    {π l : ZFSet.{u}} (hπ : π ∈ N) (hπf : ZFSet.IsFunc (aleph1In N) Q.P π)
    (hπ0 : apply π ∅ = Q.one) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ aleph1In N, apply π ξ = p)
    (hl : ∀ ξ ∈ aleph1In N, ∀ η ∈ aleph1In N,
      ZFSet.pair ξ η ∈ l ↔ Q.Le (apply π ξ) (apply π η)) : KeepingOrder N J Y (aleph1In N) l := by
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hr (ξ) (hξ : ξ ∈ aleph1In N) : ZFSet.pair ξ ξ ∈ l :=
    (hl ξ hξ ξ hξ).mpr (Q.le_refl _ (apply_mem_codomain hπf hξ))
  refine ⟨⟨∅, h0, hr ∅ h0⟩, hr, fun ξ hξ e _ he ↦ ?_, fun ξ hξ η hη ζ hζ h h' ↦
    (hl ξ hξ ζ hζ).mpr (Q.le_trans ((hl ξ hξ η hη).mp h) ((hl η hη ζ hζ).mp h')),
      familyLinked_of_hasCCC hQ hπ hπf hπs hl, hQt.pullback hπ hπf hπs hl, ?_⟩
  · subst he
    exact (hl ξ hξ ∅ h0).mpr (hπ0 ▸ Q.le_one _ (apply_mem_codomain hπf hξ))
  · rintro U hU _ - hy A - P - rfl
    exact (hQk U A P hy).keeps hU hπ hπf hπs hl

/-- The full relation belongs to the class if all systems are tight. -/
theorem keepingOrder_full_of_allTight (hY : IsSystems N J Y) (ht : AllTight N J Y) :
    KeepingOrder N J Y (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) := by
  have h1 := aleph1In_mem (M := N)
  have h0 : (∅ : ZFSet.{u}) ∈ aleph1In N := omega_subset_aleph1In ZFSet.omega_zero
  have hp {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N) :
      ZFSet.pair ξ η ∈ ZFSet.prod (aleph1In N) (aleph1In N) := ZFSet.pair_mem_prod.mpr ⟨hξ, hη⟩
  have hm {ξ η : ZFSet.{u}} (hξ : ξ ∈ aleph1In N) (hη : η ∈ aleph1In N) :
      Meets (aleph1In N) (ZFSet.prod (aleph1In N) (aleph1In N)) ξ η :=
    ⟨∅, h0, hp h0 hξ, hp h0 hη⟩
  refine ⟨⟨∅, h0, hp h0 h0⟩, fun ξ h ↦ hp h h, fun ξ h e he _ ↦ hp h he,
    fun ξ h _ _ ζ h' _ _ ↦ hp h h', fun W hW hu ↦ ?_, countableTraces_full, ?_⟩
  · obtain ⟨ξ, hξ, -, η, hη, h⟩ := hu ∅ h0
    obtain ⟨ξ', hξ', hlt, η', hη', h'⟩ := hu ξ hξ
    exact ⟨ξ, hξ, ξ', hξ', fun he ↦ ZFSet.mem_irrefl ξ (by rwa [← he] at hlt), η, hη, η', hη', h,
      h', hm hη hη'⟩
  · rintro U - _ - hy A - P - rfl
    obtain ⟨C, hC⟩ := hY.approx U A P hy
    have hz : ({∅} : ZFSet.{u}) ⊆ ZFSet.omega := fun x hx ↦
      ZFSet.mem_singleton.mp hx ▸ ZFSet.omega_zero
    refine keeps_of_linked hC (ht U A P hy) (c := ZFSet.prod (aleph1In N) {∅})
      (prod_mem h1 (singleton_mem (empty_mem N))) ⟨fun z hz' ↦ ?_, fun ξ hξ ↦ ⟨∅,
        ZFSet.pair_mem_prod.mpr ⟨hξ, ZFSet.mem_singleton.mpr rfl⟩, fun y hy ↦
          ZFSet.mem_singleton.mp (ZFSet.pair_mem_prod.mp hy).2⟩⟩ fun _ _ ξ hξ η hη _ _ ↦ hm hξ hη
    obtain ⟨a, ha, b, hb, rfl⟩ := ZFSet.mem_prod.mp hz'
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hz hb⟩

end Posets

end TopologyByExample.Forcing
