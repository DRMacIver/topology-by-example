/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Soundness
public import TopologyByExample.Forcing.Examples.ModelProfiles

/-!
# First-Order Sentences and Syntactic Independence for All 12 Axioms

This file defines closed first-order `ZFFormula` sentences for all 12 set-theoretic axioms used
across `TopologyByExample`, proves that each sentence is equivalent to the corresponding internal
predicate in every `[TransitiveModel M]`, and combines our four countable transitive models
(`L`, `L[Add(ω, ω₂)]`, `L[Add(ω, ℵ_ω)]`, and the Solovay–Tennenbaum `MA(ℵ₁)` iteration) with
first-order soundness (`Provable.satisfies_of_sentences`) to prove full syntactic independence from
`zfcTheory` for every single one of the 12 axioms (24 unprovability theorems):

1. `CH` (`chSentence` from `Soundness.lean`)
2. `𝔠 = ℵ₂` (`continuumEqAleph2Sentence`)
3. `ℵ₂ < 𝔠` (`continuumGtAleph2Sentence`)
4. `ℵ_ω ≤ 𝔠` (`continuumGeAlephOmegaSentence`)
5. `ℵ_ω ≤ 2^𝔠` (`powerContinuumGeAlephOmegaSentence`)
6. `2^{ℵ₁} = 𝔠` (`powerAleph1EqContinuumSentence`)
7. `𝔟 = ℵ₁` (`boundingNumberEqAleph1Sentence`)
8. `𝔱 = ℵ₁` (`towerNumberEqAleph1Sentence`)
9. `𝔱 = 𝔠` (`towerNumberEqContinuumSentence`)
10. `♢` (`diamondSentence`)
11. Existence of a normal binary Souslin tree (`existsBinarySouslinTreeSentence`)
12. `♣*` (`clubGuessingStarSentence`)

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Von Neumann Successor Helpers -/

/-- Von Neumann ordinal successor `x + 1 = insert x x`. -/
def zfSucc (x : ZFSet.{u}) : ZFSet.{u} := insert x x

lemma mem_zfSucc {x z : ZFSet.{u}} : z ∈ zfSucc x ↔ z = x ∨ z ∈ x := ZFSet.mem_insert_iff

lemma mem_zfSucc_self (x : ZFSet.{u}) : x ∈ zfSucc x := ZFSet.mem_insert_iff.mpr (Or.inl rfl)

lemma isOrdinal_zfSucc {x : ZFSet.{u}} (hx : ZFSet.IsOrdinal x) : ZFSet.IsOrdinal (zfSucc x) :=
  ZFSet.isOrdinal_succ hx

/-- Binary union of two sets of size `≤ κ` has size `≤ κ` (for an infinite cardinal `κ ∈ M`). -/
lemma hasInjectionIn_union_of_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ a b : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hWκ : ZFSet.omega.{u} ⊆ κ)
    (ha : a ∈ M) (hb : b ∈ M)
    (haκ : HasInjectionIn M a κ) (hbκ : HasInjectionIn M b κ) :
    HasInjectionIn M (a ∪ b) κ := by
  have hT := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  obtain ⟨fa, hfaM, hfaInj⟩ := haκ
  obtain ⟨fb, hfbM, hfbInj⟩ := hbκ
  have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
  have h1M : ({∅} : ZFSet.{u}) ∈ M := TransitiveModel.singleton_mem h0M
  have h0κ : (∅ : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 0)
  have h1κ : ({∅} : ZFSet.{u}) ∈ κ := hWκ (zfNat_mem_omega 1)
  have hU : a ∪ b ∈ M := TransitiveModel.union_mem ha hb
  have hKK : ZFSet.prod κ κ ∈ M := TransitiveModel.prod_mem hκM hκM
  let g := ZFSet.sep (fun z =>
      ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
        ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
         (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb)))
    (ZFSet.prod (a ∪ b) (ZFSet.prod κ κ))
  have hgM : g ∈ M := by
    have hD : Definable1 M (fun z =>
        ∃ x ∈ a ∪ b, ∃ pr ∈ ZFSet.prod κ κ, z = ZFSet.pair x pr ∧
          ((x ∈ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair ∅ ξ ∧ ZFSet.pair x ξ ∈ fa) ∨
           (x ∉ a ∧ ∃ ξ ∈ κ, pr = ZFSet.pair {∅} ξ ∧ ZFSet.pair x ξ ∈ fb))) :=
      (Delta0Pred.bex_const hT hU
        (Delta0Pred.bex_const hT hKK
          ((Delta0Pred.isPair hT hNe 1 0 2).and
            (((Delta0Pred.mem_const ha 1).and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h0M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfaM 2 0)))).or
             ((Delta0Pred.mem_const ha 1).not.and
              (Delta0Pred.bex_const hT hκM
                ((((Delta0Pred.isPair hT hNe 0 1 2).spec h1M).reindex
                  (fun | 0 => 0 | 1 => 1 | n => n)).and
                  (Delta0Pred.pair_mem_const hT hNe hfbM 2 0)))))))).toDefinable.of_iff
        fun _ _ => by simp only [Function.comp_apply, envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hD (TransitiveModel.prod_mem hU hKK)
  have hgInj : IsInjection (a ∪ b) (ZFSet.prod κ κ) g := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ pr _ h1 h2 => ?_⟩
    · by_cases hxa : x ∈ a
      · obtain ⟨ξ, hxξ, _⟩ := hfaInj.1.2 x hxa
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfaInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair ∅ ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩⟩,
           x, hx, ZFSet.pair ∅ ξ, ZFSet.pair_mem_prod.mpr ⟨h0κ, hξκ⟩, rfl,
           Or.inl ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨_, ξ', _, rfl, hxξ'⟩ | ⟨hna, _⟩
        · rw [(isFunction_of_isFunc hfaInj.1).2 x ξ' ξ hxξ' hxξ]
        · exact (hna hxa).elim
      · have hxb : x ∈ b := (ZFSet.mem_union.mp hx).resolve_left hxa
        obtain ⟨ξ, hxξ, _⟩ := hfbInj.1.2 x hxb
        have hξκ : ξ ∈ κ := (ZFSet.pair_mem_prod.mp (hfbInj.1.1 hxξ)).2
        refine ⟨ZFSet.pair {∅} ξ, ZFSet.mem_sep.mpr
          ⟨ZFSet.pair_mem_prod.mpr ⟨hx, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩⟩,
           x, hx, ZFSet.pair {∅} ξ, ZFSet.pair_mem_prod.mpr ⟨h1κ, hξκ⟩, rfl,
           Or.inr ⟨hxa, ξ, hξκ, rfl, hxξ⟩⟩, fun pr' hpr' => ?_⟩
        obtain ⟨_, _, _, _, _, hp', hcase⟩ := ZFSet.mem_sep.mp hpr'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp'
        rcases hcase with ⟨ha', _⟩ | ⟨_, ξ', _, rfl, hxξ'⟩
        · exact (hxa ha').elim
        · rw [(isFunction_of_isFunc hfbInj.1).2 x ξ' ξ hxξ' hxξ]
    · obtain ⟨_, _, _, _, _, hp1, hc1⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1
      obtain ⟨_, _, _, _, _, hp2, hc2⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      rcases hc1 with ⟨ha1, ξ1, hξ1, rfl, hf1⟩ | ⟨hna1, ξ1, hξ1, rfl, hf1⟩
      · rcases hc2 with ⟨ha2, ξ2, _, hpeq, hf2⟩ | ⟨_, ξ2, _, hpeq, _⟩
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfaInj.2 x₁ ha1 x₂ ha2 ξ1 hξ1 hf1 hf2
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [← (ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
      · rcases hc2 with ⟨_, _, _, hpeq, _⟩ | ⟨hna2, ξ2, _, hpeq, hf2⟩
        · have h0 : (∅ : ZFSet.{u}) ∈ ({∅} : ZFSet.{u}) := ZFSet.mem_singleton.mpr rfl
          rw [(ZFSet.pair_inj.mp hpeq).1] at h0
          exact (ZFSet.notMem_empty ∅ h0).elim
        · obtain ⟨_, rfl⟩ := ZFSet.pair_inj.mp hpeq
          exact hfbInj.2 x₁ ((ZFSet.mem_union.mp hx₁).resolve_left hna1)
            x₂ ((ZFSet.mem_union.mp hx₂).resolve_left hna2) ξ1 hξ1 hf1 hf2
  exact hasInjectionIn_trans hU hKK hκM ⟨g, hgM, hgInj⟩
    (hasInjectionIn_card_prod_self hκM hκCard hWκ)

/-! ### Generic Soundness Corollaries -/

/-- If a closed sentence `φ` fails in some countable transitive model of ZFC, then `ZFC` does not
prove `φ`. -/
theorem not_provable_zfc_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, ¬ Satisfies M.carrier φ) :
    ¬ Provable zfcTheory φ := by
  intro hprov
  obtain ⟨M, hnot⟩ := h
  exact hnot (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory)

/-- If a closed sentence `φ` holds in some countable transitive model of ZFC, then `ZFC` does not
prove `¬ φ` (i.e., `φ` is consistent with `ZFC`). -/
theorem not_provable_zfc_not_of_ctm {φ : ZFFormula}
    (h : ∃ M : CTM.{0}, Satisfies M.carrier φ) :
    ¬ Provable zfcTheory (.not φ) := by
  intro hprov
  obtain ⟨M, hsat⟩ := h
  exact (hprov.satisfies_of_sentences isSentence_zfcTheory satisfies_zfcTheory) hsat

/-! ### First-Order Building Blocks -/

section BuildingBlocks

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- `ZFSet.pair v_x v_y ∈ v_f`. -/
def ZFFormula.pairMemF (x y f : ℕ) : ZFFormula :=
  bex f (isPair (x + 1) (y + 1) 0)

theorem realize_pairMemF {x y f : ℕ} {ρ : ℕ → ZFSet.{u}} (hf : ρ f ∈ M) :
    Realize M (pairMemF x y f) ρ ↔ ZFSet.pair (ρ x) (ρ y) ∈ ρ f := by
  have hT := TransitiveModel.trans (M := M)
  rw [pairMemF, realize_bex_of_transitive hT hf]
  constructor
  · rintro ⟨p, hpf, hp⟩
    rw [realize_isPair hT (hT hf hpf)] at hp
    simpa only using hp ▸ hpf
  · intro hxy
    exact ⟨ZFSet.pair (ρ x) (ρ y), hxy, (realize_isPair hT (hT hf hxy)).mpr rfl⟩

/-- `v_x ∈ dom v_t`. -/
def ZFFormula.memDomF (x t : ℕ) : ZFFormula :=
  bex t (bex 0 (bex 0 (isPair (x + 3) 0 2)))

theorem realize_memDomF {x t : ℕ} {ρ : ℕ → ZFSet.{u}} (ht : ρ t ∈ M) :
    Realize M (memDomF x t) ρ ↔ ρ x ∈ dom (ρ t) := by
  have hT := TransitiveModel.trans (M := M)
  rw [memDomF, realize_bex_of_transitive hT ht, mem_dom]
  constructor
  · rintro ⟨p, hpt, hp⟩
    rw [realize_bex_of_transitive hT (hT ht hpt)] at hp
    obtain ⟨u, hup, hu⟩ := hp
    rw [realize_bex_of_transitive hT (hT (hT ht hpt) hup)] at hu
    obtain ⟨y, _, hy⟩ := hu
    rw [realize_isPair hT (by simpa using hT ht hpt)] at hy
    simp only [envCons_zero, envCons_succ] at hy
    exact ⟨y, hy ▸ hpt⟩
  · rintro ⟨y, hxy⟩
    refine ⟨ZFSet.pair (ρ x) y, hxy, ?_⟩
    rw [realize_bex_of_transitive hT (hT ht hxy)]
    refine ⟨{ρ x, y}, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
    rw [realize_bex_of_transitive hT (hT (hT ht hxy) (ZFSet.mem_pair.mpr (Or.inr rfl)))]
    exact ⟨y, ZFSet.mem_pair.mpr (Or.inr rfl),
      (realize_isPair hT (by simpa using hT ht hxy)).mpr rfl⟩

/-- `v_w = apply v_f v_x` (valid for arbitrary `f, x, w ∈ M`). -/
def ZFFormula.isApplyF (f x w : ℕ) : ZFFormula :=
  .and
    (ball w (bex (f + 1) (bex 0 (bex 0 (.and (isPair (x + 4) 0 2) (.mem 3 0))))))
    (ball f (ball 0 (ball 0 ((isPair (x + 3) 0 2).imp (ball 0 (.mem 0 (w + 4)))))))

theorem realize_isApplyF {f x w : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hf : ρ f ∈ M) (hw : ρ w ∈ M) :
    Realize M (isApplyF f x w) ρ ↔ ρ w = apply (ρ f) (ρ x) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isApplyF, realize_and, realize_ball_of_transitive hT hw, realize_ball_of_transitive hT hf]
  constructor
  · rintro ⟨h1, h2⟩
    ext z; rw [apply, ZFSet.mem_sUnion]; constructor
    · intro hzw
      have hz := h1 z hzw
      rw [realize_bex_of_transitive hT (by simpa using hf)] at hz
      obtain ⟨p, hpf, hp⟩ := hz
      rw [realize_bex_of_transitive hT (hT hf hpf)] at hp
      obtain ⟨u, hup, hu⟩ := hp
      rw [realize_bex_of_transitive hT (hT (hT hf hpf) hup)] at hu
      obtain ⟨y, _, hy⟩ := hu
      rw [realize_and, realize_isPair hT (by simpa using hT hf hpf), realize_mem] at hy
      simp only [envCons_zero, envCons_succ] at hy
      exact ⟨y, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨ρ x, hy.1 ▸ hpf⟩, hy.1 ▸ hpf⟩, hy.2⟩
    · rintro ⟨y, hysep, hzy⟩
      have hxy : ZFSet.pair (ρ x) y ∈ ρ f := (ZFSet.mem_sep.mp hysep).2
      have hp := h2 (ZFSet.pair (ρ x) y) hxy
      rw [realize_ball_of_transitive hT (hT hf hxy)] at hp
      have hu := hp {ρ x, y} (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_ball_of_transitive hT (hT (hT hf hxy) (ZFSet.mem_pair.mpr (Or.inr rfl)))] at hu
      have hy := hu y (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_imp, realize_isPair hT (by simpa using hT hf hxy),
        realize_ball_of_transitive hT (hT (hT (hT hf hxy) (ZFSet.mem_pair.mpr (Or.inr rfl)))
          (ZFSet.mem_pair.mpr (Or.inr rfl)))] at hy
      exact hy rfl z hzy
  · intro heq; rw [heq]; refine ⟨fun z hz => ?_, fun p hpf => ?_⟩
    · obtain ⟨y, hysep, hzy⟩ := ZFSet.mem_sUnion.mp hz
      have hxy : ZFSet.pair (ρ x) y ∈ ρ f := (ZFSet.mem_sep.mp hysep).2
      rw [realize_bex_of_transitive hT (by simpa using hf)]
      refine ⟨ZFSet.pair (ρ x) y, hxy, ?_⟩
      rw [realize_bex_of_transitive hT (hT hf hxy)]
      refine ⟨{ρ x, y}, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
      rw [realize_bex_of_transitive hT (hT (hT hf hxy) (ZFSet.mem_pair.mpr (Or.inr rfl)))]
      exact ⟨y, ZFSet.mem_pair.mpr (Or.inr rfl), by
        rw [realize_and, realize_isPair hT (by simpa using hT hf hxy), realize_mem]
        exact ⟨rfl, hzy⟩⟩
    · rw [realize_ball_of_transitive hT (hT hf hpf)]
      intro u hup
      rw [realize_ball_of_transitive hT (hT (hT hf hpf) hup)]
      intro y hyu
      rw [realize_imp, realize_isPair hT (by simpa using hT hf hpf),
        realize_ball_of_transitive hT (hT (hT (hT hf hpf) hup) hyu)]
      intro hpeq z hzy
      simp only [envCons_zero, envCons_succ] at hpeq
      have hxy : ZFSet.pair (ρ x) y ∈ ρ f := hpeq ▸ hpf
      rw [realize_mem]; simp only [envCons_zero, envCons_succ, heq, apply]
      apply ZFSet.mem_sUnion.mpr
      refine ⟨y, ?_, hzy⟩
      rw [ZFSet.mem_sep]
      exact ⟨mem_ran.mpr ⟨ρ x, hxy⟩, hxy⟩

/-- `v_κ = cardSuccIn M v_a`. -/
def ZFFormula.isCardSuccF (a κ : ℕ) : ZFFormula :=
  .and (isOrdinal κ) (.and (.not (hasInjectionF κ a)) (ball κ (hasInjectionF 0 (a + 1))))

theorem realize_isCardSuccF {a κ : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hκ : ρ κ ∈ M) :
    Realize M (isCardSuccF a κ) ρ ↔ ρ κ = cardSuccIn M (ρ a) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCardSuccF, realize_and, realize_and, realize_isOrdinal hT hκ,
    realize_not, realize_hasInjectionF hT hκ ha, realize_ball_of_transitive hT hκ]
  constructor
  · rintro ⟨hord, hno, hmin⟩
    refine eq_cardSuccIn_of_char ha hord hno fun α hα => ?_
    have h := hmin α hα
    rw [realize_hasInjectionF hT (hT hκ hα) (by simpa using ha)] at h
    exact h
  · intro heq; rw [heq]
    refine ⟨isOrdinal_cardSuccIn ha, not_hasInjectionIn_cardSuccIn ha, fun α hα => ?_⟩
    rw [realize_hasInjectionF hT (hT (cardSuccIn_mem ha) hα) (by simpa using ha)]
    exact hasInjectionIn_of_mem_cardSuccIn ha hα

theorem realize_isCardSuccF_omega {w w1 : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 ∈ M) :
    Realize M (isCardSuccF w w1) ρ ↔ ρ w1 = aleph1In M := by
  rw [realize_isCardSuccF (hw ▸ TransitiveModel.omega_mem) hw1, hw]; rfl

theorem realize_isCardSuccF_aleph1 {w1 w2 : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw1 : ρ w1 = aleph1In M) (hw2 : ρ w2 ∈ M) :
    Realize M (isCardSuccF w1 w2) ρ ↔ ρ w2 = aleph2In M := by
  rw [realize_isCardSuccF (hw1 ▸ aleph1In_mem) hw2, hw1]; rfl

/-- First-order formula expressing `IsCardinalIn M v_κ`. -/
def ZFFormula.isCardInF (κ : ℕ) : ZFFormula :=
  .and (isOrdinal κ) (ball κ (.not (hasInjectionF (κ + 1) 0)))

theorem realize_isCardInF {κ : ℕ} {ρ : ℕ → ZFSet.{u}} (hκM : ρ κ ∈ M) :
    Realize M (isCardInF κ) ρ ↔ IsCardinalIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isCardInF, realize_and, realize_isOrdinal hT hκM, realize_ball_of_transitive hT hκM,
    IsCardinalIn]
  refine and_congr_right fun _ => forall_congr' fun α => imp_congr_right fun hα => ?_
  rw [realize_not, realize_hasInjectionF hT (by simpa using hκM) (hT hκM hα)]
  simp only [envCons_zero, envCons_succ]

