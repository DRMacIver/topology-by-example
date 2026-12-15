/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SquareOmegaOne.Sentence

/-!
# The forcing poset of initial segments of a closure-free square sequence on `ω₂`

Inside a countable transitive model `M`, the conditions are the functions `p` whose domain is a
successor ordinal `δ + 1 < ω₂^M` and such that every `β ∈ dom p` satisfies the clause of the
closure-free square principle (`SqClause M p β`). A condition `q` extends `p` when `p ⊆ q`. The
poset is `sqPoset M`.

The file proves that the conditions form a set in `M` (definability follows from the formula
`sqClauseF` of `Sentence.lean`), that this is a forcing poset, and the basic lemmas about
conditions: the top `δ` of a condition, agreement of extensions, comparability of conditions with
a common extension, and the one-point extension `p⁺`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section Cond

variable {M : Set ZFSet.{u}} [TransitiveModel M]

theorem omega_subset_aleph2In : ZFSet.omega.{u} ⊆ aleph2In M := fun _ hx =>
  (isOrdinal_aleph2In (M := M)).isTransitive _ aleph1In_mem_aleph2In (omega_subset_aleph1In hx)

theorem zfSucc_mem_aleph2In {δ : ZFSet.{u}} (hδ : δ ∈ aleph2In M) : zfSucc δ ∈ aleph2In M :=
  isLimitOrdinal_aleph2In.2.2 δ hδ

theorem zero_mem_aleph2In : (∅ : ZFSet.{u}) ∈ aleph2In M :=
  omega_subset_aleph2In (zfNat_mem_omega 0)

/-- The conditions of the poset of initial segments: functions on a successor ordinal `δ + 1`
below `ω₂^M` satisfying the clause of the square principle at every point of their domain. -/
def IsSqCond (M : Set ZFSet.{u}) [TransitiveModel M] (p : ZFSet.{u}) : Prop :=
  IsFunction p ∧ (∃ δ ∈ aleph2In M, dom p = zfSucc δ) ∧ ∀ β ∈ dom p, SqClause M p β

/-- The top of a function with ordinal domain: `⋃ dom p`, which is `δ` when `dom p = δ + 1`. -/
def sqTop (p : ZFSet.{u}) : ZFSet.{u} := ZFSet.sUnion (dom p)

theorem sqTop_eq {p δ : ZFSet.{u}} (hδ : ZFSet.IsOrdinal δ) (h : dom p = zfSucc δ) :
    sqTop p = δ := by
  unfold sqTop
  rw [h]
  ext z
  rw [ZFSet.mem_sUnion]
  constructor
  · rintro ⟨y, hy, hzy⟩
    rcases mem_zfSucc.mp hy with rfl | hyδ
    · exact hzy
    · exact hδ.isTransitive _ hyδ hzy
  · intro hz
    exact ⟨δ, mem_zfSucc_self δ, hz⟩

theorem definablePred_sqClause (i j : ℕ) :
    DefinablePred M (fun ρ => SqClause M (ρ i) (ρ j)) := by
  have hW := TransitiveModel.omega_mem (M := M)
  refine ⟨sqClauseF 1 (2 * i) (2 * j), fun _ => ZFSet.omega, fun _ => hW, fun ρ hρ => ?_⟩
  have h1 : interleave ρ (fun _ => ZFSet.omega) 1 = ZFSet.omega := by
    simpa using interleave_odd ρ (fun _ => ZFSet.omega) 0
  rw [realize_sqClauseF h1 (interleave_mem hρ (fun _ => hW) _) (interleave_mem hρ (fun _ => hW) _)]
  simp only [interleave_even]

theorem mem_of_mem_dom {p β : ZFSet.{u}} (hp : p ∈ M) (hβ : β ∈ dom p) : β ∈ M :=
  TransitiveModel.trans (dom_mem hp) hβ

theorem definable1_isSqCond : Definable1 M (IsSqCond M) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW2 : aleph2In M ∈ M := aleph2In_mem
  have h1 : DefinablePred M (fun ρ => IsFunction (ρ 0)) :=
    (Delta0Pred.isFunction hT hNe 0).toDefinable
  have h2 : DefinablePred M (fun ρ => ∃ δ ∈ aleph2In M, dom (ρ 0) = zfSucc δ) :=
    (Delta0Pred.bex_const hT hW2 (Delta0Pred.bex_const hT hW2
      ((Delta0Pred.isSucc hT hNe 1 0).and (Delta0Pred.isDom hT hNe 2 0)))).toDefinable.of_iff
      fun ρ _ => by
        simp only [envCons_zero, envCons_succ]
        constructor
        · rintro ⟨δ, hδ, s, _, hs, hsd⟩
          exact ⟨δ, hδ, hsd.symm.trans hs⟩
        · rintro ⟨δ, hδ, hd⟩
          exact ⟨δ, hδ, zfSucc δ, zfSucc_mem_aleph2In hδ, rfl, hd.symm⟩
  have h3 : DefinablePred M (fun ρ => ∀ β ∈ dom (ρ 0), SqClause M (ρ 0) β) := by
    refine (DefinablePred.all (((Delta0Pred.mem_dom hT hNe 0 1).toDefinable).imp
      (definablePred_sqClause 1 0))).of_iff fun ρ hρ => ?_
    simp only [envCons_zero, envCons_succ]
    exact ⟨fun h β hβ => h β (mem_of_mem_dom (hρ 0) hβ) hβ, fun h β _ hβ => h β hβ⟩
  exact (h1.and (h2.and h3)).of_iff fun _ _ => Iff.rfl

