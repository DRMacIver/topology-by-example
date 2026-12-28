/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Formulas
public import TopologyByExample.Forcing.NSVTower.Definitions
public import TopologyByExample.Forcing.Sentences.BlocksReals

/-!
# Sentences about the posets of towers

The formula `isIncOmega1TowerF` defines the increasing towers of length `ω₁` in transitive models,
and `memNSVPosetPF` defines the conditions of the posets of a tower. For a formula `φ` about posets
the closed sentence `existsTowerF φ` says that there is a tower such that `φ` holds for its posets
for all clubs (`satisfies_existsTowerF`).

* `existsNSVTowerSentence`: for some tower all these posets have the countable chain condition.
* `ExistsSigmaCentredNSVTowerIn`, `existsSigmaCentredNSVTowerSentence`: for some tower all these
  posets are `σ`-centred.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model), Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ZFFormula

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `IsIncOmega1TowerIn M v_A` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`, `ρ w1 = ω₁^M`). -/
def ZFFormula.isIncOmega1TowerF (w pw w1 A : ℕ) : ZFFormula :=
  .and (isFunc w1 pw A)
    (.and (ball w1 (ball (pw + 1) ((pairMemF 1 0 (A + 2)).imp (isInfSubOmegaF (w + 2) 0))))
      (ball w1 (ball (w1 + 1) ((ZFFormula.mem 1 0).imp
        (ball (pw + 2) ((pairMemF 2 0 (A + 3)).imp
          (ball (pw + 3) ((pairMemF 2 0 (A + 4)).imp
            (.and (almostSubsetF (w + 4) 1 0) (.not (almostSubsetF (w + 4) 0 1)))))))))))

theorem realize_isIncOmega1TowerF {w pw w1 A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = powersetIn M ZFSet.omega)
    (hw1 : ρ w1 = aleph1In M) (hAM : ρ A ∈ M) :
    Realize M (isIncOmega1TowerF w pw w1 A) ρ ↔ IsIncOmega1TowerIn M (ρ A) := by
  have hT := trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ powersetIn_mem omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [isIncOmega1TowerF, realize_and, realize_and, realize_isFunc hT hw1M hpwM hAM,
    IsIncOmega1TowerIn, hw1, ← hpw]
  refine and_congr_right fun hf ↦ ?_
  have hv {α : ZFSet.{u}} (hα : α ∈ aleph1In M) {P : ZFSet.{u} → Prop} :
      (∀ a ∈ ρ pw, ZFSet.pair α a ∈ ρ A → P a) ↔ P (apply (ρ A) α) :=
    ⟨fun h ↦ h _ (apply_mem_codomain hf hα) (pair_apply_mem (isFunction_of_isFunc hf)
      ((dom_eq_of_isFunc hf).symm ▸ hα)), fun h a _ ha ↦
      apply_eq_of_mem (isFunction_of_isFunc hf) ha ▸ h⟩
  refine and_congr ?_ ?_ <;> rw [realize_ball_of_transitive hT hw1M, hw1]
  · refine forall₂_congr fun α hα ↦ ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    refine .trans (forall₂_congr fun a ha ↦ ?_) (hv hα)
    rw [realize_imp, realize_pairMemF (by simpa using hAM),
      realize_isInfSubOmegaF (by simpa using hw) (hT hpwM ha)]
    rfl
  · refine forall₂_congr fun α hα ↦ ?_
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine forall₂_congr fun β hβ ↦ ?_
    rw [realize_imp, realize_mem, realize_ball_of_transitive hT (by simpa using hpwM)]
    refine imp_congr_right fun _ ↦ .trans (forall₂_congr fun a ha ↦ ?_)
      (hv hα (P := fun a ↦ AlmostSubset a _ ∧ ¬ AlmostSubset _ a))
    rw [realize_imp, realize_pairMemF (by simpa using hAM),
      realize_ball_of_transitive hT (by simpa using hpwM)]
    refine imp_congr_right fun _ ↦ .trans (forall₂_congr fun b hb ↦ ?_)
      (hv hβ (P := fun b ↦ AlmostSubset a b ∧ ¬ AlmostSubset b a))
    rw [realize_imp, realize_pairMemF (by simpa using hAM), realize_and, realize_not,
      realize_almostSubsetF (by simpa using hw) (hT hpwM ha),
      realize_almostSubsetF (by simpa using hw) (hT hpwM hb)]
    rfl

/-! ### The conditions of the posets -/

/-- `v_p` is a pair, and `φ` holds for its components as the variables `1` and `0`. -/
def ZFFormula.exPairF (p : ℕ) (φ : ZFFormula) : ZFFormula :=
  .ex (.ex (.and (isPair 1 0 (p + 2)) φ))

theorem realize_exPairF {p : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (hp : ρ p ∈ M) :
    Realize M (exPairF p φ) ρ ↔
      ∃ a b, ρ p = ZFSet.pair a b ∧ Realize M φ (envCons b (envCons a ρ)) := by
  have h (a b : ZFSet.{u}) : Realize M (.and (isPair 1 0 (p + 2)) φ) (envCons b (envCons a ρ)) ↔
      ρ p = ZFSet.pair a b ∧ Realize M φ (envCons b (envCons a ρ)) := by
    rw [realize_and, realize_isPair trans (by simpa using hp)]
    rfl
  refine ⟨fun ⟨a, _, b, _, hab⟩ ↦ ⟨a, b, (h a b).mp hab⟩, fun ⟨a, b, hab⟩ ↦ ?_⟩
  have hm := mem_of_pair_mem (hab.1 ▸ hp)
  exact ⟨a, hm.1, b, hm.2, (h a b).mpr hab⟩

/-- `v_n` belongs to the value of `v_A` at `v_α`. -/
def ZFFormula.memApplyF (A α n : ℕ) : ZFFormula :=
  .ex (.and (pairMemF (α + 1) 0 (A + 1)) (.mem (n + 1) 0))

theorem realize_memApplyF {A α n : ℕ} {ρ : ℕ → ZFSet.{u}} (hA : ρ A ∈ M) :
    Realize M (memApplyF A α n) ρ ↔ ρ n ∈ apply (ρ A) (ρ α) := by
  have h (a : ZFSet.{u}) : Realize M (.and (pairMemF (α + 1) 0 (A + 1)) (.mem (n + 1) 0))
      (envCons a ρ) ↔ ZFSet.pair (ρ α) a ∈ ρ A ∧ ρ n ∈ a := by
    rw [realize_and, realize_pairMemF (by simpa using hA)]
    rfl
  constructor
  · rintro ⟨a, -, ha⟩
    have ha := (h a).mp ha
    exact ZFSet.mem_sUnion.mpr ⟨a, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, ha.1⟩, ha.1⟩, ha.2⟩
  · intro hn
    obtain ⟨a, ha, hn⟩ := ZFSet.mem_sUnion.mp hn
    obtain ⟨har, ha⟩ := ZFSet.mem_sep.mp ha
    exact ⟨a, trans (ran_mem hA) har, (h a).mpr ⟨ha, hn⟩⟩

/-- The number `v_n` belongs to the basic set of the triple `v_t`. -/
def ZFFormula.basicHitF (A t n : ℕ) : ZFFormula :=
  exPairF t (exPairF 1 (.and (memApplyF (A + 4) 0 (n + 4))
    (.and (.not (memApplyF (A + 4) 1 (n + 4))) (.not (.mem (n + 4) 2)))))

theorem realize_basicHitF {A t n : ℕ} {ρ : ℕ → ZFSet.{u}} (hA : ρ A ∈ M) (ht : ρ t ∈ M) :
    Realize M (basicHitF A t n) ρ ↔ NSVBasicHit (ρ A) (ρ t) (ρ n) := by
  have h {a b c d : ZFSet.{u}} : Realize M (.and (memApplyF (A + 4) 0 (n + 4))
      (.and (.not (memApplyF (A + 4) 1 (n + 4))) (.not (.mem (n + 4) 2))))
      (envCons d (envCons c (envCons b (envCons a ρ)))) ↔ ρ n ∈ nsvBasicSet (ρ A) c d b := by
    rw [realize_and, realize_and, realize_not, realize_not, realize_memApplyF (by simpa using hA),
      realize_memApplyF (by simpa using hA), nsvBasicSet_mem_iff]
    rfl
  rw [basicHitF, realize_exPairF ht]
  constructor
  · rintro ⟨a, k, e, h'⟩
    obtain ⟨ξ, α, e', h'⟩ := (realize_exPairF (mem_of_pair_mem (e ▸ ht)).1).mp h'
    exact ⟨ξ, α, k, e.trans (congrArg (ZFSet.pair · k) e'), h.mp h'⟩
  · rintro ⟨ξ, α, k, e, h'⟩
    exact ⟨_, k, e, (realize_exPairF (mem_of_pair_mem (e ▸ ht)).1).mpr ⟨ξ, α, rfl, h.mpr h'⟩⟩

/-- `NSVDisjoint v_A v_F0 v_F1`. -/
def ZFFormula.nsvDisjointF (A F0 F1 : ℕ) : ZFFormula :=
  ball F0 (ball (F1 + 1) (all ((basicHitF (A + 3) 2 0).imp (.not (basicHitF (A + 3) 1 0)))))

theorem realize_nsvDisjointF {A F0 F1 : ℕ} {ρ : ℕ → ZFSet.{u}} (hA : ρ A ∈ M) (h0 : ρ F0 ∈ M)
    (h1 : ρ F1 ∈ M) : Realize M (nsvDisjointF A F0 F1) ρ ↔ NSVDisjoint (ρ A) (ρ F0) (ρ F1) := by
  rw [nsvDisjointF, realize_ball_of_transitive trans h0, nsvDisjoint_iff]
  refine forall₂_congr fun t₀ ht₀ ↦ ?_
  rw [realize_ball_of_transitive trans (by simpa using h1)]
  refine forall₂_congr fun t₁ ht₁ ↦ ?_
  have ht₀ := trans h0 ht₀
  rw [realize_all]
  refine .trans (forall₂_congr fun n _ ↦ ?_) (⟨fun h n hn ↦ h n (hn.mem_model hA ht₀) hn,
    fun h n _ ↦ h n⟩ : (∀ n ∈ M, NSVBasicHit _ t₀ n → ¬ NSVBasicHit _ t₁ n) ↔ _)
  rw [realize_imp, realize_not, realize_basicHitF (by simpa using hA) (by simpa using ht₀),
    realize_basicHitF (by simpa using hA) (by simpa using trans h1 ht₁)]
  rfl

/-- `v_t ∈ nsvTriplesIn M v_C` (assuming `ρ w = ω` and `ρ w1 = ω₁^M`). -/
def ZFFormula.memNSVTriplesF (w w1 C t : ℕ) : ZFFormula :=
  exPairF t (exPairF 1 (.and (.mem 1 (w1 + 4)) (.and (.mem 0 (w1 + 4)) (.and (.mem 2 (w + 4))
    (.and (.mem 1 0) (ball (C + 4) (.not (.and (.mem 2 0) (.or (.mem 0 1) (.eq 0 1))))))))))

theorem realize_memNSVTriplesF {w w1 C t : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (hC : ρ C ∈ M) (ht : ρ t ∈ M) :
    Realize M (memNSVTriplesF w w1 C t) ρ ↔ ρ t ∈ nsvTriplesIn M (ρ C) := by
  have h {a b c d : ZFSet.{u}} : Realize M (.and (.mem 1 (w1 + 4)) (.and (.mem 0 (w1 + 4))
      (.and (.mem 2 (w + 4)) (.and (.mem 1 0) (ball (C + 4)
        (.not (.and (.mem 2 0) (.or (.mem 0 1) (.eq 0 1)))))))))
      (envCons d (envCons c (envCons b (envCons a ρ)))) ↔ c ∈ aleph1In M ∧ d ∈ aleph1In M ∧
        b ∈ ZFSet.omega ∧ c ∈ d ∧ ∀ β ∈ ρ C, ¬ (c ∈ β ∧ (β ∈ d ∨ β = d)) := by
    rw [realize_and, realize_and, realize_and, realize_and,
      realize_ball_of_transitive trans (by simpa using hC), ← hw, ← hw1]
    simp only [realize_not, realize_and, realize_or]
    rfl
  rw [memNSVTriplesF, realize_exPairF ht, mem_nsvTriplesIn]
  constructor
  · rintro ⟨a, k, e, h'⟩
    obtain ⟨ξ, α, e', h'⟩ := (realize_exPairF (mem_of_pair_mem (e ▸ ht)).1).mp h'
    obtain ⟨h1, h2, h3, h4⟩ := h.mp h'
    exact ⟨ξ, h1, α, h2, k, h3, e.trans (congrArg (ZFSet.pair · k) e'), h4⟩
  · rintro ⟨ξ, h1, α, h2, k, h3, e, h4⟩
    exact ⟨_, k, e, (realize_exPairF (mem_of_pair_mem (e ▸ ht)).1).mpr
      ⟨ξ, α, rfl, h.mpr ⟨h1, h2, h3, h4⟩⟩⟩

/-- `v_p` is a condition of the poset of `v_A` and `v_C` (assuming `ρ w = ω` and
`ρ w1 = ω₁^M`). -/
def ZFFormula.memNSVPosetPF (w w1 A C p : ℕ) : ZFFormula :=
  exPairF p (.and (ball 1 (memNSVTriplesF (w + 3) (w1 + 3) (C + 3) 0))
    (.and (ball 0 (memNSVTriplesF (w + 3) (w1 + 3) (C + 3) 0))
      (.and (isFiniteF (w + 2) 1) (.and (isFiniteF (w + 2) 0) (nsvDisjointF (A + 2) 1 0)))))

theorem realize_memNSVPosetPF {w w1 A C p : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (hA : ρ A ∈ M) (hC : ρ C ∈ M)
    (hp : ρ p ∈ M) : Realize M (memNSVPosetPF w w1 A C p) ρ ↔ ρ p ∈ nsvPosetP M (ρ A) (ρ C) := by
  have h {F₀ F₁ : ZFSet.{u}} (e : ρ p = ZFSet.pair F₀ F₁) : Realize M
      (.and (ball 1 (memNSVTriplesF (w + 3) (w1 + 3) (C + 3) 0))
        (.and (ball 0 (memNSVTriplesF (w + 3) (w1 + 3) (C + 3) 0))
          (.and (isFiniteF (w + 2) 1) (.and (isFiniteF (w + 2) 0) (nsvDisjointF (A + 2) 1 0)))))
      (envCons F₁ (envCons F₀ ρ)) ↔ ρ p ∈ nsvPosetP M (ρ A) (ρ C) := by
    obtain ⟨h₀, h₁⟩ := mem_of_pair_mem (e ▸ hp)
    rw [e, pair_mem_nsvPosetP hC, realize_and, realize_and, realize_and, realize_and,
      realize_ball_of_transitive trans (by simpa using h₀), realize_ball_of_transitive trans h₁,
      realize_isFiniteF (by simpa using hw) (by simpa using h₀),
      realize_isFiniteF (by simpa using hw) h₁,
      realize_nsvDisjointF (by simpa using hA) (by simpa using h₀) h₁]
    have h' {F : ZFSet.{u}} (hF : F ∈ M) : (∀ t ∈ F, Realize M
        (memNSVTriplesF (w + 3) (w1 + 3) (C + 3) 0) (envCons t (envCons F₁ (envCons F₀ ρ)))) ↔
        F ⊆ nsvTriplesIn M (ρ C) :=
      forall₂_congr fun t ht ↦ realize_memNSVTriplesF (by simpa using hw) (by simpa using hw1)
        (by simpa using hC) (trans hF ht)
    have h2 := h' h₀
    have h3 := h' h₁
    exact ⟨fun ⟨a, b, c, d, g⟩ ↦ ⟨⟨h₀, h2.mp a, c⟩, ⟨h₁, h3.mp b, d⟩, g⟩,
      fun ⟨⟨_, a, c⟩, ⟨_, b, d⟩, g⟩ ↦ ⟨h2.mpr a, h3.mpr b, c, d, g⟩⟩
  rw [memNSVPosetPF, realize_exPairF hp]
  refine ⟨fun ⟨F₀, F₁, e, h'⟩ ↦ (h e).mp h', fun h' ↦ ?_⟩
  obtain ⟨F₀, -, F₁, -, e, -⟩ := mem_nsvPosetP.mp h'
  exact ⟨F₀, F₁, e, (h e).mpr h'⟩

/-- `v_P` and `v_le` are the set of conditions and the order of the poset of `v_A` and `v_C`
(assuming `ρ w = ω` and `ρ w1 = ω₁^M`). -/
def ZFFormula.isNSVPosetF (w w1 A C P le : ℕ) : ZFFormula :=
  .and (.all (.iff (.mem 0 (P + 1)) (memNSVPosetPF (w + 1) (w1 + 1) (A + 1) (C + 1) 0)))
    (.all (.iff (.mem 0 (le + 1)) (exPairF 0 (.and (.mem 1 (P + 3)) (.and (.mem 0 (P + 3))
      (exPairF 1 (exPairF 2 (.and (subset 1 3) (subset 0 2)))))))))

theorem realize_isNSVPosetF {w w1 A C P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (hA : ρ A ∈ M) (hC : ρ C ∈ M)
    (hP : ρ P ∈ M) (hle : ρ le ∈ M) : Realize M (isNSVPosetF w w1 A C P le) ρ ↔
      ρ P = (nsvPoset M (ρ A) (ρ C) hA hC).P ∧ ρ le = (nsvPoset M (ρ A) (ρ C) hA hC).le := by
  have hext {a b : ZFSet.{u}} (ha : a ∈ M) (hb : b ∈ M) : (∀ x ∈ M, x ∈ a ↔ x ∈ b) ↔ a = b :=
    ⟨fun h ↦ ZFSet.ext fun x ↦ ⟨fun hx ↦ (h x (trans ha hx)).mp hx,
      fun hx ↦ (h x (trans hb hx)).mpr hx⟩, fun h _ _ ↦ h ▸ Iff.rfl⟩
  rw [isNSVPosetF, realize_and, realize_all, realize_all,
    ← hext hP (nsvPoset M (ρ A) (ρ C) hA hC).P_mem, ← hext hle (nsvPoset M _ _ hA hC).le_mem]
  refine .trans (and_congr_left' (forall₂_congr fun p hp ↦ ?_)) (and_congr_right fun h ↦ ?_)
  · rw [realize_iff, realize_memNSVPosetPF (by simpa using hw) (by simpa using hw1)
      (by simpa using hA) (by simpa using hC) hp]
    rfl
  have h (p : ZFSet.{u}) : p ∈ ρ P ↔ p ∈ nsvPosetP M (ρ A) (ρ C) := by
    rw [(hext hP (nsvPoset M (ρ A) (ρ C) hA hC).P_mem).mp h]
    rfl
  refine forall₂_congr fun z hz ↦ ?_
  rw [realize_iff, realize_exPairF hz]
  have hle : z ∈ (nsvPoset M (ρ A) (ρ C) hA hC).le ↔ ∃ p q, z = ZFSet.pair p q ∧
      p ∈ nsvPosetP M (ρ A) (ρ C) ∧ q ∈ nsvPosetP M (ρ A) (ρ C) ∧ ∃ F₀ F₁, p = ZFSet.pair F₀ F₁ ∧
        ∃ G₀ G₁, q = ZFSet.pair G₀ G₁ ∧ G₀ ⊆ F₀ ∧ G₁ ⊆ F₁ :=
    ZFSet.mem_pairSep.trans ⟨fun ⟨p, hp, q, hq, e, h⟩ ↦ ⟨p, q, e, hp, hq, h⟩,
      fun ⟨p, q, e, hp, hq, h⟩ ↦ ⟨p, hp, q, hq, e, h⟩⟩
  refine iff_congr Iff.rfl (.trans (exists₂_congr fun p q ↦ and_congr_right fun e ↦ ?_) hle.symm)
  obtain rfl : z = _ := e
  have hpq := mem_of_pair_mem hz
  rw [realize_and, realize_and, realize_exPairF (by simpa using hpq.1)]
  refine and_congr (h p) (and_congr (h q) (exists₂_congr fun F₀ F₁ ↦
    and_congr_right fun _ ↦ ?_))
  rw [realize_exPairF (by simpa using hpq.2)]
  refine exists₂_congr fun G₀ G₁ ↦ and_congr_right fun e ↦ ?_
  obtain rfl : q = _ := e
  have hG := mem_of_pair_mem hpq.2
  rw [realize_and, realize_subset trans (by simpa using hG.1), realize_subset trans hG.2]
  rfl

/-! ### Sentences about all posets of a tower -/

/-- There is an increasing tower of length `ω₁` such that the formula `φ` holds for its posets for
all clubs. In `φ` the variables `0`, `1` and `6` stand for the order, the set of conditions and
`ω`. -/
def ZFFormula.existsTowerF (φ : ZFFormula) : ZFFormula :=
  .ex (.and (isOmega 0) (.ex (.and (isCardSuccF 1 0) (.ex (.and (isPowersetF 2 0)
    (.ex (.and (isIncOmega1TowerF 3 1 2 0) (.all ((isClubF 3 0).imp
      (.ex (.ex (.and (isNSVPosetF 6 5 3 2 1 0) φ))))))))))))

theorem satisfies_existsTowerF {φ : ZFFormula} {Φ : ForcingPoset M → Prop}
    (h : ∀ (ρ : ℕ → ZFSet.{u}) (Q : ForcingPoset M), ρ 0 = Q.le → ρ 1 = Q.P → ρ 6 = ZFSet.omega →
      (Realize M φ ρ ↔ Φ Q)) :
    Satisfies M (existsTowerF φ) ↔ ∃ A, ∃ hA : A ∈ M, IsIncOmega1TowerIn M A ∧
      ∀ C, ∀ hC : C ∈ M, IsClubIn M C → Φ (nsvPoset M A C hA hC) := by
  constructor
  · rintro ⟨w, hw, h1, w1, hw1, h2, pw, hpw, h3, A, hA, h4, h5⟩
    obtain rfl : w = _ := (realize_isOmega_iff trans hw).mp h1
    obtain rfl : w1 = _ := (realize_isCardSuccF_omega rfl hw1).mp h2
    obtain rfl : pw = powersetIn M ZFSet.omega := (realize_isPowersetF omega_mem hpw).mp h3
    refine ⟨A, hA, (realize_isIncOmega1TowerF rfl rfl rfl hA).mp h4, fun C hC hCc ↦ ?_⟩
    have h5 := (realize_all _ _ _).mp h5 C hC
    rw [realize_imp, realize_isClubF rfl hC] at h5
    obtain ⟨P, hP, le, hle, h6, h7⟩ := h5 hCc
    have h6 := (realize_isNSVPosetF rfl rfl hA hC hP hle).mp h6
    exact (h _ _ h6.2 h6.1 rfl).mp h7
  · rintro ⟨A, hA, hAt, h'⟩
    refine ⟨_, omega_mem, (realize_isOmega_iff trans omega_mem).mpr rfl, _, aleph1In_mem,
      (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl, _, powersetIn_mem omega_mem,
      (realize_isPowersetF omega_mem (powersetIn_mem omega_mem)).mpr rfl, A, hA,
      (realize_isIncOmega1TowerF rfl rfl rfl hA).mpr hAt, (realize_all _ _ _).mpr fun C hC ↦ ?_⟩
    rw [realize_imp, realize_isClubF rfl hC]
    let Q := nsvPoset M A C hA hC
    exact fun hCc ↦ ⟨Q.P, Q.P_mem, Q.le, Q.le_mem, (realize_isNSVPosetF rfl rfl hA hC Q.P_mem
      Q.le_mem).mpr ⟨rfl, rfl⟩, (h _ Q rfl rfl rfl).mpr (h' C hC hCc)⟩

/-- The sentence which says that some tower has posets with the countable chain condition. -/
def existsNSVTowerSentence : ZFFormula := existsTowerF (isCCCF 6 1 0)

theorem isSentence_existsNSVTowerSentence : existsNSVTowerSentence.IsSentence := rfl

theorem satisfies_existsNSVTowerSentence :
    Satisfies M existsNSVTowerSentence ↔ ExistsNSVTowerIn M :=
  satisfies_existsTowerF fun ρ Q h0 h1 h6 ↦ by
    rw [realize_isCCCF h6 (h1 ▸ Q.P_mem) (h0 ▸ Q.le_mem), h0, h1]
    rfl

/-- In `M` there is an increasing tower of length `ω₁` such that for each club `C ⊆ ω₁^M` in `M` the
poset of the tower and `C` is `σ`-centred. -/
def ExistsSigmaCentredNSVTowerIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∃ A, ∃ hAM : A ∈ M, IsIncOmega1TowerIn M A ∧
    ∀ C, ∀ hCM : C ∈ M, IsClubIn M C → IsSigmaCentredIn M (nsvPoset M A C hAM hCM)

theorem existsSigmaCentredNSVTowerIn_implies_existsNSVTowerIn
    (h : ExistsSigmaCentredNSVTowerIn M) : ExistsNSVTowerIn M :=
  let ⟨A, hA, hAt, h⟩ := h
  ⟨A, hA, hAt, fun C hC hCc ↦ isSigmaCentredIn_implies_hasCCC _ (h C hC hCc)⟩

/-- The sentence which says that some tower has `σ`-centred posets. -/
def existsSigmaCentredNSVTowerSentence : ZFFormula := existsTowerF (isSigmaCentredF 6 1 0)

theorem isSentence_existsSigmaCentredNSVTowerSentence :
    existsSigmaCentredNSVTowerSentence.IsSentence := rfl

theorem satisfies_existsSigmaCentredNSVTowerSentence :
    Satisfies M existsSigmaCentredNSVTowerSentence ↔ ExistsSigmaCentredNSVTowerIn M :=
  satisfies_existsTowerF fun ρ Q h0 h1 h6 ↦ by
    rw [realize_isSigmaCentredF h6 (h1 ▸ Q.P_mem) (h0 ▸ Q.le_mem), h0, h1]
    rfl

end TopologyByExample.Forcing
