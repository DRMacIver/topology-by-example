/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.ForcingBaseTwin006
import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Forcing.Layer025
public import TopologyByExample.Forcing.Layer037

/-!
# `TopologyByExample.Forcing.Layer038`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularBoundSentence
section _Consolidated_001

/-!
# A sentence for the countable power bound

For every cardinal strictly above the continuum require an injection
of the set of its countable sequences into a finite iterate of its cardinal successor.
Comparing injections in both directions expresses the strict inequality.
In the full universe, counting function graphs gives the corresponding
cardinal inequality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal
open TopologyByExample.Cardinals ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- With κ in slot zero and ω in slot two, bound κ to the countable power. -/
def upperAtF (n : ℕ) : ZFFormula :=
  .ex (.and (isFunsInF 3 1 0) (.ex (.and (iterSuccF n 2) (hasInjectionF 1 0))))

private theorem realize_upperAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}} (hκ : ρ 0 ∈ M) (hw : ρ 2 ∈ M) :
    Realize M (upperAtF n) ρ ↔
      HasInjectionIn M (TransitiveModel.funsIn M (ρ 2) (ρ 0)) ((cardSuccIn M)^[n] (ρ 0)) := by
  have hT := TransitiveModel.trans (M := M)
  have hF := TransitiveModel.funsIn_mem hw hκ
  have hs := iter_cardSuccIn_mem hκ n
  unfold upperAtF
  constructor
  · rintro ⟨F, hFM, hfe, s, hsM, hse, h⟩
    rw [realize_isFunsInF (by simpa using hw) (by simpa using hκ) hFM] at hfe
    rw [realize_iterSuccF n (by simpa using hκ) hsM] at hse
    rw [realize_hasInjectionF hT (by simpa using hFM) hsM] at h
    simp only [envCons_zero, envCons_succ] at hfe hse h
    rwa [hfe, hse] at h
  · intro h
    exact ⟨_, hF, (realize_isFunsInF (by simpa using hw) (by simpa using hκ) hF).mpr rfl,
      _, hs, (realize_iterSuccF n (by simpa using hκ) hs).mpr rfl,
      (realize_hasInjectionF hT (by simpa using hF) hs).mpr h⟩

/-- The countable power bound with a finite iterate of the cardinal successor. -/
def IterBound (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) : Prop :=
  ∀ κ ∈ M, IsCardinalIn M κ → ZFSet.omega ∈ κ →
    HasInjectionIn M (TransitiveModel.powersetIn M ZFSet.omega) κ →
    ¬ HasInjectionIn M κ (TransitiveModel.powersetIn M ZFSet.omega) →
    HasInjectionIn M (TransitiveModel.funsIn M ZFSet.omega κ) ((cardSuccIn M)^[n] κ)

/-- Quantify over cardinals above the reals in slot zero, with ω in slot one. -/
def aboveContinuumAtF (n : ℕ) : ZFFormula :=
  .all (.imp (isCardinalF 0) (.imp (.mem 2 0) (.imp (hasInjectionF 1 0)
    (.imp (.not (hasInjectionF 0 1)) (upperAtF n)))))

private theorem realize_aboveContinuumAtF (n : ℕ) {ρ : ℕ → ZFSet.{u}}
    (hω : ρ 1 = ZFSet.omega) (hR : ρ 0 = TransitiveModel.powersetIn M ZFSet.omega) :
    Realize M (aboveContinuumAtF n) ρ ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hw : ρ 1 ∈ M := hω.symm ▸ TransitiveModel.omega_mem
  have hr : ρ 0 ∈ M := hR.symm ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  rw [aboveContinuumAtF, realize_all, IterBound]
  refine forall_congr' fun κ ↦ imp_congr_right fun hκ ↦ ?_
  rw [realize_imp, realize_isCardinalF hκ, realize_imp, realize_mem, realize_imp,
    realize_hasInjectionF hT (by simpa using hr) hκ, realize_imp, realize_not,
    realize_hasInjectionF hT hκ (by simpa using hr), realize_upperAtF n hκ (by simpa using hw)]
  simp only [envCons_zero, envCons_succ, hω, hR]