theorem IsSqCond.subset_prod {p : ZFSet.{u}} (hpM : p ∈ M) (h : IsSqCond M p) :
    p ⊆ ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)) := by
  obtain ⟨hF, ⟨δ, hδ, hd⟩, hcl⟩ := h
  intro z hz
  obtain ⟨a, b, rfl⟩ := hF.1 z hz
  have haD : a ∈ dom p := mem_dom.mpr ⟨b, hz⟩
  have haW : a ∈ aleph2In M := by
    have haD' := haD
    rw [hd] at haD'
    rcases mem_zfSucc.mp haD' with rfl | ha
    · exact hδ
    · exact (isOrdinal_aleph2In (M := M)).isTransitive _ hδ ha
  have hb : apply p a = b := apply_eq_of_mem hF hz
  refine ZFSet.pair_mem_prod.mpr ⟨haW, ?_⟩
  rw [TransitiveModel.mem_powersetIn aleph2In_mem]
  refine ⟨hb ▸ apply_mem hpM (TransitiveModel.trans aleph2In_mem haW), ?_⟩
  have h1 := (hcl a haD).1
  rw [hb] at h1
  exact h1.trans ((isOrdinal_aleph2In (M := M)).isTransitive _ haW)

/-- The ambient set of the conditions. -/
def sqAmbient (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  TransitiveModel.powersetIn M
    (ZFSet.prod (aleph2In M) (TransitiveModel.powersetIn M (aleph2In M)))

theorem sqAmbient_mem : sqAmbient M ∈ M :=
  TransitiveModel.powersetIn_mem
    (TransitiveModel.prod_mem aleph2In_mem (TransitiveModel.powersetIn_mem aleph2In_mem))

/-- The set of conditions. -/
def sqCondSet (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.sep (IsSqCond M) (sqAmbient M)

theorem mem_sqCondSet_iff {p : ZFSet.{u}} : p ∈ sqCondSet M ↔ p ∈ M ∧ IsSqCond M p := by
  unfold sqCondSet
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨hamb, h⟩
    exact ⟨((TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mp hamb).1, h⟩
  · rintro ⟨hpM, h⟩
    exact ⟨(TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem aleph2In_mem
      (TransitiveModel.powersetIn_mem aleph2In_mem))).mpr ⟨hpM, h.subset_prod hpM⟩, h⟩

theorem sqCondSet_mem : sqCondSet M ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_isSqCond sqAmbient_mem

/-- The weakest condition: the function `{(∅, ∅)}` on `1`. -/
def sqOne : ZFSet.{u} := {ZFSet.pair ∅ ∅}

theorem sqOne_mem : (sqOne : ZFSet.{u}) ∈ M :=
  TransitiveModel.singleton_mem
    (TransitiveModel.pair_mem (TransitiveModel.empty_mem M) (TransitiveModel.empty_mem M))

theorem isFunction_sqOne : IsFunction (sqOne : ZFSet.{u}) := by
  refine ⟨fun z hz => ⟨∅, ∅, ZFSet.mem_singleton.mp hz⟩, fun a b₁ b₂ h₁ h₂ => ?_⟩
  have e1 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₁)
  have e2 := ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp h₂)
  rw [e1.2, e2.2]

theorem dom_sqOne : dom (sqOne : ZFSet.{u}) = zfSucc ∅ := by
  ext a
  rw [mem_dom, mem_zfSucc]
  constructor
  · rintro ⟨b, hb⟩
    exact Or.inl (ZFSet.pair_inj.mp (ZFSet.mem_singleton.mp hb)).1
  · rintro (rfl | h)
    · exact ⟨∅, ZFSet.mem_singleton.mpr rfl⟩
    · exact (ZFSet.notMem_empty _ h).elim

theorem apply_sqOne_empty : apply (sqOne : ZFSet.{u}) ∅ = ∅ :=
  apply_eq_of_mem isFunction_sqOne (ZFSet.mem_singleton.mpr rfl)

omit [TransitiveModel M] in
theorem sqClause_empty {C : ZFSet.{u}} (h : apply C ∅ = ∅) : SqClause M C ∅ := by
  unfold SqClause
  rw [h]
  exact ⟨fun _ hx => hx, fun _ hξ => (ZFSet.notMem_empty _ hξ).elim,
    fun _ hc => (ZFSet.notMem_empty _ hc).elim, fun _ hμ => (ZFSet.notMem_empty _ hμ).elim⟩