/-- Closed first-order sentence expressing the Generalized Continuum Hypothesis (`GCHIn M`). -/
def gchSentence : ZFFormula :=
  .all (.imp (isOmega 0)
    (.all (.imp (.and (isCardInF 0) (subset 1 0))
      (.ex (.ex (.and (isPowersetF 2 1) (.and (isCardSuccF 2 0) (hasInjectionF 1 0))))))))

theorem isSentence_gchSentence : gchSentence.IsSentence := rfl

theorem satisfies_gchSentence_iff :
    Satisfies M gchSentence ↔ GCHIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  rw [Satisfies, gchSentence, realize_all]
  constructor
  · intro h κ hκM hκCard hWκ
    have h1 := h ZFSet.omega hW
    rw [realize_imp, realize_isOmega_iff hT hW] at h1
    have h2 := (realize_all _ _ _).mp (h1 rfl) κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)] at h2
    obtain ⟨pκ, hpκM, h3⟩ := (realize_ex _ _ _).mp (h2 ⟨hκCard, hWκ⟩)
    obtain ⟨κp, hκpM, h4⟩ := (realize_ex _ _ _).mp h3
    rw [realize_and, realize_and] at h4
    obtain ⟨hpEq, hκpEq, hInj⟩ := h4
    rw [realize_isPowersetF (by simpa using hκM) (by simpa using hpκM)] at hpEq
    rw [realize_isCardSuccF (by simpa using hκM) hκpM] at hκpEq
    rw [realize_hasInjectionF hT (by simpa using hpκM) hκpM] at hInj
    simp only [envCons_zero, envCons_succ] at hpEq hκpEq hInj
    rw [← hpEq, ← hκpEq]
    exact hInj
  · intro hGCH w hwM
    rw [realize_imp, realize_isOmega_iff hT hwM]
    intro rfl
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_and, realize_isCardInF hκM,
      realize_subset hT (by simpa using hW)]
    rintro ⟨hκCard, hWκ⟩
    rw [realize_ex]
    refine ⟨TransitiveModel.powersetIn M κ, TransitiveModel.powersetIn_mem hκM, ?_⟩
    rw [realize_ex]
    refine ⟨cardSuccIn M κ, cardSuccIn_mem hκM, ?_⟩
    rw [realize_and, realize_and,
      realize_isPowersetF (by simpa using hκM) (by simpa using TransitiveModel.powersetIn_mem hκM),
      realize_isCardSuccF (by simpa using hκM) (cardSuccIn_mem hκM),
      realize_hasInjectionF hT (by simpa using TransitiveModel.powersetIn_mem hκM)
        (cardSuccIn_mem hκM)]
    simp only [envCons_zero, envCons_succ]
    exact ⟨trivial, trivial, hGCH κ hκM hκCard hWκ⟩

/-- `v_{aω} = alephOmegaIn M` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isAlephOmegaF (w aω : ℕ) : ZFFormula :=
  .ex (.and (isFunc (w + 1) (aω + 1) 0)
    (.and (ball (w + 1) ((isEmpty 0).imp (pairMemF 0 (w + 2) 1)))
      (.and (ball (w + 1) (ball (w + 2) ((isSucc 1 0).imp
        (ball (aω + 3) ((pairMemF 2 0 3).imp
          (ball (aω + 4) ((pairMemF 2 0 4).imp (isCardSuccF 1 0))))))))
        (.and (ball (aω + 1) (bex (w + 2) (bex (aω + 3) (.and (pairMemF 1 0 3) (.mem 2 0)))))
          (ball (w + 1) (ball (aω + 2) ((pairMemF 1 0 2).imp (subset 0 (aω + 3)))))))))

