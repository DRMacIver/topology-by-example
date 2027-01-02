/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Regular

/-!
# Formulas for functions, power sets and cardinals

Formulas which express in a transitive model that a set is a value of a function, an injection, a
power set, a domain, a restriction, a function space, a cardinal, a cardinal successor or a regular
cardinal.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-! ### Injections and power sets -/

/-- First-order formula expressing `IsInjection v_a v_b v_f`. -/
def ZFFormula.isInjectionF (a b f : ℕ) : ZFFormula :=
  .and (isFunc a b f)
    (ball a (ball (a + 1) (ball (b + 2)
      ((ZFFormula.and (bex (f + 3) (isPair 3 1 0)) (bex (f + 3) (isPair 2 1 0))).imp (.eq 2 1)))))

theorem realize_isInjectionF {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b f : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) (hf : ρ f ∈ M) :
    Realize M (isInjectionF a b f) ρ ↔ IsInjection (ρ a) (ρ b) (ρ f) := by
  rw [isInjectionF, realize_and, realize_isFunc hM ha hb hf,
    realize_ball_of_transitive hM ha]
  refine and_congr_right fun _ => ?_
  refine forall_congr' fun x₁ => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hM (by simpa using ha)]
  refine forall_congr' fun x₂ => imp_congr_right fun _ => ?_
  rw [realize_ball_of_transitive hM (by simpa using hb)]
  refine forall_congr' fun y => imp_congr_right fun _ => ?_
  rw [realize_imp, realize_and,
    realize_bex_of_transitive hM (by simpa using hf),
    realize_bex_of_transitive hM (by simpa using hf), realize_eq]
  simp only [envCons_zero, envCons_succ]
  have h1 : (∃ p ∈ ρ f, Realize M (isPair 3 1 0)
      (envCons p (envCons y (envCons x₂ (envCons x₁ ρ))))) ↔ ZFSet.pair x₁ y ∈ ρ f := by
    constructor
    · rintro ⟨p, hpf, hp⟩
      rw [realize_isPair hM (hM hf hpf)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ hpf
    · intro hxy
      exact ⟨ZFSet.pair x₁ y, hxy, (realize_isPair hM (hM hf hxy)).mpr rfl⟩
  have h2 : (∃ p ∈ ρ f, Realize M (isPair 2 1 0)
      (envCons p (envCons y (envCons x₂ (envCons x₁ ρ))))) ↔ ZFSet.pair x₂ y ∈ ρ f := by
    constructor
    · rintro ⟨p, hpf, hp⟩
      rw [realize_isPair hM (hM hf hpf)] at hp
      simp only [envCons_zero, envCons_succ] at hp
      exact hp ▸ hpf
    · intro hxy
      exact ⟨ZFSet.pair x₂ y, hxy, (realize_isPair hM (hM hf hxy)).mpr rfl⟩
  rw [h1, h2]
  exact and_imp

/-- First-order formula expressing `∃ f, IsInjection v_a v_b f`. -/
def ZFFormula.hasInjectionF (a b : ℕ) : ZFFormula :=
  .ex (isInjectionF (a + 1) (b + 1) 0)

theorem realize_hasInjectionF {M : Set ZFSet.{u}} (hM : IsTransitiveClass M)
    {a b : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hb : ρ b ∈ M) :
    Realize M (hasInjectionF a b) ρ ↔ HasInjectionIn M (ρ a) (ρ b) := by
  rw [hasInjectionF, realize_ex]
  refine exists_congr fun f => and_congr_right fun hfM => ?_
  exact realize_isInjectionF hM (by simpa using ha) (by simpa using hb) hfM

/-- First-order formula expressing `v_p = powersetIn M v_a`. -/
def ZFFormula.isPowersetF (a p : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (p + 1)).iff (subset 0 (a + 1)))

theorem realize_isPowersetF {M : Set ZFSet.{u}} [TransitiveZF M]
    {a p : ℕ} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) (hp : ρ p ∈ M) :
    Realize M (isPowersetF a p) ρ ↔ ρ p = TransitiveModel.powersetIn M (ρ a) := by
  have hTrans := TransitiveModel.trans (M := M)
  rw [isPowersetF, realize_all]
  constructor
  · intro hall
    ext y
    rw [TransitiveModel.mem_powersetIn ha]
    constructor
    · intro hyp
      have hyM := hTrans hp hyp
      have h := hall y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM] at h
      exact ⟨hyM, h.mp hyp⟩
    · rintro ⟨hyM, hsub⟩
      have h := hall y hyM
      rw [realize_iff, realize_mem, realize_subset hTrans hyM] at h
      exact h.mpr hsub
  · intro heq y hyM
    rw [realize_iff, realize_mem, realize_subset hTrans hyM]
    simp only [envCons_zero, envCons_succ, heq, TransitiveModel.mem_powersetIn ha]
    exact ⟨And.right, fun hsub => ⟨hyM, hsub⟩⟩