/-- A closed formula for the bound on powers of all cardinals above the continuum. -/
def iterBoundSentence (n : ℕ) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isPowersetF 1 0) (aboveContinuumAtF n))))

theorem isSentence_iterBoundSentence (n : ℕ) : (iterBoundSentence n).IsSentence := by
  simp only [IsSentence, iterBoundSentence, aboveContinuumAtF, upperAtF,
    ZFFormula.all, ZFFormula.imp, freeBound, iterSuccF_freeBound]
  rfl

theorem satisfies_iterBoundSentence_iff (n : ℕ) :
    Satisfies M (iterBoundSentence n) ↔ IterBound M n := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hR := TransitiveModel.powersetIn_mem hW
  unfold Satisfies iterBoundSentence
  constructor
  · rintro ⟨w, hw, he, R, hr, hrw, h⟩
    rw [realize_isOmega_iff hT hw] at he
    simp only [envCons_zero] at he
    subst w
    rw [realize_isPowersetF (by simpa using hW) hr] at hrw
    exact (realize_aboveContinuumAtF n rfl hrw).mp h
  · exact fun h ↦ ⟨_, hW, (realize_isOmega_iff hT hW).mpr rfl,
      _, hR, (realize_isPowersetF (by simpa using hW) hR).mpr rfl,
      (realize_aboveContinuumAtF n rfl rfl).mpr h⟩

private theorem initial_cardinal (κ : Cardinal.{u}) :
    IsCardinalIn (Set.univ : Set ZFSet.{u}) κ.ord.toZFSet := by
  refine ⟨ZFSet.isOrdinal_toZFSet _, fun α hα hi ↦ ?_⟩
  obtain ⟨o, ho, rfl⟩ := Ordinal.mem_toZFSet_iff.mp hα
  rw [hasInjectionIn_univ_iff, Ordinal.card_toZFSet, Ordinal.card_toZFSet,
    Cardinal.card_ord] at hi
  exact (Cardinal.lt_ord.mp ho).not_ge hi

theorem satisfies_iterBoundSentence_univ_iff (n : ℕ) :
    Satisfies (Set.univ : Set ZFSet.{u}) (iterBoundSentence n) ↔
      ∀ κ : Cardinal.{u}, 𝔠 < κ → κ ^ ℵ₀ ≤ Order.succ^[n] κ := by
  rw [satisfies_iterBoundSentence_iff]
  constructor
  · intro h κ hk
    have hw : ZFSet.omega ∈ κ.ord.toZFSet := by
      rw [← omega0_toZFSet_eq_omega, Ordinal.toZFSet_mem_toZFSet_iff, ← Cardinal.ord_aleph0]
      exact Cardinal.ord_lt_ord.mpr (Cardinal.aleph0_le_continuum.trans_lt hk)
    have hi := h _ (Set.mem_univ _) (initial_cardinal κ) hw
    simp only [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega, card_funsIn_univ,
      card_omega, card_iter_cardSuccIn_univ, Ordinal.card_toZFSet, Cardinal.card_ord] at hi
    exact hi hk.le hk.not_ge
  · intro h κ _ _ _ _ hn
    rw [hasInjectionIn_univ_iff, powersetIn_univ, card_powerset_omega] at hn
    rw [hasInjectionIn_univ_iff, card_funsIn_univ, card_omega, card_iter_cardSuccIn_univ]
    exact h _ (lt_of_not_ge hn)

/-- The one-successor instance of the upper bound on countable sequences. -/
abbrev upperF : ZFFormula := upperAtF 1

/-- Restrict the one-successor bound to cardinals above the reals. -/
abbrev aboveContinuumF : ZFFormula := aboveContinuumAtF 1

/-- The sentence for the one-successor countable power bound. -/
abbrev boundSentence : ZFFormula := iterBoundSentence 1

theorem isSentence_boundSentence : boundSentence.IsSentence := rfl

theorem satisfies_boundSentence_iff : Satisfies M boundSentence ↔ Bound M :=
  satisfies_iterBoundSentence_iff 1