theorem realize_isAlephOmegaF {w aω : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (haω : ρ aω ∈ M) :
    Realize M (isAlephOmegaF w aω) ρ ↔ ρ aω = alephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hwM : ρ w ∈ M := hw ▸ hW
  rw [isAlephOmegaF, realize_ex]
  constructor
  · rintro ⟨s, hsM, hsFunc, h0, hStep, hCov, hSub⟩
    rw [realize_isFunc hT (by simpa using hwM) (by simpa using haω) hsM] at hsFunc
    simp only [envCons_zero, envCons_succ, hw] at hsFunc
    have hVal : ∀ k : ℕ, apply s (zfNat.{u} k) = alephNatIn M k := by
      intro k; induction k with
      | zero =>
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at h0
        simp only [envCons_succ, hw] at h0
        have h := h0 ∅ ZFSet.omega_zero
        rw [realize_imp, realize_isEmpty hT (TransitiveModel.empty_mem M),
          realize_pairMemF (by simpa using hsM)] at h
        have hpair : ZFSet.pair ∅ ZFSet.omega ∈ s := by simpa [hw] using h rfl
        exact apply_eq_of_mem (isFunction_of_isFunc hsFunc) hpair
      | succ k ih =>
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at hStep
        simp only [envCons_succ, hw] at hStep
        have h1 := hStep (zfNat k) (zfNat_mem_omega k)
        rw [realize_ball_of_transitive hT (by simpa using hwM)] at h1
        simp only [envCons_succ, hw] at h1
        have h2 := h1 (zfNat (k + 1)) (zfNat_mem_omega (k + 1))
        rw [realize_imp,
          realize_isSucc hT (x := 1) (y := 0) (by simpa using hT hW (zfNat_mem_omega k))
            (hT hW (zfNat_mem_omega (k + 1)))] at h2
        have h3 := h2 rfl
        rw [realize_ball_of_transitive hT (by simpa using haω)] at h3
        simp only [envCons_succ] at h3
        have hp1 := pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega k)
        have hκ1 : apply s (zfNat k) ∈ ρ aω := (ZFSet.pair_mem_prod.mp (hsFunc.1 hp1)).2
        have h4 := h3 _ hκ1
        rw [realize_imp, realize_pairMemF (by simpa using hsM)] at h4
        have h5 := h4 hp1
        rw [realize_ball_of_transitive hT (by simpa using haω)] at h5
        simp only [envCons_succ] at h5
        have hp2 := pair_apply_mem (isFunction_of_isFunc hsFunc)
          ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega (k + 1))
        have hκ2 : apply s (zfNat (k + 1)) ∈ ρ aω := (ZFSet.pair_mem_prod.mp (hsFunc.1 hp2)).2
        have h6 := h5 _ hκ2
        rw [realize_imp, realize_pairMemF (by simpa using hsM)] at h6
        have h7 := h6 hp2
        rw [realize_isCardSuccF (by simpa using hT haω hκ1) (hT haω hκ2)] at h7
        simpa only [alephNatIn, ih, envCons_zero, envCons_succ] using h7
    ext x; rw [mem_alephOmegaIn_iff]; constructor
    · intro hx
      rw [realize_ball_of_transitive hT (by simpa using haω)] at hCov
      simp only [envCons_succ] at hCov
      have h1 := hCov x hx
      rw [realize_bex_of_transitive hT (by simpa using hwM)] at h1
      simp only [envCons_succ, hw] at h1
      obtain ⟨n, hn, h2⟩ := h1
      rw [realize_bex_of_transitive hT (by simpa using haω)] at h2
      obtain ⟨κ, _, h3⟩ := h2
      rw [realize_and, realize_pairMemF (by simpa using hsM), realize_mem] at h3
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem (isFunction_of_isFunc hsFunc) h3.1).symm.trans (hVal k)
      exact ⟨k, hκeq ▸ h3.2⟩
    · rintro ⟨k, hxk⟩
      rw [realize_ball_of_transitive hT (by simpa using hwM)] at hSub
      simp only [envCons_succ, hw] at hSub
      have h1 := hSub (zfNat k) (zfNat_mem_omega k)
      rw [realize_ball_of_transitive hT (by simpa using haω)] at h1
      simp only [envCons_succ] at h1
      have hp := pair_apply_mem (isFunction_of_isFunc hsFunc)
        ((dom_eq_of_isFunc hsFunc).symm ▸ zfNat_mem_omega k)
      have h2 := h1 _ (ZFSet.pair_mem_prod.mp (hsFunc.1 hp)).2
      rw [realize_imp, realize_pairMemF (by simpa using hsM),
        realize_subset hT (hT haω (ZFSet.pair_mem_prod.mp (hsFunc.1 hp)).2)] at h2
      exact h2 hp (hVal k ▸ hxk)
  · intro heq
    have hsFunc : ZFSet.IsFunc ZFSet.omega (alephOmegaIn M) (alephSeqIn M) := by
      refine ⟨fun p hp => ?_, fun n hn => ?_⟩
      · obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hp
        obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hEq := (apply_eq_of_mem isFunction_alephSeqIn hp).symm.trans
          (apply_alephSeqIn_zfNat k)
        exact ZFSet.pair_mem_prod.mpr ⟨hn, hEq ▸ alephNatIn_mem_alephOmegaIn k⟩
      · obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
        have hp := pair_apply_mem isFunction_alephSeqIn (dom_alephSeqIn (M := M) ▸ hn)
        exact ⟨apply (alephSeqIn M) (zfNat k), hp, fun y hy =>
          isFunction_alephSeqIn.2 _ y _ hy hp⟩
    refine ⟨alephSeqIn M, alephSeqIn_mem, ?_, ?_, ?_, ?_, ?_⟩
    · rw [realize_isFunc hT (by simpa using hwM) (by simpa using haω) alephSeqIn_mem]
      simpa only [envCons_succ, hw, heq, envCons_zero] using hsFunc
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      intro z hz
      rw [realize_imp, realize_isEmpty hT (hT hwM hz),
        realize_pairMemF (by simpa using alephSeqIn_mem)]
      simp only [envCons_zero, envCons_succ, hw]
      rintro rfl
      have h0 : apply (alephSeqIn M) (zfNat.{u} 0) = ZFSet.omega := apply_alephSeqIn_zfNat 0
      exact h0 ▸ pair_apply_mem isFunction_alephSeqIn
        (dom_alephSeqIn (M := M) ▸ ZFSet.omega_zero)
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      intro n hn
      rw [realize_ball_of_transitive hT (by simpa using hwM)]
      intro m hm
      rw [realize_imp, realize_isSucc hT (by simpa using hT hW hn) (hT hwM hm)]
      intro hmn
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ hκ
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem)]
      intro hnκ
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ' hκ'
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem)]
      intro hmκ'
      rw [realize_isCardSuccF (by simpa using hT haω hκ) (hT haω hκ')]
      simp only [envCons_zero, envCons_succ] at hmn hnκ hmκ' ⊢
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hmeq : m = zfNat (k + 1) := hmn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem isFunction_alephSeqIn hnκ).symm.trans (apply_alephSeqIn_zfNat k)
      have hκ'eq : κ' = alephNatIn M (k + 1) :=
        (apply_eq_of_mem isFunction_alephSeqIn (hmeq ▸ hmκ')).symm.trans
          (apply_alephSeqIn_zfNat (k + 1))
      rw [hκeq, hκ'eq]; rfl
    · rw [realize_ball_of_transitive hT (by simpa using haω)]
      simp only [envCons_succ, heq]
      intro x hx
      obtain ⟨k, hxk⟩ := mem_alephOmegaIn_iff.mp hx
      rw [realize_bex_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      refine ⟨zfNat k, zfNat_mem_omega k, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using haω)]
      simp only [envCons_succ, heq]
      refine ⟨alephNatIn M k, alephNatIn_mem_alephOmegaIn k, ?_⟩
      rw [realize_and, realize_pairMemF (by simpa using alephSeqIn_mem), realize_mem]
      exact ⟨(apply_alephSeqIn_zfNat (M := M) k) ▸ pair_apply_mem isFunction_alephSeqIn
        (dom_alephSeqIn (M := M) ▸ zfNat_mem_omega k), hxk⟩
    · rw [realize_ball_of_transitive hT (by simpa using hwM)]
      simp only [envCons_succ, hw]
      intro n hn
      rw [realize_ball_of_transitive hT (by simpa using haω)]
      intro κ hκ
      rw [realize_imp, realize_pairMemF (by simpa using alephSeqIn_mem),
        realize_subset hT (hT haω hκ)]
      simp only [envCons_zero, envCons_succ, heq]
      intro hnκ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
      have hκeq : κ = alephNatIn M k :=
        (apply_eq_of_mem isFunction_alephSeqIn hnκ).symm.trans (apply_alephSeqIn_zfNat k)
      exact hκeq ▸ alephNatIn_subset_alephOmegaIn k

/-- `v_W = omegaFunsIn M` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isOmegaFunsF (w W : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (W + 1)).iff (isFunc (w + 1) (w + 1) 0))

theorem realize_isOmegaFunsF {w W : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hW : ρ W ∈ M) :
    Realize M (isOmegaFunsF w W) ρ ↔ ρ W = omegaFunsIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isOmegaFunsF, realize_all]
  constructor
  · intro hall; ext f; rw [mem_omegaFunsIn]; constructor
    · intro hf
      have hfM := hT hW hf
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM] at h
      exact ⟨hfM, hw ▸ h.mp hf⟩
    · rintro ⟨hfM, hfF⟩
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM] at h
      exact h.mpr (by simpa [hw] using hfF)
  · intro heq f hfM
    rw [realize_iff, realize_mem,
      realize_isFunc hT (by simpa using hwM) (by simpa using hwM) hfM]
    simp only [envCons_zero, envCons_succ, hw, heq, mem_omegaFunsIn]
    exact ⟨And.right, fun h => ⟨hfM, h⟩⟩

/-- `EventuallyLe v_f v_g` (assuming `ρ w = ω` and `f, g : ω → ω`). -/
def ZFFormula.eventuallyLeF (w f g : ℕ) : ZFFormula :=
  bex w (ball (w + 1) ((subset 1 0).imp
    (ball (w + 2) ((pairMemF 1 0 (f + 3)).imp
      (ball (w + 3) ((pairMemF 2 0 (g + 4)).imp (subset 1 0)))))))

theorem realize_eventuallyLeF {w f g : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hfM : ρ f ∈ M) (hgM : ρ g ∈ M)
    (hfF : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ρ f))
    (hgF : ZFSet.IsFunc ZFSet.omega ZFSet.omega (ρ g)) :
    Realize M (eventuallyLeF w f g) ρ ↔ EventuallyLe (ρ f) (ρ g) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [eventuallyLeF, realize_bex_of_transitive hT hwM, EventuallyLe, hw]
  refine exists_congr fun N => and_congr_right fun hNW => ?_
  rw [realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_succ, hw]
  refine forall_congr' fun n => imp_congr_right fun hnW => ?_
  rw [realize_imp, realize_subset hT (by simpa using hT TransitiveModel.omega_mem hNW),
    realize_ball_of_transitive hT (by simpa using hwM)]
  simp only [envCons_succ, hw]
  refine imp_congr_right fun _ => ?_
  have hfn := pair_apply_mem (isFunction_of_isFunc hfF) ((dom_eq_of_isFunc hfF).symm ▸ hnW)
  have hgn := pair_apply_mem (isFunction_of_isFunc hgF) ((dom_eq_of_isFunc hgF).symm ▸ hnW)
  have hfaW : apply (ρ f) n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hfF.1 hfn)).2
  have hgbW : apply (ρ g) n ∈ ZFSet.omega := (ZFSet.pair_mem_prod.mp (hgF.1 hgn)).2
  constructor
  · intro h
    have h1 := h (apply (ρ f) n) hfaW
    rw [realize_imp, realize_pairMemF (by simpa using hfM),
      realize_ball_of_transitive hT (by simpa using hwM)] at h1
    simp only [envCons_succ, hw] at h1
    have h2 := h1 hfn (apply (ρ g) n) hgbW
    rw [realize_imp, realize_pairMemF (by simpa using hgM),
      realize_subset hT (by simpa using hT TransitiveModel.omega_mem hfaW)] at h2
    exact h2 hgn
  · intro hsub a ha
    rw [realize_imp, realize_pairMemF (by simpa using hfM),
      realize_ball_of_transitive hT (by simpa using hwM)]
    intro hna b hb
    rw [realize_imp, realize_pairMemF (by simpa using hgM),
      realize_subset hT (by simpa using hT TransitiveModel.omega_mem ha)]
    intro hnb
    have hae : a = apply (ρ f) n := (apply_eq_of_mem (isFunction_of_isFunc hfF) hna).symm
    have hbe : b = apply (ρ g) n := (apply_eq_of_mem (isFunction_of_isFunc hgF) hnb).symm
    exact hae ▸ hbe ▸ hsub

/-- `IsInfiniteSubOmega v_a` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isInfSubOmegaF (w a : ℕ) : ZFFormula :=
  .and (subset a w) (ball w (bex (a + 1) (.mem 1 0)))

theorem realize_isInfSubOmegaF {w a : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (ha : ρ a ∈ M) :
    Realize M (isInfSubOmegaF w a) ρ ↔ IsInfiniteSubOmega (ρ a) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isInfSubOmegaF, realize_and, realize_subset hT ha, realize_ball_of_transitive hT hwM,
    IsInfiniteSubOmega, hw]
  refine and_congr_right fun _ => forall_congr' fun N => imp_congr_right fun _ => ?_
  rw [realize_bex_of_transitive hT (by simpa using ha)]
  simp only [realize_mem, envCons_zero, envCons_succ]

/-- `AlmostSubset v_a v_b` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.almostSubsetF (w a b : ℕ) : ZFFormula :=
  bex w (ball (a + 1) ((ZFFormula.mem 1 0).imp (.mem 0 (b + 2))))