/-! ### Pairs, domains, values and cardinals -/

variable {M : Set ZFSet.{u}} [TransitiveZF M]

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

/-! ### Regular cardinals, function spaces and restrictions -/

/-- First-order formula expressing `IsRegularCardinalIn M v_κ` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isRegularCardinalF (w κ : ℕ) : ZFFormula :=
  .and (isOrdinal κ)
    (.and (ball κ (.not (hasInjectionF (κ + 1) 0)))
      (.and (subset w κ)
        (ball κ (all ((isFunc 1 (κ + 2) 0).imp
          (bex (κ + 2) (ball 2 (bex 1 (pairMemF 1 0 3)))))))))

omit [TransitiveZF M] in
theorem realize_isRegularCardinalF [TransitiveModel M] {w κ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega.{u}) (hκM : ρ κ ∈ M) :
    Realize M (isRegularCardinalF w κ) ρ ↔ IsRegularCardinalIn M (ρ κ) := by
  have hT := TransitiveModel.trans (M := M)
  have hwM : ρ w ∈ M := hw ▸ TransitiveModel.omega_mem
  rw [isRegularCardinalF, realize_and, realize_and, realize_and,
    realize_isOrdinal hT hκM, realize_ball_of_transitive hT hκM,
    realize_subset hT hwM, realize_ball_of_transitive hT hκM, hw]
  unfold IsRegularCardinalIn IsCardinalIn
  rw [and_assoc]
  refine and_congr Iff.rfl (and_congr ?_ (and_congr Iff.rfl ?_))
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_not, realize_hasInjectionF hT (by simpa only [envCons_succ] using hκM) (hT hκM hα)]
    simp only [envCons_zero, envCons_succ]
  · refine forall_congr' fun α => imp_congr_right fun hα => ?_
    rw [realize_all]
    refine forall_congr' fun f => imp_congr_right fun hfM => ?_
    rw [realize_imp, realize_isFunc hT (by simpa using hT hκM hα) (by simpa using hκM) hfM]
    simp only [envCons_zero, envCons_succ]
    refine imp_congr_right fun hfFunc => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ] using hκM)]
    refine exists_congr fun β => and_congr_right fun hβ => ?_
    rw [realize_ball_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hα)]
    refine forall_congr' fun ξ => imp_congr_right fun hξ => ?_
    rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hT hκM hβ)]
    have hfn := isFunction_of_isFunc hfFunc
    have hdom := dom_eq_of_isFunc hfFunc
    constructor
    · rintro ⟨y, hyβ, hpair⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)] at hpair
      simp only [envCons_zero, envCons_succ] at hpair
      rwa [apply_eq_of_mem hfn hpair]
    · intro happ
      refine ⟨apply f ξ, happ, ?_⟩
      rw [realize_pairMemF (by simpa only [envCons_succ, envCons_zero] using hfM)]
      exact pair_apply_mem hfn (hdom.symm ▸ hξ)

/-- First-order formula expressing `IsFunction v_f`. -/
def ZFFormula.isFunctionF (f : ℕ) : ZFFormula :=
  .and (ball f (bex 0 (bex 0 (bex 2 (bex 0 (isPair 2 0 4))))))
    (ball f (ball 0 (ball 0 (ball 2 (ball 0
      ((isPair 2 0 4).imp (ball (f + 5) (ball 0 (ball 0 ((isPair 5 0 2).imp (.eq 3 0)))))))))))

