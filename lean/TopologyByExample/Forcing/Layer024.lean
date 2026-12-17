/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer021
public import TopologyByExample.Forcing.Layer023

/-!
# `TopologyByExample.Forcing.Layer024`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerCertificate
section _Consolidated_002

/-!
# Two simultaneous gaps

Start with CH and a large power set of the continuum. Add ℵ₇ Cohen reals.
The previous injection from ℵ_ω into the second power set of ω remains
an injection, and ccc preserves its domain. Thus the final model has
continuum ℵ₇ and at least ℵ_ω subsets of the reals.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

private theorem powers_mono {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]
    (h : M ⊆ N) {x y : ZFSet.{u}} (hx : x ∈ M) (hy : y ∈ N) (he : x ⊆ y) :
    TransitiveModel.powersetIn M x ⊆ TransitiveModel.powersetIn N y := by
  intro a ha
  obtain ⟨hm, hs⟩ := (TransitiveModel.mem_powersetIn hx).mp ha
  exact (TransitiveModel.mem_powersetIn hy).mpr ⟨h hm, fun _ he' ↦ he (hs he')⟩

/-- Every ccc extension preserves this lower bound on the size of the
power set of the continuum. -/
theorem ccc_preserves_powerContinuumGeAlephOmega (M : CTM.{u})
    (P : ForcingPoset M.carrier) (hccc : HasCCC M.carrier P)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (hp : PowerContinuumGeAlephOmegaIn M.carrier) :
    PowerContinuumGeAlephOmegaIn (M.extend P hG).carrier := by
  let N := (M.extend P hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel N := (M.extend P hG).model
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hw' := TransitiveModel.omega_mem (M := N)
  have hpw := TransitiveModel.powersetIn_mem hw
  have hpw' := TransitiveModel.powersetIn_mem hw'
  have hsub := powers_mono hMN hpw hpw' (powers_mono hMN hw hw' (fun _ ha ↦ ha))
  obtain ⟨f, hfM, hf⟩ := hp
  unfold PowerContinuumGeAlephOmegaIn
  rw [ccc_alephOmegaIn_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem) (hMN (TransitiveModel.powersetIn_mem hpw))
    (TransitiveModel.powersetIn_mem hpw') ⟨f, hMN hfM, hf⟩
    (hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem hpw)) hsub)

/-- Both statements hold in a single countable transitive model. -/
theorem exists_ctm_two_gaps :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerContinuumGeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerContinuumGeAlephOmega M P hc hG hp)⟩

/-- Faithful certificate for two simultaneous gaps in the power function. -/
def twoGapsConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerContinuumGeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerContinuumGeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps.{0}

assert_standard_axioms ccc_preserves_powerContinuumGeAlephOmega
assert_standard_axioms twoGapsConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauModel
section _Consolidated_003

/-!
# A large power set of ℵ₁ with continuum ℵ₇

Start in a model of CH with at least ℵ_ω subsets of the reals. By CH,
this gives at least ℵ_ω subsets of ℵ₁. Adding ℵ₇ Cohen reals preserves
both ℵ₁ and ℵ_ω, so the old subsets still give the lower bound.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- In the model there are at least ℵ_ω subsets of ℵ₁. -/
def PowerAleph1GeAlephOmegaIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (alephOmegaIn M) (TransitiveModel.powersetIn M (aleph1In M))

/-- The sentence comparing ℵ_ω with the power set of ℵ₁. -/
def powerAleph1GeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0) (hasInjectionF 0 1))))))))

theorem isSentence_powerAleph1GeAlephOmegaSentence :
    powerAleph1GeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_powerAleph1GeAlephOmegaSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1GeAlephOmegaSentence ↔ PowerAleph1GeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  unfold Satisfies powerAleph1GeAlephOmegaSentence PowerAleph1GeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hpow, b, hbM, hb, hinj⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hpow
    simp only [envCons_zero, envCons_succ] at hpow
    subst P
    rw [realize_isAlephOmegaF rfl hbM] at hb
    simp only [envCons_zero] at hb
    subst b
    rw [realize_hasInjectionF hT hbM (by simpa using hP)] at hinj
    exact hinj
  · intro hinj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hP)).mpr hinj