theorem realize_almostSubsetF {w a b : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (ha : ρ a ∈ M) :
    Realize M (almostSubsetF w a b) ρ ↔ AlmostSubset (ρ a) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [almostSubsetF, realize_bex_of_transitive hT hwM, AlmostSubset, hw]
  refine exists_congr fun N => and_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hT (by simpa using ha)]
  simp only [realize_imp, realize_mem, envCons_zero, envCons_succ]

/-- `IsTowerIn M v_κ v_T` (assuming `ρ w = ω` and `ρ pw = powersetIn M ω`). -/
def ZFFormula.isTowerF (w pw κ T : ℕ) : ZFFormula :=
  .and (isOrdinal κ)
    (.and (isFunc κ pw T)
      (.and (ball κ (ball (pw + 1) ((pairMemF 1 0 (T + 2)).imp (isInfSubOmegaF (w + 2) 0))))
        (.and
          (ball κ (ball (κ + 1) ((ZFFormula.mem 1 0).imp
            (ball (pw + 2) ((pairMemF 2 0 (T + 3)).imp
              (ball (pw + 3) ((pairMemF 2 0 (T + 4)).imp
                (.and (almostSubsetF (w + 4) 0 1) (.not (almostSubsetF (w + 4) 1 0))))))))))
          (ball pw ((isInfSubOmegaF (w + 1) 0).imp
            (bex (κ + 1) (ball (pw + 2) ((pairMemF 1 0 (T + 3)).imp
              (.not (almostSubsetF (w + 3) 2 0))))))))))

theorem realize_isTowerF {w pw κ T : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hκM : ρ κ ∈ M) (hTM : ρ T ∈ M) :
    Realize M (isTowerF w pw κ T) ρ ↔ IsTowerIn M (ρ κ) (ρ T) := by
  have hT := TransitiveModel.trans (M := M)
  have hpwM : ρ pw ∈ M := hpw ▸ TransitiveModel.powersetIn_mem TransitiveModel.omega_mem
  rw [isTowerF, realize_and, realize_and, realize_and, realize_and,
    realize_isOrdinal hT hκM, realize_isFunc hT hκM hpwM hTM, IsTowerIn, hpw]
  refine and_congr_right fun _ => and_congr_right fun hTF => ?_
  have hAppMem : ∀ α ∈ ρ κ, apply (ρ T) α ∈ TransitiveModel.powersetIn M ZFSet.omega := fun α hα =>
    (ZFSet.pair_mem_prod.mp (hTF.1 (pair_apply_mem (isFunction_of_isFunc hTF)
      ((dom_eq_of_isFunc hTF).symm ▸ hα)))).2
  have hAppPair : ∀ α ∈ ρ κ, ZFSet.pair α (apply (ρ T) α) ∈ ρ T := fun α hα =>
    pair_apply_mem (isFunction_of_isFunc hTF) ((dom_eq_of_isFunc hTF).symm ▸ hα)
  refine and_congr ?_ (and_congr ?_ ?_)
  · rw [realize_ball_of_transitive hT hκM]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem α hα))] at h1
      exact h1 (hAppPair α hα)
    · intro hInf a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ ha))]
      intro hαa
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      exact hae ▸ hInf
  · rw [realize_ball_of_transitive hT hκM]
    refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hκM)]
    refine forall_congr' fun β => imp_congr_right fun hβ => ?_
    rw [realize_imp, realize_mem, realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    refine imp_congr_right fun _ => ?_
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_ball_of_transitive hT (by simpa using hpwM)] at h1
      simp only [envCons_succ, hpw] at h1
      have h2 := h1 (hAppPair α hα) (apply (ρ T) β) (hAppMem β hβ)
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (hT hpwM (hpw ▸ hAppMem β hβ)),
        realize_almostSubsetF (by simpa using hw)
          (by simpa using hT hpwM (hpw ▸ hAppMem α hα))] at h2
      exact h2 (hAppPair β hβ)
    · intro hDec a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM),
        realize_ball_of_transitive hT (by simpa using hpwM)]
      intro hαa b hb
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_and, realize_not,
        realize_almostSubsetF (by simpa using hw) (hT hpwM hb),
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ ha))]
      intro hβb
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      have hbe : b = apply (ρ T) β := (apply_eq_of_mem (isFunction_of_isFunc hTF) hβb).symm
      exact hae ▸ hbe ▸ hDec
  · rw [realize_ball_of_transitive hT hpwM, hpw]
    refine forall_congr' fun S => imp_congr_right fun hS => ?_
    rw [realize_imp, realize_isInfSubOmegaF (by simpa using hw) (hT hpwM (hpw ▸ hS)),
      realize_bex_of_transitive hT (by simpa using hκM)]
    refine imp_congr_right fun _ => exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_ball_of_transitive hT (by simpa using hpwM)]
    simp only [envCons_succ, hpw]
    constructor
    · intro h
      have h1 := h (apply (ρ T) α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hS))] at h1
      exact h1 (hAppPair α hα)
    · intro hNot a ha
      rw [realize_imp, realize_pairMemF (by simpa using hTM), realize_not,
        realize_almostSubsetF (by simpa using hw) (by simpa using hT hpwM (hpw ▸ hS))]
      intro hαa
      have hae : a = apply (ρ T) α := (apply_eq_of_mem (isFunction_of_isFunc hTF) hαa).symm
      exact hae ▸ hNot

/-- `IsClubIn M v_C` (assuming `ρ w1 = aleph1In M`). -/
def ZFFormula.isClubF (w1 C : ℕ) : ZFFormula :=
  .and (subset C w1)
    (.and (ball w1 (bex (C + 1) (.mem 1 0)))
      (ball w1 ((ZFFormula.not (isEmpty 0)).imp
        ((ball 0 (bex (C + 2) (.and (.mem 1 0) (.mem 0 2)))).imp (.mem 0 (C + 1))))))

theorem realize_isClubF {w1 C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw1 : ρ w1 = aleph1In M) (hCM : ρ C ∈ M) :
    Realize M (isClubF w1 C) ρ ↔ IsClubIn M (ρ C) := by
  have hT := TransitiveModel.trans (M := M)
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  rw [isClubF, realize_and, realize_and, realize_subset hT hCM,
    realize_ball_of_transitive hT hw1M, realize_ball_of_transitive hT hw1M, IsClubIn, hw1]
  refine and_congr_right fun _ => and_congr ?_ ?_
  · refine forall_congr' fun α => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hCM)]
    simp only [realize_mem, envCons_zero, envCons_succ]
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_imp, realize_not, realize_isEmpty hT (hT aleph1In_mem hα),
      realize_imp, realize_ball_of_transitive hT (hT aleph1In_mem hα), realize_mem]
    refine imp_congr_right fun _ => imp_congr ?_ Iff.rfl
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hCM)]
    simp only [realize_and, realize_mem, envCons_zero, envCons_succ]

/-- `IsLimitOrdinal v_α`. -/
def ZFFormula.isLimitOrdF (α : ℕ) : ZFFormula :=
  .and (isOrdinal α) (.and (.not (isEmpty α)) (ball α (bex (α + 1) (isSucc 1 0))))

theorem realize_isLimitOrdF {α : ℕ} {ρ : ℕ → ZFSet.{u}} (hα : ρ α ∈ M) :
    Realize M (isLimitOrdF α) ρ ↔ IsLimitOrdinal (ρ α) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isLimitOrdF, realize_and, realize_and, realize_isOrdinal hT hα,
    realize_not, realize_isEmpty hT hα, realize_ball_of_transitive hT hα, IsLimitOrdinal]
  refine and_congr_right fun _ => and_congr_right fun _ => forall_congr' fun β =>
    imp_congr_right fun hβ => ?_
  rw [realize_bex_of_transitive hT (by simpa using hα)]
  constructor
  · rintro ⟨γ, hγα, hγ⟩
    rw [realize_isSucc hT (by simpa using hT hα hβ) (hT hα hγα)] at hγ
    exact hγ ▸ hγα
  · intro hS
    exact ⟨insert β β, hS, (realize_isSucc hT (by simpa using hT hα hβ) (hT hα hS)).mpr rfl⟩

/-- `IsLadder v_α v_L` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isLadderF (w α L : ℕ) : ZFFormula :=
  .and (isLimitOrdF α)
    (.and (isFunc w α L)
      (.and (ball w (ball (w + 1) ((isSucc 1 0).imp
        (ball (α + 2) ((pairMemF 2 0 (L + 3)).imp
          (ball (α + 3) ((pairMemF 2 0 (L + 4)).imp (.mem 1 0))))))))
        (ball α (bex (w + 1) (bex (α + 2) (.and (pairMemF 1 0 (L + 3)) (.mem 2 0)))))))

