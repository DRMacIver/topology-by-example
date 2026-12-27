/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Combinatorics.Pseudointersection
public import TopologyByExample.Forcing.Logic.ZFC
public import TopologyByExample.Forcing.Poset.Basic
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Formulas about posets

Formulas for finite sets, splitting sets, forcing posets, dense sets, filters, antichains and
centred sets, with their meaning in a transitive model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

attribute [local congr] and_congr_right

omit [TransitiveModel M] in
/-- If `φ` defines the element `a` of `M`, then `∃ x, φ ∧ ψ` says that `ψ` holds for `a`. -/
theorem realize_ex_and_of_iff_eq {φ ψ : ZFFormula} {ρ : ℕ → ZFSet.{u}} {a : ZFSet.{u}}
    (ha : a ∈ M) (h : ∀ x ∈ M, Realize M φ (envCons x ρ) ↔ x = a) :
    Realize M (.ex (.and φ ψ)) ρ ↔ Realize M ψ (envCons a ρ) :=
  ⟨fun ⟨x, hx, h1, h2⟩ ↦ (h x hx).mp h1 ▸ h2, fun h' ↦ ⟨a, ha, (h a ha).mpr rfl, h'⟩⟩

/-- `∃ x, x = ω ∧ φ` says that `φ` holds for `ω`. -/
theorem realize_ex_isOmega {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize M (.ex (.and (isOmega 0) φ)) ρ ↔ Realize M φ (envCons ZFSet.omega ρ) :=
  realize_ex_and_of_iff_eq omega_mem fun _ hx ↦ realize_isOmega_iff trans hx

/-- The same for the first uncountable ordinal of `M`. -/
theorem realize_ex_isCardSuccF {w : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) :
    Realize M (.ex (.and (isCardSuccF (w + 1) 0) φ)) ρ ↔ Realize M φ (envCons (aleph1In M) ρ) :=
  realize_ex_and_of_iff_eq aleph1In_mem fun _ hx ↦ realize_isCardSuccF_omega hw hx

/-- The same for the power set in `M` of a set. -/
theorem realize_ex_isPowersetF {a : ℕ} {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}} (ha : ρ a ∈ M) :
    Realize M (.ex (.and (isPowersetF (a + 1) 0) φ)) ρ ↔
      Realize M φ (envCons (powersetIn M (ρ a)) ρ) :=
  realize_ex_and_of_iff_eq (powersetIn_mem ha) fun _ hx ↦ realize_isPowersetF ha hx

/-- `IsFiniteIn M v_x` (assuming `ρ w = ZFSet.omega`). -/
def ZFFormula.isFiniteF (w x : ℕ) : ZFFormula :=
  bex w (.ex (.and (isInjectionF 1 (x + 2) 0)
    (ball (x + 2) (bex 2 (pairMemF 0 1 2)))))

theorem realize_isFiniteF {w x : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hx : ρ x ∈ M) :
    Realize M (isFiniteF w x) ρ ↔ IsFiniteIn M (ρ x) := by
  rw [isFiniteF, realize_bex_of_transitive trans (hw ▸ omega_mem (M := M)), hw]
  have h (n) (hn : n ∈ ZFSet.omega) : Realize M (.ex (.and (isInjectionF 1 (x + 2) 0)
      (ball (x + 2) (bex 2 (pairMemF 0 1 2))))) (envCons n ρ) ↔
      ∃ f ∈ M, IsInjection n (ρ x) f ∧ ∀ y ∈ ρ x, ∃ i ∈ n, ZFSet.pair i y ∈ f := by
    have hn : n ∈ M := trans omega_mem hn
    simp +contextual -implicitDefEqProofs [realize_ball_of_transitive trans,
      realize_bex_of_transitive trans, realize_isInjectionF trans, realize_pairMemF, hx, hn]
  constructor
  · rintro ⟨n, hn, hf⟩
    obtain ⟨k, rfl⟩ := mem_omega_iff.mp hn
    obtain ⟨f, hf, h1, h2⟩ := (h _ hn).mp hf
    exact ⟨k, f, hf, h1, h1.1, h2⟩
  · rintro ⟨k, f, hf, h1, -, h2⟩
    exact ⟨_, zfNat_mem_omega k, (h _ (zfNat_mem_omega k)).mpr ⟨f, hf, h1, h2⟩⟩