theorem satisfies_powerAleph1GeAlephOmegaSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1GeAlephOmegaSentence ↔
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [satisfies_powerAleph1GeAlephOmegaSentence_iff, PowerAleph1GeAlephOmegaIn,
    hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
    card_alephOmegaIn_univ]

/-- Injections between old sets remain injections in larger transitive models. -/
theorem HasInjectionIn.in_larger_model {M N : Set ZFSet.{u}} {a b : ZFSet.{u}}
    (h : HasInjectionIn M a b) (hMN : M ⊆ N) : HasInjectionIn N a b := by
  obtain ⟨f, hf, hinj⟩ := h
  exact ⟨f, hMN hf, hinj⟩

/-- An old power set injects into the power set computed in a larger model. -/
theorem hasInjectionIn_old_powerset {M N : Set ZFSet.{u}} [TransitiveModel M]
    [TransitiveModel N] (hMN : M ⊆ N) {a : ZFSet.{u}} (ha : a ∈ M) :
    HasInjectionIn N (TransitiveModel.powersetIn M a) (TransitiveModel.powersetIn N a) := by
  refine hasInjectionIn_of_subset (hMN (TransitiveModel.powersetIn_mem ha)) fun b hb ↦ ?_
  obtain ⟨hbM, hba⟩ := (TransitiveModel.mem_powersetIn ha).mp hb
  exact (TransitiveModel.mem_powersetIn (hMN ha)).mpr ⟨hMN hbM, hba⟩

/-- The lower bound at ℵ₁ persists under ccc forcing. -/
theorem ccc_preserves_powerAleph1GeAlephOmega (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hp : PowerAleph1GeAlephOmegaIn M.carrier) :
    PowerAleph1GeAlephOmegaIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  unfold PowerAleph1GeAlephOmegaIn at *
  rw [ccc_alephOmegaIn_eq M P hccc hG, ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (hMN alephOmegaIn_mem)
    (hMN (TransitiveModel.powersetIn_mem aleph1In_mem))
    (TransitiveModel.powersetIn_mem (hMN aleph1In_mem)) (hp.in_larger_model hMN)
    (hasInjectionIn_old_powerset hMN aleph1In_mem)

/-- A single model with continuum ℵ₇ and at least ℵ_ω subsets of ℵ₁. -/
theorem exists_ctm_two_gaps_at_aleph_one :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence 7) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence := by
  obtain ⟨M, hCH, _, hp, _⟩ := exists_ctm_model5a_ch_large_power.{u}
  have hw := TransitiveModel.omega_mem (M := M.carrier)
  have hP := TransitiveModel.powersetIn_mem hw
  have hp₁ : PowerAleph1GeAlephOmegaIn M.carrier :=
    hasInjectionIn_trans alephOmegaIn_mem (TransitiveModel.powersetIn_mem hP)
      (TransitiveModel.powersetIn_mem aleph1In_mem) hp
      (hasInjectionIn_powersetIn_of_hasInjectionIn hP aleph1In_mem hCH)
  let P := cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)
  have hc : HasCCC M.carrier P := cohenPoset_hasCCC (M := M.carrier) (alephNatIn_mem 7)
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  exact ⟨M.extend P hG, (satisfies_continuumAtSentence_iff 7).mpr
    (cohenPoset_aleph7_continuumEqAleph7_of_ch M hCH hG),
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hc hG hp₁)⟩

/-- Faithful consistency certificate for the lower bound at ℵ₁. -/
def twoGapsAtAlephOneConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0})) where
  sentence := (continuumAtSentence 7).and powerAleph1GeAlephOmegaSentence
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
  model := exists_ctm_two_gaps_at_aleph_one.{0}

assert_standard_axioms twoGapsAtAlephOneConsistentWithZFC

end TopologyByExample.Forcing

end
end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.SquareOmegaOne.Poset
section _Consolidated_005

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

end
end _Consolidated_005