theorem realize_isLadderF {w α L : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hαM : ρ α ∈ M) (hLM : ρ L ∈ M) :
    Realize M (isLadderF w α L) ρ ↔ IsLadder (ρ α) (ρ L) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isLadderF, realize_and, realize_and, realize_and,
    realize_isLimitOrdF hαM, realize_isFunc hT hwM hαM hLM, IsLadder, hw]
  refine and_congr_right fun _ => and_congr_right fun hLF => ?_
  have hAppMem : ∀ n ∈ ZFSet.omega, apply (ρ L) n ∈ ρ α := fun n hn =>
    (ZFSet.pair_mem_prod.mp (hLF.1 (pair_apply_mem (isFunction_of_isFunc hLF)
      ((dom_eq_of_isFunc hLF).symm ▸ hn)))).2
  have hAppPair : ∀ n ∈ ZFSet.omega, ZFSet.pair n (apply (ρ L) n) ∈ ρ L := fun n hn =>
    pair_apply_mem (isFunction_of_isFunc hLF) ((dom_eq_of_isFunc hLF).symm ▸ hn)
  refine and_congr ?_ ?_
  · rw [realize_ball_of_transitive hT hwM, hw]
    refine forall_congr' fun n => imp_congr_right fun hn => ?_
    rw [realize_ball_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    constructor
    · intro h
      have h1 := h (insert n n) (ZFSet.omega_succ hn)
      rw [realize_imp,
        realize_isSucc hT (x := 1) (y := 0) (by simpa using hT TransitiveModel.omega_mem hn)
          (hT TransitiveModel.omega_mem (ZFSet.omega_succ hn))] at h1
      have h2 := h1 rfl
      rw [realize_ball_of_transitive hT (by simpa using hαM)] at h2
      have h3 := h2 (apply (ρ L) n) (hAppMem n hn)
      rw [realize_imp, realize_pairMemF (by simpa using hLM),
        realize_ball_of_transitive hT (by simpa using hαM)] at h3
      have h4 := h3 (hAppPair n hn) (apply (ρ L) (insert n n)) (hAppMem _ (ZFSet.omega_succ hn))
      rw [realize_imp, realize_pairMemF (by simpa using hLM), realize_mem] at h4
      exact h4 (hAppPair _ (ZFSet.omega_succ hn))
    · intro hInc m hm
      rw [realize_imp, realize_isSucc hT (by simpa using hT TransitiveModel.omega_mem hn)
        (hT TransitiveModel.omega_mem hm)]
      intro hmn
      rw [realize_ball_of_transitive hT (by simpa using hαM)]
      intro x _
      rw [realize_imp, realize_pairMemF (by simpa using hLM),
        realize_ball_of_transitive hT (by simpa using hαM)]
      intro hnx y _
      rw [realize_imp, realize_pairMemF (by simpa using hLM), realize_mem]
      intro hmy
      have hx : x = apply (ρ L) n := (apply_eq_of_mem (isFunction_of_isFunc hLF) hnx).symm
      have hy : y = apply (ρ L) (insert n n) :=
        (apply_eq_of_mem (isFunction_of_isFunc hLF) (hmn ▸ hmy)).symm
      exact hx ▸ hy ▸ hInc
  · rw [realize_ball_of_transitive hT hαM]
    refine forall_congr' fun β => imp_congr_right fun _ => ?_
    rw [realize_bex_of_transitive hT (by simpa using hwM)]
    simp only [envCons_succ, hw]
    refine exists_congr fun n => and_congr_right fun hn => ?_
    rw [realize_bex_of_transitive hT (by simpa using hαM)]
    constructor
    · rintro ⟨x, _, hx⟩
      rw [realize_and, realize_pairMemF (by simpa using hLM), realize_mem] at hx
      exact (apply_eq_of_mem (isFunction_of_isFunc hLF) hx.1).symm ▸ hx.2
    · intro hβ
      exact ⟨apply (ρ L) n, hAppMem n hn, by
        rw [realize_and, realize_pairMemF (by simpa using hLM), realize_mem]
        exact ⟨hAppPair n hn, hβ⟩⟩

/-- `v_t = zfNat 2`. -/
def ZFFormula.isTwoF (t : ℕ) : ZFFormula :=
  .ex (.and (isEmpty 0) (.ex (.and (isSucc 1 0) (isSucc 0 (t + 2)))))

theorem realize_isTwoF {t : ℕ} {ρ : ℕ → ZFSet.{u}} (ht : ρ t ∈ M) :
    Realize M (isTwoF t) ρ ↔ ρ t = zfNat.{u} 2 := by
  have hT := TransitiveModel.trans (M := M)
  rw [isTwoF, realize_ex]
  constructor
  · rintro ⟨z, hzM, hz0, o, hoM, ho1, ht2⟩
    rw [realize_isEmpty hT hzM] at hz0
    rw [realize_isSucc hT (by simpa using hzM) hoM] at ho1
    rw [realize_isSucc hT hoM (by simpa using ht)] at ht2
    simp only [envCons_zero, envCons_succ] at hz0 ho1 ht2
    rw [ht2, ho1, hz0]; rfl
  · intro heq
    have h0M : (∅ : ZFSet.{u}) ∈ M := TransitiveModel.empty_mem M
    have h1M : insert (∅ : ZFSet.{u}) ∅ ∈ M := TransitiveModel.insert_mem h0M h0M
    refine ⟨∅, h0M, (realize_isEmpty hT h0M).mpr rfl,
      insert ∅ ∅, h1M, (realize_isSucc hT (by simpa using h0M) h1M).mpr rfl, ?_⟩
    rw [realize_isSucc hT h1M (by simpa using ht)]
    simpa only [insert_empty_eq, envCons_succ, envCons_zero, zfNat] using heq

/-- `IsBinarySouslinTreeIn M v_T` (assuming `ρ w = ω`, `ρ w1 = ω₁^M`, `ρ two = zfNat 2`). -/
def ZFFormula.isBinarySouslinTreeF (w w1 two T : ℕ) : ZFFormula :=
  .and (ball T (bex (w1 + 1) (isFunc 0 (two + 2) 1)))
    (.and (.not (isEmpty T))
      (.and (ball T (ball (w1 + 1) ((memDomF 0 1).imp
          (bex (T + 2) (.and
            (ball 0 (.and (.mem 0 3) (bex 2 (bex (two + 5) (isPair 1 0 2)))))
            (ball 2 ((bex 2 (bex (two + 5) (isPair 1 0 2))).imp (.mem 0 1))))))))
        (.and (ball T (ball (two + 1) (bex (w1 + 2) (.and
            (.and (ball 0 (memDomF 0 3)) (ball (w1 + 3) ((memDomF 0 3).imp (.mem 0 1))))
            (bex (T + 3) (.and (pairMemF 1 2 0) (.and (subset 3 0)
              (ball 0 ((isPair 2 3 0).or (.mem 0 4))))))))))
          (.and (ball T (ball (w1 + 1) ((ball (w1 + 2) ((memDomF 0 2).imp (.mem 0 1))).imp
              (bex (T + 2) (.and (ball 1 (memDomF 0 1))
                (.and (ball (w1 + 3) ((memDomF 0 1).imp (.mem 0 2))) (subset 2 0)))))))
            (all ((subset 0 (T + 1)).imp
              ((ball 0 (ball 1 ((ZFFormula.not (.eq 1 0)).imp (.not (subset 1 0))))).imp
                (hasInjectionF 0 (w + 1)))))))))

theorem realize_isBinarySouslinTreeF {w w1 two T : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hw1 : ρ w1 = aleph1In M) (htwo : ρ two = zfNat.{u} 2)
    (hTM : ρ T ∈ M) :
    Realize M (isBinarySouslinTreeF w w1 two T) ρ ↔ IsBinarySouslinTreeIn M (ρ T) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  have hw1M : ρ w1 ∈ M := hw1 ▸ aleph1In_mem
  have h2M : ρ two ∈ M := htwo ▸ hT TransitiveModel.omega_mem (zfNat_mem_omega 2)
  rw [isBinarySouslinTreeF, realize_and, realize_and, realize_and, realize_and, realize_and,
    realize_ball_of_transitive hT hTM, realize_not, realize_isEmpty hT hTM,
    IsBinarySouslinTreeIn]
  have hC1 : (∀ t ∈ ρ T, Realize M (bex (w1 + 1) (isFunc 0 (two + 2) 1)) (envCons t ρ)) ↔
      ∀ t ∈ ρ T, ∃ α ∈ aleph1In M, ZFSet.IsFunc α (zfNat.{u} 2) t := by
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine exists_congr fun α => and_congr_right fun hα => ?_
    rw [realize_isFunc hT (hT aleph1In_mem hα) (by simpa using h2M) (by simpa using hT hTM ht)]
    simp only [envCons_zero, envCons_succ, htwo]
  rw [hC1]
  refine and_congr_right fun hNodes => and_congr_right fun _ =>
    and_congr ?_ (and_congr ?_ (and_congr ?_ ?_))
  · -- Clause 3: initial segments
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    have hDomSub : dom t ⊆ aleph1In M := fun β hβ =>
      isOrdinal_aleph1In.isTransitive _ hα1 ((dom_eq_of_isFunc htF) ▸ hβ)
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · intro h β hβt
      have h1 := h β (hDomSub hβt)
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)] at h1
      obtain ⟨s, hsT, hs⟩ := h1 hβt
      rw [realize_and, realize_ball_of_transitive hT (hT hTM hsT),
        realize_ball_of_transitive hT (by simpa using hT hTM ht)] at hs
      have hEq : s = ZFSet.sep (fun p => ∃ γ ∈ β, ∃ b ∈ zfNat.{u} 2, p = ZFSet.pair γ b) t := by
        ext p; rw [ZFSet.mem_sep]; constructor
        · intro hps
          have hp := hs.1 p hps
          rw [realize_and, realize_mem,
            realize_bex_of_transitive hT (by simpa using hT aleph1In_mem (hDomSub hβt))] at hp
          refine ⟨hp.1, ?_⟩
          obtain ⟨γ, hγβ, hγ⟩ := hp.2
          rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
          obtain ⟨b, hb, hpair⟩ := hγ
          rw [realize_isPair hT (by simpa using hT (hT hTM hsT) hps)] at hpair
          exact ⟨γ, hγβ, b, htwo ▸ hb, hpair⟩
        · rintro ⟨hpt, γ, hγβ, b, hb, hpeq⟩
          have hp := hs.2 p hpt
          rw [realize_imp,
            realize_bex_of_transitive hT (by simpa using hT aleph1In_mem (hDomSub hβt)),
            realize_mem] at hp
          refine hp ⟨γ, hγβ, ?_⟩
          rw [realize_bex_of_transitive hT (by simpa using h2M)]
          simp only [envCons_succ, htwo]
          exact ⟨b, hb,
            (realize_isPair hT (by simpa using hT (hT hTM ht) hpt)).mpr hpeq⟩
      exact hEq ▸ hsT
    · intro h β hβ1
      rw [realize_imp, realize_memDomF (by simpa using hT hTM ht),
        realize_bex_of_transitive hT (by simpa using hTM)]
      intro hβt
      refine ⟨_, h β hβt, ?_⟩
      have hsM := hT hTM (h β hβt)
      rw [realize_and, realize_ball_of_transitive hT hsM,
        realize_ball_of_transitive hT (by simpa using hT hTM ht)]
      refine ⟨fun p hp => ?_, fun p hpt => ?_⟩
      · simp only [envCons_zero] at hp
        obtain ⟨hpt, γ, hγβ, b, hb, hpeq⟩ := ZFSet.mem_sep.mp hp
        rw [realize_and, realize_mem,
          realize_bex_of_transitive hT (by simpa using hT aleph1In_mem hβ1)]
        refine ⟨hpt, γ, hγβ, ?_⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)]
        simp only [envCons_succ, htwo]
        exact ⟨b, hb, (realize_isPair hT (by simpa using hT hsM hp)).mpr hpeq⟩
      · rw [realize_imp,
          realize_bex_of_transitive hT (by simpa using hT aleph1In_mem hβ1), realize_mem]
        rintro ⟨γ, hγβ, hγ⟩
        rw [realize_bex_of_transitive hT (by simpa using h2M)] at hγ
        simp only [envCons_succ, htwo] at hγ
        obtain ⟨b, hb, hpair⟩ := hγ
        rw [realize_isPair hT (by simpa using hT (hT hTM ht) hpt)] at hpair
        simp only [envCons_zero, envCons_succ]
        exact ZFSet.mem_sep.mpr ⟨hpt, γ, hγβ, b, hb, hpair⟩
  · -- Clause 4: binary splitting
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    have hDomEq : dom t = α := dom_eq_of_isFunc htF
    rw [realize_ball_of_transitive hT (by simpa using h2M)]
    simp only [envCons_succ, htwo]
    refine forall_congr' fun b => imp_congr_right fun hb => ?_
    rw [realize_bex_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    constructor
    · rintro ⟨d, hd1, hdSpec, hsEx⟩
      rw [realize_and, realize_ball_of_transitive hT (hT aleph1In_mem hd1),
        realize_ball_of_transitive hT (by simpa using hw1M)] at hdSpec
      simp only [envCons_succ, hw1] at hdSpec
      have hdEq : d = dom t := by
        ext x; constructor
        · intro hx
          have h := hdSpec.1 x hx
          rwa [realize_memDomF (by simpa using hT hTM ht)] at h
        · intro hx
          have hx1 : x ∈ aleph1In M := isOrdinal_aleph1In.isTransitive _ hα1 (hDomEq ▸ hx)
          have h := hdSpec.2 x hx1
          rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h
          exact h hx
      rw [realize_bex_of_transitive hT (by simpa using hTM)] at hsEx
      obtain ⟨s, hsT, hps, hts, hsub⟩ := hsEx
      rw [realize_pairMemF (hT hTM hsT)] at hps
      rw [realize_subset hT (by simpa using hT hTM ht)] at hts
      rw [realize_ball_of_transitive hT (hT hTM hsT)] at hsub
      have hsEq : s = insert (ZFSet.pair (dom t) b) t := by
        ext p; rw [ZFSet.mem_insert_iff]; constructor
        · intro hp
          have h := hsub p hp
          rw [realize_or, realize_isPair hT (hT (hT hTM hsT) hp), realize_mem] at h
          exact hdEq ▸ h
        · rintro (rfl | hpt)
          · exact hdEq ▸ hps
          · exact hts hpt
      exact hsEq ▸ hsT
    · intro hIns
      refine ⟨dom t, hDomEq ▸ hα1, ?_, ?_⟩
      · rw [realize_and, realize_ball_of_transitive hT (hT aleph1In_mem (hDomEq ▸ hα1)),
          realize_ball_of_transitive hT (by simpa using hw1M)]
        refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM ht)).mpr hx, fun x _ => ?_⟩
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]
        exact id
      · rw [realize_bex_of_transitive hT (by simpa using hTM)]
        refine ⟨insert (ZFSet.pair (dom t) b) t, hIns, ?_⟩
        have hsM := hT hTM hIns
        rw [realize_and, realize_and, realize_pairMemF hsM,
          realize_subset hT (by simpa using hT hTM ht), realize_ball_of_transitive hT hsM]
        refine ⟨ZFSet.mem_insert _ _, fun _ h => ZFSet.mem_insert_of_mem _ h, fun p hp => ?_⟩
        rw [realize_or, realize_isPair hT (hT hsM hp), realize_mem]
        exact ZFSet.mem_insert_iff.mp hp
  · -- Clause 5: normality
    rw [realize_ball_of_transitive hT hTM]
    refine forall_congr' fun t => imp_congr_right fun ht => ?_
    obtain ⟨α, hα1, htF⟩ := hNodes t ht
    rw [realize_ball_of_transitive hT (by simpa using hw1M)]
    simp only [envCons_succ, hw1]
    refine forall_congr' fun β => imp_congr_right fun hβ1 => ?_
    rw [realize_imp, realize_ball_of_transitive hT (by simpa using hw1M),
      realize_bex_of_transitive hT (by simpa using hTM)]
    have hPrem : (∀ x ∈ ρ w1, Realize M ((memDomF 0 2).imp (.mem 0 1))
        (envCons x (envCons β (envCons t ρ)))) ↔ dom t ⊆ β := by
      rw [hw1]; constructor
      · intro h x hx
        have hx1 := isOrdinal_aleph1In.isTransitive _ hα1 ((dom_eq_of_isFunc htF) ▸ hx)
        have h1 := h x hx1
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem] at h1
        exact h1 hx
      · intro hsub x _
        rw [realize_imp, realize_memDomF (by simpa using hT hTM ht), realize_mem]
        exact fun hx => hsub hx
    refine imp_congr hPrem (exists_congr fun s => and_congr_right fun hsT => ?_)
    obtain ⟨γ, hγ1, hsF⟩ := hNodes s hsT
    rw [realize_and, realize_and,
      realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hβ1),
      realize_ball_of_transitive hT (by simpa using hw1M),
      realize_subset hT (by simpa using hT hTM ht), ← and_assoc]
    simp only [envCons_zero, envCons_succ, hw1]
    refine and_congr ?_ Iff.rfl
    constructor
    · rintro ⟨h1, h2⟩; ext x; constructor
      · intro hx
        have hx1 := isOrdinal_aleph1In.isTransitive _ hγ1 ((dom_eq_of_isFunc hsF) ▸ hx)
        have h := h2 x hx1
        rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem] at h
        exact h hx
      · intro hx
        have h := h1 x hx
        rwa [realize_memDomF (by simpa using hT hTM hsT)] at h
    · intro hEq
      refine ⟨fun x hx => (realize_memDomF (by simpa using hT hTM hsT)).mpr (hEq.symm ▸ hx),
        fun x _ => ?_⟩
      rw [realize_imp, realize_memDomF (by simpa using hT hTM hsT), realize_mem]
      exact fun hx => hEq ▸ hx
  · -- Clause 6: no uncountable antichain
    rw [realize_all]
    refine forall_congr' fun A => imp_congr_right fun hAM => ?_
    rw [realize_imp, realize_subset hT hAM, realize_imp, realize_ball_of_transitive hT hAM,
      realize_hasInjectionF hT hAM (by simpa using hwM)]
    simp only [envCons_zero, envCons_succ, hw]
    refine imp_congr_right fun _ => imp_congr ?_ Iff.rfl
    refine forall_congr' fun s => imp_congr_right fun hs => ?_
    rw [realize_ball_of_transitive hT (by simpa using hAM)]
    refine forall_congr' fun t => imp_congr_right fun _ => ?_
    rw [realize_imp, realize_not, realize_eq, realize_not,
      realize_subset hT (by simpa using hT hAM hs)]
    simp only [envCons_succ, envCons_zero, ne_eq]