/-- `v_S` splits `v_A` (`IsInfiniteSubOmega (v_A ∩ v_S) ∧ IsInfiniteSubOmega (v_A \ v_S)`,
assuming `ρ w = ω` and `ρ A ⊆ ω`). -/
def ZFFormula.splitsF (w S A : ℕ) : ZFFormula :=
  .and
    (ball w (bex (A + 1) (.and (.mem 0 (S + 2)) (.mem 1 0))))
    (ball w (bex (A + 1) (.and (.not (.mem 0 (S + 2))) (.mem 1 0))))

theorem realize_splitsF {w S A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hAM : ρ A ∈ M) (hASub : ρ A ⊆ ZFSet.omega) :
    Realize M (splitsF w S A) ρ ↔
      IsInfiniteSubOmega (ρ A ∩ ρ S) ∧ IsInfiniteSubOmega (ρ A \ ρ S) := by
  have h1 : ρ A ∩ ρ S ⊆ ZFSet.omega := fun x hx ↦ hASub (ZFSet.mem_inter.mp hx).1
  have h2 : ρ A \ ρ S ⊆ ZFSet.omega := fun x hx ↦ hASub (ZFSet.mem_sdiff.mp hx).1
  simp -implicitDefEqProofs [splitsF, realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, hw, hAM, IsInfiniteSubOmega, h1, h2, and_assoc, omega_mem]

/-- `HasSFIPIn M v_ℱ` (assuming `ρ w = ω`, `ρ pw = 𝒫^M(ω)`). -/
def ZFFormula.hasSFIPF (w pw ℱ : ℕ) : ZFFormula :=
  .and (subset ℱ pw)
    (.and (.not (isEmpty ℱ))
      (all ((ZFFormula.and (subset 0 (ℱ + 1)) (.and (.not (isEmpty 0)) (isFiniteF (w + 1) 0))).imp
        (ball (w + 1) (bex (w + 2) (.and (.mem 1 0) (ball 2 (.mem 1 0))))))))

theorem realize_hasSFIPF {w pw ℱ : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hpw : ρ pw = TransitiveModel.powersetIn M ZFSet.omega)
    (hℱM : ρ ℱ ∈ M) :
    Realize M (hasSFIPF w pw ℱ) ρ ↔ HasSFIPIn M (ρ ℱ) := by
  simp +contextual -implicitDefEqProofs [hasSFIPF, HasSFIPIn, realize_ball_of_transitive trans,
    realize_bex_of_transitive trans, hw, hpw, hℱM, realize_subset trans, realize_isEmpty trans,
    realize_isFiniteF, omega_mem]

/-- `(v_P, v_le, v_one)` forms a `ForcingPoset M`. -/
def ZFFormula.isForcingPosetF (P le one : ℕ) : ZFFormula :=
  .and (.mem one P)
    (.and (ball le (bex (P + 1) (bex (P + 2) (isPair 1 0 2))))
      (.and (ball P (pairMemF 0 0 (le + 1)))
        (.and (ball P (ball (P + 1) (ball (P + 2)
          ((ZFFormula.and (pairMemF 2 1 (le + 3)) (pairMemF 1 0 (le + 3))).imp
            (pairMemF 2 0 (le + 3))))))
          (ball P (pairMemF 0 (one + 1) (le + 1))))))

theorem realize_isForcingPosetF {P le one : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isForcingPosetF P le one) ρ ↔
      (ρ one ∈ ρ P ∧ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) ∧
       (∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le) ∧
       (∀ p q r, ZFSet.pair p q ∈ ρ le → ZFSet.pair q r ∈ ρ le → ZFSet.pair p r ∈ ρ le) ∧
       (∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le)) := by
  have h : Realize M (isForcingPosetF P le one) ρ ↔ (ρ one ∈ ρ P ∧ ρ le ⊆ ZFSet.prod (ρ P) (ρ P) ∧
       (∀ p ∈ ρ P, ZFSet.pair p p ∈ ρ le) ∧
       (∀ p ∈ ρ P, ∀ q ∈ ρ P, ∀ r ∈ ρ P, ZFSet.pair p q ∈ ρ le → ZFSet.pair q r ∈ ρ le →
        ZFSet.pair p r ∈ ρ le) ∧ (∀ p ∈ ρ P, ZFSet.pair p (ρ one) ∈ ρ le)) := by
    simp +contextual -implicitDefEqProofs [isForcingPosetF, realize_ball_of_transitive trans,
      realize_bex_of_transitive trans, realize_pairMemF, hPM, hleM, realize_isPair trans, trans hleM
      _, ZFSet.subset_def, ZFSet.mem_prod]
  rw [h]
  refine and_congr_right fun _ ↦ and_congr_right fun hs ↦ and_congr_right fun _ ↦
    and_congr_left fun _ ↦ ⟨fun h p q r h1 h2 ↦ ?_, fun h p _ q _ r _ ↦ h p q r⟩
  have h1' := ZFSet.pair_mem_prod.mp (hs h1)
  exact h p h1'.1 q h1'.2 r (ZFSet.pair_mem_prod.mp (hs h2)).2 h1 h2