theorem realize_isFunctionF {f : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) :
    Realize M (isFunctionF f) ρ ↔ IsFunction (ρ f) := by
  have hT := TransitiveModel.trans (M := M)
  unfold isFunctionF IsFunction
  rw [realize_and, realize_ball_of_transitive hT hfM, realize_ball_of_transitive hT hfM]
  refine and_congr ?_ ?_
  · refine forall_congr' fun p => imp_congr_right fun hpf => ?_
    have hpM := hT hfM hpf
    rw [realize_bex_of_transitive hT hpM]
    constructor
    · rintro ⟨u, hup, hu⟩
      rw [realize_bex_of_transitive hT (hT hpM hup)] at hu
      obtain ⟨a, hau, ha⟩ := hu
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hpM)] at ha
      obtain ⟨v, hvp, hv⟩ := ha
      rw [realize_bex_of_transitive hT (hT hpM hvp)] at hv
      obtain ⟨b, _, hb⟩ := hv
      rw [realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hpM)] at hb
      exact ⟨a, b, hb⟩
    · rintro ⟨a, b, rfl⟩
      refine ⟨{a}, ZFSet.mem_pair.mpr (Or.inl rfl), ?_⟩
      rw [realize_bex_of_transitive hT (hT hpM (ZFSet.mem_pair.mpr (Or.inl rfl)))]
      refine ⟨a, ZFSet.mem_singleton.mpr rfl, ?_⟩
      rw [realize_bex_of_transitive hT (by simpa only [envCons_succ, envCons_zero] using hpM)]
      refine ⟨{a, b}, ZFSet.mem_pair.mpr (Or.inr rfl), ?_⟩
      rw [realize_bex_of_transitive hT (hT hpM (ZFSet.mem_pair.mpr (Or.inr rfl)))]
      exact ⟨b, ZFSet.mem_pair.mpr (Or.inr rfl),
        (realize_isPair hT (by simpa only [envCons_succ, envCons_zero] using hpM)).mpr rfl⟩
  · constructor
    · intro h a b₁ b₂ h1 h2
      have hp1M := hT hfM h1
      have hp2M := hT hfM h2
      have h' := h (ZFSet.pair a b₁) h1
      rw [realize_ball_of_transitive hT hp1M] at h'
      have h' := h' {a} (ZFSet.mem_pair.mpr (Or.inl rfl))
      rw [realize_ball_of_transitive hT (hT hp1M (ZFSet.mem_pair.mpr (Or.inl rfl)))] at h'
      have h' := h' a (ZFSet.mem_singleton.mpr rfl)
      rw [realize_ball_of_transitive hT (by simpa using hp1M)] at h'
      have h' := h' {a, b₁} (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_ball_of_transitive hT (hT hp1M (ZFSet.mem_pair.mpr (Or.inr rfl)))] at h'
      have h' := h' b₁ (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_imp, realize_isPair hT (by simpa using hp1M)] at h'
      have h' := h' rfl
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hfM)] at h'
      have h' := h' (ZFSet.pair a b₂) h2
      rw [realize_ball_of_transitive hT hp2M] at h'
      have h' := h' {a, b₂} (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_ball_of_transitive hT (hT hp2M (ZFSet.mem_pair.mpr (Or.inr rfl)))] at h'
      have h' := h' b₂ (ZFSet.mem_pair.mpr (Or.inr rfl))
      rw [realize_imp, realize_isPair hT (by simpa using hp2M), realize_eq] at h'
      exact h' rfl
    · intro h p₁ hp₁
      have hp1M := hT hfM hp₁
      rw [realize_ball_of_transitive hT hp1M]; intro u₁ hu₁
      rw [realize_ball_of_transitive hT (hT hp1M hu₁)]; intro a _
      rw [realize_ball_of_transitive hT (by simpa using hp1M)]; intro v₁ hv₁
      rw [realize_ball_of_transitive hT (hT hp1M hv₁)]; intro b₁ _
      rw [realize_imp, realize_isPair hT (by simpa using hp1M)]; intro heq₁
      rw [realize_ball_of_transitive hT (by simpa only [envCons_succ] using hfM)]; intro p₂ hp₂
      have hp2M := hT hfM hp₂
      rw [realize_ball_of_transitive hT hp2M]; intro v₂ hv₂
      rw [realize_ball_of_transitive hT (hT hp2M hv₂)]; intro b₂ _
      rw [realize_imp, realize_isPair hT (by simpa using hp2M), realize_eq]; intro heq₂
      exact h a b₁ b₂ (heq₁ ▸ hp₁) (heq₂ ▸ hp₂)

/-- First-order formula expressing `v_d = dom v_f`. -/
def ZFFormula.isDomF (f d : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (d + 1)).iff (memDomF 0 (f + 1)))

theorem realize_isDomF {f d : ℕ} {ρ : ℕ → ZFSet.{u}} (hfM : ρ f ∈ M) (hdM : ρ d ∈ M) :
    Realize M (isDomF f d) ρ ↔ ρ d = dom (ρ f) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isDomF, realize_all]
  constructor
  · intro hall
    ext a
    constructor
    · intro had
      have h := hall a (hT hdM had)
      rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)] at h
      exact h.mp had
    · intro haDom
      have h := hall a (hT (dom_mem hfM) haDom)
      rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)] at h
      exact h.mpr haDom
  · intro heq a _
    rw [realize_iff, realize_mem, realize_memDomF (by simpa only [envCons_succ] using hfM)]
    simp only [envCons_zero, envCons_succ, heq]

/-- `v_d = funsIn M v_a v_b`. -/
def ZFFormula.isFunsInF (a b d : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (d + 1)).iff (isFunc (a + 1) (b + 1) 0))