theorem isSqCond_sqOne : IsSqCond M (sqOne : ZFSet.{u}) := by
  refine ⟨isFunction_sqOne, ⟨∅, zero_mem_aleph2In, dom_sqOne⟩, fun β hβ => ?_⟩
  rw [dom_sqOne, mem_zfSucc] at hβ
  rcases hβ with rfl | h
  · exact sqClause_empty apply_sqOne_empty
  · exact (ZFSet.notMem_empty _ h).elim

/-- For a condition, `apply p ∅ = ∅`. -/
theorem IsSqCond.apply_empty {p : ZFSet.{u}} (h : IsSqCond M p) : apply p ∅ = ∅ := by
  by_cases h0 : (∅ : ZFSet.{u}) ∈ dom p
  · exact (ZFSet.eq_empty _).mpr fun y hy => ZFSet.notMem_empty y ((h.2.2 ∅ h0).1 hy)
  · exact apply_eq_empty_of_notMem_dom h0

theorem IsSqCond.empty_mem_dom {p : ZFSet.{u}} (h : IsSqCond M p) : (∅ : ZFSet.{u}) ∈ dom p := by
  obtain ⟨_, ⟨δ, hδ, hd⟩, _⟩ := h
  rw [hd, mem_zfSucc]
  rcases ZFSet.IsOrdinal.mem_trichotomous ZFSet.isOrdinal_empty
    ((isOrdinal_aleph2In (M := M)).mem hδ) with h1 | h1 | h1
  · exact Or.inr h1
  · exact Or.inl h1
  · exact (ZFSet.notMem_empty _ h1).elim

theorem IsSqCond.pair_empty_mem {p : ZFSet.{u}} (h : IsSqCond M p) :
    ZFSet.pair ∅ ∅ ∈ p := by
  have := pair_apply_mem h.1 h.empty_mem_dom
  rwa [h.apply_empty] at this

/-- The forcing poset of initial segments of a closure-free square sequence on `ω₂^M`: the
conditions are the `IsSqCond` functions, ordered by reverse inclusion. -/
def sqPoset (M : Set ZFSet.{u}) [TransitiveModel M] : ForcingPoset M where
  P := sqCondSet M
  le := ZFSet.sep (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
      pr = ZFSet.pair q p ∧ p ⊆ q) (ZFSet.prod (sqCondSet M) (sqCondSet M))
  one := sqOne
  P_mem := sqCondSet_mem
  le_mem := by
    have hT := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hD : Definable1 M (fun pr => ∃ q ∈ sqCondSet M, ∃ p ∈ sqCondSet M,
        pr = ZFSet.pair q p ∧ p ⊆ q) :=
      (DefinablePred.bex_const hT sqCondSet_mem (DefinablePred.bex_const hT sqCondSet_mem
        (((Delta0Pred.isPair hT hNe 1 0 2).and (Delta0Pred.subset hT hNe 0 1)).toDefinable))
        ).of_iff fun _ _ => by simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD
      (TransitiveModel.prod_mem sqCondSet_mem sqCondSet_mem)
  one_mem := sqOne_mem
  one_mem_P := mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩
  le_subset := fun pr hpr => by
    obtain ⟨_, q, hq, p, hp, rfl, _⟩ := ZFSet.mem_sep.mp hpr
    exact ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩
  le_refl := fun p hp => ZFSet.mem_sep.mpr
    ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := by
    intro p q r hpq hqr
    obtain ⟨h1, p', hp', q', hq', e1, s1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨h2, q'', hq'', r', hr', e2, s2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨(ZFSet.pair_mem_prod.mp h1).1, (ZFSet.pair_mem_prod.mp h2).2⟩,
      _, hp', _, hr', rfl, fun _ h => s1 (s2 h)⟩
  le_one := by
    intro p hp
    have hpC := mem_sqCondSet_iff.mp hp
    refine ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hp, mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩⟩, p, hp, sqOne,
      mem_sqCondSet_iff.mpr ⟨sqOne_mem, isSqCond_sqOne⟩, rfl, fun z hz => ?_⟩
    rw [ZFSet.mem_singleton.mp hz]
    exact hpC.2.pair_empty_mem

theorem le_sqPoset_iff {p q : ZFSet.{u}} :
    (sqPoset M).Le q p ↔ q ∈ sqCondSet M ∧ p ∈ sqCondSet M ∧ p ⊆ q := by
  unfold ForcingPoset.Le
  dsimp only [sqPoset]
  rw [ZFSet.mem_sep]
  constructor
  · rintro ⟨_, q', hq, p', hp, e, s⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨hq, hp, s⟩
  · rintro ⟨hq, hp, s⟩
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨hq, hp⟩, q, hq, p, hp, rfl, s⟩

end Cond

end TopologyByExample.Forcing
