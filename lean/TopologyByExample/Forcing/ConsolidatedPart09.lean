/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Cardinals.ConsolidatedPart03
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.ConsolidatedPart07
import TopologyByExample.Forcing.Examples.BucketDGCH
import TopologyByExample.Forcing.Examples.CountablyClosedAndCardinals
public import TopologyByExample.Forcing.Examples.HigherSouslinGCH
import TopologyByExample.Forcing.Examples.ModelProfiles
import TopologyByExample.Forcing.Examples.PFAModel
public import TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# `TopologyByExample.Forcing.ConsolidatedPart09`

Consolidated from 30 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Forcing.Examples.LargeContinuumPower
section _Consolidated_001

/-!
# CH with a large power set of the continuum

The same countably closed forcing extension witnesses both CH and
the lower bound ℵ_ω ≤ 2^𝔠. We combine their faithful sentences using
this common model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

namespace TopologyByExample.Forcing

/-- A countable transitive model satisfies the joint sentence for CH
and a power set of the continuum of size at least ℵ_ω. -/
def chAndLargeContinuumPowerConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 1 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (𝔠 : Cardinal.{0})) :=
  chIndependentOfZFC.toConsistentWithZFC.and
    powerContinuumGeAlephOmegaIndependentOfZFC.toConsistentWithZFC (by
      obtain ⟨M, hCH, _, hPower, _⟩ := exists_ctm_model5a_ch_large_power.{0}
      exact ⟨M, (satisfies_chSentence_iff (M := M.carrier)).mpr hCH,
        (satisfies_powerContinuumGeAlephOmegaSentence_iff (M := M.carrier)).mpr hPower⟩)

assert_standard_axioms chAndLargeContinuumPowerConsistentWithZFC

end TopologyByExample.Forcing

end

end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerModel
section _Consolidated_002

/-!
# Adding finitely indexed alephs of Cohen reals over CH

If CH holds, each uncountable finite-index aleph κ satisfies κ^ω = κ.
A ccc poset of size at most κ therefore has at most κ antichains, and
the same bound holds for countable sequences of antichains. Applying
this to the names for reals gives the upper bound for the continuum
after adding κ Cohen reals. In particular, we can make the continuum
ℵ₇ even when the ground model has a large power set of ℵ₁.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_funsIn_omega :
    Definable2 M (fun β F => F = TransitiveModel.funsIn M ZFSet.omega β) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hDef : DefinablePred M (fun ρ =>
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 2).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  refine hDef.of_iff fun ρ hρ => ?_
  constructor
  · intro h
    ext f
    rw [TransitiveModel.mem_funsIn hW (hρ 0)]
    exact ⟨fun hf => ⟨hT (hρ 1) hf, (h f (hT (hρ 1) hf)).mp hf⟩,
      fun ⟨hfM, hf⟩ => (h f hfM).mpr hf⟩
  · intro h f hf
    rw [h, TransitiveModel.mem_funsIn hW (hρ 0)]
    exact and_iff_right hf

/-- If κ is infinite and κ^ω = κ, then (κ⁺)^ω = κ⁺ by boundedness in κ⁺. -/
private theorem hasInjectionIn_funsIn_omega_cardSucc {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (cardSuccIn M κ))
      (cardSuccIn M κ) := by
  let θ := cardSuccIn M κ
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hθM : θ ∈ M := cardSuccIn_mem hκM
  obtain ⟨hReg, hWθ⟩ := isRegularCardinalIn_cardSuccIn hκM hκ hωκ
  have hWsub : ZFSet.omega ⊆ θ := hReg.1.1.isTransitive _ hWθ
  have hκθ : κ ⊆ θ := hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκM hκ.1)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hθM
    (fun β hβ => TransitiveModel.funsIn_mem hW (hT hθM hβ)) definable2_funsIn_omega
  have hSub : TransitiveModel.funsIn M ZFSet.omega θ ⊆ ZFSet.sUnion (ran F) := by
    intro f hf
    obtain ⟨hfM, hfFn⟩ := (TransitiveModel.mem_funsIn hW hθM).mp hf
    obtain ⟨β, hβ, hb⟩ := hReg.2.2 ZFSet.omega hWθ f hfM hfFn
    have hβM := hT hθM hβ
    refine ZFSet.mem_sUnion.mpr ⟨apply F β, mem_ran.mpr
      ⟨β, pair_apply_mem hFn (by rw [hDom]; exact hβ)⟩, ?_⟩
    rw [hApp β hβ, TransitiveModel.mem_funsIn hW hβM]
    refine ⟨hfM, fun z hz => ?_, hfFn.2⟩
    obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfFn.1 hz)
    have hy : y = apply f n := (apply_eq_of_mem (isFunction_of_isFunc hfFn) hz).symm
    exact ZFSet.pair_mem_prod.mpr ⟨hn, hy.symm ▸ hb n hn⟩
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hθM)
    (TransitiveModel.sUnion_mem (ran_mem hFM)) hθM
    (hasInjectionIn_of_subset (TransitiveModel.funsIn_mem hW hθM) hSub)
    (hasInjectionIn_sUnion_of_indexed_card hθM hReg.1 hWsub hθM (hasInjectionIn_refl hθM)
      hFM hFn hDom fun β hβ => ?_)
  rw [hApp β hβ]
  have hβM := hT hθM hβ
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hβM)
    (TransitiveModel.funsIn_mem hW hκM) hθM
    (hasInjectionIn_funsIn_of_codomain hW hβM hκM (hasInjectionIn_of_mem_cardSuccIn hκM hβ))
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hκM) hκM hθM hPow
      (hasInjectionIn_of_subset hκM hκθ))

/-- Under CH, every positive finite-index aleph is closed under countable powers. -/
theorem hasInjectionIn_funsIn_omega_alephNat_of_ch (hCH : CHIn M) (n : ℕ) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega (alephNatIn M (n + 1)))
      (alephNatIn M (n + 1)) := by
  induction n with
  | zero => exact hasInjectionIn_funsIn_omega_aleph1_of_ch hCH
  | succ n ih =>
    exact hasInjectionIn_funsIn_omega_cardSucc (alephNatIn_mem (n + 1))
      (isCardinalIn_alephNatIn (n + 1)) (omega_subset_alephNatIn (n + 1)) ih

private theorem definable2_rangeMap : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- A ccc poset of size at most κ has at most κ antichains when κ^ω = κ. -/
theorem hasInjectionIn_antichains_of_countable_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hPow : HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) κ)
    (P : ForcingPoset M) (hccc : HasCCC M P) (hP : HasInjectionIn M P.P κ) :
    HasInjectionIn M (antichainsIn M P) κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hF := TransitiveModel.funsIn_mem hW P.P_mem
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW P.P_mem hκM hP) hPow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeMap
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M ZFSet.omega P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx => (ZFSet.mem_singleton.mp hx) ▸ hωκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hf, hr⟩ :=
      exists_funsIn_ran_eq_of_isCountableIn hAM P.P_mem hAnti.1 (hccc A hAM hAnti) ha
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hf]
    exact pair_apply_mem hFn (by rw [hDom]; exact hf)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hκ hωκ hSing (ran_mem hRM) hSingκ hRκ)

/-- Over CH, adding ℵ_(n+1) Cohen reals makes the continuum exactly ℵ_(n+1). -/
theorem cohenPoset_alephNat_continuumEqAlephNat_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    (n : ℕ) {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier (n + 1))
      (alephNatIn_mem (n + 1))) hG).carrier
    HasInjectionIn N (alephNatIn N (n + 1)) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N (n + 1)) := by
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  have hPow := hasInjectionIn_funsIn_omega_alephNat_of_ch hCH n
  have hAnt := hasInjectionIn_antichains_of_countable_power hκM hκ hωκ hPow P hccc
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hNames := TransitiveModel.funsIn_mem hW (antichainsIn_mem P)
  obtain ⟨f, hfM, hfInj⟩ := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem hW hκM) hκM
    (hasInjectionIn_funsIn_of_codomain hW (antichainsIn_mem P) hκM hAnt) hPow
  have hUpper := ccc_powersetIn_injects_funsIn_antichains M P hG hW
  have hLower := cohenPoset_hasInjectionIn_powersetIn_omega M hκM hG
  have hEq := ccc_alephNatIn_eq M P hccc hG (n + 1)
  dsimp only
  rw [hEq]
  exact ⟨hLower, hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem)
    (subset_genericExtension P hG.one_mem hNames) (subset_genericExtension P hG.one_mem hκM)
    hUpper ⟨f, subset_genericExtension P hG.one_mem hfM, hfInj⟩⟩

/-- The ℵ₇ case used for the large power of the continuum. -/
theorem cohenPoset_aleph7_continuumEqAleph7_of_ch (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}}
    (hG : IsGeneric (cohenPoset M.carrier (alephNatIn M.carrier 7) (alephNatIn_mem 7)) G) :
    let N := (M.extend (cohenPoset M.carrier (alephNatIn M.carrier 7)
      (alephNatIn_mem 7)) hG).carrier
    HasInjectionIn N (alephNatIn N 7) (TransitiveModel.powersetIn N ZFSet.omega) ∧
    HasInjectionIn N (TransitiveModel.powersetIn N ZFSet.omega) (alephNatIn N 7) :=
  cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH 6 hG

assert_standard_axioms cohenPoset_aleph7_continuumEqAleph7_of_ch

end TopologyByExample.Forcing

end

end _Consolidated_002

-- Source: TopologyByExample.Forcing.Examples.LargePowerSentence
section _Consolidated_003

/-!
# A first-order comparison of the continuum with a finite-index aleph

Iterate the formula for cardinal successor, starting at the least infinite
ordinal. Two injections compare the answer with the power set of ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

open scoped Cardinal

namespace TopologyByExample.Forcing

open ZFFormula

/-- The variable with index i denotes the nth infinite cardinal. -/
def alephAtF : ℕ → ℕ → ZFFormula
  | 0, i => isOmega i
  | n + 1, i => .ex (.and (alephAtF n 0) (isCardSuccF 0 (i + 1)))

theorem realize_alephAtF {M : Set ZFSet.{u}} [TransitiveModel M]
    (n : ℕ) {i : ℕ} {ρ : ℕ → ZFSet.{u}} (hi : ρ i ∈ M) :
    Realize M (alephAtF n i) ρ ↔ ρ i = alephNatIn M n := by
  induction n generalizing i ρ with
  | zero => exact realize_isOmega_iff TransitiveModel.trans hi
  | succ n ih =>
    rw [alephAtF, realize_ex, alephNatIn]
    constructor
    · rintro ⟨a, ha, ha', hs⟩
      have h : a = alephNatIn M n :=
        (ih (i := 0) (ρ := envCons a ρ) ha).mp ha'
      rw [realize_isCardSuccF (by simpa using ha) (by simpa using hi)] at hs
      exact hs.trans (congrArg (cardSuccIn M) h)
    · intro he
      refine ⟨alephNatIn M n, alephNatIn_mem n, ?_, ?_⟩
      · exact (ih (i := 0) (ρ := envCons (alephNatIn M n) ρ) (alephNatIn_mem n)).mpr rfl
      · rw [realize_isCardSuccF (by simpa using alephNatIn_mem (M := M) n) (by simpa using hi)]
        exact he

/-- The continuum equals the nth infinite cardinal. -/
def continuumAtSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (alephAtF n 0) (.and (hasInjectionF 0 1) (hasInjectionF 1 0)))))))

theorem satisfies_continuumAtSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] (n : ℕ) :
    Satisfies M (continuumAtSentence n) ↔
      HasInjectionIn M (alephNatIn M n) (TransitiveModel.powersetIn M ZFSet.omega) ∧
      HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) (alephNatIn M n) := by
  have ht := TransitiveModel.trans (M := M)
  have hw : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hp := TransitiveModel.powersetIn_mem hw
  unfold Satisfies continuumAtSentence
  constructor
  · rintro ⟨w, hwM, hω, P, hPM, hP, a, haM, ha, h₁, h₂⟩
    rw [realize_isOmega_iff ht hwM] at hω
    simp only [envCons_zero] at hω
    subst w
    rw [realize_isPowersetF (by simpa using hw) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP
    subst P
    rw [realize_alephAtF n haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_hasInjectionF ht (by simpa using haM) (by simpa using hp)] at h₁
    rw [realize_hasInjectionF ht (by simpa using hp) (by simpa using haM)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hw, (realize_isOmega_iff ht hw).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hp,
      (realize_isPowersetF (by simpa using hw) hp).mpr rfl,
      alephNatIn M n, alephNatIn_mem n,
      ?_, ?_, ?_⟩
    · rw [realize_alephAtF n (by simpa using alephNatIn_mem (M := M) n)]
      rfl
    · rw [realize_hasInjectionF ht (by simpa using alephNatIn_mem (M := M) n)
        (by simpa using hp)]
      exact h₁
    · rw [realize_hasInjectionF ht (by simpa using hp)
        (by simpa using alephNatIn_mem (M := M) n)]
      exact h₂

theorem satisfies_continuumAtSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{0}) (continuumAtSentence n) ↔
      Cardinal.continuum.{0} = Cardinal.aleph n := by
  rw [satisfies_continuumAtSentence_iff, hasInjectionIn_univ_iff, hasInjectionIn_univ_iff,
    powersetIn_univ, card_powerset_omega, card_alephNatIn_univ]
  exact ⟨fun h ↦ le_antisymm h.2 h.1, fun h ↦ ⟨h.ge, h.le⟩⟩

assert_standard_axioms satisfies_continuumAtSentence_univ_iff

end TopologyByExample.Forcing

end

end _Consolidated_003

-- Source: TopologyByExample.Forcing.Examples.LargePowerCertificate
section _Consolidated_004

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

end _Consolidated_004

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauModel
section _Consolidated_005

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

end _Consolidated_005

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauBounds
section _Consolidated_006

/-!
# Bounding power sets after adding subsets of ℵ₁

Over GCH let κ be regular and greater than ℵ₁. The forcing Add(ω₁, κ)
has size at most κ and satisfies the ℵ₂ chain condition. Its nonempty
antichains can be enumerated by ℵ₁-sequences. For each ordinal α below
κ there are at most κ ground-model α-sequences of antichains, bounding
the number of subsets of α in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Two sets injecting into the same infinite cardinal have product of size
at most that cardinal, with all witnesses internal to the model. -/
theorem hasInjectionIn_prod_of_bounds {κ A B : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hωκ : ZFSet.omega ⊆ κ)
    (hA : A ∈ M) (hB : B ∈ M)
    (ha : HasInjectionIn M A κ) (hb : HasInjectionIn M B κ) :
    HasInjectionIn M (ZFSet.prod A B) κ :=
  hasInjectionIn_trans (TransitiveModel.prod_mem hA hB) (TransitiveModel.prod_mem hκM hκM) hκM
    (hasInjectionIn_prod_map hA hB hκM hκM ha hb) (hasInjectionIn_card_prod_self hκM hκ hωκ)

/-- The graph of a condition of Add(ω₁, κ) is countable. Under GCH this
bounds the number of conditions by κ when κ is regular uncountable. -/
theorem hasInjectionIn_addOmega1Poset_of_gch_regular (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ⊆ κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := hReg.1.1.isTransitive _ hωκ
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hReg.1 hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (cntSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_cntSubsetsIn_of_gch_regular hGCH hκM hReg hωκ hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_cntSubsetsIn hA).mpr ⟨hpM, hsub,
    isCountableIn_of_subset hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) ?_
      (isCountableIn_prod (dom_mem hpM) h2 hdom (hasInjectionIn_of_subset h2 h₂W))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩

private theorem definable2_imageSet : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩

/-- Under GCH an ℵ₂-cc poset of size at most a regular cardinal κ greater
than ℵ₁ has at most κ antichains. -/
theorem hasInjectionIn_antichains_of_aleph2CC (hGCH : GCHIn M) {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hReg : IsRegularCardinalIn M κ) (hωκ : ZFSet.omega ∈ κ)
    (h₁κ : aleph1In M ∈ κ) (P : ForcingPoset M) (hcc : HasAleph2CC M P)
    (hP : HasInjectionIn M P.P κ) : HasInjectionIn M (antichainsIn M P) κ := by
  have hWκ : ZFSet.omega ⊆ κ := hReg.1.1.isTransitive _ hωκ
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := TransitiveModel.funsIn_mem h1 P.P_mem
  have hFκ := hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ h₁κ P.P_mem hP
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_imageSet
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M (aleph1In M) P.P) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx =>
      (ZFSet.mem_singleton.mp hx) ▸ hWκ ZFSet.omega_zero
  have hSub : antichainsIn M P ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAnti⟩ := (mem_antichainsIn P).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hfM, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hAM h1 ha (hcc A hAM hAnti)
    have hr : ran f = A := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, hp⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2
      · intro hz
        obtain ⟨x, _, hp⟩ := hs z hz
        exact mem_ran.mpr ⟨x, hp⟩
    have hfF : f ∈ TransitiveModel.funsIn M (aleph1In M) P.P := by
      refine (TransitiveModel.mem_funsIn h1 P.P_mem).mpr ⟨hfM, fun z hz => ?_, hf.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAnti.1 hy⟩
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hfF]
    exact pair_apply_mem hFn (by rw [hDom]; exact hfF)
  exact hasInjectionIn_trans (antichainsIn_mem P) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (antichainsIn_mem P) hSub)
    (hasInjectionIn_union_of_card hκM hReg.1 hWκ hSing (ran_mem hRM) hSingκ hRκ)

/-- After adding κ subsets of ℵ₁, every smaller ground ordinal has at most
κ subsets in the extension. -/
theorem addOmega1Poset_powerset_bound (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hReg : IsRegularCardinalIn M.carrier κ)
    (hωκ : ZFSet.omega ∈ κ) (h₁κ : aleph1In M.carrier ∈ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega1Poset M.carrier κ hκM) G)
    {α : ZFSet.{u}} (hα : α ∈ κ) :
    let N := (M.extend (addOmega1Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N α) κ := by
  let P := addOmega1Poset M.carrier κ hκM
  have hcc : HasAleph2CC M.carrier P :=
    addOmega1Poset_aleph2_cc_of_ch (gchIn_implies_chIn hGCH) hκM
  have hP := hasInjectionIn_addOmega1Poset_of_gch_regular hGCH hκM hReg hωκ
    (hReg.1.1.isTransitive _ h₁κ)
  have hAnti := hasInjectionIn_antichains_of_aleph2CC hGCH hκM hReg hωκ h₁κ P hcc hP
  have hαM := TransitiveModel.trans hκM hα
  have hNames := TransitiveModel.funsIn_mem hαM (antichainsIn_mem P)
  have hBound := hasInjectionIn_funsIn_of_gch_regular hGCH hκM hReg hωκ hα
    (antichainsIn_mem P) hAnti
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hαM)) (hMN hNames) (hMN hκM)
    (ccc_powersetIn_injects_funsIn_antichains M P hG hαM) (hBound.in_larger_model hMN)

assert_standard_axioms addOmega1Poset_powerset_bound

end TopologyByExample.Forcing

end

end _Consolidated_006

-- Source: TopologyByExample.Forcing.Examples.LargePowerPlateauCertificate
section _Consolidated_007

/-!
# A constant power function from ℵ₁ to a prescribed continuum

In the constructible model put κ = ℵ_(ω+1). Adding κ subsets of ℵ₁
preserves CH and gives at least κ subsets of ℵ₁. At the same time it
gives at most κ subsets of each finite-index aleph. Adding ℵ_(n+1)
Cohen reals then makes the continuum ℵ_(n+1) and preserves these bounds
at ℵ₁ and ℵ_(n+1). Thus the power function is constant from ℵ₁ to the
continuum, with value at least ℵ_ω.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- The internal statement that the power sets of ℵ₁ and of the reals
inject into each other. -/
def PowerAleph1EqPowerContinuumIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let P := TransitiveModel.powersetIn M
  HasInjectionIn M (P (aleph1In M)) (P (P ZFSet.omega)) ∧
    HasInjectionIn M (P (P ZFSet.omega)) (P (aleph1In M))

/-- A closed sentence for equality of the two powers. -/
def powerAleph1EqPowerContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isPowersetF 3 0)
          (.ex (.and (isPowersetF 1 0) (.and (hasInjectionF 2 0) (hasInjectionF 0 2)))))))))))

theorem isSentence_powerAleph1EqPowerContinuumSentence :
    powerAleph1EqPowerContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph1EqPowerContinuumSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1EqPowerContinuumSentence ↔ PowerAleph1EqPowerContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hR := TransitiveModel.powersetIn_mem hW
  have hQ := TransitiveModel.powersetIn_mem hR
  unfold Satisfies powerAleph1EqPowerContinuumSentence PowerAleph1EqPowerContinuumIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hp, R, hRM, hr, Q, hQM, hq, h₁, h₂⟩
    rw [realize_isOmega_iff hT hwM] at hw
    simp only [envCons_zero] at hw
    subst w
    rw [realize_isCardSuccF_omega rfl haM] at ha
    simp only [envCons_zero] at ha
    subst a
    rw [realize_isPowersetF (by simpa using h1) hPM] at hp
    simp only [envCons_zero, envCons_succ] at hp
    subst P
    rw [realize_isPowersetF (by simpa using hW) hRM] at hr
    simp only [envCons_zero, envCons_succ] at hr
    subst R
    rw [realize_isPowersetF (by simpa using hR) hQM] at hq
    simp only [envCons_zero, envCons_succ] at hq
    subst Q
    rw [realize_hasInjectionF hT (by simpa using hP) hQM] at h₁
    rw [realize_hasInjectionF hT hQM (by simpa using hP)] at h₂
    exact ⟨h₁, h₂⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hR,
      (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega), hQ,
      (realize_isPowersetF (by simpa using hR) hQ).mpr rfl, ?_, ?_⟩
    · exact (realize_hasInjectionF hT (by simpa using hP) hQ).mpr h₁
    · exact (realize_hasInjectionF hT hQ (by simpa using hP)).mpr h₂

theorem satisfies_powerAleph1EqPowerContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqPowerContinuumSentence ↔
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠 := by
  rw [satisfies_powerAleph1EqPowerContinuumSentence_iff, PowerAleph1EqPowerContinuumIn]
  dsimp only
  rw [hasInjectionIn_univ_iff, hasInjectionIn_univ_iff, powersetIn_univ, powersetIn_univ,
    powersetIn_univ, ZFSet.card_powerset, ZFSet.card_powerset, card_powerset_omega,
    card_aleph1In_univ]
  exact ⟨fun h ↦ le_antisymm h.1 h.2, fun h ↦ ⟨h.le, h.ge⟩⟩

/-- In the first extension CH still holds, and the power set of any given
finite-index aleph injects into the power set of ℵ₁. -/
theorem exists_ctm_ch_large_power_alephNat (n : ℕ) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ PowerAleph1GeAlephOmegaIn N.carrier ∧
      HasInjectionIn N.carrier (TransitiveModel.powersetIn N.carrier (alephNatIn N.carrier n))
        (TransitiveModel.powersetIn N.carrier (aleph1In N.carrier)) := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  have hCH := gchIn_implies_chIn hGCH
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let κ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hA
  obtain ⟨hReg, hωκ⟩ := isRegularCardinalIn_cardSuccIn hA isCardinalIn_alephOmegaIn
    (alephNatIn_subset_alephOmegaIn 0)
  have hSub : alephOmegaIn M.carrier ⊆ κ :=
    hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hκN : κ ∈ N.carrier := subset_genericExtension P hG.one_mem hκ
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := N.carrier))
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  refine ⟨N, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_, ?_⟩
  · have hAκ : alephOmegaIn N.carrier ⊆ κ := by
      rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
      exact hSub
    exact hasInjectionIn_trans alephOmegaIn_mem hκN hP1
      (hasInjectionIn_of_subset alephOmegaIn_mem hAκ) hLower
  · rw [aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG n]
    have hα := hSub (alephNatIn_mem_alephOmegaIn n)
    have hUpper := addOmega1Poset_powerset_bound M hGCH hκ hReg hωκ
      (hSub (alephNatIn_mem_alephOmegaIn 1)) hG hα
    exact hasInjectionIn_trans
      (TransitiveModel.powersetIn_mem (subset_genericExtension P hG.one_mem (alephNatIn_mem n)))
      hκN hP1 hUpper hLower

/-- A forcing of size at most the infinite cardinal κ bounds the power set
of κ in the extension by the old power set of κ. -/
theorem forcing_powersetIn_bound_of_small (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    (hκ : IsCardinalIn M.carrier κ) (hωκ : ZFSet.omega ⊆ κ)
    (hP : HasInjectionIn M.carrier P.P κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N κ)
      (TransitiveModel.powersetIn M.carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hprod := TransitiveModel.prod_mem P.P_mem hκM
  have hprodκ := hasInjectionIn_prod_of_bounds hκM hκ hωκ P.P_mem hκM hP
    (hasInjectionIn_refl hκM)
  have hBound := hasInjectionIn_powersetIn_of_hasInjectionIn hprod hκM hprodκ
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM))
    (hMN (TransitiveModel.powersetIn_mem hprod)) (hMN (TransitiveModel.powersetIn_mem hκM))
    (forcing_powersetIn_bound M P hG hκM) (hBound.in_larger_model hMN)

/-- Adding ℵ_(n+1) Cohen reals to the first extension preserves both
comparisons and yields the prescribed continuum. -/
theorem exists_ctm_large_power_plateau (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 1)) ∧
      Satisfies N.carrier powerAleph1GeAlephOmegaSentence ∧
      Satisfies N.carrier powerAleph1EqPowerContinuumSentence := by
  obtain ⟨M, hCH, hp, hUpper⟩ := exists_ctm_ch_large_power_alephNat.{u} (n + 1)
  have hκM := alephNatIn_mem (M := M.carrier) (n + 1)
  have hκ := isCardinalIn_alephNatIn (M := M.carrier) (n + 1)
  have hωκ := omega_subset_alephNatIn (M := M.carrier) (n + 1)
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 1)) hκM
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hκM
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hEq := cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH n hG
  refine ⟨N, (satisfies_continuumAtSentence_iff _).mpr hEq,
    satisfies_powerAleph1GeAlephOmegaSentence_iff.mpr
      (ccc_preserves_powerAleph1GeAlephOmega M P hccc hG hp),
    satisfies_powerAleph1EqPowerContinuumSentence_iff.mpr ?_⟩
  have hw := TransitiveModel.omega_mem (M := N.carrier)
  have hR := TransitiveModel.powersetIn_mem hw
  refine ⟨hasInjectionIn_powersetIn_of_hasInjectionIn aleph1In_mem hR
    (hasInjectionIn_cardSuccIn_powersetIn hw), ?_⟩
  have hNew := hasInjectionIn_powersetIn_of_hasInjectionIn hR (alephNatIn_mem (n + 1)) hEq.2
  rw [ccc_alephNatIn_eq M P hccc hG (n + 1)] at hNew
  have hBound := forcing_powersetIn_bound_of_small M P hG hκM hκ hωκ
    (hasInjectionIn_cohenPoset_card hκM hκ hωκ)
  have hOld := hasInjectionIn_old_powerset hMN aleph1In_mem
  have hPκ := hMN (TransitiveModel.powersetIn_mem hκM)
  have hP1 := hMN (TransitiveModel.powersetIn_mem aleph1In_mem)
  have hQ := TransitiveModel.powersetIn_mem (hMN aleph1In_mem)
  rw [ccc_aleph1In_eq M P hccc hG]
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem hR)
    (TransitiveModel.powersetIn_mem (hMN hκM)) hQ hNew
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN hκM)) hPκ hQ hBound
      (hasInjectionIn_trans hPκ hP1 hQ (hUpper.in_larger_model hMN) hOld))

/-- Faithful certificate with the continuum at ℵ₇ and equal powers at ℵ₁
and the continuum, both at least ℵ_ω. -/
def largePowerPlateauConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Cardinal.aleph.{0} ω ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ = (2 : Cardinal.{0}) ^ 𝔠) where
  sentence := (continuumAtSentence 7).and
    (powerAleph1GeAlephOmegaSentence.and powerAleph1EqPowerContinuumSentence)
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeAlephOmegaSentence_univ_iff
      satisfies_powerAleph1EqPowerContinuumSentence_univ_iff)
  model := exists_ctm_large_power_plateau.{0} 6

assert_standard_axioms largePowerPlateauConsistentWithZFC

end TopologyByExample.Forcing

end

end _Consolidated_007

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakAdd
section _Consolidated_008

/-!
# Adding subsets of ℵ₂

Conditions are partial binary functions on κ × ω₂ of size at most ℵ₁.
The union of the generic filter separates any two of the κ indices.
Here we keep the preservation of ℵ₂ as a hypothesis for the final theorem.
The poset and separation proofs adapt those for Add(ω₁, κ) in
`CountablyClosedAndCardinals`, written by Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Size at most ℵ₁ inside M. -/
def SmallIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : Prop :=
  HasInjectionIn M a (aleph1In M)

theorem smallIn_empty : SmallIn M ∅ :=
  hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (fun _ h => (ZFSet.notMem_empty _ h).elim)

theorem smallIn_of_subset {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hab : a ⊆ b) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_subset ha hab) hcb

theorem smallIn_of_hasSurjectionIn {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M)
    (hsurj : HasSurjectionIn M b a) (hcb : SmallIn M b) : SmallIn M a :=
  hasInjectionIn_trans ha hb aleph1In_mem (hasInjectionIn_of_hasSurjectionIn ha hb hsurj) hcb

theorem smallIn_insert {x a : ZFSet.{u}} (hx : x ∈ M) (ha : a ∈ M)
    (hca : SmallIn M a) : SmallIn M (insert x a) := by
  rw [ZFSet.insert_eq]
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : ZFSet.omega.{u} ⊆ aleph1In M := omega_subset_alephNatIn 1
  have hX := TransitiveModel.singleton_mem hx
  exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In h1 hX ha
    (hasInjectionIn_trans hX hW aleph1In_mem (isCountableIn_singleton hx)
      (hasInjectionIn_of_subset hW h1)) hca