theorem satisfies_boundSentence_univ_iff :
    Satisfies (Set.univ : Set ZFSet.{u}) boundSentence ↔ CountablePowerBound.{u} :=
  satisfies_iterBoundSentence_univ_iff 1

assert_standard_axioms satisfies_iterBoundSentence_univ_iff
assert_standard_axioms satisfies_boundSentence_iff
assert_standard_axioms satisfies_boundSentence_univ_iff

end TopologyByExample.Forcing.Singular

end
end _Consolidated_001

-- Source: TopologyByExample.Forcing.Examples.LargePowerSingularRelative
section _Consolidated_002

/-!
# Preserving a lower bound for the countable power of ℵ_ω

Assume a countable transitive model with CH and enough countable sequences
in ℵ_ω. In the extension adding subsets of ω₁ and then Cohen reals, the old
sequences still furnish the lower bound. This gives a relative consistency
transfer. The existence of the initial model is an explicit hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

open scoped Cardinal Ordinal

open TopologyByExample.Cardinals ZFFormula

variable {M N : Set ZFSet.{u}} [TransitiveModel M] [TransitiveModel N]

/-- The old functions remain functions on the same sets in a larger model. -/
theorem funsIn_subset (h : M ⊆ N) {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) :
    TransitiveModel.funsIn M a b ⊆ TransitiveModel.funsIn N a b := by
  intro f hf
  obtain ⟨hm, hfun⟩ := (TransitiveModel.mem_funsIn ha hb).mp hf
  exact (TransitiveModel.mem_funsIn (h ha) (h hb)).mpr ⟨h hm, hfun⟩

private theorem succ_chain (M : Set ZFSet.{u}) [TransitiveModel M] (n : ℕ) :
    IsCardinalIn M ((cardSuccIn M)^[n] (alephOmegaIn M)) ∧
      aleph1In M ⊆ (cardSuccIn M)^[n] (alephOmegaIn M) := by
  induction n with
  | zero => exact ⟨isCardinalIn_alephOmegaIn, alephNatIn_subset_alephOmegaIn 1⟩
  | succ n ih =>
    have h := iter_cardSuccIn_mem (M := M) alephOmegaIn_mem n
    rw [Function.iterate_succ_apply']
    exact ⟨isCardinalIn_cardSuccIn h, fun _ hx ↦ (isOrdinal_cardSuccIn h).isTransitive _
      (mem_cardSuccIn_of_isOrdinal h ih.1.1) (ih.2 hx)⟩

/-- A lower bound for the number of countable sequences survives any
extension that preserves ℵ_ω and the relevant successor operation. -/
theorem CountablePowerIn.preserve {n : ℕ} (hp : CountablePowerIn M n)
    (h : M ⊆ N) (ha : alephOmegaIn N = alephOmegaIn M)
    (hs : ∀ {κ}, κ ∈ M → IsCardinalIn M κ → aleph1In M ⊆ κ →
      cardSuccIn N κ = cardSuccIn M κ) :
    CountablePowerIn N n := by
  have hA : alephOmegaIn M ∈ M := alephOmegaIn_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have he (k : ℕ) : (cardSuccIn N)^[k] (alephOmegaIn M) =
      (cardSuccIn M)^[k] (alephOmegaIn M) := by
    induction k with
    | zero => rfl
    | succ k ih =>
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih]
      exact hs (iter_cardSuccIn_mem hA k) (succ_chain M k).1 (succ_chain M k).2
  unfold CountablePowerIn at hp ⊢
  rw [ha, he]
  have hF := h (TransitiveModel.funsIn_mem hW hA)
  exact hasInjectionIn_trans (h (iter_cardSuccIn_mem hA n)) hF
    (TransitiveModel.funsIn_mem (h hW) (h hA)) (hp.in_larger_model h)
    (hasInjectionIn_of_subset hF (funsIn_subset h hW hA))