end BuildingBlocks

/-! ### Closed First-Order Sentences for the Remaining 11 Axioms -/

/-- Closed sentence for `𝔠 = ℵ₂` (`ContinuumEqAleph2In`). -/
def continuumEqAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isCardSuccF 1 0)
          (.and (hasInjectionF 0 2) (hasInjectionF 2 0)))))))))

theorem isSentence_continuumEqAleph2Sentence : continuumEqAleph2Sentence.IsSentence := rfl

theorem satisfies_continuumEqAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumEqAleph2Sentence ↔ ContinuumEqAleph2In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumEqAleph2Sentence ContinuumEqAleph2In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, w2, hw2M, hW2, h1, h2⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_hasInjectionF hT hw2M (by simpa using hPW)] at h1
    rw [realize_hasInjectionF hT (by simpa using hPW) hw2M] at h2
    exact ⟨h1, h2⟩
  · rintro ⟨h1, h2⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl, ?_, ?_⟩
    · exact (realize_hasInjectionF hT aleph2In_mem (by simpa using hPW)).mpr h1
    · exact (realize_hasInjectionF hT (by simpa using hPW) aleph2In_mem).mpr h2

/-- Closed sentence for `ℵ₂ < 𝔠` (`ContinuumGtAleph2In`). -/
def continuumGtAleph2Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isCardSuccF 1 0)
          (.not (hasInjectionF 2 0)))))))))

theorem isSentence_continuumGtAleph2Sentence : continuumGtAleph2Sentence.IsSentence := rfl

theorem satisfies_continuumGtAleph2Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumGtAleph2Sentence ↔ ContinuumGtAleph2In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumGtAleph2Sentence ContinuumGtAleph2In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, w2, hw2M, hW2, hNot⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isCardSuccF_aleph1 rfl hw2M] at hW2
    simp only [envCons_zero] at hW2; subst hW2
    rw [realize_not, realize_hasInjectionF hT (by simpa using hPW) hw2M] at hNot
    exact hNot
  · intro hNot
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      aleph2In M, aleph2In_mem,
      (realize_isCardSuccF_aleph1 rfl aleph2In_mem).mpr rfl, ?_⟩
    rw [realize_not, realize_hasInjectionF hT (by simpa using hPW) aleph2In_mem]
    exact hNot

/-- Closed sentence for `ℵ_ω ≤ 𝔠` (`ContinuumGeAlephOmegaIn`). -/
def continuumGeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isAlephOmegaF 2 0) (hasInjectionF 0 1))))))

theorem isSentence_continuumGeAlephOmegaSentence : continuumGeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_continuumGeAlephOmegaSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M continuumGeAlephOmegaSentence ↔ ContinuumGeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies continuumGeAlephOmegaSentence ContinuumGeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, aω, haωM, hAω, hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isAlephOmegaF rfl haωM] at hAω
    simp only [envCons_zero] at hAω; subst hAω
    rw [realize_hasInjectionF hT haωM (by simpa using hPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hPW)).mpr hInj

/-- Closed sentence for `ℵ_ω ≤ 2^𝔠` (`PowerContinuumGeAlephOmegaIn`). -/
def powerContinuumGeAlephOmegaSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isAlephOmegaF 3 0) (hasInjectionF 0 1))))))))

theorem isSentence_powerContinuumGeAlephOmegaSentence :
    powerContinuumGeAlephOmegaSentence.IsSentence := rfl

theorem satisfies_powerContinuumGeAlephOmegaSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerContinuumGeAlephOmegaSentence ↔ PowerContinuumGeAlephOmegaIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hPPW := TransitiveModel.powersetIn_mem hPW
  unfold Satisfies powerContinuumGeAlephOmegaSentence PowerContinuumGeAlephOmegaIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, PP, hPPM, hPP, aω, haωM, hAω, hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isPowersetF (by simpa using hPW) hPPM] at hPP
    simp only [envCons_zero, envCons_succ] at hPP; subst hPP
    rw [realize_isAlephOmegaF rfl haωM] at hAω
    simp only [envCons_zero] at hAω; subst hAω
    rw [realize_hasInjectionF hT haωM (by simpa using hPPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      TransitiveModel.powersetIn M (TransitiveModel.powersetIn M ZFSet.omega), hPPW,
      (realize_isPowersetF (by simpa using hPW) hPPW).mpr rfl,
      alephOmegaIn M, alephOmegaIn_mem, (realize_isAlephOmegaF rfl alephOmegaIn_mem).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT alephOmegaIn_mem (by simpa using hPPW)).mpr hInj

/-- Closed sentence for `2^{ℵ₁} = 𝔠` (`PowerAleph1EqContinuumIn`). -/
def powerAleph1EqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (.and (isPowersetF 1 0) (hasInjectionF 0 2))))))))

theorem isSentence_powerAleph1EqContinuumSentence :
    powerAleph1EqContinuumSentence.IsSentence := rfl

theorem satisfies_powerAleph1EqContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M powerAleph1EqContinuumSentence ↔ PowerAleph1EqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies powerAleph1EqContinuumSentence PowerAleph1EqContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, P1, hP1M, hP1', hInj⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    rw [realize_hasInjectionF hT hP1M (by simpa using hPW)] at hInj
    exact hInj
  · intro hInj
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl, ?_⟩
    exact (realize_hasInjectionF hT hP1 (by simpa using hPW)).mpr hInj

/-- Closed sentence for `𝔟 = ℵ₁` (`BoundingNumberEqAleph1In`). -/
def boundingNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isOmegaFunsF 2 0)
        (.ex (.and (hasInjectionF 0 2)
          (.and (subset 0 1)
            (ball 1 (bex 1 (.not (eventuallyLeF 5 0 1))))))))))))

theorem isSentence_boundingNumberEqAleph1Sentence :
    boundingNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_boundingNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M boundingNumberEqAleph1Sentence ↔ BoundingNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  unfold Satisfies boundingNumberEqAleph1Sentence BoundingNumberEqAleph1In IsUnboundedIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, W, hWM, hW', F, hFM, hFInj, hFSub, hFUnb⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isOmegaFunsF rfl hWM] at hW'
    simp only [envCons_zero] at hW'; subst hW'
    rw [realize_hasInjectionF hT hFM (by simpa using aleph1In_mem)] at hFInj
    rw [realize_subset hT hFM] at hFSub
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)] at hFUnb
    refine ⟨F, hFM, hFInj, hFSub, fun g hg => ?_⟩
    have h1 := hFUnb g hg
    rw [realize_bex_of_transitive hT (by simpa using hFM)] at h1
    obtain ⟨f, hfF, h2⟩ := h1
    rw [realize_not, realize_eventuallyLeF rfl (hT hFM hfF) (by simpa using hT omegaFunsIn_mem hg)
      (mem_omegaFunsIn.mp (hFSub hfF)).2 (mem_omegaFunsIn.mp hg).2] at h2
    exact ⟨f, hfF, h2⟩
  · rintro ⟨F, hFM, hFInj, hFSub, hFUnb⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      omegaFunsIn M, omegaFunsIn_mem, (realize_isOmegaFunsF rfl omegaFunsIn_mem).mpr rfl,
      F, hFM, (realize_hasInjectionF hT hFM (by simpa using aleph1In_mem)).mpr hFInj,
      (realize_subset hT hFM).mpr hFSub, ?_⟩
    rw [realize_ball_of_transitive hT (by simpa using omegaFunsIn_mem)]
    intro g hg
    rw [realize_bex_of_transitive hT (by simpa using hFM)]
    obtain ⟨f, hfF, hnot⟩ := hFUnb g hg
    refine ⟨f, hfF, ?_⟩
    rw [realize_not, realize_eventuallyLeF rfl (hT hFM hfF) (by simpa using hT omegaFunsIn_mem hg)
      (mem_omegaFunsIn.mp (hFSub hfF)).2 (mem_omegaFunsIn.mp hg).2]
    exact hnot

/-- Closed sentence for `𝔱 = ℵ₁` (`TowerNumberEqAleph1In`). -/
def towerNumberEqAleph1Sentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (.ex (.and (isCardSuccF 2 0)
        (.ex (isTowerF 3 2 1 0)))))))

theorem isSentence_towerNumberEqAleph1Sentence : towerNumberEqAleph1Sentence.IsSentence := rfl

theorem satisfies_towerNumberEqAleph1Sentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M towerNumberEqAleph1Sentence ↔ TowerNumberEqAleph1In M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies towerNumberEqAleph1Sentence TowerNumberEqAleph1In
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, w1, hw1M, hW1, T, hTM, hTow⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isTowerF rfl rfl (by simpa using aleph1In_mem) hTM] at hTow
    exact ⟨T, hTM, hTow⟩
  · rintro ⟨T, hTM, hTow⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      T, hTM, (realize_isTowerF rfl rfl (by simpa using aleph1In_mem) hTM).mpr hTow⟩

/-- Closed sentence for `𝔱 = 𝔠` (`TowerNumberEqContinuumIn`). -/
def towerNumberEqContinuumSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isPowersetF 1 0)
      (all ((isOrdinal 0).imp ((ZFFormula.ex (isTowerF 3 2 1 0)).imp (hasInjectionF 1 0)))))))

theorem isSentence_towerNumberEqContinuumSentence :
    towerNumberEqContinuumSentence.IsSentence := rfl