/-- `poset.IsDense v_D`. -/
def ZFFormula.isDenseF (P le D : ℕ) : ZFFormula :=
  ball P (bex (D + 1) (pairMemF 0 1 (le + 2)))

theorem realize_isDenseF {P le D : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hDM : ρ D ∈ M) :
    Realize M (isDenseF P le D) ρ ↔
      ∀ p ∈ ρ P, ∃ q ∈ ρ D, ZFSet.pair q p ∈ ρ le := by
  simp -implicitDefEqProofs [isDenseF, realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_pairMemF, hPM, hleM, hDM]

/-- `v_H` is a filter on `(v_P, v_le, v_one)`. -/
def ZFFormula.isFilterF (P le one H : ℕ) : ZFFormula :=
  .and (subset H P)
    (.and (.mem one H)
      (.and (ball H (ball (P + 1) ((pairMemF 1 0 (le + 2)).imp (.mem 0 (H + 2)))))
        (ball H (ball (H + 1) (bex (H + 2)
          (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isFilterF {P le one H : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hHM : ρ H ∈ M) :
    Realize M (isFilterF P le one H) ρ ↔
      (ρ H ⊆ ρ P ∧ ρ one ∈ ρ H ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ P, ZFSet.pair p q ∈ ρ le → q ∈ ρ H) ∧
       (∀ p ∈ ρ H, ∀ q ∈ ρ H, ∃ r ∈ ρ H, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le)) := by
  simp -implicitDefEqProofs [isFilterF, realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_pairMemF, realize_subset trans, hPM, hleM, hHM]

/-- `v_A` is an antichain of `(v_P, v_le)`. -/
def ZFFormula.isAntichainF (P le A : ℕ) : ZFFormula :=
  .and (subset A P)
    (ball A (ball (A + 1) ((ZFFormula.not (.eq 1 0)).imp
      (.not (bex (P + 2) (.and (pairMemF 0 2 (le + 3)) (pairMemF 0 1 (le + 3))))))))

theorem realize_isAntichainF {P le A : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hAM : ρ A ∈ M) :
    Realize M (isAntichainF P le A) ρ ↔
      (ρ A ⊆ ρ P ∧ ∀ p ∈ ρ A, ∀ q ∈ ρ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) := by
  simp -implicitDefEqProofs [isAntichainF, realize_ball_of_transitive trans,
    realize_bex_of_transitive trans, realize_pairMemF, realize_subset trans, hPM, hleM, hAM]

/-- A statement about all `v_P`, `v_le` and `v_1` which form a poset is one about all posets
of `M`. -/
theorem realize_all_isForcingPosetF {φ ψ : ZFFormula} {ρ : ℕ → ZFSet.{u}} :
    Realize M (.all (.all (.all ((ZFFormula.and (isForcingPosetF 2 1 0) φ).imp ψ)))) ρ ↔
      ∀ Q : ForcingPoset M, Realize M φ (envCons Q.one (envCons Q.le (envCons Q.P ρ))) →
        Realize M ψ (envCons Q.one (envCons Q.le (envCons Q.P ρ))) := by
  simp only [realize_all, realize_imp, realize_and, and_imp]
  refine ⟨fun h Q ↦ h _ Q.P_mem _ Q.le_mem _ Q.one_mem ((realize_isForcingPosetF Q.P_mem
    Q.le_mem).mpr ⟨Q.one_mem_P, Q.le_subset, Q.le_refl, fun p q r ↦ @Q.le_trans p q r, Q.le_one⟩),
    fun h P hP le hle one h1 h' ↦ ?_⟩
  obtain ⟨h2, h3, h4, h5, h6⟩ := (realize_isForcingPosetF hP hle).mp h'
  exact h ⟨P, le, one, hP, hle, h1, h2, h3, h4, @h5, h6⟩

/-- For each family of dense sets with the property `φ` there is a filter which meets its members.
The variables `2`, `1` and `0` are the set of conditions, the order and the weakest condition. -/
theorem realize_all_isDenseF_imp_isFilterF {φ : ZFFormula} {ρ : ℕ → ZFSet.{u}}
    (Q : ForcingPoset M) (h0 : ρ 0 = Q.one) (h1 : ρ 1 = Q.le) (h2 : ρ 2 = Q.P) :
    Realize M (.all ((ZFFormula.and φ (ball 0 (isDenseF 4 3 0))).imp
      (.ex (.and (isFilterF 4 3 2 0) (ball 1 (bex 1 (.mem 0 1))))))) ρ ↔
      ∀ 𝒟 ∈ M, Realize M φ (envCons 𝒟 ρ) → (∀ D ∈ 𝒟, Q.IsDense D) →
        ∃ H ∈ M, H ⊆ Q.P ∧ Q.one ∈ H ∧ (∀ p ∈ H, ∀ q ∈ Q.P, Q.Le p q → q ∈ H) ∧
          (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, Q.Le r p ∧ Q.Le r q) ∧ ∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D := by
  have hP := Q.P_mem
  have hle := Q.le_mem
  rw [realize_all]
  refine forall₂_congr fun 𝒟 h𝒟 ↦ ?_
  have h (D) (hD : D ∈ 𝒟) := trans h𝒟 hD
  simp +contextual -implicitDefEqProofs [realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_isDenseF, realize_isFilterF, h0, h1, h2, hP, hle, h𝒟, h, and_assoc,
    ForcingPoset.IsDense, ForcingPoset.Le]

/-- `(v_P, v_le)` has the countable chain condition (`HasCCC M`). -/
def ZFFormula.isCCCF (w P le : ℕ) : ZFFormula :=
  all ((isAntichainF (P + 1) (le + 1) 0).imp (hasInjectionF 0 (w + 1)))

theorem realize_isCCCF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isCCCF w P le) ρ ↔
      ∀ A ∈ M, (A ⊆ ρ P ∧ ∀ p ∈ A, ∀ q ∈ A, p ≠ q →
        ¬ ∃ r ∈ ρ P, ZFSet.pair r p ∈ ρ le ∧ ZFSet.pair r q ∈ ρ le) → IsCountableIn M A := by
  simp +contextual -implicitDefEqProofs [isCCCF, realize_isAntichainF, realize_hasInjectionF trans,
    hw, hPM, hleM, omega_mem, IsCountableIn]

/-- `v_C` is centred in `(v_P, v_le)` (assuming `ρ w = ω`). -/
def ZFFormula.isCentredF (w P le C : ℕ) : ZFFormula :=
  .and (subset C P)
    (all ((ZFFormula.and (subset 0 (C + 1)) (isFiniteF (w + 1) 0)).imp
      (bex (P + 1) (ball 1 (pairMemF 1 0 (le + 3))))))

theorem realize_isCentredF {w P le C : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) (hCM : ρ C ∈ M) :
    Realize M (isCentredF w P le C) ρ ↔
      (ρ C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ ρ C → IsFiniteIn M F →
        ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) := by
  simp +contextual -implicitDefEqProofs [isCentredF, realize_ball_of_transitive trans,
    realize_bex_of_transitive trans, realize_pairMemF, realize_subset trans, realize_isFiniteF, hw,
    hPM, hleM, hCM]

/-- `(v_P, v_le)` is `σ`-centred inside `M` (assuming `ρ w = ω`). -/
def ZFFormula.isSigmaCentredF (w P le : ℕ) : ZFFormula :=
  .ex (.and (hasInjectionF 0 (w + 1))
    (.and (ball 0 (isCentredF (w + 2) (P + 2) (le + 2) 0))
      (ball (P + 1) (bex 1 (.mem 1 0)))))

theorem realize_isSigmaCentredF {w P le : ℕ} {ρ : ℕ → ZFSet.{u}}
    (hw : ρ w = ZFSet.omega) (hPM : ρ P ∈ M) (hleM : ρ le ∈ M) :
    Realize M (isSigmaCentredF w P le) ρ ↔
      ∃ 𝒞 ∈ M, IsCountableIn M 𝒞 ∧
        (∀ C ∈ 𝒞, C ⊆ ρ P ∧ ∀ F ∈ M, F ⊆ C → IsFiniteIn M F →
          ∃ q ∈ ρ P, ∀ p ∈ F, ZFSet.pair q p ∈ ρ le) ∧
        ∀ p ∈ ρ P, ∃ C ∈ 𝒞, p ∈ C := by
  refine exists_congr fun 𝒞 ↦ and_congr_right fun h𝒞 ↦ ?_
  have h (C) (hC : C ∈ 𝒞) := trans h𝒞 hC
  simp +contextual -implicitDefEqProofs [realize_ball_of_transitive trans, realize_bex_of_transitive
    trans, realize_hasInjectionF trans, realize_isCentredF, hw, hPM, hleM, h𝒞, h, omega_mem,
    IsCountableIn]

end TopologyByExample.Forcing