theorem realize_isFunsInF {a b d : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ a ∈ M) (hbM : ρ b ∈ M) (hdM : ρ d ∈ M) :
    Realize M (isFunsInF a b d) ρ ↔ ρ d = TransitiveModel.funsIn M (ρ a) (ρ b) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isFunsInF, realize_all]
  constructor
  · intro hall
    ext f
    rw [TransitiveModel.mem_funsIn haM hbM]
    constructor
    · intro hfd
      have h := hall f (hT hdM hfd)
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using haM) (by simpa using hbM) (hT hdM hfd)] at h
      exact ⟨hT hdM hfd, h.mp hfd⟩
    · rintro ⟨hfM, hfF⟩
      have h := hall f hfM
      rw [realize_iff, realize_mem,
        realize_isFunc hT (by simpa using haM) (by simpa using hbM) hfM] at h
      exact h.mpr hfF
  · intro heq f hfM
    rw [realize_iff, realize_mem,
      realize_isFunc hT (by simpa using haM) (by simpa using hbM) hfM]
    simp only [envCons_zero, envCons_succ, heq, TransitiveModel.mem_funsIn haM hbM,
      and_iff_right hfM]

/-- `v_c = v_a ∩ v_b`. -/
def ZFFormula.isInterF (a b c : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (c + 1)).iff (.and (.mem 0 (a + 1)) (.mem 0 (b + 1))))

theorem realize_isInterF {a b c : ℕ} {ρ : ℕ → ZFSet.{u}}
    (haM : ρ a ∈ M) (hcM : ρ c ∈ M) :
    Realize M (isInterF a b c) ρ ↔ ρ c = ρ a ∩ ρ b := by
  have hT := TransitiveModel.trans (M := M)
  rw [isInterF, realize_all]
  constructor
  · intro hall
    ext z; rw [ZFSet.mem_inter]
    constructor
    · intro hzc
      have h := hall z (hT hcM hzc)
      rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem] at h
      exact h.mp hzc
    · rintro ⟨hza, hzb⟩
      have h := hall z (hT haM hza)
      rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem] at h
      exact h.mpr ⟨hza, hzb⟩
  · intro heq z _
    rw [realize_iff, realize_and, realize_mem, realize_mem, realize_mem]
    simp only [envCons_zero, envCons_succ, heq, ZFSet.mem_inter]

/-- `v_r = restrict v_f v_α`. -/
def ZFFormula.isRestrictF (f α r : ℕ) : ZFFormula :=
  all ((ZFFormula.mem 0 (r + 1)).iff (.and (.mem 0 (f + 1)) (bex (α + 1) (.ex (isPair 1 0 2)))))

theorem realize_isRestrictF {if_ iα ir : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hfM : ρ if_ ∈ M) (hαM : ρ iα ∈ M) (hrM : ρ ir ∈ M) :
    Realize M (isRestrictF if_ iα ir) ρ ↔ ρ ir = restrict (ρ if_) (ρ iα) := by
  have hT := TransitiveModel.trans (M := M)
  rw [isRestrictF, realize_all]
  have hChar : ∀ p ∈ M, Realize M (.and (.mem 0 (if_ + 1))
      (bex (iα + 1) (.ex (isPair 1 0 2)))) (envCons p ρ) ↔ p ∈ restrict (ρ if_) (ρ iα) := by
    intro p hpM
    rw [realize_and, realize_mem, realize_bex_of_transitive hT (by simpa using hαM), mem_restrict]
    refine and_congr Iff.rfl (exists_congr fun a => and_congr_right fun _ => ?_)
    rw [realize_ex]
    constructor
    · rintro ⟨b, _, hb⟩; rw [realize_isPair hT (by simpa using hpM)] at hb; exact ⟨b, hb⟩
    · rintro ⟨b, rfl⟩
      have hbM : b ∈ M := hT (hT hpM (ZFSet.mem_pair.mpr (Or.inr rfl)))
        (ZFSet.mem_pair.mpr (Or.inr rfl))
      exact ⟨b, hbM, (realize_isPair hT (by simpa using hpM)).mpr rfl⟩
  constructor
  · intro hall
    ext p
    constructor
    · intro hpr
      have h := hall p (hT hrM hpr)
      rw [realize_iff, realize_mem] at h
      exact (hChar p (hT hrM hpr)).mp (h.mp hpr)
    · intro hpR
      have hpM : p ∈ M := hT hfM (mem_restrict.mp hpR).1
      have h := hall p hpM
      rw [realize_iff, realize_mem] at h
      exact h.mpr ((hChar p hpM).mpr hpR)
  · intro heq p hpM
    rw [realize_iff, realize_mem]
    simp only [envCons_zero, envCons_succ, heq]
    exact (hChar p hpM).symm

end TopologyByExample.Forcing