theorem satisfies_towerNumberEqContinuumSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M towerNumberEqContinuumSentence ↔ TowerNumberEqContinuumIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  unfold Satisfies towerNumberEqContinuumSentence TowerNumberEqContinuumIn
  constructor
  · rintro ⟨w, hwM, hΩ, P, hPM, hP, hall⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isPowersetF (by simpa using hW) hPM] at hP
    simp only [envCons_zero, envCons_succ] at hP; subst hP
    rw [realize_all] at hall
    intro κ hκM hκOrd ⟨T, hTM, hTow⟩
    have h1 := hall κ hκM
    rw [realize_imp, realize_isOrdinal hT hκM, realize_imp, realize_ex,
      realize_hasInjectionF hT (by simpa using hPW) hκM] at h1
    exact h1 hκOrd ⟨T, hTM, (realize_isTowerF rfl rfl (by simpa using hκM) hTM).mpr hTow⟩
  · intro hTC
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      TransitiveModel.powersetIn M ZFSet.omega, hPW,
      (realize_isPowersetF (by simpa using hW) hPW).mpr rfl, ?_⟩
    rw [realize_all]
    intro κ hκM
    rw [realize_imp, realize_isOrdinal hT hκM, realize_imp, realize_ex,
      realize_hasInjectionF hT (by simpa using hPW) hκM]
    rintro hκOrd ⟨T, hTM, hTow⟩
    rw [realize_isTowerF rfl rfl (by simpa using hκM) hTM] at hTow
    exact hTC κ hκM hκOrd ⟨T, hTM, hTow⟩

/-- Closed sentence for `♢` (`DiamondIn`). -/
def diamondSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and (isFunc 2 1 0)
          (.and (ball 2 (ball 2 ((pairMemF 1 0 2).imp (subset 0 1))))
            (ball 1 (all ((isClubF 4 0).imp
              (bex 0 (ball 4 ((pairMemF 1 0 4).imp
                (.and (ball 0 (.and (.mem 0 4) (.mem 0 2)))
                  (ball 1 ((ZFFormula.mem 0 4).imp (.mem 0 1))))))))))))))))))

theorem isSentence_diamondSentence : diamondSentence.IsSentence := rfl

theorem satisfies_diamondSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M diamondSentence ↔ DiamondIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies diamondSentence DiamondIn IsStationaryIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, P1, hP1M, hP1', D, hDM, hDF, hDSub, hDStat⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    rw [realize_isFunc hT (by simpa using aleph1In_mem) (by simpa using hP1) hDM] at hDF
    have hAppMem : ∀ α ∈ aleph1In M, apply D α ∈ TransitiveModel.powersetIn M (aleph1In M) :=
      fun α hα => (ZFSet.pair_mem_prod.mp (hDF.1 (pair_apply_mem (isFunction_of_isFunc hDF)
        ((dom_eq_of_isFunc hDF).symm ▸ hα)))).2
    have hAppPair : ∀ α ∈ aleph1In M, ZFSet.pair α (apply D α) ∈ D := fun α hα =>
      pair_apply_mem (isFunction_of_isFunc hDF) ((dom_eq_of_isFunc hDF).symm ▸ hα)
    refine ⟨D, hDM, hDF, fun α hα => ?_, fun A hA => ⟨ZFSet.sep_subset, fun C hCM hClub => ?_⟩⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)] at hDSub
      have h1 := hDSub α hα
      rw [realize_ball_of_transitive hT (by simpa using hP1)] at h1
      have h2 := h1 (apply D α) (hAppMem α hα)
      rw [realize_imp, realize_pairMemF (by simpa using hDM),
        realize_subset hT (hT hP1 (hAppMem α hα))] at h2
      exact h2 (hAppPair α hα)
    · rw [realize_ball_of_transitive hT (by simpa using hP1)] at hDStat
      have h1 := hDStat A hA
      rw [realize_all] at h1
      have h2 := h1 C hCM
      rw [realize_imp, realize_isClubF rfl hCM, realize_bex_of_transitive hT hCM] at h2
      obtain ⟨α, hαC, h3⟩ := h2 hClub
      have hα1 : α ∈ aleph1In M := hClub.1 hαC
      rw [realize_ball_of_transitive hT (by simpa using hP1)] at h3
      have h4 := h3 (apply D α) (hAppMem α hα1)
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_and,
        realize_ball_of_transitive hT (hT hP1 (hAppMem α hα1)),
        realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hα1)] at h4
      obtain ⟨hf, hb⟩ := h4 (hAppPair α hα1)
      refine ⟨α, ZFSet.mem_sep.mpr ⟨hα1, ZFSet.ext fun z => ?_⟩, hαC⟩
      rw [ZFSet.mem_inter]
      exact ⟨fun hz => by simpa [realize_and, realize_mem] using hf z hz,
        fun ⟨hzA, hzα⟩ => by
          have h := hb z hzα
          rw [realize_imp, realize_mem, realize_mem] at h
          exact h hzA⟩
  · rintro ⟨D, hDM, hDF, hDSub, hDStat⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl,
      D, hDM, (realize_isFunc hT (by simpa using aleph1In_mem) (by simpa using hP1) hDM).mpr hDF,
      ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)]
      intro α hα
      rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro x hx
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_subset hT (hT hP1 hx)]
      intro hαx
      have hxe : x = apply D α := (apply_eq_of_mem (isFunction_of_isFunc hDF) hαx).symm
      exact hxe ▸ hDSub α hα
    · rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro A hA
      rw [realize_all]
      intro C hCM
      rw [realize_imp, realize_isClubF rfl hCM, realize_bex_of_transitive hT hCM]
      intro hClub
      obtain ⟨α, hαS, hαC⟩ := (hDStat A hA).2 C hCM hClub
      obtain ⟨hα1, hEq⟩ := ZFSet.mem_sep.mp hαS
      refine ⟨α, hαC, ?_⟩
      rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro x hx
      rw [realize_imp, realize_pairMemF (by simpa using hDM), realize_and,
        realize_ball_of_transitive hT (hT hP1 hx),
        realize_ball_of_transitive hT (by simpa using hT aleph1In_mem hα1)]
      intro hαx
      have hxe : x = A ∩ α :=
        (apply_eq_of_mem (isFunction_of_isFunc hDF) hαx).symm.trans hEq
      exact ⟨fun z hz => by simpa [realize_and, realize_mem] using ZFSet.mem_inter.mp (hxe ▸ hz),
        fun z hzα => by
          simpa [realize_imp, realize_mem] using fun hzA => hxe ▸ ZFSet.mem_inter.mpr ⟨hzA, hzα⟩⟩

/-- Closed sentence for existence of a normal binary Souslin tree (`ExistsBinarySouslinTreeIn`). -/
def existsBinarySouslinTreeSentence : ZFFormula :=
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isTwoF 0)
        (.ex (isBinarySouslinTreeF 3 2 1 0)))))))

theorem isSentence_existsBinarySouslinTreeSentence :
    existsBinarySouslinTreeSentence.IsSentence := rfl

theorem satisfies_existsBinarySouslinTreeSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M existsBinarySouslinTreeSentence ↔ ExistsBinarySouslinTreeIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h2M : zfNat.{u} 2 ∈ M := hT hW (zfNat_mem_omega 2)
  unfold Satisfies existsBinarySouslinTreeSentence ExistsBinarySouslinTreeIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, two, htwoM, hTwo, T, hTM, hST⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isTwoF htwoM] at hTwo; simp only [envCons_zero] at hTwo; subst hTwo
    rw [realize_isBinarySouslinTreeF (w := 3) (w1 := 2) (two := 1) (T := 0) rfl rfl rfl hTM] at hST
    exact ⟨T, hTM, hST⟩
  · rintro ⟨T, hTM, hST⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      zfNat 2, h2M, (realize_isTwoF h2M).mpr rfl,
      T, hTM,
      (realize_isBinarySouslinTreeF (w := 3) (w1 := 2) (two := 1) (T := 0) rfl rfl rfl hTM).mpr
        hST⟩

/-- Closed sentence for `♣*` (`ClubGuessingStarIn`). -/
def clubGuessingStarSentence : ZFFormula :=
  let hitClause : ZFFormula :=
    ball 0 (bex 7 (.ex (.and (isApplyF 6 3 0)
      (.ex (.and (isApplyF 1 2 0) (.and (.mem 3 0) (.mem 0 6)))))))
  .ex (.and (isOmega 0)
    (.ex (.and (isCardSuccF 1 0)
      (.ex (.and (isPowersetF 1 0)
        (.ex (.and
          (ball 2 ((isLimitOrdF 0).imp (all ((isApplyF 2 1 0).imp (isLadderF 5 1 0)))))
          (ball 1 ((ZFFormula.not (hasInjectionF 0 4)).imp
            (.ex (.and (isClubF 4 0) (ball 0 (.and (isLimitOrdF 0) hitClause)))))))))))))

theorem isSentence_clubGuessingStarSentence : clubGuessingStarSentence.IsSentence := rfl