/-- Starting with CH and a specified supply of countable sequences, add
a splitting family and raise the continuum to ℵ_(k+1). -/
theorem exists_ctm_singular_gap (k n : ℕ) (M : CTM.{u}) (hch : CHIn M.carrier)
    (hp : CountablePowerIn M.carrier n) :
    ∃ L : CTM.{u}, Satisfies L.carrier familySentence ∧
      Satisfies L.carrier (continuumAtSentence (k + 1)) ∧
      Satisfies L.carrier (countablePowerSentence n) := by
  have hA : alephOmegaIn M.carrier ∈ M.carrier := alephOmegaIn_mem
  let P := addOmega1Poset M.carrier (alephOmegaIn M.carrier) hA
  have hcc : HasAleph2CC M.carrier P := addOmega1Poset_aleph2_cc_of_ch hch hA
  have hcl : IsCountablyClosedIn M.carrier P := addOmega1Poset_isCountablyClosed hA
  obtain ⟨G, hG, _⟩ := exists_generic M P P.one_mem_P
  let N := M.extend P hG
  have hpN : CountablePowerIn N.carrier n := hp.preserve
    (subset_genericExtension P hG.one_mem)
    (aleph2CC_and_countablyClosed_preserves_alephOmega M P hcl hcc hG)
    (aleph2CC_and_countablyClosed_preserves_cardSuccIn M P hcl hcc hG)
  have hchN : CHIn N.carrier := countablyClosed_preserves_chIn M P hcl hG hch
  have hα := alephNatIn_mem (M := N.carrier) (k + 1)
  let Q := cohenPoset N.carrier (alephNatIn N.carrier (k + 1)) hα
  have hccc : HasCCC N.carrier Q := cohenPoset_hasCCC hα
  obtain ⟨J, hJ, _⟩ := exists_generic N Q Q.one_mem_P
  let L := N.extend Q hJ
  have hpL : CountablePowerIn L.carrier n := hpN.preserve
    (subset_genericExtension Q hJ.one_mem) (ccc_alephOmegaIn_eq N Q hccc hJ)
    (fun hm hc _ ↦ ccc_cardSuccIn_eq N Q hccc hJ hm hc)
  exact ⟨L, afterCohen_of_generic (k + 1) M hch _ hA (fun _ h ↦ h) G hG J hJ,
    (satisfies_continuumAtSentence_iff _).mpr
      (cohenPoset_alephNat_continuumEqAlephNat_of_ch N hchN k hJ),
    (satisfies_countablePowerSentence_iff n).mpr hpL⟩

/-- Conditional on an initial model with CH and ℵ_(ω+n+1) many countable
sequences in ℵ_ω, retain that lower bound together with the branch family
and continuum ℵ₇. -/
def singularFamilyGapConsistentWithZFC (n : ℕ)
    (h : ∃ M : CTM.{0}, CHIn M.carrier ∧ CountablePowerIn M.carrier (n + 1)) :
    ConsistentWithZFC (Nonempty (SingularTests.Family (Cardinal.aleph.{0} ω)) ∧
      (𝔠 : Cardinal.{0}) = Cardinal.aleph 7 ∧
      Order.succ^[n] (Cardinal.aleph.{0} ω) < (Cardinal.aleph.{0} ω) ^ ℵ₀) where
  sentence := familySentence.and ((continuumAtSentence 7).and (countablePowerSentence (n + 1)))
  isSentence := by
    change max 0 (max 0 (countablePowerSentence (n + 1)).freeBound) = 0
    rw [show (countablePowerSentence (n + 1)).freeBound = 0 from
      isSentence_countablePowerSentence (n + 1)]
    rfl
  faithful := and_congr (satisfies_familySentence_iff.trans existsFamilyIn_univ_iff)
    (and_congr (satisfies_continuumAtSentence_univ_iff 7)
      (satisfies_countablePowerSentence_univ_iff n))
  model := by
    obtain ⟨M, hch, hp⟩ := h
    exact exists_ctm_singular_gap 6 (n + 1) M hch hp

assert_standard_axioms singularFamilyGapConsistentWithZFC

end TopologyByExample.Forcing.Singular

end
end _Consolidated_002