theorem definable1_smallIn : Definable1 M (SmallIn M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : aleph1In M ∈ M := aleph1In_mem
  have hD : DefinablePred M (fun ρ => ∃ f ∈ M, IsInjection (ρ 0) (aleph1In M) f) :=
    DefinablePred.ex ((Delta0Pred.isInjection hTrans hNe 2 0 1).spec hW).toDefinable
  exact hD.of_iff fun _ _ => Iff.rfl

/-- The set of partial functions of size at most ℵ₁ from `a` to `b` inside `M`. -/
def smallPartialFunsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a b : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun f => IsFunction f ∧ SmallIn M (dom f))
    (TransitiveModel.powersetIn M (ZFSet.prod a b))

theorem mem_smallPartialFunsIn {a b f : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    f ∈ smallPartialFunsIn M a b ↔
      f ∈ M ∧ f ⊆ ZFSet.prod a b ∧ IsFunction f ∧ SmallIn M (dom f) := by
  unfold smallPartialFunsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn (TransitiveModel.prod_mem ha hb)]
  tauto

theorem smallPartialFunsIn_mem {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    smallPartialFunsIn M a b ∈ M := by
  unfold smallPartialFunsIn
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hP : Definable1 M (fun f => IsFunction f ∧ ∃ d ∈ M, d = dom f ∧ SmallIn M d) :=
    (Delta0Pred.isFunction hTrans hNe 0).toDefinable.and
      (DefinablePred.ex ((Delta0Pred.isDom hTrans hNe 1 0).toDefinable.and
        (definable1_smallIn (M := M))))
  have hP' : Definable1 M (fun f => IsFunction f ∧ SmallIn M (dom f)) := by
    refine hP.of_iff fun ρ hρ => and_congr_right fun _ => ?_
    exact ⟨fun ⟨_, _, rfl, h⟩ => h, fun h => ⟨dom (ρ 0), dom_mem (hρ 0), rfl, h⟩⟩
  exact TransitiveModel.sep_mem_of_definable hP'
    (TransitiveModel.powersetIn_mem (TransitiveModel.prod_mem ha hb))

/-- The forcing of partial functions of size at most ℵ₁, ordered by reverse inclusion. -/
def addOmega2Poset (M : Set ZFSet.{u}) [TransitiveModel M] (κ : ZFSet.{u}) (hκM : κ ∈ M) :
    ForcingPoset M where
  P := smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2)
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
      ∃ q ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2))
      (smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2)))
  one := ∅
  P_mem := smallPartialFunsIn_mem (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM := smallPartialFunsIn_mem (M := M) (TransitiveModel.prod_mem hκM aleph2In_mem)
      (hTrans TransitiveModel.omega_mem (zfNat_mem_omega 2))
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
        ∃ q ∈ smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2),
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM (Delta0Pred.bex_const hTrans hPM
        ((Delta0Pred.isPair hTrans hNe 1 0 2).and
          (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
      (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
    rw [hdom0]; exact smallIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, _, hp', _, _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, _, _, _, hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈
        smallPartialFunsIn M (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := by
      rw [mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
        (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp [mem_dom]
      rw [hdom0]; exact smallIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_addOmega2Poset_P {κ p : ZFSet.{u}} (hκM : κ ∈ M) :
    p ∈ (addOmega2Poset M κ hκM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) ∧
        IsFunction p ∧ SmallIn M (dom p) :=
  mem_smallPartialFunsIn (TransitiveModel.prod_mem hκM aleph2In_mem)
    (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))

theorem addOmega2Poset_le_iff {κ p q : ZFSet.{u}} (hκM : κ ∈ M) :
    (addOmega2Poset M κ hκM).Le p q ↔
      p ∈ (addOmega2Poset M κ hκM).P ∧ q ∈ (addOmega2Poset M κ hκM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (addOmega2Poset M κ hκM).le ↔ _
  dsimp only [addOmega2Poset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, _, _, _, _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq; exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩; exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- Union of two agreeing conditions in `Add(ω₂, κ)` witnesses compatibility. -/
theorem addOmega2Poset_union_compat {κ p₁ p₂ : ZFSet.{u}} (hκM : κ ∈ M)
    (hp₁ : p₁ ∈ (addOmega2Poset M κ hκM).P) (hp₂ : p₂ ∈ (addOmega2Poset M κ hκM).P)
    (hAgree : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ p₁ → ZFSet.pair x y₂ ∈ p₂ → y₁ = y₂) :
    (addOmega2Poset M κ hκM).Compat p₁ p₂ := by
  obtain ⟨hp₁M, hp₁Sub, hp₁Fn, hp₁Cnt⟩ := (mem_addOmega2Poset_P hκM).mp hp₁
  obtain ⟨hp₂M, hp₂Sub, hp₂Fn, hp₂Cnt⟩ := (mem_addOmega2Poset_P hκM).mp hp₂
  let r := p₁ ∪ p₂
  have hrM : r ∈ M := TransitiveModel.union_mem hp₁M hp₂M
  have hrSub : r ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := fun z hz =>
    (ZFSet.mem_union.mp hz).elim (fun h => hp₁Sub h) (fun h => hp₂Sub h)
  have hrFn : IsFunction r := by
    refine ⟨fun z hz => (ZFSet.mem_union.mp hz).elim (hp₁Fn.1 z) (hp₂Fn.1 z),
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_union.mp h1 with h1 | h1 <;> rcases ZFSet.mem_union.mp h2 with h2 | h2
    · exact hp₁Fn.2 x y₁ y₂ h1 h2
    · exact hAgree x y₁ y₂ h1 h2
    · exact (hAgree x y₂ y₁ h2 h1).symm
    · exact hp₂Fn.2 x y₁ y₂ h1 h2
  have hrCnt : SmallIn M (dom r) := by
    have heq : dom r = dom p₁ ∪ dom p₂ := by
      ext x
      simp only [r, mem_dom, ZFSet.mem_union, exists_or]
    rw [heq]
    exact hasInjectionIn_union_of_card aleph1In_mem isCardinalIn_aleph1In
      (omega_subset_alephNatIn 1) (dom_mem hp₁M) (dom_mem hp₂M) hp₁Cnt hp₂Cnt
  have hrP : r ∈ (addOmega2Poset M κ hκM).P :=
    (mem_addOmega2Poset_P hκM).mpr ⟨hrM, hrSub, hrFn, hrCnt⟩
  exact ⟨r, hrP,
    (addOmega2Poset_le_iff hκM).mpr ⟨hrP, hp₁, fun z hz => ZFSet.mem_union.mpr (Or.inl hz)⟩,
    (addOmega2Poset_le_iff hκM).mpr ⟨hrP, hp₂, fun z hz => ZFSet.mem_union.mpr (Or.inr hz)⟩⟩


private theorem b2_addOmega2_dense_split_pair {κ ξ₁ ξ₂ : ZFSet.{u}}
    (hκM : κ ∈ M) (hξ₁ : ξ₁ ∈ κ) (hξ₂ : ξ₂ ∈ κ) (hne : ξ₁ ≠ ξ₂) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph2In M,
      ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
      ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) (addOmega2Poset M κ hκM).P
    D ∈ M ∧ (addOmega2Poset M κ hκM).IsDense D := by
  let poset := addOmega2Poset M κ hκM
  have hTransM := TransitiveModel.trans (M := M)
  have hWM : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M' : aleph2In M ∈ M := aleph2In_mem
  have h0M : zfNat.{u} 0 ∈ M := hTransM hWM (zfNat_mem_omega 0)
  have h1NumM : zfNat.{u} 1 ∈ M := hTransM hWM (zfNat_mem_omega 1)
  have h2NumM : zfNat.{u} 2 ∈ M := hTransM hWM (zfNat_mem_omega 2)
  let D := ZFSet.sep (fun p => ∃ α ∈ aleph2In M,
    ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
    ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p) poset.P
  have hDM : D ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ α ∈ ρ 1,
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair (ρ 2) α) ∧
          (∃ z ∈ ρ 0, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 5) ∧ u = ZFSet.pair (ρ 3) α)) :=
      PureDelta0.bex 1
        ((PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 8 2).and (PureDelta0.isPair 6 3 0))))).and
         (PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 9 2).and (PureDelta0.isPair 7 3 0))))))
    have hD1 := hRaw.toDefinable1 (M := M)
      [aleph2In M, ξ₁, ξ₂, zfNat.{u} 1, zfNat.{u} 0] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact h1M'
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂
        · exact h1NumM
        · exact h0M)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) poset.P_mem
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun α => and_congr_right fun _ => and_congr ?_ ?_
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₁ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₁ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
    · exact ⟨by rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz, fun hz =>
        ⟨_, hz, {ZFSet.pair ξ₂ α}, ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ₂ α,
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpSub, hpFn, hpDomCnt⟩ := (mem_addOmega2Poset_P hκM).mp hpP
  let used := ZFSet.sep (fun α => ZFSet.pair ξ₁ α ∈ dom p ∨ ZFSet.pair ξ₂ α ∈ dom p) (aleph2In M)
  have hUsedM : used ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 2) (ρ 0)) b) ∨
        (∃ z ∈ ρ 1, ∃ b ∈ ρ 4, z = ZFSet.pair (ZFSet.pair (ρ 3) (ρ 0)) b)) :=
      have hPP (a b c z : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ρ z = ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c)) :=
        (PureDelta0.bex_pair z ((PureDelta0.isPair (a + 2) (b + 2) 1).and
          (PureDelta0.eq 0 (c + 2)))).of_iff fun ρ =>
          ⟨fun ⟨u, w, huw, hu, hw⟩ => by
            simp only [envCons_zero, envCons_succ] at hu hw; rw [huw, hu, hw],
           fun h => ⟨ZFSet.pair (ρ a) (ρ b), ρ c, h, rfl, rfl⟩⟩
      (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 4 2 0 1))).or
        (PureDelta0.bex 1 (PureDelta0.bex 5 (hPP 5 2 0 1)))
    have hD1 := hRaw.toDefinable1 (M := M) [p, ξ₁, ξ₂, zfNat.{u} 2] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl
      · exact hpM
      · exact hTransM hκM hξ₁
      · exact hTransM hκM hξ₂
      · exact h2NumM)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1M'
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
      mem_dom]
    refine or_congr ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
      ⟨fun ⟨z, hzp, b, _, hEq⟩ => ⟨b, hEq ▸ hzp⟩,
        fun ⟨b, hb⟩ => ⟨_, hb, b, (ZFSet.pair_mem_prod.mp (hpSub hb)).2, rfl⟩⟩
  have hUsedCnt : SmallIn M used := by
    let domP0 := ZFSet.sep (fun x => ∃ α ∈ used, x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)
      (dom p)
    have hDP0M : domP0 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ α ∈ ρ 1, ρ 0 = ZFSet.pair (ρ 2) α ∨ ρ 0 = ZFSet.pair (ρ 3) α) :=
        PureDelta0.bex 1 ((PureDelta0.isPair 3 0 1).or (PureDelta0.isPair 4 0 1))
      have hD1 := hRaw.toDefinable1 (M := M) [used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (dom_mem hpM)
    let surj' := ZFSet.sep (fun pr => ∃ x ∈ domP0, ∃ α ∈ used, pr = ZFSet.pair x α ∧
      (x = ZFSet.pair ξ₁ α ∨ x = ZFSet.pair ξ₂ α)) (ZFSet.prod domP0 used)
    have hSurj'M : surj' ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ x ∈ ρ 1, ∃ α ∈ ρ 2, ρ 0 = ZFSet.pair x α ∧
            (x = ZFSet.pair (ρ 3) α ∨ x = ZFSet.pair (ρ 4) α)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.isPair 5 0 1).or (PureDelta0.isPair 6 0 1))))
      have hD1 := hRaw.toDefinable1 (M := M) [domP0, used, ξ₁, ξ₂] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact hDP0M
        · exact hUsedM
        · exact hTransM hκM hξ₁
        · exact hTransM hκM hξ₂)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList,
          List.getD_cons_zero, List.getD_cons_succ]) (TransitiveModel.prod_mem hDP0M hUsedM)
    refine smallIn_of_hasSurjectionIn hUsedM hDP0M
      ⟨surj', hSurj'M, ⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun α hα => ?_⟩
      (smallIn_of_subset hDP0M (dom_mem hpM) ZFSet.sep_subset hpDomCnt)
    · obtain ⟨_, α, hαU, hEq⟩ := ZFSet.mem_sep.mp hx
      refine ⟨α, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hαU⟩,
        x, hx, α, hαU, rfl, hEq⟩, fun α' hα' => ?_⟩
      obtain ⟨_, _, _, _, _, hP, hEq'⟩ := ZFSet.mem_sep.mp hα'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hP
      rcases hEq with rfl | rfl <;> rcases hEq' with h | h
      · exact (ZFSet.pair_inj.mp h).2.symm
      · exact (hne (ZFSet.pair_inj.mp h).1).elim
      · exact (hne (ZFSet.pair_inj.mp h).1.symm).elim
      · exact (ZFSet.pair_inj.mp h).2.symm
    · obtain ⟨_, h1 | h2⟩ := ZFSet.mem_sep.mp hα
      · have hx : ZFSet.pair ξ₁ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h1, α, hα, Or.inl rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inl rfl⟩⟩
      · have hx : ZFSet.pair ξ₂ α ∈ domP0 := ZFSet.mem_sep.mpr ⟨h2, α, hα, Or.inr rfl⟩
        exact ⟨_, hx, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hα⟩,
          _, hx, α, hα, rfl, Or.inr rfl⟩⟩
  obtain ⟨α, hα1, hαFresh⟩ : ∃ α ∈ aleph2In M, α ∉ used := by
    by_contra hAll; push Not at hAll
    exact not_hasInjectionIn_aleph2In_aleph1In (smallIn_of_subset h1M' hUsedM hAll hUsedCnt)
  have hαM := hTransM h1M' hα1
  have hNot1 : ZFSet.pair ξ₁ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inl h⟩)
  have hNot2 : ZFSet.pair ξ₂ α ∉ dom p := fun h => hαFresh (ZFSet.mem_sep.mpr ⟨hα1, Or.inr h⟩)
  let e1 := ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1)
  let e2 := ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0)
  let q := insert e1 (insert e2 p)
  have he1M : e1 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM) h1NumM
  have he2M : e2 ∈ M :=
    TransitiveModel.pair_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) h0M
  have hqM : q ∈ M := TransitiveModel.insert_mem he1M (TransitiveModel.insert_mem he2M hpM)
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := by
    intro z hz
    rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
    · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₁, hα1⟩,
        zfNat_mem_iff.mpr (by omega)⟩
    · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
      · exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ₂, hα1⟩,
          zfNat_mem_iff.mpr (by omega)⟩
      · exact hpSub hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => by
        rcases ZFSet.mem_insert_iff.mp hz with rfl | hz'
        · exact ⟨_, _, rfl⟩
        · rcases ZFSet.mem_insert_iff.mp hz' with rfl | hzp
          · exact ⟨_, _, rfl⟩
          · exact hpFn.1 z hzp,
      fun x y₁ y₂ h1 h2 => ?_⟩
    rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
    · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
      rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h2).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₂, h2⟩)).elim
    · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
      rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1
      · exact (hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h1).1).1).elim
      · exact (hNot1 (mem_dom.mpr ⟨y₁, h1⟩)).elim
    · rcases ZFSet.mem_insert_iff.mp h1 with h1 | h1 <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2 | h2
      · exact (ZFSet.pair_inj.mp (h1.trans h2.symm)).2
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; exact (hNot2 (mem_dom.mpr ⟨y₂, h2⟩)).elim
      · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2; exact (hNot2 (mem_dom.mpr ⟨y₁, h1⟩)).elim
      · exact hpFn.2 x y₁ y₂ h1 h2
  have hDomqEq : dom q = insert (ZFSet.pair ξ₁ α) (insert (ZFSet.pair ξ₂ α) (dom p)) := by
    ext x; simp only [mem_dom, q, ZFSet.mem_insert_iff]
    constructor
    · rintro ⟨y, h | h | h⟩
      · exact Or.inl (ZFSet.pair_inj.mp h).1
      · exact Or.inr (Or.inl (ZFSet.pair_inj.mp h).1)
      · exact Or.inr (Or.inr ⟨y, h⟩)
    · rintro (rfl | rfl | ⟨y, hy⟩)
      · exact ⟨zfNat 1, Or.inl rfl⟩
      · exact ⟨zfNat 0, Or.inr (Or.inl rfl)⟩
      · exact ⟨y, Or.inr (Or.inr hy)⟩
  have hqDomCnt : SmallIn M (dom q) := by
    rw [hDomqEq]
    exact smallIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₁) hαM)
      (TransitiveModel.insert_mem (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM))
      (smallIn_insert (TransitiveModel.pair_mem (hTransM hκM hξ₂) hαM) (dom_mem hpM)
        hpDomCnt)
  have hqP : q ∈ poset.P := (mem_addOmega2Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hqDomCnt⟩
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _,
    ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _)⟩,
    (addOmega2Poset_le_iff hκM).mpr ⟨hqP, hpP, fun z hz =>
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ hz)⟩⟩