theorem satisfies_clubGuessingStarSentence_iff {M : Set ZFSet.{u}} [TransitiveModel M] :
    Satisfies M clubGuessingStarSentence ↔ ClubGuessingStarIn M := by
  have hT := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hP1 := TransitiveModel.powersetIn_mem (aleph1In_mem (M := M))
  unfold Satisfies clubGuessingStarSentence ClubGuessingStarIn
  constructor
  · rintro ⟨w, hwM, hΩ, w1, hw1M, hW1, P1, hP1M, hP1', L, hLM, hLad, hGuess⟩
    rw [realize_isOmega_iff hT hwM] at hΩ; simp only [envCons_zero] at hΩ; subst hΩ
    rw [realize_isCardSuccF_omega rfl hw1M] at hW1
    simp only [envCons_zero] at hW1; subst hW1
    rw [realize_isPowersetF (by simpa using aleph1In_mem) hP1M] at hP1'
    simp only [envCons_zero, envCons_succ] at hP1'; subst hP1'
    refine ⟨L, hLM, fun α hα1 hLim => ?_, fun A hA hUnc => ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)] at hLad
      have h1 := hLad α hα1
      rw [realize_imp, realize_isLimitOrdF (hT aleph1In_mem hα1), realize_all] at h1
      have hLM' := apply_mem hLM (hT aleph1In_mem hα1)
      have h2 := h1 hLim (apply L α) hLM'
      rw [realize_imp, realize_isApplyF (by simpa using hLM) hLM',
        realize_isLadderF rfl (by simpa using hT aleph1In_mem hα1) hLM'] at h2
      exact h2 rfl
    · rw [realize_ball_of_transitive hT (by simpa using hP1)] at hGuess
      have h1 := hGuess A hA
      rw [realize_imp, realize_not, realize_hasInjectionF hT (hT hP1 hA) (by simpa using hW),
        realize_ex] at h1
      obtain ⟨C, hCM, hClub, hHit⟩ := h1 hUnc
      rw [realize_isClubF rfl hCM] at hClub
      rw [realize_ball_of_transitive hT hCM] at hHit
      refine ⟨C, hCM, hClub, fun α hαC => ?_⟩
      have h2 := hHit α hαC
      rw [realize_and, realize_isLimitOrdF (hT hCM hαC),
        realize_ball_of_transitive hT (hT hCM hαC)] at h2
      refine ⟨h2.1, fun β hβα => ?_⟩
      have h3 := h2.2 β hβα
      rw [realize_bex_of_transitive hT (by simpa using hW)] at h3
      obtain ⟨n, hnW, l, hlM, hlEq, y, hyM, hyEq, hβy, hyA⟩ := h3
      rw [realize_isApplyF (by simpa using hLM) hlM] at hlEq
      rw [realize_isApplyF (by simpa using hlM) hyM] at hyEq
      simp only [envCons_zero, envCons_succ] at hlEq hyEq
      subst hlEq; subst hyEq
      exact ⟨n, hnW, hβy, hyA⟩
  · rintro ⟨L, hLM, hLad, hGuess⟩
    refine ⟨ZFSet.omega, hW, (realize_isOmega_iff hT hW).mpr rfl,
      aleph1In M, aleph1In_mem, (realize_isCardSuccF_omega rfl aleph1In_mem).mpr rfl,
      TransitiveModel.powersetIn M (aleph1In M), hP1,
      (realize_isPowersetF (by simpa using aleph1In_mem) hP1).mpr rfl,
      L, hLM, ?_, ?_⟩
    · rw [realize_ball_of_transitive hT (by simpa using aleph1In_mem)]
      intro α hα1
      rw [realize_imp, realize_isLimitOrdF (hT aleph1In_mem hα1), realize_all]
      intro hLim l hlM
      rw [realize_imp, realize_isApplyF (by simpa using hLM) hlM,
        realize_isLadderF rfl (by simpa using hT aleph1In_mem hα1) hlM]
      intro hlEq; exact hlEq ▸ hLad α hα1 hLim
    · rw [realize_ball_of_transitive hT (by simpa using hP1)]
      intro A hA
      rw [realize_imp, realize_not, realize_hasInjectionF hT (hT hP1 hA) (by simpa using hW),
        realize_ex]
      intro hUnc
      obtain ⟨C, hCM, hClub, hHit⟩ := hGuess A hA hUnc
      refine ⟨C, hCM, (realize_isClubF rfl hCM).mpr hClub, ?_⟩
      rw [realize_ball_of_transitive hT hCM]
      intro α hαC
      rw [realize_and, realize_isLimitOrdF (hT hCM hαC),
        realize_ball_of_transitive hT (hT hCM hαC)]
      refine ⟨(hHit α hαC).1, fun β hβα => ?_⟩
      rw [realize_bex_of_transitive hT (by simpa using hW)]
      obtain ⟨n, hnW, hβy, hyA⟩ := (hHit α hαC).2 β hβα
      have hlM := apply_mem hLM (hT hCM hαC)
      have hyM := apply_mem hlM (hT hW hnW)
      exact ⟨n, hnW, apply L α, hlM, (realize_isApplyF (by simpa using hLM) hlM).mpr rfl,
        apply (apply L α) n, hyM, (realize_isApplyF (by simpa using hlM) hyM).mpr rfl, hβy, hyA⟩

/-! ### Syntactic Independence and Consistency Theorems for All 12 Axioms -/

-- 1. `CH` (already proved in `Soundness.lean`: `ch_independent_of_zfc`)

-- 2. `𝔠 = ℵ₂`
theorem not_provable_zfc_continuumEqAleph2 :
    ¬ Provable zfcTheory continuumEqAleph2Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumEqAleph2.{0}
    ⟨M, fun hsat => h (satisfies_continuumEqAleph2Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumEqAleph2 :
    ¬ Provable zfcTheory (.not continuumEqAleph2Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumEqAleph2.{0}
    ⟨M, satisfies_continuumEqAleph2Sentence_iff.mpr h⟩

/-- `𝔠 = ℵ₂` is independent of `ZFC`. -/
theorem continuumEqAleph2_independent_of_zfc :
    ¬ Provable zfcTheory continuumEqAleph2Sentence ∧
    ¬ Provable zfcTheory (.not continuumEqAleph2Sentence) :=
  ⟨not_provable_zfc_continuumEqAleph2, not_provable_zfc_not_continuumEqAleph2⟩

-- 3. `ℵ₂ < 𝔠`
theorem not_provable_zfc_continuumGtAleph2 :
    ¬ Provable zfcTheory continuumGtAleph2Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumGtAleph2.{0}
    ⟨M, fun hsat => h (satisfies_continuumGtAleph2Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumGtAleph2 :
    ¬ Provable zfcTheory (.not continuumGtAleph2Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumGtAleph2.{0}
    ⟨M, satisfies_continuumGtAleph2Sentence_iff.mpr h⟩

/-- `ℵ₂ < 𝔠` is independent of `ZFC`. -/
theorem continuumGtAleph2_independent_of_zfc :
    ¬ Provable zfcTheory continuumGtAleph2Sentence ∧
    ¬ Provable zfcTheory (.not continuumGtAleph2Sentence) :=
  ⟨not_provable_zfc_continuumGtAleph2, not_provable_zfc_not_continuumGtAleph2⟩

-- 4. `ℵ_ω ≤ 𝔠`
theorem not_provable_zfc_continuumGeAlephOmega :
    ¬ Provable zfcTheory continuumGeAlephOmegaSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_continuumGeAlephOmega.{0}
    ⟨M, fun hsat => h (satisfies_continuumGeAlephOmegaSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_continuumGeAlephOmega :
    ¬ Provable zfcTheory (.not continuumGeAlephOmegaSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_continuumGeAlephOmega.{0}
    ⟨M, satisfies_continuumGeAlephOmegaSentence_iff.mpr h⟩

/-- `ℵ_ω ≤ 𝔠` is independent of `ZFC`. -/
theorem continuumGeAlephOmega_independent_of_zfc :
    ¬ Provable zfcTheory continuumGeAlephOmegaSentence ∧
    ¬ Provable zfcTheory (.not continuumGeAlephOmegaSentence) :=
  ⟨not_provable_zfc_continuumGeAlephOmega, not_provable_zfc_not_continuumGeAlephOmega⟩

-- 5. `ℵ_ω ≤ 2^𝔠`
theorem not_provable_zfc_powerContinuumGeAlephOmega :
    ¬ Provable zfcTheory powerContinuumGeAlephOmegaSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_powerContinuumGeAlephOmega.{0}
    ⟨M, fun hsat => h (satisfies_powerContinuumGeAlephOmegaSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_powerContinuumGeAlephOmega :
    ¬ Provable zfcTheory (.not powerContinuumGeAlephOmegaSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_powerContinuumGeAlephOmega.{0}
    ⟨M, satisfies_powerContinuumGeAlephOmegaSentence_iff.mpr h⟩

/-- `ℵ_ω ≤ 2^𝔠` is independent of `ZFC`. -/
theorem powerContinuumGeAlephOmega_independent_of_zfc :
    ¬ Provable zfcTheory powerContinuumGeAlephOmegaSentence ∧
    ¬ Provable zfcTheory (.not powerContinuumGeAlephOmegaSentence) :=
  ⟨not_provable_zfc_powerContinuumGeAlephOmega, not_provable_zfc_not_powerContinuumGeAlephOmega⟩

-- 6. `2^{ℵ₁} = 𝔠`
theorem not_provable_zfc_powerAleph1EqContinuum :
    ¬ Provable zfcTheory powerAleph1EqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_powerAleph1EqContinuum.{0}
    ⟨M, fun hsat => h (satisfies_powerAleph1EqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_powerAleph1EqContinuum :
    ¬ Provable zfcTheory (.not powerAleph1EqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_powerAleph1EqContinuum.{0}
    ⟨M, satisfies_powerAleph1EqContinuumSentence_iff.mpr h⟩

/-- `2^{ℵ₁} = 𝔠` is independent of `ZFC`. -/
theorem powerAleph1EqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory powerAleph1EqContinuumSentence ∧
    ¬ Provable zfcTheory (.not powerAleph1EqContinuumSentence) :=
  ⟨not_provable_zfc_powerAleph1EqContinuum, not_provable_zfc_not_powerAleph1EqContinuum⟩

-- 7. `𝔟 = ℵ₁`
theorem not_provable_zfc_boundingNumberEqAleph1 :
    ¬ Provable zfcTheory boundingNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_boundingNumberEqAleph1.{0}
    ⟨M, fun hsat => h (satisfies_boundingNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_boundingNumberEqAleph1 :
    ¬ Provable zfcTheory (.not boundingNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_boundingNumberEqAleph1.{0}
    ⟨M, satisfies_boundingNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔟 = ℵ₁` is independent of `ZFC`. -/
theorem boundingNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory boundingNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not boundingNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_boundingNumberEqAleph1, not_provable_zfc_not_boundingNumberEqAleph1⟩

-- 8. `𝔱 = ℵ₁`
theorem not_provable_zfc_towerNumberEqAleph1 :
    ¬ Provable zfcTheory towerNumberEqAleph1Sentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_towerNumberEqAleph1.{0}
    ⟨M, fun hsat => h (satisfies_towerNumberEqAleph1Sentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_towerNumberEqAleph1 :
    ¬ Provable zfcTheory (.not towerNumberEqAleph1Sentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_towerNumberEqAleph1.{0}
    ⟨M, satisfies_towerNumberEqAleph1Sentence_iff.mpr h⟩

/-- `𝔱 = ℵ₁` is independent of `ZFC`. -/
theorem towerNumberEqAleph1_independent_of_zfc :
    ¬ Provable zfcTheory towerNumberEqAleph1Sentence ∧
    ¬ Provable zfcTheory (.not towerNumberEqAleph1Sentence) :=
  ⟨not_provable_zfc_towerNumberEqAleph1, not_provable_zfc_not_towerNumberEqAleph1⟩

-- 9. `𝔱 = 𝔠`
theorem not_provable_zfc_towerNumberEqContinuum :
    ¬ Provable zfcTheory towerNumberEqContinuumSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_towerNumberEqContinuum.{0}
    ⟨M, fun hsat => h (satisfies_towerNumberEqContinuumSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_towerNumberEqContinuum :
    ¬ Provable zfcTheory (.not towerNumberEqContinuumSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_towerNumberEqContinuum.{0}
    ⟨M, satisfies_towerNumberEqContinuumSentence_iff.mpr h⟩

/-- `𝔱 = 𝔠` is independent of `ZFC`. -/
theorem towerNumberEqContinuum_independent_of_zfc :
    ¬ Provable zfcTheory towerNumberEqContinuumSentence ∧
    ¬ Provable zfcTheory (.not towerNumberEqContinuumSentence) :=
  ⟨not_provable_zfc_towerNumberEqContinuum, not_provable_zfc_not_towerNumberEqContinuum⟩

-- 10. `♢`
theorem not_provable_zfc_diamond :
    ¬ Provable zfcTheory diamondSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_diamond.{0}
    ⟨M, fun hsat => h (satisfies_diamondSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_diamond :
    ¬ Provable zfcTheory (.not diamondSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_diamond.{0}
    ⟨M, satisfies_diamondSentence_iff.mpr h⟩

/-- Jensen's `♢` is independent of `ZFC`. -/
theorem diamond_independent_of_zfc :
    ¬ Provable zfcTheory diamondSentence ∧
    ¬ Provable zfcTheory (.not diamondSentence) :=
  ⟨not_provable_zfc_diamond, not_provable_zfc_not_diamond⟩

-- 11. Normal binary Souslin tree
theorem not_provable_zfc_existsBinarySouslinTree :
    ¬ Provable zfcTheory existsBinarySouslinTreeSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_existsBinarySouslinTree.{0}
    ⟨M, fun hsat => h (satisfies_existsBinarySouslinTreeSentence_iff.mp hsat)⟩

theorem not_provable_zfc_not_existsBinarySouslinTree :
    ¬ Provable zfcTheory (.not existsBinarySouslinTreeSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_binarySouslinTree.{0}
    ⟨M, satisfies_existsBinarySouslinTreeSentence_iff.mpr h⟩

/-- Existence of a normal binary Souslin tree (equivalently, Souslin's Hypothesis) is independent
of `ZFC`. -/
theorem existsBinarySouslinTree_independent_of_zfc :
    ¬ Provable zfcTheory existsBinarySouslinTreeSentence ∧
    ¬ Provable zfcTheory (.not existsBinarySouslinTreeSentence) :=
  ⟨not_provable_zfc_existsBinarySouslinTree, not_provable_zfc_not_existsBinarySouslinTree⟩

-- 12. `♣*`
theorem not_provable_zfc_clubGuessingStar :
    ¬ Provable zfcTheory clubGuessingStarSentence :=
  not_provable_zfc_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_not_clubGuessingStar.{0}
    ⟨M, fun hsat => h (satisfies_clubGuessingStarSentence_iff.mp hsat)⟩

/-- Good's `♣*` principle is consistent with `ZFC` (`ZFC ⊬ ¬ ♣*`). -/
theorem not_provable_zfc_not_clubGuessingStar :
    ¬ Provable zfcTheory (.not clubGuessingStarSentence) :=
  not_provable_zfc_not_of_ctm <|
    let ⟨M, h⟩ := exists_ctm_clubGuessingStar.{0}
    ⟨M, satisfies_clubGuessingStarSentence_iff.mpr h⟩

/-- Good's `♣*` principle is independent of `ZFC`. -/
theorem clubGuessingStar_independent_of_zfc :
    ¬ Provable zfcTheory clubGuessingStarSentence ∧
    ¬ Provable zfcTheory (.not clubGuessingStarSentence) :=
  ⟨not_provable_zfc_clubGuessingStar, not_provable_zfc_not_clubGuessingStar⟩

end TopologyByExample.Forcing