/-- **Adding `κ` Subsets of `ω₂`**: forcing over `M : CTM` with `Add(ω₂, κ)` produces an injection
`κ ↪ 𝒫^{M[G]}(ω₂^{M[G]})` in `M[G]`. -/
theorem addOmega2Poset_adds_kappa_subsets (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier κ hκM) G)
    (h1Eq : aleph2In (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier =
      aleph2In M.carrier) :
    let MG := (M.extend (addOmega2Poset M.carrier κ hκM) hG).carrier
    HasInjectionIn MG κ (TransitiveModel.powersetIn MG (aleph2In MG)) := by
  let poset := addOmega2Poset M.carrier κ hκM
  let MG := (M.extend poset hG).carrier
  have hκMG : κ ∈ MG := subset_genericExtension poset hG.one_mem hκM
  have hGSetMG : genericSet poset G ∈ MG := genericSet_mem_genericExtension poset hG.toIsFilter
  have hMemGSet : ∀ p, p ∈ genericSet poset G ↔ p ∈ G := fun p => mem_genericSet hG.subset
  -- `U = ⋃ G ∈ MG` is a partial function `(κ × ω₂^M) ⇀ 2`.
  have : TransitiveModel MG := (M.extend poset hG).model
  have hTransMG := TransitiveModel.trans (M := MG)
  have hNeMG := TransitiveModel.nonempty (M := MG)
  have hW : ZFSet.omega.{u} ∈ MG := TransitiveModel.omega_mem
  have h1MG : aleph2In MG ∈ MG := aleph2In_mem
  have h1M : aleph2In M.carrier ∈ MG := h1Eq ▸ h1MG
  have hOneMG : zfNat.{u} 1 ∈ MG := hTransMG hW (zfNat_mem_omega 1)
  have hU_MG : ZFSet.sUnion (genericSet poset G) ∈ MG := TransitiveModel.sUnion_mem hGSetMG
  let U := ZFSet.sUnion (genericSet poset G)
  have hP1MG := TransitiveModel.powersetIn_mem (M := MG) h1MG
  -- Define `Φ : κ → 𝒫^{MG}(ω₂^{MG})` sending `ξ ↦ { α ∈ ω₂^{MG} | pair (pair ξ α) 1 ∈ U }`.
  let Φ := ZFSet.sep (fun pr => ∃ ξ ∈ κ, ∃ S ∈ TransitiveModel.powersetIn MG (aleph2In MG),
    pr = ZFSet.pair ξ S ∧ ∀ α ∈ aleph2In MG,
      α ∈ S ↔ ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U)
    (ZFSet.prod κ (TransitiveModel.powersetIn MG (aleph2In MG)))
  have hΦM : Φ ∈ MG := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- `0=pr, 1=κ, 2=𝒫(ω₂), 3=ω₂, 4=1, 5=U`
        ∃ ξ ∈ ρ 1, ∃ S ∈ ρ 2, ρ 0 = ZFSet.pair ξ S ∧ ∀ α ∈ ρ 3,
          α ∈ S ↔ ∃ z ∈ ρ 5, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 4) ∧ u = ZFSet.pair ξ α) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.ball 5 ((PureDelta0.mem 0 1).iff
          (PureDelta0.bex 8 (PureDelta0.bex 0 (PureDelta0.bex 0
            ((PureDelta0.isPair 0 10 2).and (PureDelta0.isPair 5 3 0)))))))))
    have hD1 := hRaw.toDefinable1 (M := MG)
      [κ, TransitiveModel.powersetIn MG (aleph2In MG), aleph2In MG, zfNat.{u} 1, U] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl <;> assumption)
    refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => ?_)
      (TransitiveModel.prod_mem hκMG hP1MG)
    simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
    refine exists_congr fun ξ => and_congr_right fun _ => exists_congr fun S =>
      and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun α =>
      imp_congr_right fun _ => iff_congr Iff.rfl ⟨?_, ?_⟩
    · rintro ⟨z, hzU, _, _, u, _, rfl, rfl⟩; exact hzU
    · intro hzU
      exact ⟨ZFSet.pair (ZFSet.pair ξ α) (zfNat 1), hzU, {ZFSet.pair ξ α},
        ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ α, ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩
  -- `U` is a function (since `G` is directed!).
  have hUFn : ∀ x y₁ y₂, ZFSet.pair x y₁ ∈ U → ZFSet.pair x y₂ ∈ U → y₁ = y₂ := by
    intro x y₁ y₂ h1 h2
    obtain ⟨p₁, hp₁, hx1⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, hx2⟩ := ZFSet.mem_sUnion.mp h2
    obtain ⟨r, hrG, hrp₁, hrp₂⟩ := hG.directed ((hMemGSet p₁).mp hp₁) ((hMemGSet p₂).mp hp₂)
    have : TransitiveModel M.carrier := M.model
    have hrFn := ((mem_addOmega2Poset_P hκM).mp (hG.subset hrG)).2.2.1
    exact hrFn.2 x y₁ y₂ (((addOmega2Poset_le_iff hκM).mp hrp₁).2.2 hx1)
      (((addOmega2Poset_le_iff hκM).mp hrp₂).2.2 hx2)
  refine ⟨Φ, hΦM, ⟨ZFSet.sep_subset, fun ξ hξκ => ?_⟩, fun ξ₁ hξ₁ ξ₂ hξ₂ S _ h1 h2 => ?_⟩
  · let Aξ := ZFSet.sep (fun α => ZFSet.pair (ZFSet.pair ξ α) (zfNat.{u} 1) ∈ U) (aleph2In MG)
    have hAξM : Aξ ∈ MG := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, ∃ q ∈ z, ∃ u ∈ q, z = ZFSet.pair u (ρ 2) ∧ u = ZFSet.pair (ρ 3) (ρ 0)) :=
        PureDelta0.bex 1 (PureDelta0.bex 0 (PureDelta0.bex 0
          ((PureDelta0.isPair 0 5 2).and (PureDelta0.isPair 6 3 0))))
      have hD1 := hRaw.toDefinable1 (M := MG) [U, zfNat.{u} 1, ξ] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl
        · exact hU_MG
        · exact hOneMG
        · exact hTransMG hκMG hξκ)
      refine TransitiveModel.sep_mem_of_definable (hD1.of_iff fun ρ _ => ?_) h1MG
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ]
      refine ⟨?_, fun hz =>
        ⟨ZFSet.pair (ZFSet.pair ξ (ρ 0)) (zfNat 1), hz, {ZFSet.pair ξ (ρ 0)},
          ZFSet.mem_pair.mpr (Or.inl rfl), ZFSet.pair ξ (ρ 0),
          ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩⟩
      rintro ⟨z, hz, _, _, u, _, rfl, rfl⟩; exact hz
    have hAξP : Aξ ∈ TransitiveModel.powersetIn MG (aleph2In MG) :=
      (TransitiveModel.mem_powersetIn h1MG).mpr ⟨hAξM, ZFSet.sep_subset⟩
    refine ⟨Aξ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξκ, hAξP⟩, ξ, hξκ, Aξ, hAξP, rfl,
      fun α hα => by simp [Aξ, hα]⟩, fun S' hS' => ?_⟩
    obtain ⟨_, _, _, _, hS'P, hEq, hIff'⟩ := ZFSet.mem_sep.mp hS'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq
    have hS'Sub := ((TransitiveModel.mem_powersetIn h1MG).mp hS'P).2
    ext α; rw [ZFSet.mem_sep]
    exact ⟨fun hα => ⟨hS'Sub hα, (hIff' α (hS'Sub hα)).mp hα⟩,
      fun ⟨hα1, hIn⟩ => (hIff' α hα1).mpr hIn⟩
  · -- Injectivity: for `ξ₁ ≠ ξ₂`, density gives `α ∈ ω₂^M` with
    -- `((ξ₁, α), 1) ∈ U` and `((ξ₂, α), 0) ∈ U`.
    by_contra hne
    obtain ⟨_, _, _, _, _, hE1, hIff1⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
    obtain ⟨_, _, _, _, _, hE2, hIff2⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2
    have hWitness : ∃ p ∈ G, ∃ α ∈ aleph2In M.carrier,
        ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ p ∧
        ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ p := by
      obtain ⟨hDM, hDDense⟩ := b2_addOmega2_dense_split_pair (M := M.carrier) hκM hξ₁ hξ₂ hne
      obtain ⟨p, hpG, hpD⟩ := hG.meets_dense _ hDM hDDense
      exact ⟨p, hpG, (ZFSet.mem_sep.mp hpD).2⟩
    obtain ⟨p, hpG, α, hα1, h1p, h2p⟩ := hWitness
    have hα1MG : α ∈ aleph2In MG := h1Eq.symm ▸ hα1
    have h1U : ZFSet.pair (ZFSet.pair ξ₁ α) (zfNat.{u} 1) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h1p⟩
    have h2U : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 0) ∈ U :=
      ZFSet.mem_sUnion.mpr ⟨p, (hMemGSet p).mpr hpG, h2p⟩
    have hαS : α ∈ S := (hIff1 α hα1MG).mpr h1U
    have h2U1 : ZFSet.pair (ZFSet.pair ξ₂ α) (zfNat.{u} 1) ∈ U := (hIff2 α hα1MG).mp hαS
    have h10 : zfNat.{u} 1 = zfNat.{u} 0 := hUFn _ _ _ h2U1 h2U
    exact Nat.one_ne_zero (zfNat_injective h10)

assert_standard_axioms addOmega2Poset_adds_kappa_subsets

end TopologyByExample.Forcing

end

end _Consolidated_008

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakClosed
section _Consolidated_009

/-!
# Distributivity of Add(ω₂, κ)

The union of a decreasing chain of length at most ω₁ has domain of
size at most ℵ₁ and is a lower bound. A recursion through ω₁ gives
a dense set of simultaneous decisions for any name of a function on
ω₁ into a ground-model set. The proofs adapt those in
`CountablyClosedAndCardinals` and `HigherSouslinGCH`, written by
Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The range of an internal function injects into its domain. -/
theorem hasInjectionIn_ran_of_func {s a b : ZFSet.{u}} (ha : a ∈ M)
    (hsM : s ∈ M) (hsFunc : ZFSet.IsFunc a b s) : HasInjectionIn M (ran s) a :=
  hasInjectionIn_of_hasSurjectionIn (ran_mem hsM) ha
    ⟨s, hsM, ⟨fun z hz => by
        obtain ⟨n, hn, p, _, rfl⟩ := ZFSet.mem_prod.mp (hsFunc.1 hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hz⟩⟩, hsFunc.2⟩,
        fun p hp => let ⟨n, hnp⟩ := mem_ran.mp hp
          ⟨n, (ZFSet.pair_mem_prod.mp (hsFunc.1 hnp)).1, hnp⟩⟩

/-- Bound the union of a family of domains using the same cardinal bound
for the family and each individual domain. -/
theorem hasInjectionIn_dom_sUnion {μ a : ZFSet.{u}}
    (hμM : μ ∈ M) (hμCard : IsCardinalIn M μ) (hWμ : ZFSet.omega.{u} ⊆ μ)
    (haM : a ∈ M) (haμ : HasInjectionIn M a μ)
    (hmem : ∀ x ∈ a, HasInjectionIn M (dom x) μ) :
    HasInjectionIn M (dom (ZFSet.sUnion a)) μ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem (F := dom) haM
    (fun _ h => dom_mem (hT haM h)) (Delta0Pred.isDom hT hNe 0 1).toDefinable
  have huM := dom_mem (TransitiveModel.sUnion_mem haM)
  refine hasInjectionIn_trans huM (TransitiveModel.sUnion_mem (ran_mem hFM)) hμM
    (hasInjectionIn_of_subset huM ?_)
    (hasInjectionIn_sUnion_of_indexed_card hμM hμCard hWμ haM haμ
      hFM hFFn hFdom (fun x hx => (hFapp x hx).symm ▸ hmem x hx))
  intro x hx
  obtain ⟨y, hxy⟩ := mem_dom.mp hx
  obtain ⟨p, hp, hxy'⟩ := ZFSet.mem_sUnion.mp hxy
  refine ZFSet.mem_sUnion.mpr ⟨apply F p,
    mem_ran.mpr ⟨p, pair_apply_mem hFFn (hFdom ▸ hp)⟩, ?_⟩
  rw [hFapp p hp]
  exact mem_dom.mpr ⟨y, hxy'⟩

/-- An internal decreasing sequence indexed by δ. -/
def DescendingIn (poset : ForcingPoset M) (δ c : ZFSet.{u}) : Prop :=
  c ∈ M ∧ ZFSet.IsFunc δ poset.P c ∧
  ∀ ξ₁ ∈ δ, ∀ ξ₂ ∈ δ, ξ₁ ∈ ξ₂ → poset.Le (apply c ξ₂) (apply c ξ₁)

/-- Closure for sequences up to and including length κ, inside M. -/
def ClosedThroughIn (poset : ForcingPoset M) (κ : ZFSet.{u}) : Prop :=
  ∀ {δ c : ZFSet.{u}}, δ ∈ M → ZFSet.IsOrdinal δ → δ ⊆ κ → DescendingIn poset δ c →
    ∃ p ∈ poset.P, ∀ ξ ∈ δ, poset.Le p (apply c ξ)

/-- Unions give lower bounds for chains of length at most ω₁. -/
theorem addOmega2Poset_closedThrough {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    ClosedThroughIn (addOmega2Poset M κ hκM) (aleph1In M) := by
  intro δ s hδM hδOrd hδ1 hs
  obtain ⟨hsM, hsFunc, hdesc⟩ := hs
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (addOmega2Poset M κ hκM).P := fun p hp =>
    let ⟨_, hwp⟩ := mem_ran.mp hp; (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqSub : q ⊆ ZFSet.prod (ZFSet.prod κ (aleph2In M)) (zfNat.{u} 2) := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      have hw₁δ : w₁ ∈ δ := hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩
      have hw₂δ : w₂ ∈ δ := hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩
      have hfn₁ := ((mem_addOmega2Poset_P hκM).mp (hranP _ hp₁)).2.2.1.2 a b₁ b₂ h1'
      have hfn₂ := ((mem_addOmega2Poset_P hκM).mp (hranP _ hp₂)).2.2.1.2 a b₁ b₂
      rcases ZFSet.IsOrdinal.mem_trichotomous (hδOrd.mem hw₁δ) (hδOrd.mem hw₂δ) with
          hlt | rfl | hgt
      · have hle := hdesc w₁ hw₁δ w₂ hw₂δ hlt
        rw [apply_eq_of_mem hsFn hw₁, apply_eq_of_mem hsFn hw₂] at hle
        exact hfn₂ (((addOmega2Poset_le_iff hκM).mp hle).2.2 h1') h2'
      · rw [hsFn.2 _ _ _ hw₂ hw₁] at h2'
        exact hfn₁ h2'
      · have hle := hdesc w₂ hw₂δ w₁ hw₁δ hgt
        rw [apply_eq_of_mem hsFn hw₁, apply_eq_of_mem hsFn hw₂] at hle
        exact hfn₁ (((addOmega2Poset_le_iff hκM).mp hle).2.2 h2')
  have hRan := hasInjectionIn_ran_of_func hδM hsM hsFunc
  have hDomCnt : SmallIn M (dom q) :=
    hasInjectionIn_dom_sUnion aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
      (ran_mem hsM) (hasInjectionIn_trans (ran_mem hsM) hδM aleph1In_mem hRan
        (hasInjectionIn_of_subset hδM hδ1))
      (fun p hp => ((mem_addOmega2Poset_P hκM).mp (hranP p hp)).2.2.2)
  have hqP : q ∈ (addOmega2Poset M κ hκM).P :=
    (mem_addOmega2Poset_P hκM).mpr ⟨hqM, hqSub, hqFn, hDomCnt⟩
  exact ⟨q, hqP, fun n hn => (addOmega2Poset_le_iff hκM).mpr
    ⟨hqP, apply_mem_codomain hsFunc hn, fun _ hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hn)⟩, hz⟩⟩⟩

/-- In particular this forcing is countably closed. -/
theorem addOmega2Poset_countablyClosed {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    IsCountablyClosedIn M (addOmega2Poset M κ hκM) := by
  rw [isCountablyClosedIn_iff_isSigmaClosed]
  intro s hsM hsFunc hdesc
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero =>
      intro n hn
      have h0 : n = 0 := by omega
      subst h0; exact fun _ h => h
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · have hstep := ((addOmega2Poset_le_iff hκM).mp (hdesc m)).2.2
        exact fun x hx => hstep (ih n (Nat.lt_succ_iff.mp hlt) hx)
  obtain ⟨q, hqP, hqLe⟩ := addOmega2Poset_closedThrough hκM (c := s) hW isOrdinal_omega
    (omega_subset_alephNatIn 1) ⟨hsM, hsFunc, fun x hx y hy hlt => by
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hx
      obtain ⟨m, rfl⟩ := mem_omega_iff.mp hy
      exact (addOmega2Poset_le_iff hκM).mpr
        ⟨apply_mem_codomain hsFunc hy, apply_mem_codomain hsFunc hx,
          hmono m n (Nat.le_of_lt (zfNat_mem_iff.mp hlt))⟩⟩
  exact ⟨q, hqP, fun n => hqLe (zfNat n) (zfNat_mem_omega n)⟩

private lemma exists_closed_chain (poset : ForcingPoset M)
    {κ r : ZFSet.{u}} (hκM : κ ∈ M) (hκOrd : ZFSet.IsOrdinal κ)
    (hClosed : ClosedThroughIn poset κ) (hr : r ∈ poset.P)
    {Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop} (hGoodDef : Definable3 M Good)
    (hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M, DescendingIn poset ξ c →
      (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
      (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q) :
    ∃ c : ZFSet.{u}, DescendingIn poset κ c ∧ (∀ ξ ∈ κ, poset.Le (apply c ξ) r) ∧
      (∀ ξ ∈ κ, Good ξ (restrict c ξ) (apply c ξ)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hrM : r ∈ M := hT poset.P_mem hr
  let Step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ c q =>
    poset.Le q r ∧
    (∀ η ∈ ξ, ∀ p ∈ poset.P, ZFSet.pair η p ∈ c → poset.Le q p) ∧
    Good ξ c q
  have hStepDef : Definable3 M Step := by
    have hP1 : DefinablePred M (fun ρ => poset.Le (ρ 2) r) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hrM).reindex
        (fun | 0 => 2 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hP2 : DefinablePred M (fun ρ =>
        ∀ η ∈ ρ 0, ∀ p ∈ poset.P, ZFSet.pair η p ∈ ρ 1 → poset.Le (ρ 2) p) :=
      (Delta0Pred.ball hT 0 (Delta0Pred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem hT hNe 1 0 3).imp
          (Delta0Pred.pair_mem_const hT hNe poset.le_mem 4 0)))).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    exact (hP1.and (hP2.and hGoodDef)).of_iff fun _ _ => Iff.rfl
  have hStepEx : ∀ ξ ∈ κ, ∀ c ∈ M, ZFSet.IsFunc ξ poset.P c →
      (∀ η ∈ ξ, Step η (restrict c η) (apply c η)) → ∃ q ∈ poset.P, Step ξ c q := by
    intro ξ hξ c hcM hcFunc hcPrev
    have hξOrd : ZFSet.IsOrdinal ξ := hκOrd.mem hξ
    have hcDec : DescendingIn poset ξ c := by
      refine ⟨hcM, hcFunc, fun η₁ hη₁ η₂ hη₂ hlt => ?_⟩
      exact (hcPrev η₂ hη₂).2.1 η₁ hlt (apply c η₁) (apply_mem_codomain hcFunc hη₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hη₁), hlt⟩)
    have hcLeR : ∀ η ∈ ξ, poset.Le (apply c η) r := fun η hη => (hcPrev η hη).1
    obtain ⟨p, hp, hpr, hpLe⟩ : ∃ p ∈ poset.P, poset.Le p r ∧
        ∀ η ∈ ξ, poset.Le p (apply c η) := by
      by_cases he : ∃ η, η ∈ ξ
      · obtain ⟨η, hη⟩ := he
        obtain ⟨p, hp, hle⟩ := hClosed (hT hκM hξ) hξOrd (hκOrd.isTransitive _ hξ) hcDec
        exact ⟨p, hp, poset.le_trans (hle η hη) (hcLeR η hη), hle⟩
      · exact ⟨r, hr, poset.le_refl r hr, fun η hη => (he ⟨η, hη⟩).elim⟩
    obtain ⟨q, hq, hqp, hg⟩ := hGoodEx ξ hξ c hcM hcDec hcLeR p hp hpr hpLe
    refine ⟨q, hq, poset.le_trans hqp hpr, fun η hη z _ hz => ?_, hg⟩
    rw [← apply_eq_of_mem (isFunction_of_isFunc hcFunc) hz]
    exact poset.le_trans hqp (hpLe η hη)
  obtain ⟨c, hcIn, hcStep⟩ := exists_ord_seq_of_step hκM hκOrd poset.P_mem hr hStepDef hStepEx
  obtain ⟨hcM, hcFunc⟩ := (TransitiveModel.mem_funsIn hκM poset.P_mem).mp hcIn
  refine ⟨c, ⟨hcM, hcFunc, fun ξ₁ hξ₁ ξ₂ hξ₂ hlt =>
      (hcStep ξ₂ hξ₂).2.1 ξ₁ hlt (apply c ξ₁) (apply_mem_codomain hcFunc hξ₁)
        (pair_mem_restrict.mpr ⟨pair_apply_mem (isFunction_of_isFunc hcFunc)
          ((dom_eq_of_isFunc hcFunc).symm ▸ hξ₁), hlt⟩)⟩,
    fun ξ hξ => (hcStep ξ hξ).1, fun ξ hξ => (hcStep ξ hξ).2.2⟩

/-- Closure through κ gives no new functions from κ to a ground-model set. -/
theorem closedThrough_no_new_funs (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκOrd : ZFSet.IsOrdinal κ)
    (hWκ : ZFSet.omega.{u} ⊆ κ) (hClosed : ClosedThroughIn poset κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {A f : ZFSet.{u}} (hAM : A ∈ M.carrier) (hfMG : f ∈ (M.extend poset hG).carrier)
    (hfFunc : ZFSet.IsFunc κ A f) : f ∈ M.carrier := by
  let MG := (M.extend poset hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend poset hG).model
  have hSub : M.carrier ⊆ MG := subset_genericExtension poset hG.one_mem
  have hT := TransitiveModel.trans (M := M.carrier)
  have hNe := TransitiveModel.nonempty (M := M.carrier)
  have hfMG' : f ∈ MG := hfMG
  obtain ⟨τ, hτM, hτName, hvalτ⟩ := hfMG
  -- Find `p₀ ∈ G` forcing `IsFunc κ A τ`.
  have hP0 : ∃ p₀ ∈ G, ∀ {G' : Set ZFSet.{u}}, IsGeneric poset G' → p₀ ∈ G' →
      ZFSet.IsFunc κ A (val G' τ) := by
    let φ : ZFFormula := isFunc 0 1 2
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => check poset.one κ
      | 1 => check poset.one A
      | 2 => τ
      | _ => ∅
    have hσM : ∀ i, σ i ∈ M.carrier := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact check_mem poset.one_mem hκM | exact check_mem poset.one_mem hAM
              | exact hτM | exact TransitiveModel.empty_mem M.carrier
    have hσName : ∀ i, IsName poset.P (σ i) := fun i => by
      rcases i with _ | _ | _ | _ <;>
        first | exact isName_check poset.one_mem_P _ | exact hτName | exact isName_empty poset.P
    have hEval : Realize MG φ (val G ∘ σ) := by
      have h0 : (val G ∘ σ) 0 = κ := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem κ
      have h1 : (val G ∘ σ) 1 = A := by
        simp only [Function.comp_apply, σ]; exact val_check hG.one_mem A
      have h2 : (val G ∘ σ) 2 = f := by simp only [Function.comp_apply, σ, hvalτ]
      rw [realize_isFunc (TransitiveModel.trans (M := MG))
        (h0 ▸ hSub hκM) (h1 ▸ hSub hAM) (h2 ▸ hfMG'), h0, h1, h2]
      exact hfFunc
    obtain ⟨p₀, hp₀G, hp₀F⟩ := (truth_lemma hG φ hσM hσName).mp hEval
    refine ⟨p₀, hp₀G, fun {G'} hG' hp₀G' => ?_⟩
    have hEval' : Realize (M.extend poset hG').carrier φ (val G' ∘ σ) :=
      (truth_lemma hG' φ hσM hσName).mpr ⟨p₀, hp₀G', hp₀F⟩
    have : TransitiveModel (M.extend poset hG').carrier := (M.extend poset hG').model
    have hSub' : M.carrier ⊆ (M.extend poset hG').carrier :=
      subset_genericExtension poset hG'.one_mem
    have hτG' : val G' τ ∈ (M.extend poset hG').carrier := ⟨τ, hτM, hτName, rfl⟩
    have h0' : (val G' ∘ σ) 0 = κ := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem κ
    have h1' : (val G' ∘ σ) 1 = A := by
      simp only [Function.comp_apply, σ]; exact val_check hG'.one_mem A
    have h2' : (val G' ∘ σ) 2 = val G' τ := rfl
    rw [realize_isFunc (TransitiveModel.trans (M := (M.extend poset hG').carrier))
      (h0' ▸ hSub' hκM) (h1' ▸ hSub' hAM) (h2' ▸ hτG'), h0', h1', h2'] at hEval'
    exact hEval'
  obtain ⟨p₀, hp₀G, hp₀Func⟩ := hP0
  have hp₀P : p₀ ∈ poset.P := hG.subset hp₀G
  have hp₀M : p₀ ∈ M.carrier := hT poset.P_mem hp₀P
  have hFPM := definable3_forcesCheckPairMem poset hτM
  -- Conditions `q` either incompatible with `p₀` or deciding all values of `τ`.
  let D := ZFSet.sep (fun q =>
      (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
      (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ))
    poset.P
  have hDM : D ∈ M.carrier := by
    have hLeP0 : DefinablePred M.carrier (fun ρ => poset.Le (ρ 0) p₀) :=
      (((Delta0Pred.pair_mem_const hT hNe poset.le_mem 1 0).spec hp₀M).reindex
        (fun | 0 => 0 | n => n)).toDefinable.of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    have hD1 : Definable1 M.carrier (fun q =>
        (∀ r ∈ poset.P, poset.Le r q → ¬ poset.Le r p₀) ∨
        (poset.Le q p₀ ∧ ∀ ξ ∈ κ, ∃ y ∈ A,
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ)) :=
      ((DefinablePred.ball_const hT poset.P_mem
        ((Delta0Pred.pair_mem_const hT hNe poset.le_mem 0 1).toDefinable.imp
          (hLeP0.reindex (fun | 0 => 0 | n => n)).not)).or
        (hLeP0.and
          (DefinablePred.ball_const hT hκM
            (DefinablePred.bex_const hT hAM
              (hFPM.reindex (fun | 0 => 2 | 1 => 1 | 2 => 0 | n => n)))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ, ForcingPoset.Le]
    exact TransitiveModel.sep_mem_of_definable hD1 poset.P_mem
  have hDDense : poset.IsDense D := by
    intro s hsP
    by_cases hCompat : ∃ r ∈ poset.P, poset.Le r s ∧ poset.Le r p₀
    · obtain ⟨r, hrP, hrs, hrp₀⟩ := hCompat
      let Good : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop := fun ξ _ q =>
        ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ
      have hGoodDef : Definable3 M.carrier Good :=
        (DefinablePred.bex_const hT hAM
          (hFPM.reindex (fun | 0 => 3 | 1 => 1 | 2 => 0 | n => n))).of_iff fun _ _ => by
          simp only [Function.comp_apply, envCons_zero, envCons_succ, Good]
      have hGoodEx : ∀ ξ ∈ κ, ∀ c ∈ M.carrier, DescendingIn poset ξ c →
          (∀ η ∈ ξ, poset.Le (apply c η) r) → ∀ p ∈ poset.P, poset.Le p r →
          (∀ η ∈ ξ, poset.Le p (apply c η)) → ∃ q ∈ poset.P, poset.Le q p ∧ Good ξ c q := by
        intro ξ hξ _ _ _ _ p hpP hpr _
        obtain ⟨G', hG', hpG'⟩ := exists_generic M poset hpP
        have hp₀G' : p₀ ∈ G' := hG'.upward hpG' hp₀P (poset.le_trans hpr hrp₀)
        obtain ⟨y, hξy, _⟩ := (hp₀Func hG' hp₀G').2 ξ hξ
        have hyA : y ∈ A := (ZFSet.pair_mem_prod.mp ((hp₀Func hG' hp₀G').1 hξy)).2
        have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hyA)
        have hValMem : val G' (check poset.one (ZFSet.pair ξ y)) ∈ val G' τ := by
          rw [val_check hG'.one_mem]; exact hξy
        obtain ⟨q₁, hq₁G', hq₁F⟩ := (truth_mem hG' (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mp hValMem
        obtain ⟨q, hqP, hqq₁, hqp⟩ := hG'.compat hq₁G' hpG'
        exact ⟨q, hqP, hqp, y, hyA, hq₁F.mono hqq₁⟩
      obtain ⟨c, hcDec, hcLeR, hcGood⟩ :=
        exists_closed_chain poset hκM hκOrd hClosed hrP hGoodDef hGoodEx
      obtain ⟨q, hqP, hqLe⟩ := hClosed hκM hκOrd (fun _ h => h) hcDec
      have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
      have hqr : poset.Le q r := poset.le_trans (hqLe ∅ h0κ) (hcLeR ∅ h0κ)
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hqP, Or.inr ⟨poset.le_trans hqr hrp₀, fun ξ hξ => ?_⟩⟩,
        poset.le_trans hqr hrs⟩
      obtain ⟨y, hyA, hF⟩ := hcGood ξ hξ
      exact ⟨y, hyA, hF.mono (hqLe ξ hξ)⟩
    · push Not at hCompat
      exact ⟨s, ZFSet.mem_sep.mpr ⟨hsP, Or.inl hCompat⟩, poset.le_refl s hsP⟩
  obtain ⟨q, hqG, hqD⟩ := hG.meets_dense D hDM hDDense
  obtain ⟨hqP, hqCase⟩ := ZFSet.mem_sep.mp hqD
  have hqDec : ∀ ξ ∈ κ, ∃ y ∈ A, ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ := by
    rcases hqCase with hIncomp | ⟨_, hDec⟩
    · obtain ⟨r, hrP, hrq, hrp₀⟩ := hG.compat hqG hp₀G
      exact (hIncomp r hrP hrq hrp₀).elim
    · exact hDec
  have hqM : q ∈ M.carrier := hT poset.P_mem hqP
  let g := ZFSet.sep (fun z =>
      ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
        ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) (ZFSet.prod κ A)
  have hgM : g ∈ M.carrier := by
    have hD1 : Definable1 M.carrier (fun z =>
        ∃ ξ ∈ κ, ∃ y ∈ A, z = ZFSet.pair ξ y ∧
          ForcesMem poset q (check poset.one (ZFSet.pair ξ y)) τ) :=
      (DefinablePred.bex_const hT hκM (DefinablePred.bex_const hT hAM
        ((Delta0Pred.isPair hT hNe 1 0 2).toDefinable.and
          ((hFPM.spec hqM).reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ => by
        simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD1 (TransitiveModel.prod_mem hκM hAM)
  have hfg : f = g := by
    ext z; constructor
    · intro hz
      obtain ⟨ξ, hξ, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hfFunc.1 hz)
      obtain ⟨y', hy'A, hFy'⟩ := hqDec ξ hξ
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy'A)
      have hInF : ZFSet.pair ξ y' ∈ f := by
        rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y')]
        exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
          (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy'⟩
      have hyEq : y = y' := (isFunction_of_isFunc hfFunc).2 ξ y y' hz hInF
      exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, ξ, hξ, y, hy, rfl, hyEq ▸ hFy'⟩
    · intro hz
      obtain ⟨_, ξ, hξ, y, hy, rfl, hFy⟩ := ZFSet.mem_sep.mp hz
      have hprM := TransitiveModel.pair_mem (hT hκM hξ) (hT hAM hy)
      rw [← hvalτ, ← val_check hG.one_mem (x := ZFSet.pair ξ y)]
      exact (truth_mem hG (check_mem poset.one_mem hprM) hτM
        (isName_check poset.one_mem_P _) hτName).mpr ⟨q, hqG, hFy⟩
  exact hfg ▸ hgM

assert_standard_axioms closedThrough_no_new_funs
assert_standard_axioms addOmega2Poset_closedThrough

end TopologyByExample.Forcing

end

end _Consolidated_009

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakCodes
section _Consolidated_010

/-!
# Short codes for small families of subsets of ω₂

The set of first differences of members of a family of size ≤ ℵ₁
has size ≤ ℵ₁. By regularity a single initial segment of ω₂ thus
distinguishes all members of the family. Under GCH the available
initial segments, viewed as small subsets of ω₂, number at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Subsets of size at most ℵ₁, computed in M. -/
def smallSubsetsIn (M : Set ZFSet.{u}) [TransitiveModel M] (a : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (SmallIn M) (TransitiveModel.powersetIn M a)

theorem smallSubsetsIn_mem {a : ZFSet.{u}} (ha : a ∈ M) :
    smallSubsetsIn M a ∈ M :=
  TransitiveModel.sep_mem_of_definable definable1_smallIn (TransitiveModel.powersetIn_mem ha)

theorem mem_smallSubsetsIn {a x : ZFSet.{u}} (ha : a ∈ M) :
    x ∈ smallSubsetsIn M a ↔ x ∈ M ∧ x ⊆ a ∧ SmallIn M x := by
  unfold smallSubsetsIn
  rw [ZFSet.mem_sep, TransitiveModel.mem_powersetIn ha, and_assoc]

private theorem definable2_rangeOf : Definable2 M (fun f S => S = ran f) := by
  have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      (∀ z ∈ ρ 1, z ∈ ran (ρ 0)) ∧ (∀ z ∈ ran (ρ 0), z ∈ ρ 1)) :=
    (PureDelta0.ball 1 (PureDelta0.mem_ran 0 1)).and
      (PureDelta0.ball_ran 0 (PureDelta0.mem 0 2))
  refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ => ?_
  exact ⟨fun ⟨h, h'⟩ => ZFSet.ext fun z => ⟨h z, h' z⟩,
    fun h => h ▸ ⟨fun _ hz => hz, fun _ hz => hz⟩⟩


/-- If κ^ℵ₁ = κ then the set of small subsets of a set of size ≤ κ also has size ≤ κ. -/
theorem hasInjectionIn_smallSubsetsIn {κ X : ZFSet.{u}}
    (hκM : κ ∈ M) (hκ : IsCardinalIn M κ) (hWκ : ZFSet.omega ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ)
    (hX : X ∈ M) (hXκ : HasInjectionIn M X κ) : HasInjectionIn M (smallSubsetsIn M X) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hF := TransitiveModel.funsIn_mem h1 hX
  have hFκ := hasInjectionIn_trans hF (TransitiveModel.funsIn_mem h1 hκM) hκM
    (hasInjectionIn_funsIn_right h1 hX hκM hXκ) hpow
  obtain ⟨R, hRM, hFn, hDom, hApp⟩ := mkFuncIn_mem hF
    (fun f hf => ran_mem (TransitiveModel.trans hF hf)) definable2_rangeOf
  have hSurj : HasSurjectionIn M (TransitiveModel.funsIn M (aleph1In M) X) (ran R) := by
    rw [← hDom]
    refine ⟨R, hRM, hFn.isFunc_dom_ran, fun S hS => ?_⟩
    obtain ⟨f, hf⟩ := mem_ran.mp hS
    exact ⟨f, mem_dom.mpr ⟨S, hf⟩, hf⟩
  have hRκ := hasInjectionIn_trans (ran_mem hRM) hF hκM
    (hasInjectionIn_of_hasSurjectionIn (ran_mem hRM) hF hSurj) hFκ
  have hSing := TransitiveModel.singleton_mem (TransitiveModel.empty_mem M)
  have hSingκ : HasInjectionIn M ({(∅ : ZFSet.{u})} : ZFSet.{u}) κ :=
    hasInjectionIn_of_subset hSing fun x hx =>
      (ZFSet.mem_singleton.mp hx) ▸ hWκ ZFSet.omega_zero
  have hSub : smallSubsetsIn M X ⊆ {∅} ∪ ran R := by
    intro A hA
    obtain ⟨hAM, hAX, hSmall⟩ := (mem_smallSubsetsIn hX).mp hA
    rcases ZFSet.eq_empty_or_nonempty A with rfl | ⟨a, ha⟩
    · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_singleton.mpr rfl))
    obtain ⟨f, hfM, hf, hs⟩ := hasSurjectionIn_of_hasInjectionIn hAM h1 ha hSmall
    have hr : ran f = A := by
      ext z
      constructor
      · intro hz
        obtain ⟨x, hp⟩ := mem_ran.mp hz
        exact (ZFSet.pair_mem_prod.mp (hf.1 hp)).2
      · intro hz
        obtain ⟨x, _, hp⟩ := hs z hz
        exact mem_ran.mpr ⟨x, hp⟩
    have hfF : f ∈ TransitiveModel.funsIn M (aleph1In M) X := by
      refine (TransitiveModel.mem_funsIn h1 hX).mpr ⟨hfM, fun z hz => ?_, hf.2⟩
      obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, hAX hy⟩
    refine ZFSet.mem_union.mpr (Or.inr (mem_ran.mpr ⟨f, ?_⟩))
    rw [← hr, ← hApp f hfF]
    exact pair_apply_mem hFn (by rw [hDom]; exact hfF)
  exact hasInjectionIn_trans (smallSubsetsIn_mem hX) (TransitiveModel.union_mem hSing (ran_mem hRM))
    hκM (hasInjectionIn_of_subset (smallSubsetsIn_mem hX) hSub)
    (hasInjectionIn_union_of_card hκM hκ hWκ hSing (ran_mem hRM) hSingκ hRκ)


/-- A definable collection of codes, one or more per element of A, yields
an injection into the set B of possible codes if no code is shared. -/
theorem hasInjectionIn_of_uniqueCode {A B : ZFSet.{u}} (hA : A ∈ M) (hB : B ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hR : Definable2 M R)
    (hex : ∀ x ∈ A, ∃ y ∈ B, R x y)
    (huniq : ∀ x ∈ A, ∀ x' ∈ A, ∀ y ∈ B, R x y → R x' y → x = x') :
    HasInjectionIn M A B := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  let f := ZFSet.sep (fun z => ∃ y ∈ B, ∃ x ∈ A, z = ZFSet.pair y x ∧ R x y)
    (ZFSet.prod B A)
  have hfM : f ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hB hA)
    exact
      (DefinablePred.bex_const hT hB (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and hR)))
  have hf : IsFunction f := by
    refine ⟨fun z hz => ?_, fun y x x' h h' => ?_⟩
    · obtain ⟨_, a, _, b, _, he, _⟩ := ZFSet.mem_sep.mp hz
      exact ⟨a, b, he⟩
    · obtain ⟨_, _, hy, _, hx, he, hr⟩ := ZFSet.mem_sep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      obtain ⟨_, _, _, _, hx', he', hr'⟩ := ZFSet.mem_sep.mp h'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
      exact huniq x hx x' hx' y hy hr hr'
  have hr : ran f = A := by
    ext x
    constructor
    · intro hx
      obtain ⟨y, hy⟩ := mem_ran.mp hx
      exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hy).1).2
    · intro hx
      obtain ⟨y, hy, hr⟩ := hex x hx
      exact mem_ran.mpr ⟨y, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨hy, hx⟩, y, hy, x, hx, rfl, hr⟩⟩
  rw [← hr]
  refine hasInjectionIn_trans (ran_mem hfM) (dom_mem hfM) hB
    (hasInjectionIn_ran_of_func (dom_mem hfM) hfM hf.isFunc_dom_ran)
    (hasInjectionIn_of_subset (dom_mem hfM) ?_)
  intro y hy
  obtain ⟨x, hx⟩ := mem_dom.mp hy
  exact (ZFSet.pair_mem_prod.mp (ZFSet.mem_sep.mp hx).1).1

private def firstDifference (β X Y : ZFSet.{u}) : Prop :=
  ¬ (β ∈ X ↔ β ∈ Y) ∧ ∀ α ∈ β, α ∈ X ↔ α ∈ Y

private theorem firstDifference_def (i j k : ℕ) :
    DefinablePred M (fun ρ => firstDifference (ρ i) (ρ j) (ρ k)) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  exact (((Delta0Pred.mem hN i j).iff (Delta0Pred.mem hN i k)).not.and
    (Delta0Pred.ball hT i
      ((Delta0Pred.mem hN 0 (j+1)).iff (Delta0Pred.mem hN 0 (k+1))))).toDefinable

/-- A single cutoff distinguishes all members of a small family of subsets of ω₂. -/
theorem exists_cutoff_small {A : ZFSet.{u}}
    (hA : A ∈ M) (hsmall : SmallIn M A) (hsub : ∀ X ∈ A, X ⊆ aleph2In M) :
    ∃ δ ∈ aleph2In M, ∀ X ∈ A, ∀ Y ∈ A, X ∩ δ = Y ∩ δ → X = Y := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h2ord := isOrdinal_aleph2In (M := M)
  let D := ZFSet.sep (fun β => ∃ X ∈ A, ∃ Y ∈ A, firstDifference β X Y) (aleph2In M)
  have hD : D ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ h2
    exact
      (DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA (firstDifference_def 2 1 0)))
  let R := fun β z => ∃ X ∈ A, ∃ Y ∈ A, z = ZFSet.pair X Y ∧ firstDifference β X Y
  have hR : Definable2 M R :=
    DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hA
      ((Delta0Pred.isPair hT hN 1 0 3).toDefinable.and (firstDifference_def 2 1 0)))
  have hDA : HasInjectionIn M D (ZFSet.prod A A) := by
    refine hasInjectionIn_of_uniqueCode hD (TransitiveModel.prod_mem hA hA) hR ?_ ?_
    · intro β hβ
      obtain ⟨_, X, hX, Y, hY, hd⟩ := ZFSet.mem_sep.mp hβ
      exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, X, hX, Y, hY, rfl, hd⟩
    · rintro α hα β hβ _ _ ⟨X, _, Y, _, rfl, hd⟩ ⟨_, _, _, _, he, hd'⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      rcases ZFSet.IsOrdinal.mem_trichotomous (h2ord.mem (ZFSet.mem_sep.mp hα).1)
        (h2ord.mem (ZFSet.mem_sep.mp hβ).1) with hlt | heq | hgt
      · exact (hd.1 (hd'.2 _ hlt)).elim
      · exact heq
      · exact (hd'.1 (hd.2 _ hgt)).elim
  have h11 := hasInjectionIn_prod_of_bounds h1 isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
    hA hA hsmall hsmall
  obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn h1 isCardinalIn_aleph1In
    (omega_subset_alephNatIn 1)
  obtain ⟨δ, hδ, hbound⟩ := exists_bound_lt_of_regular h2 hreg hω hD ZFSet.sep_subset
    ⟨_, mem_cardSuccIn_of_isOrdinal h1 isOrdinal_aleph1In,
      hasInjectionIn_trans hD (TransitiveModel.prod_mem hA hA) h1 hDA h11⟩
  refine ⟨δ, hδ, fun X hX Y hY he => ?_⟩
  by_contra hne
  let S : Set ZFSet.{u} := {β | ¬ (β ∈ X ↔ β ∈ Y)}
  have hS : S.Nonempty := by
    by_contra hh
    exact hne (ZFSet.ext fun β => not_not.mp (fun hn => hh ⟨β, hn⟩))
  let β := ZFSet.mem_wf.min S hS
  have hd : firstDifference β X Y :=
    ⟨ZFSet.mem_wf.min_mem S hS,
      fun α hα => not_not.mp (fun hn => ZFSet.mem_wf.not_lt_min S hn hα)⟩
  have hβ : β ∈ aleph2In M := by
    by_contra hn
    exact hd.1 ⟨fun h => (hn (hsub X hX h)).elim, fun h => (hn (hsub Y hY h)).elim⟩
  have hβδ := hbound β (ZFSet.mem_sep.mpr ⟨hβ, X, hX, Y, hY, hd⟩)
  apply hd.1
  have he' : β ∈ X ∩ δ ↔ β ∈ Y ∩ δ := by rw [he]
  simpa [hβδ] using he'

assert_standard_axioms exists_cutoff_small

end TopologyByExample.Forcing

end

end _Consolidated_010

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakCC
section _Consolidated_011

/-!
# The ℵ₃ chain condition for Add(ω₂, κ)

In a family of ℵ₃ conditions, the union of all domains has size
at most ℵ₃. Inject that union into the power set of ω₂. Code each
condition by a cutoff separating its domain and the collection of
truncated codes at which it assigns zero. Equal codes force agreement
on common coordinates, hence compatibility. If 2^ℵ₁ = ℵ₂ the set of
available codes has size at most ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem isTrace (i j k : ℕ) :
    Delta0Pred M (fun ρ => ρ i = ρ j ∩ ρ k) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  refine ((Delta0Pred.subset hT hN i j).and ((Delta0Pred.subset hT hN i k).and
    (Delta0Pred.ball hT j
      ((Delta0Pred.mem hN 0 (k+1)).imp (Delta0Pred.mem hN 0 (i+1)))))).of_iff fun ρ _ => ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨a, b, c⟩ => ZFSet.ext fun z =>
    ⟨fun hz => ZFSet.mem_inter.mpr ⟨a hz, b hz⟩, fun hz =>
      (ZFSet.mem_inter.mp hz).elim (c z)⟩, fun h => by
        rw [h]
        exact ⟨fun _ hz => (ZFSet.mem_inter.mp hz).1, fun _ hz => (ZFSet.mem_inter.mp hz).2,
          fun _ hz hz' => ZFSet.mem_inter.mpr ⟨hz, hz'⟩⟩⟩

private def Codes (M : Set ZFSet.{u}) [TransitiveModel M] : ZFSet.{u} :=
  ZFSet.prod (aleph2In M) (smallSubsetsIn M (smallSubsetsIn M (aleph2In M)))

private theorem codes_mem : Codes M ∈ M :=
  TransitiveModel.prod_mem aleph2In_mem (smallSubsetsIn_mem (smallSubsetsIn_mem aleph2In_mem))

/-- The power of ℵ₁ is at most ℵ₂, inside the model. -/
abbrev PowerOneLeTwoIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) (aleph2In M)

theorem powerOneLeTwoIn_of_gch (hGCH : GCHIn M) : PowerOneLeTwoIn M :=
  hGCH _ aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)

/-- A power set of any infinite cardinal at least ℵ₁ absorbs the ℵ₁ power. -/
theorem powerSet_absorbs_aleph1 {δ κ : ZFSet.{u}}
    (hδ : δ ∈ M) (hc : IsCardinalIn M δ) (h1δ : aleph1In M ⊆ δ)
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M δ))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M δ) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem hδ
  have hD := TransitiveModel.prod_mem h1 hδ
  have hProd := hasInjectionIn_prod_of_bounds hδ hc
    (fun _ h ↦ h1δ (omega_subset_alephNatIn 1 h)) h1 hδ
    (hasInjectionIn_of_subset h1 h1δ) (hasInjectionIn_refl hδ)
  exact hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hκ)
    (TransitiveModel.funsIn_mem h1 hP) hκ (hasInjectionIn_funsIn_right h1 hκ hP hL)
    (hasInjectionIn_trans (TransitiveModel.funsIn_mem h1 hP)
      (TransitiveModel.powersetIn_mem hD) hκ (hasInjectionIn_funsIn_powersetIn h1 hδ)
      (hasInjectionIn_trans (TransitiveModel.powersetIn_mem hD) hP hκ
        (hasInjectionIn_powersetIn_of_hasInjectionIn hD hδ hProd) hU))

private theorem codes_bound (hp : PowerOneLeTwoIn M) :
    HasInjectionIn M (Codes M) (aleph2In M) := by
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hpow := powerSet_absorbs_aleph1 h1 isCardinalIn_aleph1In (fun _ h ↦ h) h2
    (hasInjectionIn_cardSuccIn_powersetIn h1) hp
  have hω₂ : ZFSet.omega.{u} ⊆ aleph2In M := omega_subset_alephNatIn 2
  have hs := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    h2 (hasInjectionIn_refl h2)
  have hss := hasInjectionIn_smallSubsetsIn h2 isCardinalIn_aleph2In hω₂ hpow
    (smallSubsetsIn_mem h2) hs
  exact hasInjectionIn_prod_of_bounds h2 isCardinalIn_aleph2In hω₂ h2
    (smallSubsetsIn_mem (smallSubsetsIn_mem h2)) (hasInjectionIn_refl h2) hss

private def Encodes (M : Set ZFSet.{u}) [TransitiveModel M] (D e p c : ZFSet.{u}) : Prop :=
  ∃ δ ∈ aleph2In M, ∃ E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)),
    c = ZFSet.pair δ E ∧ ∀ x ∈ D, ∀ X ∈ ran e, ZFSet.pair x X ∈ e →
      ∀ b ∈ zfNat.{u} 2, ZFSet.pair x b ∈ p → (b = ∅ ↔ ∃ Z ∈ E, Z = X ∩ δ)

private theorem encodes_def {D e : ZFSet.{u}} (hD : D ∈ M) (heM : e ∈ M) :
    Definable2 M (Encodes M D e) := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hb : zfNat.{u} 2 ∈ M := hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  exact (Delta0Pred.bex_const hT h2
    (Delta0Pred.bex_const hT (smallSubsetsIn_mem (smallSubsetsIn_mem h2))
      ((Delta0Pred.isPair hT hN 1 0 3).and (Delta0Pred.ball_const hT hD
        (Delta0Pred.ball_const hT (ran_mem heM)
          ((Delta0Pred.pair_mem_const hT hN heM 1 0).imp (Delta0Pred.ball_const hT hb
            ((Delta0Pred.pair_mem hT hN 2 0 5).imp ((Delta0Pred.isEmpty hT hN 0).iff
              (Delta0Pred.bex hT 3 (isTrace 0 2 5))))))))))).toDefinable

private theorem exists_code {D e p : ZFSet.{u}} (heM : e ∈ M)
    (he : IsInjection D (TransitiveModel.powersetIn M (aleph2In M)) e)
    (hpM : p ∈ M) (hpD : dom p ⊆ D) (hpSmall : SmallIn M (dom p)) (hp : IsFunction p) :
    ∃ c ∈ Codes M, Encodes M D e p c := by
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have hd := dom_mem hpM
  have heFn := isFunction_of_isFunc he.1
  have hsub : ∀ X ∈ ran e, X ⊆ aleph2In M := by
    intro X hX
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact ((TransitiveModel.mem_powersetIn h2).mp (ZFSet.pair_mem_prod.mp (he.1.1 hx)).2).2
  let r := restrict e (dom p)
  have hrM : r ∈ M := restrict_mem heM hd
  have hrD : dom r = dom p := by
    rw [show dom r = dom e ∩ dom p from dom_restrict, dom_eq_of_isFunc he.1]
    exact ZFSet.ext fun x =>
      ⟨fun hx => (ZFSet.mem_inter.mp hx).2, fun hx => ZFSet.mem_inter.mpr ⟨hpD hx, hx⟩⟩
  have hrS := hasInjectionIn_ran_of_func (dom_mem hrM) hrM
    (isFunction_restrict (a := dom p) heFn).isFunc_dom_ran
  change HasInjectionIn M (ran r) (dom r) at hrS
  rw [hrD] at hrS
  have hrSub : ran r ⊆ ran e := fun X hX => by
    obtain ⟨x, hx⟩ := mem_ran.mp hX
    exact mem_ran.mpr ⟨x, (pair_mem_restrict.mp hx).1⟩
  obtain ⟨δ, hδ, hdist⟩ := exists_cutoff_small (ran_mem hrM)
    (hasInjectionIn_trans (ran_mem hrM) hd aleph1In_mem hrS hpSmall) (fun X hX => hsub X (hrSub hX))
  have hδM := hT h2 hδ
  let R := fun Z x => ∃ X ∈ ran e, ZFSet.pair x X ∈ e ∧ Z = X ∩ δ
  have hR : Definable2 M R :=
    (Delta0Pred.bex_const hT (ran_mem heM)
      ((Delta0Pred.pair_mem_const hT hN heM 2 0).and ((isTrace 2 1 0).spec hδM))).toDefinable
  let E := ZFSet.sep (fun Z => ∃ x ∈ dom p, ZFSet.pair x ∅ ∈ p ∧ R Z x)
    (smallSubsetsIn M (aleph2In M))
  have hEM : E ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (smallSubsetsIn_mem h2)
    exact DefinablePred.bex_const hT hd
      (((Delta0Pred.pair_mem_const hT hN hpM 1 0).spec
        (TransitiveModel.empty_mem M)).toDefinable.and
        (DefinablePred.reindex hR (fun | 0 => 1 | _ => 0)))
  have hEd : HasInjectionIn M E (dom p) := by
    refine hasInjectionIn_of_uniqueCode hEM hd hR ?_ ?_
    · intro Z hZ
      obtain ⟨_, x, hx, _, hr⟩ := ZFSet.mem_sep.mp hZ
      exact ⟨x, hx, hr⟩
    · rintro _ _ _ _ x _ ⟨X, _, hx, rfl⟩ ⟨Y, _, hy, rfl⟩
      rw [heFn.2 _ _ _ hx hy]
  have hE : E ∈ smallSubsetsIn M (smallSubsetsIn M (aleph2In M)) :=
    (mem_smallSubsetsIn (smallSubsetsIn_mem h2)).mpr
      ⟨hEM, ZFSet.sep_subset, hasInjectionIn_trans hEM hd aleph1In_mem hEd hpSmall⟩
  refine ⟨_, ZFSet.pair_mem_prod.mpr ⟨hδ, hE⟩, δ, hδ, E, hE, rfl,
    fun x hx X hX hxX b _ hxb => ?_⟩
  have hxd := mem_dom.mpr ⟨b, hxb⟩
  constructor
  · rintro rfl
    have hXM := hT (ran_mem heM) hX
    have hZM := TransitiveModel.inter_mem hXM hδM
    have hZ : X ∩ δ ∈ smallSubsetsIn M (aleph2In M) :=
      (mem_smallSubsetsIn h2).mpr ⟨hZM, fun _ hz => hsub X hX (ZFSet.mem_inter.mp hz).1,
        smallIn_of_subset hZM hδM (fun _ hz => (ZFSet.mem_inter.mp hz).2)
          (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hδ)⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hZ, x, hxd, hxb, X, hX, hxX, rfl⟩, rfl⟩
  · rintro ⟨Z, hZ, hZX⟩
    obtain ⟨_, y, hyd, hy0, Y, _, hyY, hZY⟩ := ZFSet.mem_sep.mp hZ
    have heq := hdist X (mem_ran.mpr ⟨x, pair_mem_restrict.mpr ⟨hxX, hxd⟩⟩)
      Y (mem_ran.mpr ⟨y, pair_mem_restrict.mpr ⟨hyY, hyd⟩⟩) (hZX.symm.trans hZY)
    subst Y
    have hxy := he.2 x hx y (hpD hyd) X (ZFSet.pair_mem_prod.mp (he.1.1 hxX)).2 hxX hyY
    subst y
    exact hp.2 _ _ _ hxb hy0

private theorem eq_bit {b b' : ZFSet.{u}} (hb : b ∈ zfNat 2) (hb' : b' ∈ zfNat 2)
    (he : b = ∅ ↔ b' = ∅) : b = b' := by
  have h : ∀ x ∈ zfNat.{u} 2, x = ∅ ∨ x = zfNat 1 := by
    intro x hx
    change x ∈ insert (zfNat.{u} 1) (insert (∅ : ZFSet.{u}) ∅) at hx
    simp only [ZFSet.mem_insert_iff, ZFSet.notMem_empty, or_false] at hx
    exact hx.symm
  rcases h b hb with h₀ | h₁
  · exact h₀.trans (he.mp h₀).symm
  rcases h b' hb' with h₀ | h₁'
  · exact (he.mpr h₀).trans h₀.symm
  exact h₁.trans h₁'.symm

/-- Under 2^ℵ₁ = ℵ₂ any antichain of Add(ω₂, κ) has size at most ℵ₂. -/
theorem addOmega2Poset_hasKappaCC_of_power (hpower : PowerOneLeTwoIn M)
    {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) := by
  have hT := TransitiveModel.trans (M := M)
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 : aleph2In M ∈ M := aleph2In_mem
  have h3 := cardSuccIn_mem h2
  have h23 := mem_cardSuccIn_of_isOrdinal h2 isOrdinal_aleph2In
  intro A hA hAnti
  refine ⟨_, h23, ?_⟩
  by_contra hno
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_cardSuccIn_of_not_hasInjectionIn hA h2 hno
  let B := ran f
  have hBM : B ∈ M := ran_mem hfM
  have hBA : B ⊆ A := fun p hp => by
    obtain ⟨x, hx⟩ := mem_ran.mp hp
    exact (ZFSet.pair_mem_prod.mp (hf.1.1 hx)).2
  let D := dom (ZFSet.sUnion B)
  have hDM : D ∈ M := dom_mem (TransitiveModel.sUnion_mem hBM)
  have h3C := isCardinalIn_cardSuccIn h2
  have h13 : aleph1In M ⊆ cardSuccIn M (aleph2In M) :=
    fun _ hx => h3C.1.isTransitive _ h23
      (isOrdinal_aleph2In.isTransitive _ aleph1In_mem_aleph2In hx)
  have hD3 : HasInjectionIn M D (cardSuccIn M (aleph2In M)) :=
    hasInjectionIn_dom_sUnion h3 h3C (omega_subset_alephNatIn 3) hBM
      (hasInjectionIn_ran_of_func h3 hfM hf.1) (fun p hp =>
        hasInjectionIn_trans (dom_mem (hT hBM hp)) h1 h3
          ((mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))).2.2.2
          (hasInjectionIn_of_subset h1 h13))
  obtain ⟨e, heM, he⟩ := hasInjectionIn_trans hDM h3 (TransitiveModel.powersetIn_mem h2) hD3
    (hasInjectionIn_cardSuccIn_powersetIn h2)
  have hsub : ∀ p ∈ B, dom p ⊆ D := by
    intro p hp x hx
    obtain ⟨b, hb⟩ := mem_dom.mp hx
    exact mem_dom.mpr ⟨b, ZFSet.mem_sUnion.mpr ⟨p, hp, hb⟩⟩
  have hBC : HasInjectionIn M B (Codes M) := by
    refine hasInjectionIn_of_uniqueCode hBM codes_mem (encodes_def hDM heM) ?_ ?_
    · intro p hp
      obtain ⟨hpM, _, hfn, hs⟩ := (mem_addOmega2Poset_P hκM).mp (hAnti.1 (hBA hp))
      exact exists_code heM he hpM (hsub p hp) hs hfn
    · rintro p hp q hq _ _ ⟨δ, _, E, _, rfl, hpc⟩ ⟨_, _, _, _, heq, hqc⟩
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      by_contra hpq
      have hpP := hAnti.1 (hBA hp)
      have hqP := hAnti.1 (hBA hq)
      refine hAnti.2 p (hBA hp) q (hBA hq) hpq
        (addOmega2Poset_union_compat hκM hpP hqP (fun x b b' hxb hxb' => ?_))
      have hx := hsub p hp (mem_dom.mpr ⟨b, hxb⟩)
      obtain ⟨X, hxX, _⟩ := he.1.2 x hx
      have hX := mem_ran.mpr ⟨x, hxX⟩
      have hb := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hpP).2.1 hxb)).2
      have hb' := (ZFSet.pair_mem_prod.mp (((mem_addOmega2Poset_P hκM).mp hqP).2.1 hxb')).2
      exact eq_bit hb hb'
        ((hpc x hx X hX hxX b hb hxb).trans (hqc x hx X hX hxX b' hb' hxb').symm)
  have hf' : IsInjection (cardSuccIn M (aleph2In M)) B f := by
    refine ⟨⟨?_, hf.1.2⟩, fun x hx y hy z hz => hf.2 x hx y hy z (hBA hz)⟩
    intro pr hpr
    obtain ⟨x, hx, y, _, rfl⟩ := ZFSet.mem_prod.mp (hf.1.1 hpr)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hpr⟩⟩
  exact not_hasInjectionIn_cardSuccIn h2 (hasInjectionIn_trans h3 hBM h2 ⟨f, hfM, hf'⟩
    (hasInjectionIn_trans hBM codes_mem h2 hBC (codes_bound hpower)))

theorem addOmega2Poset_hasKappaCC (hGCH : GCHIn M) {κ : ZFSet.{u}} (hκM : κ ∈ M) :
    HasKappaCC M (addOmega2Poset M κ hκM) (cardSuccIn M (aleph2In M)) :=
  addOmega2Poset_hasKappaCC_of_power (powerOneLeTwoIn_of_gch hGCH) hκM

assert_standard_axioms addOmega2Poset_hasKappaCC_of_power
assert_standard_axioms addOmega2Poset_hasKappaCC

end TopologyByExample.Forcing

end

end _Consolidated_011

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBound
section _Consolidated_012

/-!
# Preservation of the countable power bound under countably closed forcing

In the ground and intermediate models we bound the countable power of
every uncountable cardinal by its successor. The bound survives countably
closed forcing since it adds no countable sequences of old elements.
The argument also applies when the extension collapses some cardinals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- In the intermediate models the power bound holds at every uncountable cardinal. -/
def OldBound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

/-- In the final model restrict the bound to cardinals above the continuum. -/
def Bound (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) (cardSuccIn M κ)

theorem oldBound_of_gch (h : GCHIn M) : OldBound M := by
  intro κ hκ hc hω
  obtain ⟨hr, hs⟩ := isRegularCardinalIn_cardSuccIn hκ hc (hc.1.isTransitive _ hω)
  exact hasInjectionIn_funsIn_of_gch_regular h (cardSuccIn_mem hκ) hr hs hs hκ
    (hasInjectionIn_of_subset hκ
      (hr.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hc.1)))

theorem old_successor_subset (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    cardSuccIn M κ ⊆ cardSuccIn N κ := by
  rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn hκ)
      (isOrdinal_cardSuccIn (hMN hκ)) with h | he | h
  · exact (isOrdinal_cardSuccIn (hMN hκ)).isTransitive _ h
  · exact fun _ hx ↦ he ▸ hx
  exact (not_hasInjectionIn_cardSuccIn (hMN hκ)
    ((hasInjectionIn_of_mem_cardSuccIn hκ h).in_larger_model hMN)).elim

/-- An old bound still counts the old sequences in the extension. -/
theorem oldBound_extension (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric P G) (ho : OldBound M.carrier)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn (M.extend P hG).carrier κ)
    (hω : ZFSet.omega ∈ κ) :
    HasInjectionIn (M.extend P hG).carrier (TransitiveModel.funsIn M.carrier ZFSet.omega κ)
      (cardSuccIn (M.extend P hG).carrier κ) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hc' : IsCardinalIn M.carrier κ :=
    ⟨hc.1, fun α ha hi ↦ hc.2 α ha (hi.in_larger_model hMN)⟩
  exact hasInjectionIn_trans (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ))
    (hMN (cardSuccIn_mem hκ)) (cardSuccIn_mem (hMN hκ))
    ((ho κ hκ hc' hω).in_larger_model hMN)
    (hasInjectionIn_of_subset (hMN (cardSuccIn_mem hκ)) (old_successor_subset hMN hκ))

theorem oldBound_closed (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : IsCountablyClosedIn M.carrier P) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) (ho : OldBound M.carrier) : OldBound (M.extend P hG).carrier := by
  intro κ hκ hcard hω
  have hκM := (isOrdinal_mem_genericExtension_iff hG hcard.1).mp hκ
  have hF := TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκ
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  refine hasInjectionIn_trans hF
    (hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)) (cardSuccIn_mem hκ)
    (hasInjectionIn_of_subset hF ?_) (oldBound_extension M P hG ho hκM hcard hω)
  intro f hf
  exact (TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mpr
    ⟨countablyClosed_no_new_funs_omega M P hc hG hκM _ hf,
      ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκ).mp hf).2⟩

assert_standard_axioms oldBound_of_gch
assert_standard_axioms oldBound_closed

end TopologyByExample.Forcing.Singular

end

end _Consolidated_012

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakFirst
section _Consolidated_013

/-!
# A large power at ℵ₂ with no new functions on ℵ₁

Start with the constructible model, put κ = ℵ_(ω+2) and Λ = κ⁺,
and add Λ many subsets of ω₂. Distributivity preserves κ^ℵ₁ = κ
as well as the first two uncountable cardinals. The chain condition
preserves the higher cardinals and needs only 2^ℵ₁ = ℵ₂.
The arguments for preservation of
successors and small alephs adapt those in `CountablyClosedAndCardinals`,
written by Gemini under the same direction.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Add(ω₂, Λ) preserves all cardinals above and including ℵ₂ under 2^ℵ₁ = ℵ₂. -/
theorem addOmega2Poset_preserves_cardinals_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier)
    {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ)
    (h2θ : aleph2In M.carrier ⊆ θ) :
    IsCardinalIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier θ := by
  let P := addOmega2Poset M.carrier Λ hΛ
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  by_cases heq : θ = aleph2In M.carrier
  · subst θ
    refine ⟨isOrdinal_aleph2In, fun α hα hi => ?_⟩
    have hαM := TransitiveModel.trans h2 hα
    have hi' := hasInjectionIn_trans (hMN h2) (hMN hαM) (hMN h1) hi
      ((hasInjectionIn_of_mem_cardSuccIn h1 hα).in_larger_model hMN)
    obtain ⟨f, hfN, hf⟩ := hasSurjectionIn_of_hasInjectionIn (hMN h2) (hMN h1)
      aleph1In_mem_aleph2In hi'
    have hfM := closedThrough_no_new_funs M P h1 isOrdinal_aleph1In
      (omega_subset_alephNatIn 1) (addOmega2Poset_closedThrough hΛ) hG h2 hfN hf.1
    exact not_hasInjectionIn_aleph2In_aleph1In
      (hasInjectionIn_of_hasSurjectionIn h2 h1 ⟨f, hfM, hf⟩)
  · obtain ⟨hreg, hω⟩ := isRegularCardinalIn_cardSuccIn h2 isCardinalIn_aleph2In
      (omega_subset_alephNatIn 2)
    refine hasKappaCC_preserves_cardinals_ge M P (cardSuccIn_mem h2) hreg hω
      (addOmega2Poset_hasKappaCC_of_power hp hΛ) hG hθ hc ?_
    have hmem : aleph2In M.carrier ∈ θ := by
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph2In (M := M.carrier)) hc.1 with
          hl | he | hg
      · exact hl
      · exact (heq he.symm).elim
      · exact (ZFSet.mem_irrefl _ (h2θ hg)).elim
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn h2) hc.1 with hl | he | hg
    · exact hc.1.isTransitive _ hl
    · rw [he]
    · exact (hc.2 _ hmem (hasInjectionIn_of_mem_cardSuccIn h2 hg)).elim

theorem addOmega2Poset_preserves_cardSuccIn_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier κ =
      cardSuccIn M.carrier κ := by
  let MG := (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel MG := (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).model
  have hκMG : κ ∈ MG := subset_genericExtension (addOmega2Poset M.carrier Λ hΛ) hG.one_mem hκM
  have h2Sub : aleph2In M.carrier ⊆ cardSuccIn M.carrier κ := by
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_cardSuccIn (M := M.carrier) aleph1In_mem)
        (isOrdinal_cardSuccIn (M := M.carrier) hκM) with hlt | heq | hgt
    · exact (isOrdinal_cardSuccIn hκM).isTransitive _ hlt
    · change cardSuccIn M.carrier (aleph1In M.carrier) ⊆ cardSuccIn M.carrier κ; rw [heq]
    · exfalso
      have hInj := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) aleph1In_mem hgt
      exact not_hasInjectionIn_cardSuccIn (M := M.carrier) hκM
        (hasInjectionIn_trans (cardSuccIn_mem hκM) aleph1In_mem hκM hInj
          (hasInjectionIn_of_subset aleph1In_mem h1Sub))
  have hSuccCard := addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG (cardSuccIn_mem hκM)
    (isCardinalIn_cardSuccIn hκM) h2Sub
  rcases ZFSet.IsOrdinal.mem_trichotomous
      (isOrdinal_cardSuccIn (M := MG) hκMG) (isOrdinal_cardSuccIn (M := M.carrier) hκM) with
    hlt | heq | hgt
  · exfalso
    obtain ⟨f, hfM, hfI⟩ := hasInjectionIn_of_mem_cardSuccIn (M := M.carrier) hκM hlt
    exact not_hasInjectionIn_cardSuccIn (M := MG) hκMG
      ⟨f, subset_genericExtension (addOmega2Poset M.carrier Λ hΛ) hG.one_mem hfM, hfI⟩
  · exact heq
  · exfalso
    exact hSuccCard.2 κ (mem_cardSuccIn_of_isOrdinal hκM hκCard.1)
      (hasInjectionIn_of_mem_cardSuccIn (M := MG) hκMG hgt)

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephNatIn M n` for all `n : ℕ`. -/
theorem addOmega2Poset_preserves_alephNat_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) (n : ℕ) :
    alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier n =
      alephNatIn M.carrier n := by
  induction n with
  | zero => rfl
  | succ k ih =>
    cases k with
    | zero => exact countablyClosed_aleph1In_eq M _ (addOmega2Poset_countablyClosed hΛ) hG
    | succ m =>
      have : TransitiveModel M.carrier := M.model
      change cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier
          (alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier (m + 1)) =
        cardSuccIn M.carrier (alephNatIn M.carrier (m + 1))
      rw [ih]
      have h1Sub : aleph1In M.carrier ⊆ alephNatIn M.carrier (m + 1) := by
        clear ih
        induction m with
        | zero => exact fun _ h => h
        | succ r ihr =>
          exact fun z hz => (isOrdinal_alephNatIn (M := M.carrier) (r + 2)).isTransitive _
            (mem_cardSuccIn_of_isOrdinal (alephNatIn_mem (M := M.carrier) (r + 1))
              (isOrdinal_alephNatIn (M := M.carrier) (r + 1))) (ihr hz)
      exact addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG
        (alephNatIn_mem (m + 1)) (isCardinalIn_alephNatIn (m + 1)) h1Sub

/-- Under 2^ℵ₁ = ℵ₂, Add(ω₂, Λ) preserves `alephOmegaIn M`. -/
theorem addOmega2Poset_preserves_alephOmega_of_power (M : CTM.{u})
    (hp : PowerOneLeTwoIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) :
    alephOmegaIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier =
      alephOmegaIn M.carrier := by
  have : TransitiveModel M.carrier := M.model
  have : TransitiveModel (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier :=
    (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).model
  ext x; rw [mem_alephOmegaIn_iff, mem_alephOmegaIn_iff]
  exact exists_congr fun n => by
    rw [addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG n]

theorem addOmega2Poset_preserves_cardinals (M : CTM.{u}) (hGCH : GCHIn M.carrier)
    {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {θ : ZFSet.{u}} (hθ : θ ∈ M.carrier) (hc : IsCardinalIn M.carrier θ)
    (h2θ : aleph2In M.carrier ⊆ θ) :
    IsCardinalIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier θ :=
  addOmega2Poset_preserves_cardinals_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG hθ hc h2θ

theorem addOmega2Poset_preserves_cardSuccIn (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G)
    {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hκCard : IsCardinalIn M.carrier κ)
    (h1Sub : aleph1In M.carrier ⊆ κ) :
    cardSuccIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier κ =
      cardSuccIn M.carrier κ :=
  addOmega2Poset_preserves_cardSuccIn_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG hκM hκCard h1Sub

theorem addOmega2Poset_preserves_alephNat (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) (n : ℕ) :
    alephNatIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier n =
      alephNatIn M.carrier n :=
  addOmega2Poset_preserves_alephNat_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG n

theorem addOmega2Poset_preserves_alephOmega (M : CTM.{u})
    (hGCH : GCHIn M.carrier) {Λ : ZFSet.{u}} (hΛ : Λ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G) :
    alephOmegaIn (M.extend (addOmega2Poset M.carrier Λ hΛ) hG).carrier =
      alephOmegaIn M.carrier :=
  addOmega2Poset_preserves_alephOmega_of_power M (powerOneLeTwoIn_of_gch hGCH)
    hΛ hG

/-- Raise the power at ℵ₂ while keeping a smaller cardinal closed under ℵ₁ powers.
The predicate W records any further conclusion about this extension. -/
theorem exists_ctm_peak_first_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    (hp : PowerOneLeTwoIn M.carrier) {κ Λ : ZFSet.{u}}
    (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hΛ : Λ ∈ M.carrier) (hΛcard : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hSub : alephOmegaIn M.carrier ⊆ κ)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (W : CTM.{u} → Prop)
    (hw : ∀ G, ∀ hG : IsGeneric (addOmega2Poset M.carrier Λ hΛ) G, W (M.extend _ hG)) :
    ∃ N : CTM.{u}, CHIn N.carrier ∧ W N ∧ κ ∈ N.carrier ∧ Λ ∈ N.carrier ∧
      IsCardinalIn N.carrier κ ∧ IsCardinalIn N.carrier Λ ∧ alephOmegaIn N.carrier ⊆ κ ∧
      cardSuccIn N.carrier (cardSuccIn N.carrier (alephOmegaIn N.carrier)) =
        cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) ∧
      HasInjectionIn N.carrier (TransitiveModel.funsIn N.carrier (aleph1In N.carrier) κ) κ ∧
      HasInjectionIn N.carrier Λ (TransitiveModel.powersetIn N.carrier (aleph2In N.carrier)) := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd : IsCardinalIn M.carrier δ := isCardinalIn_cardSuccIn hA
  have hSubδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  have h2κ : aleph2In M.carrier ⊆ κ := fun _ h => hSub (alephNatIn_subset_alephOmegaIn 2 h)
  let P := addOmega2Poset M.carrier Λ hΛ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  refine ⟨N, countablyClosed_preserves_chIn M P (addOmega2Poset_countablyClosed hΛ)
    hG hCH, hw G hG, hMN hκ, hMN hΛ,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hκ hc h2κ,
    addOmega2Poset_preserves_cardinals_of_power M hp hΛ hG hΛ hΛcard
      (fun _ h => hΛcard.1.isTransitive _ hκΛ (h2κ h)), ?_, ?_, ?_,
    addOmega2Poset_adds_kappa_subsets M hΛ hG
      (addOmega2Poset_preserves_alephNat_of_power M hp hΛ hG 2)⟩
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG]
    exact hSub
  · rw [addOmega2Poset_preserves_alephOmega_of_power M hp hΛ hG,
      addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hA isCardinalIn_alephOmegaIn
        (alephNatIn_subset_alephOmegaIn 1)]
    exact addOmega2Poset_preserves_cardSuccIn_of_power M hp hΛ hG hδ hd
      (fun _ hx ↦ hSubδ (alephNatIn_subset_alephOmegaIn 1 hx))
  · have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
    rw [countablyClosed_aleph1In_eq M P (addOmega2Poset_countablyClosed hΛ) hG]
    have hF := TransitiveModel.funsIn_mem (hMN h1) (hMN hκ)
    refine hasInjectionIn_trans hF (hMN (TransitiveModel.funsIn_mem h1 hκ)) (hMN hκ)
      (hasInjectionIn_of_subset hF ?_) (hpow.in_larger_model hMN)
    intro f hf
    obtain ⟨hfN, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN h1) (hMN hκ)).mp hf
    exact (TransitiveModel.mem_funsIn h1 hκ).mpr
      ⟨closedThrough_no_new_funs M P h1 isOrdinal_aleph1In (omega_subset_alephNatIn 1)
        (addOmega2Poset_closedThrough hΛ) hG hκ hfN hfunc, hfunc⟩

/-- A ground for the next forcing, with a large power at ℵ₂ and
κ^ℵ₁ = κ for a smaller cardinal κ above ℵ_ω. -/
theorem exists_ctm_peak_first :
    ∃ M : CTM.{u}, CHIn M.carrier ∧ Singular.OldBound M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)) = κ ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  obtain ⟨M, _, hGCH, _⟩ := exists_ctm_constructible.{u}
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let δ := cardSuccIn M.carrier (alephOmegaIn M.carrier)
  have hδ : δ ∈ M.carrier := cardSuccIn_mem hA
  have hd : IsCardinalIn M.carrier δ := isCardinalIn_cardSuccIn hA
  have hSubδ : alephOmegaIn M.carrier ⊆ δ :=
    hd.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
  let κ := cardSuccIn M.carrier δ
  have hκ : κ ∈ M.carrier := cardSuccIn_mem hδ
  obtain ⟨hReg, hωκ⟩ := isRegularCardinalIn_cardSuccIn hδ hd
    (fun _ hx ↦ hSubδ (alephNatIn_subset_alephOmegaIn 0 hx))
  have hSub : alephOmegaIn M.carrier ⊆ κ :=
    fun _ hx ↦ hReg.1.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hδ hd.1) (hSubδ hx)
  let Λ := cardSuccIn M.carrier κ
  have hΛ : Λ ∈ M.carrier := cardSuccIn_mem hκ
  have hκΛ := mem_cardSuccIn_of_isOrdinal hκ hReg.1.1
  have hΛcard := isCardinalIn_cardSuccIn hκ
  have h1κ : aleph1In M.carrier ∈ κ := hSub (alephNatIn_mem_alephOmegaIn 1)
  have hpow := hasInjectionIn_funsIn_of_gch_regular hGCH hκ hReg hωκ h1κ hκ
    (hasInjectionIn_refl hκ)
  obtain ⟨N, hCH, ho, hk, hl, hck, hcl, hΩ, he, hpinj, hL⟩ := exists_ctm_peak_first_from M
    (gchIn_implies_chIn hGCH) (powerOneLeTwoIn_of_gch hGCH) hκ hReg.1 hΛ hΛcard hκΛ
    hSub hpow (fun N ↦ Singular.OldBound N.carrier)
    (fun _ hG ↦ Singular.oldBound_closed M _ (addOmega2Poset_countablyClosed hΛ) hG
      (Singular.oldBound_of_gch hGCH))
  exact ⟨N, hCH, ho, κ, hk, Λ, hl, hck, hcl, hκΛ, hΩ, he, hpinj, hL⟩

assert_standard_axioms exists_ctm_peak_first_from
assert_standard_axioms exists_ctm_peak_first

end TopologyByExample.Forcing

end

end _Consolidated_013

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakSecond
section _Consolidated_014

/-!
# Keeping the power at ℵ₁ below the power at ℵ₂

A poset of size at most κ satisfying the ℵ₂ chain condition has at
most κ antichains when κ^ℵ₁ = κ. Counting names via sequences of
antichains bounds the power of ℵ₁ by κ after forcing. Taking this
poset to be Add(ω₁, κ) produces equality while preserving CH and
the strict lower bound at ℵ₂.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- When κ^ℵ₁ = κ and κ ≥ ℵ₁, the size of Add(ω₁, κ) is at most κ. -/
theorem hasInjectionIn_addOmega1Poset_of_power {κ : ZFSet.{u}}
    (hκM : κ ∈ M) (hc : IsCardinalIn M κ) (h₁κ : aleph1In M ⊆ κ)
    (hpow : HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ) :
    HasInjectionIn M (addOmega1Poset M κ hκM).P κ := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have h2 := TransitiveModel.trans hW (zfNat_mem_omega 2)
  have h₂W : zfNat.{u} 2 ⊆ ZFSet.omega := isOrdinal_omega.isTransitive _ (zfNat_mem_omega 2)
  have hWκ : ZFSet.omega ⊆ κ := fun _ h => h₁κ (omega_subset_alephNatIn 1 h)
  have hD := TransitiveModel.prod_mem hκM h1
  have hA := TransitiveModel.prod_mem hD h2
  have hDκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hκM h1 (hasInjectionIn_refl hκM)
    (hasInjectionIn_of_subset h1 h₁κ)
  have hAκ := hasInjectionIn_prod_of_bounds hκM hc hWκ hD h2 hDκ
    (hasInjectionIn_of_subset h2 fun _ h ↦ hWκ (h₂W h))
  have hP := (addOmega1Poset M κ hκM).P_mem
  refine hasInjectionIn_trans hP (smallSubsetsIn_mem hA) hκM
    (hasInjectionIn_of_subset hP fun p hp ↦ ?_)
    (hasInjectionIn_smallSubsetsIn hκM hc hWκ hpow hA hAκ)
  obtain ⟨hpM, hsub, _, hdom⟩ := (mem_addOmega1Poset_P hκM).mp hp
  refine (mem_smallSubsetsIn hA).mpr ⟨hpM, hsub,
    hasInjectionIn_trans hpM (TransitiveModel.prod_mem (dom_mem hpM) h2) aleph1In_mem
      (hasInjectionIn_of_subset hpM ?_)
      (hasInjectionIn_prod_of_bounds aleph1In_mem isCardinalIn_aleph1In (omega_subset_alephNatIn 1)
        (dom_mem hpM) h2 (hasInjectionIn_trans (dom_mem hpM) hW aleph1In_mem hdom
          (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1)))
        (hasInjectionIn_of_subset h2 (fun _ h => omega_subset_alephNatIn 1 (h₂W h))))⟩
  intro z hz
  obtain ⟨x, _, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hsub hz)
  exact ZFSet.pair_mem_prod.mpr ⟨mem_dom.mpr ⟨y, hz⟩, hy⟩


/-- A bound for the number of subsets of the old ω₁, with no GCH assumption. -/
theorem aleph2CC_powerset_aleph1_bound (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hcc : HasAleph2CC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hc : IsCardinalIn M.carrier κ)
    (hWκ : ZFSet.omega ⊆ κ) (hP : HasInjectionIn M.carrier P.P κ)
    (hpow : HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ) :
    let N := (M.extend P hG).carrier
    HasInjectionIn N (TransitiveModel.powersetIn N (aleph1In M.carrier)) κ := by
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hAnti : HasInjectionIn M.carrier (antichainsIn M.carrier P) κ := by
    refine hasInjectionIn_trans (antichainsIn_mem P) (smallSubsetsIn_mem P.P_mem) hκ
      (hasInjectionIn_of_subset (antichainsIn_mem P) ?_)
      (hasInjectionIn_smallSubsetsIn hκ hc hWκ hpow P.P_mem hP)
    intro A hA
    obtain ⟨hAM, hA'⟩ := (mem_antichainsIn P).mp hA
    exact (mem_smallSubsetsIn P.P_mem).mpr ⟨hAM, hA'.1, hcc A hAM hA'⟩
  have hNames := TransitiveModel.funsIn_mem h1 (antichainsIn_mem P)
  have hBound := hasInjectionIn_trans hNames (TransitiveModel.funsIn_mem h1 hκ) hκ
    (hasInjectionIn_funsIn_right h1 (antichainsIn_mem P) hκ hAnti) hpow
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  exact hasInjectionIn_trans (TransitiveModel.powersetIn_mem (hMN h1)) (hMN hNames) (hMN hκ)
    (ccc_powersetIn_injects_funsIn_antichains M P hG h1) (hBound.in_larger_model hMN)

/-- A cardinal equinumerous with the power set of ℵ₁ absorbs the ℵ₁ power. -/
theorem hasInjectionIn_power_aleph1_of_equinumerous {κ : ZFSet.{u}}
    (hκ : κ ∈ M) (hL : HasInjectionIn M κ (TransitiveModel.powersetIn M (aleph1In M)))
    (hU : HasInjectionIn M (TransitiveModel.powersetIn M (aleph1In M)) κ) :
    HasInjectionIn M (TransitiveModel.funsIn M (aleph1In M) κ) κ :=
  powerSet_absorbs_aleph1 aleph1In_mem isCardinalIn_aleph1In (fun _ h ↦ h) hκ hL hU

/-- Add κ subsets of ω₁. The old power at ℵ₂ stays strictly larger,
and any property W supplied by the generic construction is retained. -/
theorem exists_ctm_peak_second_from (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ Λ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hΛ : Λ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hc' : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hΩ : alephOmegaIn M.carrier ⊆ κ)
    (hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (hL : HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
    (W : CTM.{u} → Prop)
    (hw : ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G, W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  have h₁κ : aleph1In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 1 h)
  have h₂κ : aleph2In M.carrier ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 2 h)
  have hωκ : ZFSet.omega ⊆ κ := fun _ h => hΩ (alephNatIn_subset_alephOmegaIn 0 h)
  let P := addOmega1Poset M.carrier κ hκ
  have hClosed : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hκ
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hCH hκ
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hLower := addOmega1Poset_adds_kappa_subsets M hκ hG
  have hΩN : alephOmegaIn N.carrier ⊆ κ := by
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG]
    exact hΩ
  refine ⟨N, hw G hG, countablyClosed_preserves_chIn M P hClosed hG hCH, ?_,
    κ, hMN hκ, Λ, hMN hΛ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hκ hc h₂κ,
    aleph2CC_preserves_cardinals_ge_aleph2 M P hcc hG hΛ hc'
      (fun _ h => hc'.1.isTransitive _ hκΛ (h₂κ h)), hκΛ, hΩN, ?_, ?_, ?_⟩
  · exact hasInjectionIn_trans alephOmegaIn_mem (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem)
      (hasInjectionIn_of_subset alephOmegaIn_mem hΩN) hLower
  · have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
    have hd : aleph1In M.carrier ⊆ cardSuccIn M.carrier (alephOmegaIn M.carrier) :=
      fun _ hx ↦ (isOrdinal_cardSuccIn hA).isTransitive _
        (mem_cardSuccIn_of_isOrdinal hA isOrdinal_alephOmegaIn)
        (alephNatIn_subset_alephOmegaIn 1 hx)
    rw [aleph2CC_and_countablyClosed_preserves_alephOmega M P hClosed hcc hG,
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG hA
        isCardinalIn_alephOmegaIn (alephNatIn_subset_alephOmegaIn 1),
      aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hClosed hcc hG (cardSuccIn_mem hA)
        (isCardinalIn_cardSuccIn hA) hd]
    exact hasInjectionIn_trans (hMN (cardSuccIn_mem (cardSuccIn_mem hA))) (hMN hκ)
      (TransitiveModel.powersetIn_mem aleph1In_mem) (hi.in_larger_model hMN) hLower
  · refine hasInjectionIn_power_aleph1_of_equinumerous (hMN hκ) hLower ?_
    rw [countablyClosed_aleph1In_eq M P hClosed hG]
    exact aleph2CC_powerset_aleph1_bound M P hcc hG hκ hc hωκ
      (hasInjectionIn_addOmega1Poset_of_power hκ hc h₁κ hpow) hpow
  · have h₂ : aleph2In N.carrier = aleph2In M.carrier :=
      aleph2CC_and_countablyClosed_preserves_alephNat M P hClosed hcc hG 2
    rw [h₂]
    have h₂M : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
    exact hasInjectionIn_trans (hMN hΛ) (hMN (TransitiveModel.powersetIn_mem h₂M))
      (TransitiveModel.powersetIn_mem (hMN h₂M)) (hL.in_larger_model hMN)
      (hasInjectionIn_old_powerset hMN h₂M)

/-- The second extension has CH, a large power at ℵ₁, and a strictly
larger power at ℵ₂. We retain explicit bounds κ and Λ for the final forcing. -/
theorem exists_ctm_peak_second (W : CTM.{u} → Prop)
    (hw : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ κ, ∀ hκ : κ ∈ M.carrier,
      alephOmegaIn M.carrier ⊆ κ → ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G,
        W (M.extend _ hG)) :
    ∃ M : CTM.{u}, W M ∧ CHIn M.carrier ∧ Singular.OldBound M.carrier ∧
      PowerAleph1GeAlephOmegaIn M.carrier ∧
      ∃ κ ∈ M.carrier, ∃ Λ ∈ M.carrier,
      IsCardinalIn M.carrier κ ∧ IsCardinalIn M.carrier Λ ∧ κ ∈ Λ ∧
      alephOmegaIn M.carrier ⊆ κ ∧
      HasInjectionIn M.carrier
        (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier)))
        (TransitiveModel.powersetIn M.carrier (aleph1In M.carrier)) ∧
      HasInjectionIn M.carrier (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ ∧
      HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)) := by
  obtain ⟨M, hCH, ho, κ, hκ, Λ, hΛ, hc, hc', hκΛ, hΩ, hEq, hpow, hL⟩ := exists_ctm_peak_first.{u}
  have hi : HasInjectionIn M.carrier
      (cardSuccIn M.carrier (cardSuccIn M.carrier (alephOmegaIn M.carrier))) κ := by
    rw [hEq]
    exact hasInjectionIn_refl hκ
  obtain ⟨N, ⟨hwN, hoN⟩, hchN, hN⟩ := exists_ctm_peak_second_from M hCH hκ hΛ hc hc' hκΛ
    hΩ hi hpow hL (fun N ↦ W N ∧ Singular.OldBound N.carrier)
    (fun G hG ↦ ⟨hw M hCH κ hκ hΩ G hG,
      Singular.oldBound_closed M _ (addOmega1Poset_isCountablyClosed hκ) hG ho⟩)
  exact ⟨N, hwN, hchN, hoN, hN⟩

assert_standard_axioms exists_ctm_peak_second_from
assert_standard_axioms exists_ctm_peak_second

end TopologyByExample.Forcing

end

end _Consolidated_014

-- Source: TopologyByExample.Forcing.Examples.LargePowerPeakCertificate
section _Consolidated_015

/-!
# A strict power increase from ℵ₁ to a prescribed continuum

In the model built by the first two forcings, κ = 2^ℵ₁ and
κ < Λ ≤ 2^ℵ₂. Adding ℵ_(n+3) Cohen reals preserves cardinals
and gives the prescribed continuum. The same name count still
bounds 2^ℵ₁ by κ. Since ℵ₂ embeds into the reals, their power set
has size at least Λ.

For the strict comparison we use the negation of equality. This is
faithful because ℵ₁ ≤ 𝔠 always implies 2^ℵ₁ ≤ 2^𝔠.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open scoped Cardinal Ordinal

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- In the model there are at least ℵ_(ω+2) subsets of ℵ₁. -/
def PowerAleph1GeDoubleSuccIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  HasInjectionIn M (cardSuccIn M (cardSuccIn M (alephOmegaIn M)))
    (TransitiveModel.powersetIn M (aleph1In M))

/-- The sentence comparing ℵ_(ω+2) with the power set of ℵ₁. -/
def powerAleph1GeDoubleSuccSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0)
          (.ex (.and (isCardSuccF 1 0)
            (.ex (.and (isCardSuccF 1 0) (hasInjectionF 0 3))))))))))))

theorem isSentence_powerAleph1GeDoubleSuccSentence :
    powerAleph1GeDoubleSuccSentence.IsSentence := rfl

theorem satisfies_powerAleph1GeDoubleSuccSentence_iff {M : Set ZFSet.{u}}
    [TransitiveModel M] :
    Satisfies M powerAleph1GeDoubleSuccSentence ↔ PowerAleph1GeDoubleSuccIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hP := TransitiveModel.powersetIn_mem h1
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hd := cardSuccIn_mem hA
  have hk := cardSuccIn_mem hd
  unfold Satisfies powerAleph1GeDoubleSuccSentence PowerAleph1GeDoubleSuccIn
  constructor
  · rintro ⟨w, hwM, hw, a, haM, ha, P, hPM, hpow, b, hbM, hb, d, hdM, hδ, k, hkM, hκ, hinj⟩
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
    rw [realize_isCardSuccF (by simpa using hA) hdM] at hδ
    simp only [envCons_zero, envCons_succ] at hδ
    subst d
    rw [realize_isCardSuccF (by simpa using hd) hkM] at hκ
    simp only [envCons_zero, envCons_succ] at hκ
    subst k
    rw [realize_hasInjectionF hT hkM (by simpa using hP)] at hinj
    exact hinj
  · intro hinj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, h1, (realize_isCardSuccF_omega rfl h1).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP,
      (realize_isPowersetF (by simpa using h1) hP).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl,
      _, hd, (realize_isCardSuccF (by simpa using hA) hd).mpr rfl,
      _, hk, (realize_isCardSuccF (by simpa using hd) hk).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hk (by simpa using hP)).mpr hinj

theorem satisfies_powerAleph1GeDoubleSuccSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1GeDoubleSuccSentence ↔
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) := by
  rw [satisfies_powerAleph1GeDoubleSuccSentence_iff, PowerAleph1GeDoubleSuccIn,
    hasInjectionIn_univ_iff, powersetIn_univ, ZFSet.card_powerset, card_aleph1In_univ,
    cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord, cardSuccIn_univ,
    Ordinal.card_toZFSet, Cardinal.card_ord, card_alephOmegaIn_univ]

/-- The lower bound at ℵ₁ persists under ccc forcing. -/
theorem ccc_preserves_powerAleph1GeDoubleSucc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hccc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (hp : PowerAleph1GeDoubleSuccIn M.carrier) :
    PowerAleph1GeDoubleSuccIn (M.extend P hG).carrier := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  unfold PowerAleph1GeDoubleSuccIn at *
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  rw [ccc_alephOmegaIn_eq M P hccc hG, ccc_aleph1In_eq M P hccc hG,
    ccc_cardSuccIn_eq M P hccc hG hA isCardinalIn_alephOmegaIn,
    ccc_cardSuccIn_eq M P hccc hG (cardSuccIn_mem hA) (isCardinalIn_cardSuccIn hA)]
  exact hasInjectionIn_trans (hMN (cardSuccIn_mem (cardSuccIn_mem hA)))
    (hMN (TransitiveModel.powersetIn_mem aleph1In_mem))
    (TransitiveModel.powersetIn_mem (hMN aleph1In_mem)) (hp.in_larger_model hMN)
    (hasInjectionIn_old_powerset hMN aleph1In_mem)

/-- Negating equality faithfully expresses the strict comparison. -/
theorem satisfies_powerAleph1LtPowerContinuumSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{0}) (.not powerAleph1EqPowerContinuumSentence) ↔
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠 := by
  change (¬ Satisfies (Set.univ : Set ZFSet.{0}) powerAleph1EqPowerContinuumSentence) ↔ _
  rw [satisfies_powerAleph1EqPowerContinuumSentence_univ_iff]
  exact ⟨fun h => lt_of_le_of_ne
    (Cardinal.power_le_power_left two_ne_zero Cardinal.aleph_one_le_continuum) h,
    fun h => h.ne⟩

/-- Add Cohen reals to a model with the two power bounds in place.
The predicate V records further conclusions in this extension. -/
theorem exists_ctm_peak_final_from (n : ℕ) (M : CTM.{u}) (hCH : CHIn M.carrier)
    {κ Λ : ZFSet.{u}} (hκ : κ ∈ M.carrier) (hΛ : Λ ∈ M.carrier)
    (hc : IsCardinalIn M.carrier κ) (hc' : IsCardinalIn M.carrier Λ) (hκΛ : κ ∈ Λ)
    (hΩ : alephOmegaIn M.carrier ⊆ κ) (hp : PowerAleph1GeDoubleSuccIn M.carrier)
    (hpow : HasInjectionIn M.carrier
      (TransitiveModel.funsIn M.carrier (aleph1In M.carrier) κ) κ)
    (hL : HasInjectionIn M.carrier Λ (TransitiveModel.powersetIn M.carrier (aleph2In M.carrier)))
    (V : Set ZFSet.{u} → Prop)
    (hv : ∀ G, ∀ hG : IsGeneric
      (cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) (alephNatIn_mem (n + 3))) G,
        V (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧ V N.carrier := by
  have hα := alephNatIn_mem (M := M.carrier) (n + 3)
  have hαcard := isCardinalIn_alephNatIn (M := M.carrier) (n + 3)
  have hωα := omega_subset_alephNatIn (M := M.carrier) (n + 3)
  let P := cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) hα
  have hccc : HasCCC M.carrier P := cohenPoset_hasCCC hα
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hMN : M.carrier ⊆ N.carrier := subset_genericExtension P hG.one_mem
  have hEq := cohenPoset_alephNat_continuumEqAlephNat_of_ch M hCH (n + 2) hG
  refine ⟨N, (satisfies_continuumAtSentence_iff _).mpr hEq,
    satisfies_powerAleph1GeDoubleSuccSentence_iff.mpr
      (ccc_preserves_powerAleph1GeDoubleSucc M P hccc hG hp), ?_, hv G hG⟩
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  have hR := TransitiveModel.powersetIn_mem (hMN hW)
  have h2 : aleph2In M.carrier ∈ M.carrier := aleph2In_mem
  have h2α : aleph2In M.carrier ⊆ alephNatIn M.carrier (n + 3) :=
    hαcard.1.isTransitive _ (alephNatIn_mem_of_lt (m := 2) (by omega))
  have hαR : HasInjectionIn N.carrier (alephNatIn M.carrier (n + 3))
      (TransitiveModel.powersetIn N.carrier ZFSet.omega) := by
    rw [← ccc_alephNatIn_eq M P hccc hG (n + 3)]
    exact hEq.1
  have h2R := hasInjectionIn_trans (hMN h2) (hMN hα) hR
    (hasInjectionIn_of_subset (hMN h2) h2α) hαR
  have hP2 := TransitiveModel.powersetIn_mem h2
  have hQ2 := TransitiveModel.powersetIn_mem (hMN h2)
  have hQ := TransitiveModel.powersetIn_mem hR
  have hLower := hasInjectionIn_trans (hMN hΛ) (hMN hP2) hQ (hL.in_larger_model hMN)
    (hasInjectionIn_trans (hMN hP2) hQ2 hQ (hasInjectionIn_old_powerset hMN h2)
      (hasInjectionIn_powersetIn_of_hasInjectionIn (hMN h2) hR h2R))
  have hcc : HasAleph2CC M.carrier P := fun A hA hAnt =>
    hasInjectionIn_trans hA hW aleph1In_mem (hccc A hA hAnt)
      (hasInjectionIn_of_subset hW (omega_subset_alephNatIn 1))
  have hακ : alephNatIn M.carrier (n + 3) ⊆ κ :=
    fun _ h => hΩ (alephNatIn_subset_alephOmegaIn (n + 3) h)
  have hPκ := hasInjectionIn_trans P.P_mem hα hκ
    (hasInjectionIn_cohenPoset_card hα hαcard hωα) (hasInjectionIn_of_subset hα hακ)
  have hUpper := aleph2CC_powerset_aleph1_bound M P hcc hG hκ hc
    (fun _ h => hακ (hωα h)) hPκ hpow
  have h1 : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  have hQ1 := TransitiveModel.powersetIn_mem (hMN h1)
  intro he
  have hBack := (satisfies_powerAleph1EqPowerContinuumSentence_iff.mp he).2
  rw [ccc_aleph1In_eq M P hccc hG] at hBack
  exact (ccc_preserves_cardinals M P hccc hG hΛ hc').2 κ hκΛ
    (hasInjectionIn_trans (hMN hΛ) hQ (hMN hκ) hLower
      (hasInjectionIn_trans hQ hQ1 (hMN hκ) hBack hUpper))

/-- The final extension adds enough Cohen reals for the continuum to
reach ℵ_(n+3), retaining the strict power inequality. -/
theorem exists_ctm_large_power_peak_with (n : ℕ) (W : CTM.{u} → Prop)
    (V : Set ZFSet.{u} → Prop)
    (hw : ∀ (M : CTM.{u}), CHIn M.carrier → ∀ κ, ∀ hκ : κ ∈ M.carrier,
      alephOmegaIn M.carrier ⊆ κ → ∀ G, ∀ hG : IsGeneric (addOmega1Poset M.carrier κ hκ) G,
        W (M.extend _ hG))
    (hv : ∀ (M : CTM.{u}), W M → Singular.OldBound M.carrier → ∀ G, ∀ hG : IsGeneric
      (cohenPoset M.carrier (alephNatIn M.carrier (n + 3)) (alephNatIn_mem (n + 3))) G,
        V (M.extend _ hG).carrier) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) ∧ V N.carrier := by
  obtain ⟨M, hwM, hCH, ho, _, κ, hκ, Λ, hΛ, hc, hc', hκΛ, hΩ, hp, hpow, hL⟩ :=
    exists_ctm_peak_second.{u} W hw
  exact exists_ctm_peak_final_from n M hCH hκ hΛ hc hc' hκΛ hΩ hp hpow hL V (hv M hwM ho)

/-- The final extension adds enough Cohen reals for the continuum to
reach ℵ_(n+3), retaining the strict power inequality. -/
theorem exists_ctm_large_power_peak (n : ℕ) :
    ∃ N : CTM.{u}, Satisfies N.carrier (continuumAtSentence (n + 3)) ∧
      Satisfies N.carrier powerAleph1GeDoubleSuccSentence ∧
      Satisfies N.carrier (.not powerAleph1EqPowerContinuumSentence) := by
  obtain ⟨N, hc, hp, hlt, _⟩ := exists_ctm_large_power_peak_with.{u} n
    (fun _ ↦ True) (fun _ ↦ True) (by intros; trivial) (by intros; trivial)
  exact ⟨N, hc, hp, hlt⟩

/-- Faithful certificate with 𝔠 = ℵ₇ and ℵ_(ω+2) ≤ 2^ℵ₁ < 2^𝔠. -/
def largePowerPeakConsistentWithZFC :
    ConsistentWithZFC ((𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ (Order.succ (Cardinal.aleph.{0} ω)) ≤ 2 ^ (ℵ₁ : Cardinal.{0}) ∧
      (2 : Cardinal.{0}) ^ ℵ₁ < (2 : Cardinal.{0}) ^ 𝔠) where
  sentence := (continuumAtSentence 7).and
    (powerAleph1GeDoubleSuccSentence.and (.not powerAleph1EqPowerContinuumSentence))
  isSentence := rfl
  faithful := and_congr (satisfies_continuumAtSentence_univ_iff 7)
    (and_congr satisfies_powerAleph1GeDoubleSuccSentence_univ_iff
      satisfies_powerAleph1LtPowerContinuumSentence_univ_iff)
  model := exists_ctm_large_power_peak.{0} 4

assert_standard_axioms exists_ctm_peak_final_from
assert_standard_axioms largePowerPeakConsistentWithZFC

end TopologyByExample.Forcing

end

end _Consolidated_015

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBoundCcc
section _Consolidated_016

/-!
# Countable powers in a ccc extension

Each countable sequence of ordinals in the extension takes its values in
the range of an old sequence, by the countable approximation lemma.
For each old sequence there are at most continuum many functions into
its range. This gives a bound on the countable powers of cardinals
above the new continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

private theorem definable2_sequences_on_range :
    Definable2 M (fun g F ↦ F = TransitiveModel.funsIn M ZFSet.omega (ran g)) := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR : DefinablePred M (fun ρ ↦ ρ 0 = ran (ρ 1)) := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
        (∀ z ∈ ρ 0, z ∈ ran (ρ 1)) ∧ (∀ z ∈ ran (ρ 1), z ∈ ρ 0)) :=
      (PureDelta0.ball 0 (PureDelta0.mem_ran 0 2)).and
        (PureDelta0.ball_ran 1 (PureDelta0.mem 0 1))
    refine (hRaw.toDefinablePred (M := M)).of_iff fun _ _ ↦ ?_
    exact ⟨fun ⟨h, h'⟩ ↦ ZFSet.ext fun z ↦ ⟨h z, h' z⟩,
      fun h ↦ h ▸ ⟨fun _ hz ↦ hz, fun _ hz ↦ hz⟩⟩
  have hf : DefinablePred M (fun ρ ↦
      ∀ f ∈ M, f ∈ ρ 2 ↔ ZFSet.IsFunc ZFSet.omega (ρ 0) f) :=
    DefinablePred.all (((Delta0Pred.mem hNe 0 3).iff
      ((Delta0Pred.isFunc hT hNe 0 2 1).spec hW)).toDefinable)
  have hDef : DefinablePred M (fun ρ ↦ ∃ S ∈ M, S = ran (ρ 0) ∧
      ∀ f ∈ M, f ∈ ρ 1 ↔ ZFSet.IsFunc ZFSet.omega S f) := DefinablePred.ex (hR.and hf)
  refine hDef.of_iff fun ρ hρ ↦ ?_
  constructor
  · rintro ⟨_, hs, rfl, h⟩
    ext f
    rw [TransitiveModel.mem_funsIn hW hs]
    exact ⟨fun hx ↦ ⟨hT (hρ 1) hx, (h f (hT (hρ 1) hx)).mp hx⟩,
      fun ⟨hxM, hx⟩ ↦ (h f hxM).mpr hx⟩
  · intro h
    refine ⟨_, ran_mem (hρ 0), rfl, fun f hx ↦ ?_⟩
    rw [h, TransitiveModel.mem_funsIn hW (ran_mem (hρ 0))]
    exact and_iff_right hx

/-- Every new countable sequence in an old set takes values in the range
of some old countable sequence in that set. -/
theorem ccc_sequence_in_range (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ f : ZFSet.{u}} (hκ : κ ∈ M.carrier)
    (hf : f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) :
    ∃ g ∈ TransitiveModel.funsIn M.carrier ZFSet.omega κ,
      f ∈ TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega (ran g) := by
  have hMN : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ M.carrier := TransitiveModel.omega_mem
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn (hMN hW) (hMN hκ)).mp hf
  obtain ⟨F, hFM, hFn, hDom, hCount, hCover⟩ := ccc_countable_approx M P hc hG hW hκ hfM hfunc
  let S := ZFSet.sUnion (ran F)
  have hS : S ∈ M.carrier := TransitiveModel.sUnion_mem (ran_mem hFM)
  have hcount : IsCountableIn M.carrier S := hasInjectionIn_sUnion_of_indexed_countable hW
    hasInjectionIn_omega_prod_omega hFM hFn hDom (fun n hn ↦ (hCount n hn).2)
  have hsub : S ⊆ κ := by
    intro y hy
    obtain ⟨T, ht, hyt⟩ := ZFSet.mem_sUnion.mp hy
    obtain ⟨n, hn⟩ := mem_ran.mp ht
    have hnW : n ∈ ZFSet.omega := hDom ▸ mem_dom.mpr ⟨T, hn⟩
    exact (hCount n hnW).1 ((apply_eq_of_mem hFn hn).symm ▸ hyt)
  have hmem (n : ZFSet.{u}) (hn : n ∈ ZFSet.omega) : apply f n ∈ S :=
    ZFSet.mem_sUnion.mpr ⟨apply F n,
      mem_ran.mpr ⟨n, pair_apply_mem hFn (by rw [hDom]; exact hn)⟩, hCover n hn⟩
  obtain ⟨g, hg, hr⟩ := exists_funsIn_ran_eq_of_isCountableIn hS hκ hsub hcount
    (hmem _ ZFSet.omega_zero)
  refine ⟨g, hg, ?_⟩
  rw [hr]
  refine (TransitiveModel.mem_funsIn (hMN hW) (hMN hS)).mpr ⟨hfM, ⟨?_, hfunc.2⟩⟩
  intro p hp
  obtain ⟨n, hn, y, _, rfl⟩ := ZFSet.mem_prod.mp (hfunc.1 hp)
  exact ZFSet.pair_mem_prod.mpr
    ⟨hn, (apply_eq_of_mem (isFunction_of_isFunc hfunc) hp) ▸ hmem n hn⟩

private theorem sequences_on_countable {S : ZFSet.{u}} (hS : S ∈ M)
    (hc : IsCountableIn M S) :
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega S)
      (TransitiveModel.powersetIn M ZFSet.omega) := by
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hWW := TransitiveModel.prod_mem hW hW
  have hF := TransitiveModel.funsIn_mem hW hW
  have hP := TransitiveModel.powersetIn_mem hW
  refine hasInjectionIn_trans (TransitiveModel.funsIn_mem hW hS) hF hP
    (hasInjectionIn_funsIn_right hW hS hW hc) ?_
  refine hasInjectionIn_trans hF (TransitiveModel.powersetIn_mem hWW) hP
    (hasInjectionIn_of_subset hF ?_)
    (hasInjectionIn_powersetIn_of_hasInjectionIn hWW hW hasInjectionIn_omega_prod_omega)
  intro f hf
  obtain ⟨hfM, hfunc⟩ := (TransitiveModel.mem_funsIn hW hW).mp hf
  exact (TransitiveModel.mem_powersetIn hWW).mpr ⟨hfM, hfunc.1⟩

/-- An infinite cardinal bounding both the old sequences and the new continuum
bounds all new sequences in the ccc extension. -/
theorem ccc_count_sequences (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    {κ θ : ZFSet.{u}} (hκM : κ ∈ M.carrier) (hθ : θ ∈ (M.extend P hG).carrier)
    (hs : IsCardinalIn (M.extend P hG).carrier θ) (hω : ZFSet.omega ⊆ θ)
    (hR : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.powersetIn (M.extend P hG).carrier ZFSet.omega) θ)
    (ho : HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn M.carrier ZFSet.omega κ) θ) :
    HasInjectionIn (M.extend P hG).carrier
      (TransitiveModel.funsIn (M.extend P hG).carrier ZFSet.omega κ) θ := by
  let N := (M.extend P hG).carrier
  have hMN : M.carrier ⊆ N := subset_genericExtension P hG.one_mem
  have hW : ZFSet.omega.{u} ∈ N := TransitiveModel.omega_mem
  have hOld := hMN (TransitiveModel.funsIn_mem TransitiveModel.omega_mem hκM)
  have hNew := TransitiveModel.funsIn_mem hW (hMN hκM)
  obtain ⟨F, hFM, hFn, hDom, hApp⟩ := mkFuncIn_mem hOld
    (fun g hg ↦ TransitiveModel.funsIn_mem hW (ran_mem (TransitiveModel.trans hOld hg)))
    definable2_sequences_on_range
  refine hasInjectionIn_trans hNew (TransitiveModel.sUnion_mem (ran_mem hFM)) hθ
    (hasInjectionIn_of_subset hNew ?_)
    (hasInjectionIn_sUnion_of_indexed_card hθ hs hω hOld ho hFM hFn hDom ?_)
  · intro f hf
    obtain ⟨g, hg, he⟩ := ccc_sequence_in_range M P hc hG hκM hf
    refine ZFSet.mem_sUnion.mpr ⟨apply F g,
      mem_ran.mpr ⟨g, pair_apply_mem hFn (by rw [hDom]; exact hg)⟩, ?_⟩
    rw [hApp g hg]
    exact he
  · intro g hg
    rw [hApp g hg]
    have hgN := TransitiveModel.trans hOld hg
    have hfun := ((TransitiveModel.mem_funsIn TransitiveModel.omega_mem hκM).mp hg).2
    have hCount := hasInjectionIn_ran_of_func hW hgN hfun
    have hPow := TransitiveModel.powersetIn_mem hW
    exact hasInjectionIn_trans (TransitiveModel.funsIn_mem hW (ran_mem hgN)) hPow hθ
      (sequences_on_countable (ran_mem hgN) hCount) hR

/-- In a ccc extension, the old bound suffices above the new continuum. -/
theorem bound_ccc (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hc : HasCCC M.carrier P) {G : Set ZFSet.{u}} (hG : IsGeneric P G)
    (ho : OldBound M.carrier) : Bound (M.extend P hG).carrier := by
  intro κ hκ hk hω hR _
  have hκM := (isOrdinal_mem_genericExtension_iff hG hk.1).mp hκ
  have hSucc := cardSuccIn_mem hκ
  have hs := isCardinalIn_cardSuccIn hκ
  have hsub := hs.1.isTransitive _ (mem_cardSuccIn_of_isOrdinal hκ hk.1)
  exact ccc_count_sequences M P hc hG hκM hSucc hs (fun _ hz ↦ hsub (hk.1.isTransitive _ hω hz))
    (hasInjectionIn_trans (TransitiveModel.powersetIn_mem TransitiveModel.omega_mem) hκ hSucc
      hR (hasInjectionIn_of_subset hκ hsub))
    (oldBound_extension M P hG ho hκM hk hω)

assert_standard_axioms ccc_count_sequences
assert_standard_axioms bound_ccc

end TopologyByExample.Forcing.Singular

end

end _Consolidated_016

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularPredicate
section _Consolidated_017

/-!
# Internal high-splitting families on ω₁

Index the branches by the first singular cardinal. Bits are coded by
membership in a binary relation. A second relation lists the thresholds
admitted at each level, bounded by a finite number depending on the level.
The two requirements on families are small prefix sets and simultaneous
high splits on finite tuples.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- At each level the admitted thresholds are bounded. -/
def BoundedColors (H C : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, ∃ m ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C → n ∈ m

/-- The branches coded by distinct indices differ at some coordinate. -/
def Separated (A H R : ZFSet.{u}) : Prop :=
  ∀ a ∈ A, ∀ b ∈ A, (∀ i ∈ H, ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → a = b

/-- A small family lists all initial segments below each level. -/
def SmallLevels (M : Set ZFSet.{u}) (A H R : ZFSet.{u}) : Prop :=
  ∀ β ∈ H, ∃ P ∈ M, HasInjectionIn M P H ∧
    ∀ a ∈ A, ∃ s ∈ P, ∀ i ∈ β, i ∈ s ↔ ZFSet.pair a i ∈ R

/-- If there is a first split, it occurs at a level supporting the threshold N. -/
def High (H R C N a b : ZFSet.{u}) : Prop :=
  ∀ i ∈ H, (∀ j ∈ i, ZFSet.pair a j ∈ R ↔ ZFSet.pair b j ∈ R) →
    ¬ (ZFSet.pair a i ∈ R ↔ ZFSet.pair b i ∈ R) → ZFSet.pair i N ∈ C

/-- A high split in every differing position. -/
def Match (H R C N n x y : ZFSet.{u}) : Prop :=
  ∀ i ∈ n, High H R C N (apply x i) (apply y i)

/-- Families of tuples without simultaneous high splits have size at most ℵ₁. -/
def Rich (M : Set ZFSet.{u}) (A H R C : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    (∀ x ∈ S, ZFSet.IsFunc n A x) →
    (∀ x ∈ S, ∀ y ∈ S, Match H R C N n x y → x = y) →
    HasInjectionIn M S H

/-- A family of ℵ_ω branches with the required properties. -/
def ExistsFamilyIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  let A := alephOmegaIn M
  let H := aleph1In M
  ∃ R ∈ M, ∃ C ∈ M, BoundedColors H C ∧ Separated A H R ∧
    SmallLevels M A H R ∧ Rich M A H R C

end TopologyByExample.Forcing.Singular

end

end _Consolidated_017

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularAbsolute
section _Consolidated_018

/-!
# Finite tuples and Cohen conditions between transitive models

A function with finite domain and all pairs in a transitive model belongs
to that model, by adjoining one pair at a time. This keeps the finite
tuple space and the entire Cohen order fixed between forcing extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

private theorem finite_graph_ground {f : ZFSet.{u}} (hf : f ∈ N) (h : IsFunction f)
    (hfin : IsFiniteIn N (dom f)) (hpair : ∀ z ∈ f, z ∈ M) :
    f ∈ M ∧ IsFiniteIn M (dom f) := by
  obtain ⟨k, hbij⟩ := hfin
  induction k generalizing f with
  | zero =>
    have he : f = ∅ := by
      ext z
      rw [iff_false_intro (ZFSet.notMem_empty z), iff_false]
      intro hz
      obtain ⟨x, y, rfl⟩ := h.1 z hz
      obtain ⟨_, _, _, hs⟩ := hbij
      obtain ⟨a, ha, _⟩ := hs.2 x (mem_dom.mpr ⟨y, hz⟩)
      exact ZFSet.notMem_empty _ ha
    have hd : dom f = ∅ := by ext; simp [he, mem_dom]
    rw [hd, he]
    exact ⟨TransitiveModel.empty_mem M, isFiniteIn_empty⟩
  | succ k ih =>
    obtain ⟨x, hx, _⟩ := hbij.choose_spec.2.2.1.2 (zfNat k) (ZFSet.mem_insert _ _)
    have hxd := (ZFSet.pair_mem_prod.mp (hbij.choose_spec.2.2.1.1 hx)).2
    obtain ⟨y, hxy⟩ := mem_dom.mp hxd
    have hxM := TransitiveModel.trans (dom_mem (TransitiveModel.singleton_mem (hpair _ hxy)))
      (mem_dom.mpr ⟨y, ZFSet.mem_singleton.mpr rfl⟩)
    let d := dom f \ {x}
    have hdN : d ∈ N := TransitiveModel.sdiff_mem (dom_mem hf)
      (TransitiveModel.singleton_mem (TransitiveModel.trans (dom_mem hf) hxd))
    have hd : dom (restrict f d) = d := by
      rw [dom_restrict]
      ext z
      exact ZFSet.mem_inter.trans ⟨And.right, fun hz ↦ ⟨(ZFSet.mem_sdiff.mp hz).1, hz⟩⟩
    obtain ⟨hg, hfin⟩ := ih (restrict_mem hf hdN) (isFunction_restrict h)
      (fun _ hz ↦ hpair _ (mem_restrict.mp hz).1)
      (hd.symm ▸ hasBijectionIn_sdiff_singleton (dom_mem hf) hxd hbij)
    have he : f = insert (ZFSet.pair x y) (restrict f d) := by
      ext z
      rw [ZFSet.mem_insert_iff]
      constructor
      · intro hz
        obtain ⟨a, b, rfl⟩ := h.1 _ hz
        by_cases ha : a = x
        · subst a
          exact Or.inl (by rw [h.2 _ _ _ hz hxy])
        · exact Or.inr (pair_mem_restrict.mpr ⟨hz, ZFSet.mem_sdiff.mpr
            ⟨mem_dom.mpr ⟨b, hz⟩, fun hx ↦ ha (ZFSet.mem_singleton.mp hx)⟩⟩)
      · rintro (rfl | hz)
        · exact hxy
        · exact (mem_restrict.mp hz).1
    have he' : dom f = insert x (dom (restrict f d)) := by
      rw [hd]
      ext z
      rw [ZFSet.mem_insert_iff, ZFSet.mem_sdiff, ZFSet.mem_singleton]
      by_cases hz : z = x
      · subst z
        simp [hxd]
      · simp [hz]
    exact ⟨he.symm ▸ TransitiveModel.insert_mem (hpair _ hxy) hg,
      he'.symm ▸ isFiniteIn_insert hxM (dom_mem hg) hfin⟩

theorem tuple_ground {n A x : ZFSet.{u}} (hn : n ∈ ZFSet.omega) (hA : A ∈ M)
    (hx : x ∈ N) (h : ZFSet.IsFunc n A x) : x ∈ M := by
  have hnM : n ∈ M := TransitiveModel.trans TransitiveModel.omega_mem hn
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  exact (finite_graph_ground hx (isFunction_of_isFunc h)
    (by rw [dom_eq_of_isFunc h]; exact ⟨k, hasBijectionIn_refl
      (TransitiveModel.trans TransitiveModel.omega_mem hn)⟩)
    (fun _ hz ↦ TransitiveModel.trans (TransitiveModel.prod_mem hnM hA) (h.1 hz))).1

theorem cohen_absolute (hMN : M ⊆ N) {κ : ZFSet.{u}} (hκ : κ ∈ M) :
    (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P ∧
    (cohenPoset N κ (hMN hκ)).le = (cohenPoset M κ hκ).le := by
  have he : (cohenPoset N κ (hMN hκ)).P = (cohenPoset M κ hκ).P := by
    ext p
    rw [mem_cohenPoset_P, mem_cohenPoset_P]
    constructor
    · rintro ⟨hp, hs, h, hf⟩
      have hD : ZFSet.prod (ZFSet.prod κ ZFSet.omega) (zfNat 2) ∈ M :=
        TransitiveModel.prod_mem (TransitiveModel.prod_mem hκ TransitiveModel.omega_mem)
          (TransitiveModel.trans TransitiveModel.omega_mem (zfNat_mem_omega 2))
      obtain ⟨hpm, hfm⟩ := finite_graph_ground hp h hf
        (fun _ hz ↦ TransitiveModel.trans hD (hs hz))
      exact ⟨hpm, hs, h, hfm⟩
    · rintro ⟨hp, hs, h, k, f, hf, hb⟩
      exact ⟨hMN hp, hs, h, k, f, hMN hf, hb⟩
  refine ⟨he, ?_⟩
  have he' : finPartialFunsIn N (ZFSet.prod κ ZFSet.omega) (zfNat 2) =
    finPartialFunsIn M (ZFSet.prod κ ZFSet.omega) (zfNat 2) := he
  ext z
  simp only [cohenPoset, ZFSet.mem_sep, he']

end TopologyByExample.Forcing.Singular

end

end _Consolidated_018

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridgeRows
section _Consolidated_019

/-!
# Coding branches of height ω₁ by binary relations

The branch labels are indexed by the elements of the initial ordinal of
ℵ_ω. Membership in a relation records the binary value at each level.
Distinct rows correspond to distinct branches. We identify the levels
in order, so a first splitting coordinate is the same in both descriptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

/-- The ordinal indexing the branches. -/
abbrev A := alephOmegaIn (Set.univ : Set ZFSet.{0})

/-- The ordinal indexing the levels. -/
abbrev H := aleph1In (Set.univ : Set ZFSet.{0})

/-- Identify the levels with the members of ω₁, in order. -/
def level : I ≃o H :=
  toZFSetOrderIsoOfEq (o := (aleph 1).ord) (by rw [H, ord_aleph, aleph1In_univ])

theorem level_mem {i j : I} : (level i).val ∈ (level j).val ↔ i < j := by
  rw [level, coe_toZFSetOrderIsoOfEq, coe_toZFSetOrderIsoOfEq, toZFSetOrderIso_mem_iff]

theorem exists_level {x : ZFSet.{0}} (hx : x ∈ H) : ∃ i : I, (level i).val = x := by
  obtain ⟨i, hi⟩ := level.surjective ⟨x, hx⟩
  exact ⟨i, congrArg Subtype.val hi⟩

theorem level_injective : Injective fun i ↦ (level i).val :=
  Subtype.val_injective.comp level.injective

theorem level_above (i : I) : ∃ j : I, i < j := by
  by_contra! h
  have hs : (Set.Iic i : Set I) = Set.univ := Set.eq_univ_of_forall h
  have hl := Cardinal.mk_Iic_lt i (by rw [mk_ord_toType, Ordinal.type_toType])
    ((aleph0_le_aleph _).trans_eq (mk_ord_toType _).symm)
  rw [hs, mk_univ] at hl
  exact lt_irrefl _ hl

theorem mk_le_card {X : Type} {Y : ZFSet.{0}} {g : X → Y} (h : Injective g) :
    #X ≤ Y.card := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_le_mk {X : Type} {Y : ZFSet.{0}} {g : Y → X} (h : Injective g) :
    Y.card ≤ #X := by
  have h' := lift_mk_le'.mpr ⟨⟨g, h⟩⟩
  simpa only [ZFSet.cardinalMk_coe_sort, lift_lift, lift_le] using h'

theorem card_range_le {X : Type} (g : X → ZFSet.{0}) : (ZFSet.range g).card ≤ #X := by
  simpa only [lift_id] using ZFSet.lift_card_range_le (f := g)

theorem mk_le_card_range {X : Type} {g : X → ZFSet.{0}} (hg : Injective g) :
    #X ≤ (ZFSet.range g).card :=
  mk_le_card (g := fun x ↦ ⟨g x, ZFSet.mem_range.mpr ⟨x, rfl⟩⟩)
    fun _ _ h ↦ hg (congrArg Subtype.val h)

theorem enum {X : Type} (hX : #X = aleph Ordinal.omega0) : Nonempty (X ≃ A) := by
  apply lift_mk_eq'.mp
  rw [ZFSet.cardinalMk_coe_sort, card_alephOmegaIn_univ, hX, lift_lift]

/-- A relation stores the bits of a set of branches in its rows. -/
structure Rows (B : Set Branch) (R : ZFSet.{0}) where
  /-- Identify each branch with its index. -/
  index : B ≃ A
  /-- The meaning of each pair in the relation. -/
  bit : ∀ b : B, ∀ i : I, ZFSet.pair (index b).val (level i).val ∈ R ↔ b.val i = true

variable {B : Set Branch} {R : ZFSet.{0}}

theorem Rows.same_bit (r : Rows B R) (a b : B) (i : I) :
    (ZFSet.pair (r.index a).val (level i).val ∈ R ↔
      ZFSet.pair (r.index b).val (level i).val ∈ R) ↔ a.val i = b.val i := by
  rw [r.bit, r.bit, ← Bool.eq_iff_iff]

theorem Rows.separated (r : Rows B R) : Separated A H R := by
  intro a ha b hb he
  obtain ⟨x, hx⟩ := r.index.surjective ⟨a, ha⟩
  obtain ⟨y, hy⟩ := r.index.surjective ⟨b, hb⟩
  have h : x = y := by
    refine Subtype.ext (funext fun i ↦ (r.same_bit x y i).mp ?_)
    rw [hx, hy]
    exact he _ (level i).property
  exact congrArg Subtype.val (hx.symm.trans ((congrArg r.index h).trans hy))

theorem of_separated (h : Separated A H R) :
    ∃ B : Set Branch, #B = aleph Ordinal.omega0 ∧ Nonempty (Rows B R) := by
  classical
  let X := (aleph.{0} Ordinal.omega0).ord.ToType
  obtain ⟨e⟩ := enum (mk_ord_toType (aleph.{0} Ordinal.omega0))
  let bits (x : X) (i : I) := decide (ZFSet.pair (e x).val (level i).val ∈ R)
  have hi : Injective bits := by
    intro x y he
    apply e.injective
    refine Subtype.ext (h _ (e x).property _ (e y).property ?_)
    intro z hz
    obtain ⟨i, rfl⟩ := exists_level hz
    simpa [bits] using (Bool.eq_iff_iff.mp (congrFun he i))
  let d := Equiv.ofInjective bits hi
  refine ⟨Set.range bits, (mk_range_eq _ hi).trans (mk_ord_toType _),
    ⟨⟨d.symm.trans e, fun b i ↦ ?_⟩⟩⟩
  obtain ⟨x, rfl⟩ := d.surjective b
  rw [Equiv.trans_apply, Equiv.symm_apply_apply]
  exact (decide_eq_true_iff).symm

theorem to_rows (hB : #B = aleph Ordinal.omega0) : ∃ R, Nonempty (Rows B R) := by
  obtain ⟨e⟩ := enum hB
  let D := {p : B × I // p.1.val p.2 = true}
  let g (p : D) := ZFSet.pair (e p.val.1).val (level p.val.2).val
  refine ⟨ZFSet.range g, ⟨⟨e, fun b i ↦ ⟨fun h ↦ ?_,
    fun h ↦ ZFSet.mem_range.mpr ⟨⟨(b, i), h⟩, rfl⟩⟩⟩⟩⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp h
  obtain ⟨hb, hi⟩ := ZFSet.pair_inj.mp hp
  rw [← e.injective (Subtype.ext hb), ← level_injective hi]
  exact p.property

assert_standard_axioms of_separated
assert_standard_axioms to_rows

end TopologyByExample.Forcing.Singular.Bridge

end

end _Consolidated_019

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridgeLevels
section _Consolidated_020

/-!
# Prefix listings and the colors of first splits

The internal listing strictly below a level also bounds the number of
prefixes through any earlier level. Conversely the actual prefixes through a
level already provide all the required codes below it. For colors one can
use any finite bound on the internally admitted thresholds. Going back,
admit precisely the thresholds at most the chosen color.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular.Bridge

variable {B : Set Branch} {R C : ZFSet.{0}}

/-- The actual prefixes through a fixed level. -/
abbrev Prefix (B : Set Branch) (i : I) :=
  Set.range (fun b : B ↦ fun j : Set.Iic i ↦ b.val j.val)

theorem Rows.prefixes (r : Rows B R) (h : SmallLevels Set.univ A H R) (i : I) :
    #(Prefix B i) ≤ aleph 1 := by
  obtain ⟨t, ht⟩ := level_above i
  obtain ⟨P, _, hp, hs⟩ := h _ (level t).property
  have hcard : P.card ≤ aleph 1 :=
    (hasInjectionIn_univ_iff.mp hp).trans_eq card_aleph1In_univ
  have code (p : Prefix B i) : ∃ s : P, ∀ j : Set.Iic i,
      (level j.val).val ∈ s.val ↔ p.val j = true := by
    obtain ⟨b, hb⟩ := p.property
    obtain ⟨s, hsP, he⟩ := hs _ (r.index b).property
    refine ⟨⟨s, hsP⟩, fun j ↦ ?_⟩
    have hj : j.val < t := j.property.trans_lt ht
    rw [← hb]
    exact (he _ (level_mem.mpr hj)).trans (r.bit b j.val)
  choose g hg using code
  have hi : Injective g := by
    intro p q he
    refine Subtype.ext (funext fun j ↦ Bool.eq_iff_iff.mpr ?_)
    rw [← hg p j, ← hg q j, he]
  exact (mk_le_card hi).trans hcard

theorem Rows.smallLevels (r : Rows B R) (h : ∀ i, #(Prefix B i) ≤ aleph 1) :
    SmallLevels Set.univ A H R := by
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  let g (p : Prefix B i) := ZFSet.range
    (fun j : {j : Set.Iic i // p.val j = true} ↦ (level j.val.val).val)
  refine ⟨ZFSet.range g, Set.mem_univ _, hasInjectionIn_univ_iff.mpr
    (((card_range_le g).trans (h i)).trans_eq card_aleph1In_univ.symm), fun a ha ↦ ?_⟩
  obtain ⟨b, hb⟩ := r.index.surjective ⟨a, ha⟩
  let p : Prefix B i := ⟨_, Set.mem_range_self b⟩
  refine ⟨g p, ZFSet.mem_range.mpr ⟨p, rfl⟩, fun j hj ↦ ?_⟩
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  have he : (r.index b).val = a := congrArg Subtype.val hb
  dsimp only [g]
  rw [← he, r.bit, ZFSet.mem_range]
  constructor
  · rintro ⟨l, hl⟩
    rw [← level_injective hl]
    exact l.property
  · exact fun hk ↦ ⟨⟨⟨k, (level_mem.mp hj).le⟩, hk⟩, rfl⟩

theorem of_boundedColors (h : BoundedColors H C) :
    ∃ c : I → ℕ, ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i := by
  have hb (i : I) : ∃ m : ℕ, ∀ n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ m := by
    obtain ⟨m, hm, hs⟩ := h _ (level i).property
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hm
    exact ⟨k, fun n hn ↦ (zfNat_mem_iff.mp (hs _ (zfNat_mem_omega n) hn)).le⟩
  exact Classical.skolem.mp hb

theorem to_boundedColors (c : I → ℕ) :
    ∃ C : ZFSet.{0}, BoundedColors H C ∧
      ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C := by
  let D := {p : I × ℕ // p.2 ≤ c p.1}
  let g (p : D) := ZFSet.pair (level p.val.1).val (zfNat p.val.2)
  refine ⟨ZFSet.range g, ?_, fun i n h ↦ ZFSet.mem_range.mpr ⟨⟨(i, n), h⟩, rfl⟩⟩
  intro t ht
  obtain ⟨i, rfl⟩ := exists_level ht
  refine ⟨zfNat (c i + 1), zfNat_mem_omega _, fun n _ hn ↦ ?_⟩
  obtain ⟨p, hp⟩ := ZFSet.mem_range.mp hn
  obtain ⟨hi, he⟩ := ZFSet.pair_inj.mp hp
  rw [← he, ← level_injective hi]
  exact zfNat_mem_iff.mpr (Nat.lt_succ_of_le p.property)

theorem Rows.of_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    {n : ℕ} {x y : B} (h : High H R C (zfNat n) (r.index x).val (r.index y).val) :
    SingularTests.High c n x.val y.val := by
  intro i he hd
  refine hc i n (h _ (level i).property (fun j hj ↦ ?_) (fun h ↦ hd ((r.same_bit x y i).mp h)))
  obtain ⟨k, rfl⟩ := exists_level (isOrdinal_aleph1In.isTransitive.mem_trans hj
    (level i).property)
  exact (r.same_bit x y k).mpr (he k (level_mem.mp hj))

theorem Rows.to_high (r : Rows B R) {c : I → ℕ}
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    {n : ℕ} {x y : B} (h : SingularTests.High c n x.val y.val) :
    High H R C (zfNat n) (r.index x).val (r.index y).val := by
  intro t ht he hd
  obtain ⟨i, rfl⟩ := exists_level ht
  exact hc i n (h i (fun j hj ↦ (r.same_bit x y j).mp (he _ (level_mem.mpr hj)))
    (fun h ↦ hd ((r.same_bit x y i).mpr h)))

assert_standard_axioms Rows.prefixes
assert_standard_axioms Rows.smallLevels

end TopologyByExample.Forcing.Singular.Bridge

end

end _Consolidated_020

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBridge
section _Consolidated_021

/-!
# High-splitting families in the ambient universe

A tuple of branches on a finite index set can be represented by a graph
on a finite ordinal, using the ordinal indices of the branches. A family
with no pair exhibiting simultaneous high splits then gives a family of
the same size with that property in the other representation. This gives
the equivalence of the internal and external existence statements.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Cardinal Function TopologyByExample.Cardinals
open TopologyByExample.Cardinals.SingularTests (I Branch)

namespace TopologyByExample.Forcing.Singular

namespace Bridge

/-- Identify a finite type of positions with the members of its finite ordinal. -/
def positions (n : ℕ) : Fin n ≃ zfNat.{0} n :=
  Equiv.ofBijective (fun i ↦ ⟨zfNat i.val, zfNat_mem_iff.mpr i.isLt⟩) (by
    refine ⟨fun _ _ h ↦ Fin.ext (zfNat_injective (congrArg Subtype.val h)), ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive.mem_trans hx (zfNat_mem_omega n))
    exact ⟨⟨k, zfNat_mem_iff.mp hx⟩, rfl⟩)

variable {B : Set Branch} {R C : ZFSet.{0}} {c : I → ℕ}

theorem Rows.of_rich (r : Rows B R)
    (hc : ∀ i n, ZFSet.pair (level i).val (zfNat n) ∈ C → n ≤ c i)
    (h : Rich Set.univ A H R C) {J : Type} [Finite J] (E : Set (J → B))
    (he : aleph 1 < #E) (N : ℕ) :
    ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c N (x j).val (y j).val := by
  let k := Nat.card J
  let e := (Finite.equivFin J).trans (positions k)
  let g (x : E) := funGraph (zfNat k) (fun i ↦ (r.index (x.val (e.symm i))).val)
  have hval (x : E) (j : J) : apply (g x) (e j).val = (r.index (x.val j)).val := by
    dsimp only [g]
    rw [apply_funGraph _ (e j).property, Subtype.coe_eta, Equiv.symm_apply_apply]
  have hinj : Injective g := by
    intro x y heq
    refine Subtype.ext (funext fun j ↦ r.index.injective (Subtype.ext ?_))
    rw [← hval x j, ← hval y j, heq]
  by_contra hb
  have hs : HasInjectionIn Set.univ (ZFSet.range g) H := by
    apply h _ (zfNat_mem_omega k) _ (zfNat_mem_omega N) _ (Set.mem_univ _)
    · intro x hx
      obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
      exact isFunc_funGraph fun i ↦ (r.index (a.val (e.symm i))).property
    intro x hx y hy hm
    obtain ⟨a, rfl⟩ := ZFSet.mem_range.mp hx
    obtain ⟨b, rfl⟩ := ZFSet.mem_range.mp hy
    by_contra hn
    refine hb ⟨a.val, a.property, b.val, b.property,
      fun h ↦ hn (congrArg g (Subtype.ext h)), fun j ↦ r.of_high hc ?_⟩
    rw [← hval a j, ← hval b j]
    exact hm _ (e j).property
  exact he.not_ge ((mk_le_card_range hinj).trans
    ((hasInjectionIn_univ_iff.mp hs).trans_eq card_aleph1In_univ))

theorem Rows.to_rich (r : Rows B R)
    (hc : ∀ i n, n ≤ c i → ZFSet.pair (level i).val (zfNat n) ∈ C)
    (h : ∀ {J : Type} [Finite J] (E : Set (J → B)), aleph 1 < #E → ∀ n : ℕ,
      ∃ x ∈ E, ∃ y ∈ E, x ≠ y ∧ ∀ j, SingularTests.High c n (x j).val (y j).val) :
    Rich Set.univ A H R C := by
  intro n hn N hN S _ hS hm
  obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hN
  let e := positions k
  let g (x : S) (j : Fin k) := r.index.symm
    ⟨_, apply_mem_codomain (hS _ x.property) (e j).property⟩
  have hval (x : S) (j : Fin k) : (r.index (g x j)).val = apply x.val (e j).val := by
    dsimp only [g]
    rw [Equiv.apply_symm_apply]
  have heq (x y : S)
      (hp : ∀ j, SingularTests.High c m (g x j).val (g y j).val) : x = y := by
    refine Subtype.ext (hm _ x.property _ y.property (fun i hi ↦ ?_))
    obtain ⟨j, hj⟩ := e.surjective ⟨i, hi⟩
    have hji : (e j).val = i := congrArg Subtype.val hj
    rw [← hji, ← hval, ← hval]
    exact r.to_high hc (hp j)
  have hinj : Injective g := by
    intro x y he
    apply heq
    rw [he]
    exact fun _ _ _ h ↦ (h rfl).elim
  have hb : #(Set.range g) ≤ aleph 1 := by
    by_contra! hlt
    obtain ⟨_, ⟨x, rfl⟩, _, ⟨y, rfl⟩, hne, hp⟩ := h _ hlt m
    exact hne (congrArg g (heq x y hp))
  have hi : S.card ≤ #(Set.range g) :=
    card_le_mk (g := fun x : S ↦ ⟨g x, Set.mem_range_self x⟩)
      fun _ _ h ↦ hinj (congrArg Subtype.val h)
  exact hasInjectionIn_univ_iff.mpr ((hi.trans hb).trans_eq card_aleph1In_univ.symm)

end Bridge

open Bridge

/-- The internal predicate in the universe expresses exactly the external
existence of a family of ℵ_ω branches. -/
theorem existsFamilyIn_univ_iff :
    ExistsFamilyIn (Set.univ : Set ZFSet.{0}) ↔
      Nonempty (SingularTests.Family (aleph.{0} Ordinal.omega0)) := by
  constructor
  · rintro ⟨R, _, C, _, hc, hs, hp, hr⟩
    obtain ⟨B, hb, ⟨r⟩⟩ := of_separated hs
    obtain ⟨c, h⟩ := of_boundedColors hc
    exact ⟨⟨c, B, hb, r.prefixes hp, r.of_rich h hr⟩⟩
  · rintro ⟨f⟩
    obtain ⟨R, ⟨r⟩⟩ := to_rows f.mk_B
    obtain ⟨C, hc, h⟩ := to_boundedColors f.color
    exact ⟨R, Set.mem_univ _, C, Set.mem_univ _, hc, r.separated,
      r.smallLevels f.prefixes, r.to_rich h f.rich⟩

assert_standard_axioms existsFamilyIn_univ_iff

end TopologyByExample.Forcing.Singular

end

end _Consolidated_021

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularColors
section _Consolidated_022

/-!
# A cofinal set of levels for each natural number in a transitive model

Pair a countable ordinal and a natural number into a countable ordinal.
The second coordinate gives a partial colouring. Every colour occurs
cofinally, since each column has uncountable size in the model.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

private theorem column {M : Set ZFSet.{u}} [TransitiveModel M]
    {A n : ZFSet.{u}} (hA : A ∈ M) (hn : n ∈ M) :
    HasInjectionIn M A (ZFSet.prod A {n}) := by
  let B := ZFSet.prod A {n}
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  have hS := TransitiveModel.singleton_mem hn
  have hB := TransitiveModel.prod_mem hA hS
  let g := ZFSet.sep (fun z ↦ ∃ x ∈ A, ∃ y ∈ B, z = ZFSet.pair x y ∧
    ∃ b ∈ ({n} : ZFSet), y = ZFSet.pair x b) (ZFSet.prod A B)
  have hg : g ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ (TransitiveModel.prod_mem hA hB)
    exact DefinablePred.bex_const hT hA (DefinablePred.bex_const hT hB
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hS (Delta0Pred.isPair hT hN 2 0 1).toDefinable)))
  have he {x y : ZFSet.{u}} (h : ZFSet.pair x y ∈ g) : y = ZFSet.pair x n := by
    obtain ⟨_, _, _, _, _, he, b, hb, h'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rwa [ZFSet.mem_singleton.mp hb] at h'
  refine ⟨g, hg, ⟨fun _ h ↦ (ZFSet.mem_sep.mp h).1, ?_⟩, ?_⟩
  · intro x hx
    have h : ZFSet.pair x n ∈ B := ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.mem_singleton.mpr rfl⟩
    exact ⟨_, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, h⟩, x, hx,
      _, h, rfl, n, ZFSet.mem_singleton.mpr rfl, rfl⟩, fun _ h ↦ he h⟩
  exact fun _ _ _ _ _ _ h k ↦ (ZFSet.pair_inj.mp ((he h).symm.trans (he k))).1

/-- Every threshold is admitted at arbitrarily large countable ordinals. -/
theorem exists_colors (M : Set ZFSet.{u}) [TransitiveModel M] :
    ∃ C ∈ M, BoundedColors (aleph1In M) C ∧ ∀ N ∈ ZFSet.omega, ∀ β ∈ aleph1In M,
      ∃ γ ∈ aleph1In M, β ∈ γ ∧ ZFSet.pair γ N ∈ C := by
  let H := aleph1In M
  let D := ZFSet.prod H ZFSet.omega
  have hH : H ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hD : D ∈ M := TransitiveModel.prod_mem hH hW
  have hT := TransitiveModel.trans (M := M)
  have hN := TransitiveModel.nonempty (M := M)
  obtain ⟨f, hfM, hf⟩ := hasInjectionIn_infinite_ord_prod_omega hH isOrdinal_aleph1In
    omega_subset_aleph1In
  let C := ZFSet.sep (fun z ↦ ∃ i ∈ H, ∃ n ∈ ZFSet.omega, z = ZFSet.pair i n ∧
    ∃ x ∈ H, ∃ p ∈ D, p = ZFSet.pair x n ∧ ∃ w ∈ f, w = ZFSet.pair p i) D
  have hc : C ∈ M := by
    refine TransitiveModel.sep_mem_of_definable ?_ hD
    exact DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hW
      ((Delta0Pred.isPair hT hN 1 0 2).toDefinable.and
        (DefinablePred.bex_const hT hH (DefinablePred.bex_const hT hD
          ((Delta0Pred.isPair hT hN 1 2 0).toDefinable.and
            (DefinablePred.bex_const hT hfM (Delta0Pred.isPair hT hN 1 4 0).toDefinable))))))
  have unpack {i n} (h : ZFSet.pair i n ∈ C) :
      ∃ x, ZFSet.pair x n ∈ D ∧ ZFSet.pair (ZFSet.pair x n) i ∈ f := by
    obtain ⟨_, _, _, _, _, e, x, _, p, hp, rfl, w, hw, rfl⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp e
    exact ⟨x, hp, hw⟩
  refine ⟨C, hc, ?_, ?_⟩
  · intro i hi
    by_cases h : ∃ n ∈ ZFSet.omega, ZFSet.pair i n ∈ C
    · obtain ⟨n, hn, h⟩ := h
      obtain ⟨x, hx, hfx⟩ := unpack h
      refine ⟨insert n n, ZFSet.omega_succ hn, ?_⟩
      intro m _ hm
      obtain ⟨y, hy, hfy⟩ := unpack hm
      exact ZFSet.mem_insert_iff.mpr (Or.inl (ZFSet.pair_inj.mp
        (hf.2 _ hy _ hx i hi hfy hfx)).2)
    exact ⟨_, zfNat_mem_omega 0, fun n hn h' ↦ (h ⟨n, hn, h'⟩).elim⟩
  intro n hn β hβ
  have hnM := hT hW hn
  have hbM := hT hH hβ
  have hs := TransitiveModel.prod_mem hH (TransitiveModel.singleton_mem hnM)
  have hb := TransitiveModel.insert_mem hbM hbM
  by_contra h
  apply not_isCountableIn_aleph1In (M := M)
  refine isCountableIn_of_hasInjectionIn hH hb
    (hasInjectionIn_trans hH hs hb (column hH hnM) ?_)
    (isCountableIn_insert hbM hbM (isCountableIn_of_mem_aleph1In hβ))
  refine hasInjectionIn_of_isInjection_restrict hfM hf hs ?_ hb ?_ ?_
  · intro z hz
    obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
    rw [ZFSet.mem_singleton.mp hn']
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  · intro z hz
    exact (ZFSet.mem_insert_iff.mp hz).elim (fun he ↦ he.symm ▸ hβ)
      (fun hz ↦ isOrdinal_aleph1In.subset_of_mem hβ hz)
  intro z hz
  obtain ⟨x, hx, n', hn', rfl⟩ := ZFSet.mem_prod.mp hz
  rw [ZFSet.mem_singleton.mp hn']
  have hx' : ZFSet.pair x n ∈ D := ZFSet.pair_mem_prod.mpr ⟨hx, hn⟩
  obtain ⟨γ, hγ, -⟩ := hf.1.2 _ hx'
  have hg := (ZFSet.pair_mem_prod.mp (hf.1.1 hγ)).2
  refine ⟨γ, ZFSet.mem_insert_iff.mpr ?_, hγ⟩
  refine ((isOrdinal_aleph1In.mem hg).subset_iff_eq_or_mem (isOrdinal_aleph1In.mem hβ)).mp ?_
  apply ((isOrdinal_aleph1In.mem hβ).notMem_iff_subset (isOrdinal_aleph1In.mem hg)).mp
  exact fun hlt ↦ h ⟨γ, hg, hlt, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hg, hn⟩,
    γ, hg, n, hn, rfl, x, hx, _, hx', rfl, _, hγ, rfl⟩⟩

assert_standard_axioms exists_colors

end TopologyByExample.Forcing.Singular

end

end _Consolidated_022

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularLevels
section _Consolidated_023

/-!
# Distinct generic branches with small levels

Under CH the power set of each countable ordinal provides the required
prefix listing. For separation, take a level unused anywhere in a given
condition and give the two labels different values there. The unused
level exists since taking two unions of a countable set of ordered pairs
still gives a countable set containing all their coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- CH bounds all levels of the tree determined by a relation. -/
theorem smallLevels_of_ch (hch : CHIn M) {A R : ZFSet.{u}} (ha : A ∈ M) (hr : R ∈ M) :
    SmallLevels M A (aleph1In M) R := by
  intro β hβ
  have ht := TransitiveModel.trans (M := M)
  have hβM := ht aleph1In_mem hβ
  have hw := TransitiveModel.omega_mem (M := M)
  have hp := TransitiveModel.powersetIn_mem hβM
  have hi := hasInjectionIn_powersetIn_of_hasInjectionIn hβM hw
    (isCountableIn_of_mem_aleph1In hβ)
  refine ⟨_, hp, hasInjectionIn_trans hp (TransitiveModel.powersetIn_mem hw)
    aleph1In_mem hi hch, fun a h ↦ ?_⟩
  have hd : Definable1 M (fun i ↦ ZFSet.pair a i ∈ R) :=
    ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty hr 0 1).spec (ht ha h)).toDefinable
  exact ⟨ZFSet.sep _ β, (TransitiveModel.mem_powersetIn hβM).mpr
    ⟨TransitiveModel.sep_mem_of_definable hd hβM, ZFSet.sep_subset⟩,
    fun _ hi ↦ ⟨fun hs ↦ (ZFSet.mem_sep.mp hs).2, fun h ↦ ZFSet.mem_sep.mpr ⟨hi, h⟩⟩⟩

private theorem fresh_level {A p : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) :
    ∃ i ∈ aleph1In M, ∀ a : ZFSet.{u}, ZFSet.pair a i ∉ dom p := by
  obtain ⟨hpM, hs, _, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hm := dom_mem hpM
  have split (z) (hz : z ∈ dom p) :
      ∃ a ∈ A, ∃ i ∈ aleph1In M, z = ZFSet.pair a i := by
    obtain ⟨v, hv⟩ := mem_dom.mp hz
    exact ZFSet.mem_prod.mp (ZFSet.pair_mem_prod.mp (hs hv)).1
  have hu := TransitiveModel.sUnion_mem hm
  have huc : IsCountableIn M (ZFSet.sUnion (dom p)) := by
    refine isCountableIn_sUnion_of_isCountableIn hm hc (fun z hz ↦ ?_)
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    exact isCountableIn_upair (TransitiveModel.singleton_mem (ht ha hA))
      (TransitiveModel.upair_mem (ht ha hA) (ht aleph1In_mem hi))
  have hc' : IsCountableIn M (ZFSet.sUnion (ZFSet.sUnion (dom p))) := by
    refine isCountableIn_sUnion_of_isCountableIn hu huc (fun u hu ↦ ?_)
    obtain ⟨z, hz, huz⟩ := ZFSet.mem_sUnion.mp hu
    obtain ⟨a, hA, i, hi, rfl⟩ := split z hz
    rcases ZFSet.mem_pair.mp huz with rfl | rfl
    · exact isCountableIn_singleton (ht ha hA)
    · exact isCountableIn_upair (ht ha hA) (ht aleph1In_mem hi)
  by_contra! h
  refine not_isCountableIn_aleph1In (isCountableIn_of_subset aleph1In_mem
    (TransitiveModel.sUnion_mem hu) ?_ hc')
  intro i hi
  obtain ⟨a, h⟩ := h i hi
  exact snd_mem_sUnion_sUnion h

/-- Assign a bit at one fresh coordinate of a condition. -/
theorem insert_bit {A p z b : ZFSet.{u}} (ha : A ∈ M)
    (hp : p ∈ (addOmega1Poset M A ha).P) (hz : z ∈ ZFSet.prod A (aleph1In M))
    (hf : z ∉ dom p) (hb : b ∈ zfNat 2) :
    insert (ZFSet.pair z b) p ∈ (addOmega1Poset M A ha).P := by
  obtain ⟨hpM, hs, hn, hc⟩ := (mem_addOmega1Poset_P ha).mp hp
  have ht := TransitiveModel.trans (M := M)
  have hzm := ht (TransitiveModel.prod_mem ha aleph1In_mem) hz
  have hbm := ht (ht TransitiveModel.omega_mem (zfNat_mem_omega 2)) hb
  refine (mem_addOmega1Poset_P ha).mpr
    ⟨TransitiveModel.insert_mem (TransitiveModel.pair_mem hzm hbm) hpM,
      fun u hu ↦ ?_, ⟨fun u hu ↦ ?_, fun x y y' h h' ↦ ?_⟩, ?_⟩
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ZFSet.pair_mem_prod.mpr ⟨hz, hb⟩
    exact hs h
  · rcases ZFSet.mem_insert_iff.mp hu with rfl | h
    · exact ⟨_, _, rfl⟩
    exact hn.1 _ h
  · rcases ZFSet.mem_insert_iff.mp h with h | h <;>
      rcases ZFSet.mem_insert_iff.mp h' with h' | h'
    · exact (ZFSet.pair_inj.mp (h.trans h'.symm)).2
    · exact (hf ((ZFSet.pair_inj.mp h).1 ▸ mem_dom.mpr ⟨_, h'⟩)).elim
    · exact (hf ((ZFSet.pair_inj.mp h').1 ▸ mem_dom.mpr ⟨_, h⟩)).elim
    exact hn.2 _ _ _ h h'
  · have he : dom (insert (ZFSet.pair z b) p) = insert z (dom p) := by
      ext x
      simp only [mem_dom, ZFSet.mem_insert_iff, ZFSet.pair_inj, exists_or]
      simp
    rw [he]
    exact isCountableIn_insert hzm (dom_mem hpM) hc

private theorem bit_definable {a : ZFSet.{u}} (ha : a ∈ M) (n : ℕ) :
    Definable2 M (fun i p ↦ ZFSet.pair (ZFSet.pair a i) (zfNat n) ∈ p) := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  have hnm := ht TransitiveModel.omega_mem (zfNat_mem_omega n)
  have hd := DefinablePred.ex
    (((Delta0Pred.isPair ht hn 0 2 1).spec ha).toDefinable.and
      ((Delta0Pred.pair_mem ht hn 1 0 3).spec hnm).toDefinable)
  refine hd.of_iff fun ρ hρ ↦ ?_
  simp only [envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h,
    fun h ↦ ⟨_, TransitiveModel.pair_mem ha (hρ 0), rfl, h⟩⟩

/-- Distinct rows of the generic relation are different branches. -/
theorem separated_of_generic {A R : ZFSet.{u}} (ha : A ∈ M) {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G)
    (hr : ∀ z ∈ ZFSet.prod A (aleph1In M), z ∈ R ↔
      ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p) : Separated A (aleph1In M) R := by
  intro a hA b hB he
  by_contra hne
  let P := addOmega1Poset M A ha
  let splits (p : ZFSet.{u}) := ∃ i ∈ aleph1In M,
    ZFSet.pair (ZFSet.pair a i) (zfNat 1) ∈ p ∧ ZFSet.pair (ZFSet.pair b i) (zfNat 0) ∈ p
  let D := ZFSet.sep splits P.P
  have ht := TransitiveModel.trans (M := M)
  have hdef : Definable1 M splits :=
    (DefinablePred.bex_const ht aleph1In_mem
      ((bit_definable (ht ha hA) 1).and (bit_definable (ht ha hB) 0))).of_iff fun _ _ ↦ by
        simp only [splits, envCons_zero, envCons_succ]
  have hd : D ∈ M := TransitiveModel.sep_mem_of_definable hdef P.P_mem
  have hD : P.IsDense D := by
    intro p hp
    obtain ⟨i, hi, hf⟩ := fresh_level ha hp
    let q := insert (ZFSet.pair (ZFSet.pair a i) (zfNat 1)) p
    have hq : q ∈ P.P := insert_bit ha hp (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)
      (hf a) (zfNat_mem_iff.mpr (by decide))
    have hb : ZFSet.pair b i ∉ dom q := by
      intro h
      obtain ⟨v, hv⟩ := mem_dom.mp h
      rcases ZFSet.mem_insert_iff.mp hv with h | h
      · exact hne (ZFSet.pair_inj.mp (ZFSet.pair_inj.mp h).1).1.symm
      exact hf b (mem_dom.mpr ⟨v, h⟩)
    have hw := insert_bit ha hq (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)
      hb (zfNat_mem_iff.mpr (show 0 < 2 by decide))
    exact ⟨_, ZFSet.mem_sep.mpr ⟨hw, i, hi,
      ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert _ _), ZFSet.mem_insert _ _⟩,
      (addOmega1Poset_le_iff ha).mpr ⟨hw, hp, fun _ h ↦
        ZFSet.mem_insert_of_mem _ (ZFSet.mem_insert_of_mem _ h)⟩⟩
  obtain ⟨p, hpg, hpd⟩ := hg.meets_dense D hd hD
  obtain ⟨_, i, hi, h₁, h₀⟩ := ZFSet.mem_sep.mp hpd
  have haR := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hA, hi⟩)).mpr ⟨p, hpg, h₁⟩
  obtain ⟨q, hqg, hq⟩ := (hr _ (ZFSet.pair_mem_prod.mpr ⟨hB, hi⟩)).mp ((he i hi).mp haR)
  obtain ⟨u, hu, hup, huq⟩ := hg.directed hpg hqg
  have fn := ((mem_addOmega1Poset_P ha).mp (hg.subset hu)).2.2.1
  exact Nat.one_ne_zero (zfNat_injective (fn.2 _ _ _
    (((addOmega1Poset_le_iff ha).mp huq).2.2 hq) (((addOmega1Poset_le_iff ha).mp hup).2.2 h₀)))

assert_standard_axioms smallLevels_of_ch
assert_standard_axioms separated_of_generic

end TopologyByExample.Forcing.Singular

end

end _Consolidated_023

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSelect
section _Consolidated_024

/-!
# Bounding possible labels by the chain condition

Choose one condition per label inside the model by minimizing an ordinal
index in a fixed enumeration. If compatible conditions always have the
same label, this defines an injection onto an antichain. The argument
abstracts the selection step of the cardinal preservation proof.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Uniformize a definable relation on two sets in the model by choosing
the first witness for each argument in an ordinal enumeration. -/
theorem select_rel {X Y : ZFSet.{u}} (hx : X ∈ M) (hy : Y ∈ M)
    {R : ZFSet.{u} → ZFSet.{u} → Prop} (hr : Definable2 M R)
    (hex : ∀ x ∈ X, ∃ y ∈ Y, R x y) :
    ∃ g ∈ M, ZFSet.IsFunc X Y g ∧ ∀ x y, ZFSet.pair x y ∈ g → R x y := by
  have ht := TransitiveModel.trans (M := M)
  have hn := TransitiveModel.nonempty (M := M)
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hy
  let first (x y : ZFSet.{u}) := R x y ∧ ∃ i ∈ γ, ZFSet.pair i y ∈ e ∧
    ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z
  have hd : Definable2 M first :=
    (hr.and (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht hn he 0 2).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hy
          ((Delta0Pred.pair_mem_const ht hn he 1 0).toDefinable.imp
            (hr.reindex (fun | 0 => 3 | 1 => 0 | n => n)).not)))))).of_iff fun _ _ ↦ by
      simp only [first, Function.comp_apply, envCons_zero, envCons_succ]
  let g := ZFSet.sep (fun t ↦ ∃ x ∈ X, ∃ y ∈ Y, t = ZFSet.pair x y ∧ first x y)
    (ZFSet.prod X Y)
  have hg : g ∈ M := TransitiveModel.sep_mem_of_definable
    ((DefinablePred.bex_const ht hx (DefinablePred.bex_const ht hy
      ((Delta0Pred.isPair ht hn 1 0 2).toDefinable.and
        (hd.reindex (fun | 0 => 1 | 1 => 0 | n => n))))).of_iff fun _ _ ↦ by
      simp only [Function.comp_apply, envCons_zero, envCons_succ])
    (TransitiveModel.prod_mem hx hy)
  have hm {x y} (h : ZFSet.pair x y ∈ g) : first x y := by
    obtain ⟨_, _, _, _, _, heq, hf'⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact hf'
  refine ⟨g, hg, ⟨ZFSet.sep_subset, fun x hX ↦ ?_⟩, fun _ _ h ↦ (hm h).1⟩
  let D : Set ZFSet.{u} := {i | i ∈ γ ∧ ∃ y ∈ Y, ZFSet.pair i y ∈ e ∧ R x y}
  have hdne : D.Nonempty := by
    obtain ⟨y, hY, hR⟩ := hex x hX
    obtain ⟨i, hi, hey⟩ := hs y hY
    exact ⟨i, hi, y, hY, hey, hR⟩
  let wf := InvImage.wf ZFSet.rank (wellFounded_lt (α := Ordinal.{u}))
  let i := WellFounded.min wf D hdne
  have hi : i ∈ D := WellFounded.min_mem wf D hdne
  obtain ⟨y, hY, hey, hR⟩ := hi.2
  have hmin : ∀ j ∈ i, ∀ z ∈ Y, ZFSet.pair j z ∈ e → ¬ R x z :=
    fun j hj z hz hez hrz ↦ WellFounded.not_lt_min wf D
      (show j ∈ D from ⟨ho.isTransitive _ hi.1 hj, z, hz, hez, hrz⟩) (ZFSet.rank_lt_of_mem hj)
  refine ⟨y, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hX, hY⟩, x, hX, y, hY,
    rfl, hR, i, hi.1, hey, hmin⟩, fun z hz ↦ ?_⟩
  obtain ⟨hrz, j, hj, hez, hmin'⟩ := hm hz
  rcases ZFSet.IsOrdinal.mem_trichotomous (ho.mem hj) (ho.mem hi.1) with hlt | h | hgt
  · exact (hmin j hlt z (ZFSet.pair_mem_prod.mp (ZFSet.sep_subset hz)).2 hez hrz).elim
  · rw [h] at hez
    exact (isFunction_of_isFunc hf).2 i z y hez hey
  · exact (hmin' i hgt y hY hey hR).elim

/-- Labels determined by compatible conditions inject into the first
uncountable ordinal when the forcing satisfies the ℵ₂ chain condition. -/
theorem bound_by_cc (poset : ForcingPoset M) (cc : HasAleph2CC M poset)
    {X : ZFSet.{u}} (hx : X ∈ M) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M R) (hex : ∀ x ∈ X, ∃ p ∈ poset.P, R x p)
    (uniq : ∀ x ∈ X, ∀ y ∈ X, ∀ p ∈ poset.P, ∀ q ∈ poset.P,
      R x p → R y q → poset.Compat p q → x = y) :
    HasInjectionIn M X (aleph1In M) := by
  obtain ⟨g, hg, hf, hs⟩ := select_rel hx poset.P_mem hr hex
  have fn := isFunction_of_isFunc hf
  have hcomp {x y p q} (h : ZFSet.pair x p ∈ g) (h' : ZFSet.pair y q ∈ g) :
      poset.Compat p q → x = y := by
    obtain ⟨hx, hp⟩ := ZFSet.pair_mem_prod.mp (hf.1 h)
    obtain ⟨hy, hq⟩ := ZFSet.pair_mem_prod.mp (hf.1 h')
    exact uniq x hx y hy p hp q hq (hs _ _ h) (hs _ _ h')
  have hi : IsInjection X (ran g) g := by
    refine ⟨?_, fun x _ y _ p _ h h' ↦ hcomp h h' ?_⟩
    · rw [← dom_eq_of_isFunc hf]
      exact fn.isFunc_dom_ran
    · have hp := (ZFSet.pair_mem_prod.mp (hf.1 h)).2
      exact ⟨p, hp, poset.le_refl _ hp, poset.le_refl _ hp⟩
  have ha : poset.IsAntichain (ran g) := by
    constructor
    · intro p hp
      obtain ⟨x, h⟩ := mem_ran.mp hp
      exact (ZFSet.pair_mem_prod.mp (hf.1 h)).2
    intro p hp q hq hne hc
    obtain ⟨x, h⟩ := mem_ran.mp hp
    obtain ⟨y, h'⟩ := mem_ran.mp hq
    rw [← hcomp h h' hc] at h'
    exact hne (fn.2 x p q h h')
  exact hasInjectionIn_trans hx (ran_mem hg) aleph1In_mem ⟨g, hg, hi⟩
    (cc (ran g) (ran_mem hg) ha)

assert_standard_axioms bound_by_cc

end TopologyByExample.Forcing.Singular

end

end _Consolidated_024

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularSentence
section _Consolidated_025

/-!
# A closed sentence for the high-splitting family

The formula quantifies over the two coding relations, the set of
branches indexed by ℵ_ω and the level ordinals below ω₁. Tuple families
are sets of functions from a finite ordinal to the branch index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}

/-- Each level admits thresholds only below some natural number. -/
def boundedF (w H C : ℕ) : ZFFormula :=
  ball H (bex (w + 1) (ball (w + 2) ((pairMemF 2 0 (C + 3)).imp (.mem 0 1))))

private theorem bounded_iff {w H C : ℕ} (hw : ρ w = ZFSet.omega)
    (hh : ρ H ∈ M) (hc : ρ C ∈ M) :
    Realize M (boundedF w H C) ρ ↔ BoundedColors (ρ H) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [boundedF, BoundedColors, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine exists_congr fun m ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, envCons_succ, hw]
  refine forall_congr' fun n ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_pairMemF (by simpa using hc), realize_mem]
  rfl

/-- Distinct branch indices give distinct bit strings. -/
def separatedF (A H R : ℕ) : ZFFormula :=
  ball A (ball (A + 1)
    ((ball (H + 2) ((pairMemF 2 0 (R + 3)).iff (pairMemF 1 0 (R + 3)))).imp (.eq 1 0)))

private theorem separated_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (separatedF A H R) ρ ↔ Separated (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [separatedF, Separated, realize_ball_of_transitive ht ha]
  refine forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using ha), envCons_succ]
  refine forall_congr' fun b ↦ forall_congr' fun _ ↦ ?_
  rw [realize_imp, realize_eq, realize_ball_of_transitive ht (by simpa using hh),
    envCons_succ, envCons_succ]
  refine imp_congr (forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- The small cover of prefixes at each level. -/
def levelsF (A H R : ℕ) : ZFFormula :=
  ball H (.ex (.and (hasInjectionF 0 (H + 2))
    (ball (A + 2) (bex 1 (ball 3 ((.mem 0 1 : ZFFormula).iff (pairMemF 2 0 (R + 5))))))))

private theorem levels_iff {A H R : ℕ} (ha : ρ A ∈ M) (hh : ρ H ∈ M) (hr : ρ R ∈ M) :
    Realize M (levelsF A H R) ρ ↔ SmallLevels M (ρ A) (ρ H) (ρ R) := by
  have ht := TransitiveModel.trans (M := M)
  rw [levelsF, SmallLevels, realize_ball_of_transitive ht hh]
  refine forall_congr' fun β ↦ forall_congr' fun hβ ↦ ?_
  rw [realize_ex]
  refine exists_congr fun P ↦ and_congr_right fun hp ↦ ?_
  rw [realize_and, realize_hasInjectionF ht hp (by simpa using hh),
    realize_ball_of_transitive ht (by simpa using ha), envCons_succ, envCons_succ]
  refine and_congr_right fun _ ↦ forall_congr' fun a ↦ forall_congr' fun _ ↦ ?_
  rw [realize_bex_of_transitive ht (by simpa using hp)]
  refine exists_congr fun s ↦ and_congr_right fun _ ↦ ?_
  rw [realize_ball_of_transitive ht (ht hh hβ)]
  refine forall_congr' fun i ↦ forall_congr' fun _ ↦ ?_
  rw [realize_iff, realize_mem, realize_pairMemF (by simpa using hr)]
  rfl

/-- Test the first differing coordinate of two branches. -/
def highF (H R C N a b : ℕ) : ZFFormula :=
  ball H ((ball 0 ((pairMemF (a + 2) 0 (R + 2)).iff (pairMemF (b + 2) 0 (R + 2)))).imp
    ((.not ((pairMemF (a + 1) 0 (R + 1)).iff (pairMemF (b + 1) 0 (R + 1))) : ZFFormula).imp
      (pairMemF 0 (N + 1) (C + 1))))

private theorem high_iff {H R C N a b : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (highF H R C N a b) ρ ↔ High (ρ H) (ρ R) (ρ C) (ρ N) (ρ a) (ρ b) := by
  have ht := TransitiveModel.trans (M := M)
  rw [highF, High, realize_ball_of_transitive ht hh]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_imp, realize_imp, realize_not, realize_iff,
    realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr),
    realize_pairMemF (by simpa using hc), realize_ball_of_transitive ht (ht hh hi)]
  refine imp_congr (forall_congr' fun j ↦ forall_congr' fun _ ↦ ?_) Iff.rfl
  rw [realize_iff, realize_pairMemF (by simpa using hr), realize_pairMemF (by simpa using hr)]
  rfl

/-- Simultaneous high splits over a finite tuple. -/
def matchF (H R C N n x y : ℕ) : ZFFormula :=
  ball n (.ex (.and (isApplyF (x + 2) 1 0)
    (.ex (.and (isApplyF (y + 3) 2 0) (highF (H + 3) (R + 3) (C + 3) (N + 3) 1 0)))))

theorem match_iff {H R C N n x y : ℕ} (hh : ρ H ∈ M) (hr : ρ R ∈ M)
    (hc : ρ C ∈ M) (hn : ρ n ∈ M) (hx : ρ x ∈ M) (hy : ρ y ∈ M) :
    Realize M (matchF H R C N n x y) ρ ↔
      Match (ρ H) (ρ R) (ρ C) (ρ N) (ρ n) (ρ x) (ρ y) := by
  have ht := TransitiveModel.trans (M := M)
  rw [matchF, Match, realize_ball_of_transitive ht hn]
  refine forall_congr' fun i ↦ forall_congr' fun hi ↦ ?_
  rw [realize_ex]
  constructor
  · rintro ⟨a, ha, h⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) ha, realize_ex] at h
    obtain ⟨ha', b, hb, h⟩ := h
    rw [realize_and, realize_isApplyF (by simpa using hy) hb,
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)] at h
    simp only [envCons_zero, envCons_succ] at ha' h
    exact ha' ▸ h.1 ▸ h.2
  · intro h
    refine ⟨_, apply_mem hx (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hx) (apply_mem hx (ht hn hi)), realize_ex]
    refine ⟨rfl, _, apply_mem hy (ht hn hi), ?_⟩
    rw [realize_and, realize_isApplyF (by simpa using hy) (apply_mem hy (ht hn hi)),
      high_iff (by simpa using hh) (by simpa using hr) (by simpa using hc)]
    exact ⟨rfl, h⟩

/-- Any set of finite tuples without a matching pair injects into the level set. -/
def richF (w A H R C : ℕ) : ZFFormula :=
  ball w (ball (w + 1) (.all
    ((ball 0 (isFunc 3 (A + 4) 0)).imp
      ((ball 0 (ball 1 ((matchF (H + 5) (R + 5) (C + 5) 3 4 1 0).imp (.eq 1 0)))).imp
        (hasInjectionF 0 (H + 3))))))

private theorem rich_iff {w A H R C : ℕ} (hw : ρ w = ZFSet.omega) (ha : ρ A ∈ M)
    (hh : ρ H ∈ M) (hr : ρ R ∈ M) (hc : ρ C ∈ M) :
    Realize M (richF w A H R C) ρ ↔ Rich M (ρ A) (ρ H) (ρ R) (ρ C) := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ρ w ∈ M := hw.symm ▸ TransitiveModel.omega_mem
  rw [richF, Rich, realize_ball_of_transitive ht hω, hw]
  refine forall_congr' fun n ↦ forall_congr' fun hn ↦ ?_
  rw [realize_ball_of_transitive ht (by simpa using hω), envCons_succ, hw]
  refine forall_congr' fun N ↦ forall_congr' fun _ ↦ ?_
  rw [realize_all]
  refine forall_congr' fun S ↦ forall_congr' fun hs ↦ ?_
  rw [realize_imp, realize_imp, realize_hasInjectionF ht hs (by simpa using hh),
    realize_ball_of_transitive ht hs, realize_ball_of_transitive ht hs]
  refine imp_congr ?_ (imp_congr ?_ Iff.rfl)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    exact realize_isFunc ht (ht TransitiveModel.omega_mem hn) ha (ht hs hx)
  · refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive ht hs]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hh) (by simpa using hr)
      (by simpa using hc) (ht TransitiveModel.omega_mem hn) (ht hs hx) (ht hs hy)]
    rfl

/-- A sentence asserting existence of a family with small levels and high splits. -/
def familySentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isAlephOmegaF 2 0)
        (.ex (.ex (.and (boundedF 4 3 0) (.and (separatedF 2 3 1)
          (.and (levelsF 2 3 1) (richF 4 2 3 1 0)))))))))))

theorem isSentence_familySentence : familySentence.IsSentence := rfl

theorem satisfies_familySentence_iff : Satisfies M familySentence ↔ ExistsFamilyIn M := by
  have ht := TransitiveModel.trans (M := M)
  have hω : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hh : aleph1In M ∈ M := aleph1In_mem
  have ha : alephOmegaIn M ∈ M := alephOmegaIn_mem
  unfold Satisfies familySentence ExistsFamilyIn
  constructor
  · rintro ⟨w, hw, he, H, hH, heH, A, hA, heA, R, hR, C, hC, h⟩
    rw [realize_isOmega_iff ht hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isCardSuccF_omega rfl hH] at heH
    simp only [envCons_zero] at heH
    subst H
    rw [realize_isAlephOmegaF rfl hA] at heA
    simp only [envCons_zero] at heA
    subst A
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC] at h
    exact ⟨R, hR, C, hC, h⟩
  · rintro ⟨R, hR, C, hC, h⟩
    refine ⟨ZFSet.omega, hω, (realize_isOmega_iff ht hω).mpr rfl,
      aleph1In M, hh, (realize_isCardSuccF_omega rfl hh).mpr rfl,
      alephOmegaIn M, ha, (realize_isAlephOmegaF rfl ha).mpr rfl, R, hR, C, hC, ?_⟩
    rw [realize_and, realize_and, realize_and, bounded_iff rfl hh hC,
      separated_iff ha hh hR, levels_iff ha hh hR, rich_iff rfl ha hh hR hC]
    exact h

assert_standard_axioms satisfies_familySentence_iff

end TopologyByExample.Forcing.Singular

end

end _Consolidated_025

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularWith
section _Consolidated_026

/-!
# A strengthened splitting property for the first forcing extension

A finite tuple can carry several conditions of an auxiliary forcing.
If tuples with compatible labels never match unless equal, their projection
has size at most ℵ₁. This property descends to ordinary richness after
forcing with the auxiliary order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- No distinct matching tuples with compatible labels. -/
def Bad (H R C P L N n S : ZFSet.{u}) : Prop :=
  ∀ x, ∀ q ∈ P, ZFSet.pair x q ∈ S →
  ∀ y, ∀ r ∈ P, ZFSet.pair y r ∈ S →
    (∃ t ∈ P, ZFSet.pair t q ∈ L ∧ ZFSet.pair t r ∈ L) →
    Match H R C N n x y → x = y

/-- Richness with auxiliary forcing labels. -/
def RichWith (M : Set ZFSet.{u}) [TransitiveModel M] (A H R C P L : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ N ∈ ZFSet.omega, ∀ S ∈ M,
    S ⊆ ZFSet.prod (TransitiveModel.funsIn M n A) P →
    Bad H R C P L N n S → HasInjectionIn M (dom S) H

end TopologyByExample.Forcing.Singular

end

end _Consolidated_026

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBad
section _Consolidated_027

/-!
# Forcing the absence of matching tuples

A ground condition in the generic filter already guarantees that a
given name has no distinct matching tuples with compatible labels.
Both the set of labelled tuples and the bits can vary over generics.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

private def badF : ZFFormula :=
  .all (ball 4 ((pairMemF 1 0 9).imp (.all (ball 6 ((pairMemF 1 0 11).imp
    ((bex 7 (.and (pairMemF 0 3 9) (pairMemF 0 1 9))).imp
      ((matchF 4 5 6 9 10 3 1).imp (.eq 3 1))))))))

private theorem bad_iff {M : Set ZFSet.{u}} [TransitiveModel M] {ρ : ℕ → ZFSet.{u}}
    (hρ : ∀ i, ρ i ∈ M) :
    Realize M badF ρ ↔ Bad (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 7) := by
  have ht := TransitiveModel.trans (M := M)
  have hex : Realize M badF ρ ↔
      ∀ x ∈ M, ∀ q ∈ ρ 3, ZFSet.pair x q ∈ ρ 7 →
      ∀ y ∈ M, ∀ r ∈ ρ 3, ZFSet.pair y r ∈ ρ 7 →
      (∃ t ∈ ρ 3, ZFSet.pair t q ∈ ρ 4 ∧ ZFSet.pair t r ∈ ρ 4) →
      Match (ρ 0) (ρ 1) (ρ 2) (ρ 5) (ρ 6) x y → x = y := by
    rw [badF, realize_all]
    refine forall_congr' fun x ↦ imp_congr_right fun hx ↦ ?_
    rw [realize_ball_of_transitive ht (by simpa using hρ 3), envCons_succ]
    refine forall_congr' fun q ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_all]
    refine imp_congr Iff.rfl (forall_congr' fun y ↦ imp_congr_right fun hy ↦ ?_)
    rw [realize_ball_of_transitive ht (by simpa using hρ 3)]
    simp only [envCons_succ]
    refine forall_congr' fun r ↦ imp_congr_right fun _ ↦ ?_
    rw [realize_imp, realize_pairMemF (by simpa using hρ 7), realize_imp, realize_imp, realize_eq,
      match_iff (by simpa using hρ 0) (by simpa using hρ 1) (by simpa using hρ 2)
        (by simpa using hρ 6) (by simpa using hx) (by simpa using hy),
      realize_bex_of_transitive ht (by simpa using hρ 3)]
    refine imp_congr Iff.rfl (imp_congr
      (exists_congr fun t ↦ and_congr_right fun _ ↦ ?_) Iff.rfl)
    rw [realize_and, realize_pairMemF (by simpa using hρ 4), realize_pairMemF (by simpa using hρ 4)]
    rfl
  rw [hex]
  constructor
  · intro h x q hq hx y r hr hy
    exact h x (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨q, hx⟩)) q hq hx y
      (ht (dom_mem (hρ 7)) (mem_dom.mpr ⟨r, hy⟩)) r hr hy
  · exact fun h x _ q hq hx y _ ↦ h x q hq hx y

theorem force_bad (M : CTM.{u}) (D : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric D G)
    {H σ C P L N n τ : ZFSet.{u}} (hh : H ∈ M.carrier)
    (hσ : σ ∈ M.carrier) (hσn : IsName D.P σ) (hc : C ∈ M.carrier)
    (hp : P ∈ M.carrier) (hl : L ∈ M.carrier) (hN : N ∈ M.carrier)
    (hn : n ∈ M.carrier) (hτ : τ ∈ M.carrier) (hτn : IsName D.P τ)
    (hb : Bad H (val G σ) C P L N n (val G τ)) :
    ∃ p ∈ G, ∀ J : Set ZFSet.{u}, IsGeneric D J → p ∈ J →
      Bad H (val J σ) C P L N n (val J τ) := by
  let ρ := envCons (check D.one H) (envCons σ (envCons (check D.one C)
    (envCons (check D.one P) (envCons (check D.one L) (envCons (check D.one N)
      (envCons (check D.one n) (envCons τ (fun _ ↦ ∅))))))))
  have hm : ∀ i, ρ i ∈ M.carrier := fun
    | 0 => check_mem D.one_mem hh
    | 1 => hσ
    | 2 => check_mem D.one_mem hc
    | 3 => check_mem D.one_mem hp
    | 4 => check_mem D.one_mem hl
    | 5 => check_mem D.one_mem hN
    | 6 => check_mem D.one_mem hn
    | 7 => hτ
    | _ + 8 => TransitiveModel.empty_mem M.carrier
  have hname : ∀ i, IsName D.P (ρ i) := fun
    | 0 => isName_check D.one_mem_P _
    | 1 => hσn
    | 2 => isName_check D.one_mem_P _
    | 3 => isName_check D.one_mem_P _
    | 4 => isName_check D.one_mem_P _
    | 5 => isName_check D.one_mem_P _
    | 6 => isName_check D.one_mem_P _
    | 7 => hτn
    | _ + 8 => isName_empty D.P
  have hReal : ∀ J : Set ZFSet.{u}, IsGeneric D J →
      (Realize (genericExtension M.carrier D.P J) badF (val J ∘ ρ) ↔
        Bad H (val J σ) C P L N n (val J τ)) := by
    intro J hj
    have : TransitiveModel (genericExtension M.carrier D.P J) := (M.extend D hj).model
    rw [bad_iff (M := genericExtension M.carrier D.P J) (ρ := val J ∘ ρ)
      (fun i ↦ ⟨_, hm i, hname i, rfl⟩)]
    simp only [Function.comp_apply, ρ, envCons_zero, envCons_succ, val_check hj.one_mem]
  obtain ⟨p, hpg, hf⟩ := (truth_lemma hg badF hm hname).mp ((hReal G hg).mpr hb)
  exact ⟨p, hpg, fun J hj h ↦ (hReal J hj).mp
    ((truth_lemma hj badF hm hname).mpr ⟨p, h, hf⟩)⟩

end TopologyByExample.Forcing.Singular

end

end _Consolidated_027

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBits
section _Consolidated_028

/-!
# A name for the one-bits of the generic

An index z contributes its check name below every condition setting
that bit. In any generic filter containing a condition with a prescribed
bit, the relation gives precisely the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A name for the set of indices carrying value one. -/
def bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
    w = ZFSet.pair (check P.one z) p) (ZFSet.prod (dom (check P.one Z)) P.P)

theorem bitsName_mem (P : ForcingPoset M) {Z : ZFSet.{u}} (hz : Z ∈ M) :
    bitsName P Z ∈ M := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h1 : zfNat.{u} 1 ∈ M := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hD : DefinablePred M (fun ρ ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
      ∃ c ∈ M, c = check P.one z ∧ ρ 0 = ZFSet.pair c p) :=
    DefinablePred.bex_const ht hz (DefinablePred.bex_const ht P.P_mem
      (((Delta0Pred.pair_mem ht he 2 0 1).spec h1).toDefinable.and
        (DefinablePred.ex (((definable2_check P.one_mem).reindex
          (fun | 0 => 2 | 1 => 0 | i => i)).and (Delta0Pred.isPair ht he 0 1 3).toDefinable))))
  refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ ↦ ?_)
    (TransitiveModel.prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)
  constructor
  · rintro ⟨z, h, p, hp, hzp, _, _, rfl, hw⟩
    exact ⟨z, h, p, hp, hzp, hw⟩
  · rintro ⟨z, h, p, hp, hzp, hw⟩
    exact ⟨z, h, p, hp, hzp, _, check_mem P.one_mem (ht hz h), rfl, hw⟩

theorem isName_bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) :
    IsName P.P (bitsName P Z) := by
  rw [isName_iff]
  intro w hw
  obtain ⟨_, z, _, p, hp, _, rfl⟩ := ZFSet.mem_sep.mp hw
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

theorem mem_bitsName {P : ForcingPoset M} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    {Z z : ZFSet.{u}} (hz : z ∈ Z) :
    z ∈ val G (bitsName P Z) ↔ ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p := by
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨_, x, _, q, _, hq, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hg.one_mem]
    exact ⟨_, hp, hq⟩
  · rintro ⟨p, hp, h⟩
    have hd : check P.one z ∈ dom (check P.one Z) :=
      mem_dom.mpr ⟨P.one, mem_check.mpr ⟨z, hz, rfl⟩⟩
    exact ⟨_, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hg.subset hp⟩, z, hz,
      p, hg.subset hp, h, rfl⟩, hp, val_check hg.one_mem z⟩

theorem mem_bitsName_iff {A : ZFSet.{u}} {ha : A ∈ M} {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G) {p z b : ZFSet.{u}}
    (hp : p ∈ G) (h : ZFSet.pair z b ∈ p) :
    z ∈ val G (bitsName (addOmega1Poset M A ha) (ZFSet.prod A (aleph1In M))) ↔
    b = zfNat 1 := by
  have hz := (ZFSet.pair_mem_prod.mp
    (((mem_addOmega1Poset_P ha).mp (hg.subset hp)).2.1 h)).1
  rw [mem_bitsName hg hz]
  constructor
  · rintro ⟨q, hq, hq1⟩
    obtain ⟨t, ht, htp, htq⟩ := hg.directed hp hq
    exact ((mem_addOmega1Poset_P ha).mp (hg.subset ht)).2.2.1.2 _ _ _
      (((addOmega1Poset_le_iff ha).mp htp).2.2 h)
      (((addOmega1Poset_le_iff ha).mp htq).2.2 hq1)
  · rintro rfl
    exact ⟨_, hp, h⟩

end TopologyByExample.Forcing.Singular

end

end _Consolidated_028

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularAligned
section _Consolidated_029

/-!
# Alignment of finite tuples with partially specified branches

At every changed slot the two vertices are disjoint from the opposite
support. The equality patterns coincide and the corresponding branches
agree wherever both values have been prescribed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

/-- Two partial assignments agree wherever both are defined. -/
def Agree (p q : ZFSet.{u}) : Prop :=
  ∀ z b c, ZFSet.pair z b ∈ p → ZFSet.pair z c ∈ q → b = c

/-- The vertices of a tuple and the vertices whose bits have been specified. -/
def vertices (x p : ZFSet.{u}) : ZFSet.{u} := ran x ∪ dom (dom p)

/-- Control conditions needed for amalgamating the partial assignments. -/
structure Aligned (n x y p q : ZFSet.{u}) : Prop where
  agree : Agree p q
  left : ∀ i ∈ n, apply x i ≠ apply y i → apply x i ∉ vertices y q
  right : ∀ i ∈ n, apply x i ≠ apply y i → apply y i ∉ vertices x p
  pattern : ∀ i ∈ n, ∀ j ∈ n, apply x i = apply x j ↔ apply y i = apply y j
  bits : ∀ i ∈ n, ∀ γ b c, ZFSet.pair (ZFSet.pair (apply x i) γ) b ∈ p →
    ZFSet.pair (ZFSet.pair (apply y i) γ) c ∈ q → b = c

end TopologyByExample.Forcing.Singular

end

end _Consolidated_029

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularCohen
section _Consolidated_030

/-!
# Preservation of high splitting by auxiliary forcing

Label the possible members of a name by conditions forcing membership.
Two compatible labels allow both tuples to be read in a single extension.
Thus a bound for labelled families in the ground model gives the required
bound for ordinary families in the extension.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open ZFFormula

theorem labelled_definable {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q : ForcingPoset M) {τ : ZFSet.{u}} (hτ : τ ∈ M) :
    Definable2 M (fun q x ↦ ForcesMem Q q (check Q.one x) τ) := by
  have hC := definable2_check (M := M) Q.one_mem
  have hF := definable3_forcesMem Q
  have hFτ : Definable2 M (fun q c ↦ ForcesMem Q q c τ) :=
    ((hF.reindex (fun | 0 => 1 | 1 => 2 | 2 => 0 | n => n)).spec hτ).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  have hEx : Definable2 M (fun q x ↦
      ∃ c ∈ M, c = check Q.one x ∧ ForcesMem Q q c τ) :=
    (DefinablePred.ex ((hC.reindex (fun | 0 => 2 | 1 => 0 | n => n)).and
      (hFτ.reindex (fun | 0 => 1 | 1 => 0 | n => n)))).of_iff fun _ _ => by
      simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine hEx.of_iff fun ρ hρ ↦ ⟨?_, fun hf ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, hf⟩⟩
  rintro ⟨_, _, h1, hf⟩
  rw [← h1]
  exact hf

/-- A bound on compatible labelled tuples gives a bound on tuples after forcing. -/
theorem rich_of_richWith (M : CTM.{u}) (Q : ForcingPoset M.carrier)
    {G : Set ZFSet.{u}} (hg : IsGeneric Q G) {A H R C : ZFSet.{u}}
    (ha : A ∈ M.carrier) (hh : H ∈ M.carrier) (hr : R ∈ M.carrier) (hc : C ∈ M.carrier)
    (h : RichWith M.carrier A H R C Q.P Q.le) :
    Rich (M.extend Q hg).carrier A H R C := by
  intro n hn N hN S hS hfun hgood
  have ht := TransitiveModel.trans (M := M.carrier)
  have hne := TransitiveModel.nonempty (M := M.carrier)
  have hnM := ht TransitiveModel.omega_mem hn
  have hNM := ht TransitiveModel.omega_mem hN
  have hSE := hS
  obtain ⟨τ, hτM, hτName, rfl⟩ := hS
  let ψ := ball 0 (ball 1 ((matchF 3 4 5 6 7 1 0).imp (.eq 1 0)))
  let σ : ℕ → ZFSet.{u} := fun
    | 0 => τ
    | 1 => check Q.one H
    | 2 => check Q.one R
    | 3 => check Q.one C
    | 4 => check Q.one N
    | _ => check Q.one n
  have hσM : ∀ i, σ i ∈ M.carrier := by
    rintro (_ | _ | _ | _ | _ | _)
    · exact hτM
    · exact check_mem Q.one_mem hh
    · exact check_mem Q.one_mem hr
    · exact check_mem Q.one_mem hc
    · exact check_mem Q.one_mem hNM
    · exact check_mem Q.one_mem hnM
  have hσName : ∀ i, IsName Q.P (σ i) := by
    rintro (_ | _ | _ | _ | _ | _) <;> first | exact isName_check Q.one_mem_P _ | exact hτName
  have hEval {D : Set ZFSet.{u}} (hd : IsGeneric Q D) :
      Realize (M.extend Q hd).carrier ψ (val D ∘ σ) ↔
        ∀ x ∈ val D τ, ∀ y ∈ val D τ, Match H R C N n x y → x = y := by
    let E := (M.extend Q hd).carrier
    have : TransitiveModel E := (M.extend Q hd).model
    have hρ (i : ℕ) : (val D ∘ σ) i ∈ E := ⟨σ i, hσM i, hσName i, rfl⟩
    have hu := TransitiveModel.trans (M := E)
    dsimp only [ψ]
    rw [realize_ball_of_transitive hu (hρ 0)]
    refine forall_congr' fun x ↦ forall_congr' fun hx ↦ ?_
    rw [realize_ball_of_transitive hu (by simpa using hρ 0)]
    refine forall_congr' fun y ↦ forall_congr' fun hy ↦ ?_
    rw [realize_imp, realize_eq, match_iff (by simpa using hρ 1) (by simpa using hρ 2)
      (by simpa using hρ 3) (by simpa using hρ 5)
      (hu (hρ 0) hx) (hu (hρ 0) hy)]
    simp only [envCons_zero, envCons_succ, Function.comp_apply, σ, val_check hd.one_mem]
  obtain ⟨p, hpG, hp⟩ := (truth_lemma hg ψ hσM hσName).mp ((hEval hg).mpr hgood)
  have hpP := hg.subset hpG
  let U := TransitiveModel.funsIn M.carrier n A
  have huM : U ∈ M.carrier := TransitiveModel.funsIn_mem hnM ha
  let T := ZFSet.sep (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
    Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) (ZFSet.prod U Q.P)
  have hTM : T ∈ M.carrier := by
    have hl : DefinablePred M.carrier (fun ρ ↦ Q.Le (ρ 0) p) :=
      ((Delta0Pred.pair_mem_const ht hne Q.le_mem 1 0).spec
        (ht Q.P_mem hpP)).toDefinable.of_iff fun _ _ ↦ by
          simp only [envCons_zero, envCons_succ, ForcingPoset.Le]
    have hd : Definable1 M.carrier (fun z ↦ ∃ x ∈ U, ∃ q ∈ Q.P, z = ZFSet.pair x q ∧
        Q.Le q p ∧ ForcesMem Q q (check Q.one x) τ) :=
      (DefinablePred.bex_const ht huM (DefinablePred.bex_const ht Q.P_mem
        ((Delta0Pred.isPair ht hne 1 0 2).toDefinable.and
          (hl.and (labelled_definable Q hτM))))).of_iff fun _ _ ↦ by
            simp only [envCons_succ, envCons_zero]
    exact TransitiveModel.sep_mem_of_definable hd (TransitiveModel.prod_mem huM Q.P_mem)
  have hread {x q : ZFSet.{u}} (hx : ZFSet.pair x q ∈ T)
      {D : Set ZFSet.{u}} (hd : IsGeneric Q D) (hq : q ∈ D) :
      p ∈ D ∧ x ∈ val D τ := by
    obtain ⟨_, _, hxu, _, _, he, hl, hf⟩ := ZFSet.mem_sep.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    refine ⟨hd.upward hq hpP hl, ?_⟩
    have hm := (truth_mem hd (check_mem Q.one_mem (ht huM hxu)) hτM
      (isName_check Q.one_mem_P _) hτName).mpr ⟨_, hq, hf⟩
    rwa [val_check hd.one_mem] at hm
  have hb : Bad H R C Q.P Q.le N n T := by
    rintro x q hq hx y r hr' hy ⟨t, htP, htq, htr⟩ hm
    obtain ⟨D, hd, htd⟩ := exists_generic M Q htP
    obtain ⟨hpd, hxd⟩ := hread hx hd (hd.upward htd hq htq)
    have hyd := (hread hy hd (hd.upward htd hr' htr)).2
    exact (hEval hd).mp ((truth_lemma hd ψ hσM hσName).mpr ⟨p, hpd, hp⟩) x hxd y hyd hm
  obtain ⟨j, hjM, hj⟩ := h n hn N hN T hTM (fun _ hz ↦ (ZFSet.mem_sep.mp hz).1) hb
  have hi : M.carrier ⊆ (M.extend Q hg).carrier := subset_genericExtension Q hg.one_mem
  refine hasInjectionIn_trans hSE (hi (dom_mem hTM)) (hi hh)
    (hasInjectionIn_of_subset hSE ?_) ⟨j, hi hjM, hj⟩
  intro x hx
  have hxM := tuple_ground hn ha (TransitiveModel.trans hSE hx) (hfun x hx)
  have hxu := (TransitiveModel.mem_funsIn hnM ha).mpr ⟨hxM, hfun x hx⟩
  have hv : val G (check Q.one x) ∈ val G τ := by rwa [val_check hg.one_mem]
  obtain ⟨r, hrG, hf⟩ := (truth_mem hg (check_mem Q.one_mem hxM) hτM
    (isName_check Q.one_mem_P _) hτName).mp hv
  obtain ⟨q, hq, hqr, hqp⟩ := hg.compat hrG hpG
  exact mem_dom.mpr ⟨q, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hxu, hq⟩,
    x, hxu, q, hq, rfl, hqp, hf.mono hqr⟩⟩

assert_standard_axioms rich_of_richWith

end TopologyByExample.Forcing.Singular

end

end _Consolidated_030
