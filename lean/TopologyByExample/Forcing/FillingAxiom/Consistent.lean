/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.BinarySouslinTree
public import TopologyByExample.Axioms.Independence.CardinalCharacteristics
public import TopologyByExample.Axioms.Independence.MartinAxiomAleph1
public import TopologyByExample.Forcing.FillingAxiom.Axiom
public import TopologyByExample.Forcing.UniverseSpectrum.Signed.FillingBook
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# Consistency of Martin's axiom for filling posets

Martin's axiom for filling posets on `ω₁` is expressed by one sentence in all transitive models. In
the universe of sets the sentence says that the axiom holds. It is consistent together with
`𝔱 > ℵ₁`, the absence of Souslin trees and the failure of `MA(ℵ₁)`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

open Set

namespace TopologyByExample.Forcing

open TransitiveModel

namespace Filling

/-! ### A sentence -/

section Syntax

open PureDelta0 SparseAgreementIn

private theorem fills_def (o w f : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FillsAt T (ρ o) (ρ w) (ρ f)) :=
  PureFormula.all ((ball (w + 1) (bex (w + 2) ((mem 0 2).and (mem 1 0)))).imp
    (ball (o + 1) (bex (o + 2) ((mem 1 0).and (ball 0 (bex (w + 4) ((mem 0 4).and
      (pureDelta0_val (f + 5) 0 2 1)))))))).toPureFormula

private theorem fillsRel_def (o w f X : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FillsRelAt T (ρ o) (ρ w) (ρ f) (ρ X)) :=
  PureFormula.all ((ball (w + 1) (bex (w + 2) (bex (w + 3) ((mem 2 1).and
    (pair_mem 1 0 3))))).imp
    (ball (o + 1) (bex (o + 2) ((mem 1 0).and (bex (w + 3) (ball 1 (bex (w + 5) (bex (w + 6)
      ((pair_mem 1 0 6).and ((pureDelta0_val (f + 7) 1 4 2).and
        (pair_mem 3 0 (X + 7)))))))))))).toPureFormula

private theorem preorder_def (w z X : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ PreorderAt (ρ w) (ρ z) (ρ X)) :=
  (ball w (pair_mem 0 0 (X + 1))).and
    ((ball w (ball (w + 1) (ball (w + 2) ((pair_mem 2 1 (X + 3)).imp
      ((pair_mem 1 0 (X + 3)).imp (pair_mem 2 0 (X + 3))))))).and
    (ball w (pair_mem 0 (z + 1) (X + 1))))

private theorem filter_def (w X : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ FilterAt T (ρ w) (ρ X)) :=
  PureFormula.all ((ball (w + 1) (ball (w + 2) (bex (w + 3) ((pair_mem 2 0 3).and
    (pair_mem 0 1 (X + 4)))))).toPureFormula.imp
    (PureFormula.ex ((ball (w + 2) ((mem 0 1).imp (ball (w + 3) ((mem 0 2).imp
      (bex (w + 4) ((mem 0 3).and ((pair_mem 0 2 (X + 5)).and (pair_mem 0 1 (X + 5))))))))).and
      (ball (w + 2) (bex (w + 3) ((mem 0 2).and (pair_mem 1 0 3))))).toPureFormula))

private theorem axiom_def (o w z : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ AxiomAt T (ρ o) (ρ w) (ρ z)) :=
  PureFormula.ex ((ball (w + 1) (ball (o + 2) (bex (o + 3) ((pureDelta0_val 3 2 1 0).and
    (ball (o + 4) ((pureDelta0_val 4 3 2 0).imp (eq 0 1))))))).toPureFormula.and
    ((fills_def (o + 1) (w + 1) 0).and (PureFormula.all
      ((preorder_def (w + 2) (z + 2) 0).toPureFormula.imp
        ((fillsRel_def (o + 2) (w + 2) 1 0).imp (filter_def (w + 2) 0))))))

private def Expanded (T : Set ZFSet.{u}) : Prop :=
  ∃ o ∈ T, o = ZFSet.omega ∧ ∃ w ∈ T, AlephAt T o w ∧ ∃ z ∈ T, z = ∅ ∧ AxiomAt T o w z

private theorem expanded_def : PureFormula (fun T : Set ZFSet.{u} ↦ fun _ ↦ Expanded T) :=
  PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((aleph_def 1 0).and
    (PureFormula.ex ((isEmpty 0).toPureFormula.and (axiom_def 2 1 0))))))

private theorem expanded_iff (M : Set ZFSet.{u}) [TransitiveModel M] :
    Expanded M ↔ FillingMartinAxiomIn M := by
  have hw : ZFSet.omega.{u} ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, κ, _, ⟨ho, hn, hm⟩, _, _, rfl, h⟩
    have ek : κ = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    subst ek
    exact h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, ∅, empty_mem M, rfl, h⟩

/-- A single closed sentence expresses Martin's axiom for filling posets in every transitive
model. -/
theorem exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ FillingMartinAxiomIn M) := by
  obtain ⟨φ, hφ⟩ := expanded_def.{0}.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  exact (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans (expanded_iff M)

end Syntax

/-! ### The universe -/

section Bridge

/-- The set of ordinals below a countable ordinal. -/
private def pt (a : OmegaOne) : ZFSet.{0} := (OmegaOne.toOrd a).toZFSet

private theorem pt_mem_pt {a b : OmegaOne} : pt a ∈ pt b ↔ a < b := by
  rw [pt, pt, Ordinal.toZFSet_mem_toZFSet_iff, OmegaOne.toOrd_lt_toOrd]

private theorem pt_injective : Function.Injective pt := fun _ _ h ↦
  OmegaOne.toOrd_injective (Ordinal.toZFSet_injective h)

private theorem mem_aleph1 {z : ZFSet.{0}} :
    z ∈ aleph1In (Set.univ : Set ZFSet.{0}) ↔ ∃ a, pt a = z := by
  rw [aleph1In_univ, Ordinal.mem_toZFSet_iff]
  constructor
  · rintro ⟨o, ho, rfl⟩
    exact ⟨OmegaOne.mk ⟨o, ho⟩, by rw [pt, OmegaOne.toOrd_mk]⟩
  · rintro ⟨a, rfl⟩
    exact ⟨_, OmegaOne.toOrd_lt_omega_one a, rfl⟩

private theorem forall_aleph1 {p : ZFSet.{0} → Prop} :
    (∀ z ∈ aleph1In (Set.univ : Set ZFSet.{0}), p z) ↔ ∀ a, p (pt a) := by
  simp only [mem_aleph1, forall_exists_index, forall_apply_eq_imp_iff]

private theorem exists_aleph1 {p : ZFSet.{0} → Prop} :
    (∃ z ∈ aleph1In (Set.univ : Set ZFSet.{0}), p z) ↔ ∃ a, p (pt a) := by
  simp only [mem_aleph1, exists_exists_eq_and]

private theorem forall_omega {p : ZFSet.{0} → Prop} :
    (∀ z ∈ ZFSet.omega.{0}, p z) ↔ ∀ n : ℕ, p (zfNat n) := by
  simp only [mem_omega_iff]
  exact ⟨fun h n ↦ h _ ⟨n, rfl⟩, fun h z ⟨n, hn⟩ ↦ hn ▸ h n⟩

private theorem exists_omega {p : ZFSet.{0} → Prop} :
    (∃ z ∈ ZFSet.omega.{0}, p z) ↔ ∃ n : ℕ, p (zfNat n) := by
  simp only [mem_omega_iff]
  exact ⟨fun ⟨z, ⟨n, hn⟩, h⟩ ↦ ⟨n, hn ▸ h⟩, fun ⟨n, h⟩ ↦ ⟨_, ⟨n, rfl⟩, h⟩⟩

private theorem forall_zfNat {n : ℕ} {p : ZFSet.{0} → Prop} :
    (∀ v ∈ zfNat n, p v) ↔ ∀ m < n, p (zfNat m) := by
  constructor
  · exact fun h m hm ↦ h _ (zfNat_mem_iff.mpr hm)
  · intro h v hv
    obtain ⟨m, rfl⟩ := mem_omega_iff.mp
      (isOrdinal_omega.isTransitive _ (zfNat_mem_omega n) hv)
    exact h m (zfNat_mem_iff.mp hv)

/-- Each set of countable ordinals is coded by a set. -/
private theorem surjective_set :
    Function.Surjective fun (S : ZFSet.{0}) ↦ {a : OmegaOne | pt a ∈ S} := fun S ↦ by
  refine ⟨ZFSet.sep (fun z ↦ ∃ a ∈ S, pt a = z) (aleph1In Set.univ), Set.ext fun a ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, fun ha ↦ ⟨mem_aleph1.mpr ⟨a, rfl⟩, a, ha, rfl⟩⟩
  rintro ⟨-, b, hb, he⟩
  exact pt_injective he ▸ hb

/-- Each set of pairs of countable ordinals is coded by a set. -/
private theorem surjective_rel :
    Function.Surjective fun (W : ZFSet.{0}) ↦
      {p : OmegaOne × OmegaOne | ZFSet.pair (pt p.1) (pt p.2) ∈ W} := fun S ↦ by
  let κ := aleph1In (Set.univ : Set ZFSet.{0})
  refine ⟨ZFSet.sep (fun z ↦ ∃ p ∈ S, ZFSet.pair (pt p.1) (pt p.2) = z) (ZFSet.prod κ κ),
    Set.ext fun p ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, fun hp ↦ ⟨ZFSet.pair_mem_prod.mpr
    ⟨mem_aleph1.mpr ⟨_, rfl⟩, mem_aleph1.mpr ⟨_, rfl⟩⟩, p, hp, rfl⟩⟩
  rintro ⟨-, q, hq, he⟩
  obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
  exact Prod.ext (pt_injective h₁) (pt_injective h₂) ▸ hq

/-- Each function of a countable ordinal and a number is coded by a set. -/
private theorem exists_code (f : OmegaOne → ℕ → ℕ) :
    ∃ F : ZFSet.{0}, ∀ ξ n v, Val F (pt ξ) (zfNat n) (zfNat v) ↔ f ξ n = v := by
  refine ⟨ZFSet.sep (fun z ↦ ∃ ξ n, z = ZFSet.pair (ZFSet.pair (pt ξ) (zfNat n)) (zfNat (f ξ n)))
    (ZFSet.prod (ZFSet.prod (aleph1In Set.univ) ZFSet.omega) ZFSet.omega), fun ξ n v ↦ ?_⟩
  refine ZFSet.mem_sep.trans ⟨?_, ?_⟩
  · rintro ⟨-, ξ', n', he⟩
    obtain ⟨h₁, h₂⟩ := ZFSet.pair_inj.mp he
    obtain ⟨h₃, h₄⟩ := ZFSet.pair_inj.mp h₁
    rw [pt_injective h₃, zfNat_injective h₄, zfNat_injective h₂]
  · rintro rfl
    exact ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨mem_aleph1.mpr ⟨_, rfl⟩,
      zfNat_mem_omega n⟩, zfNat_mem_omega _⟩, ξ, n, rfl⟩

private theorem pt_bot : pt ⊥ = ∅ := by
  refine (ZFSet.eq_empty _).mpr fun z hz ↦ ?_
  obtain ⟨a, rfl⟩ := mem_aleph1.mp ((isOrdinal_aleph1In
    (M := (Set.univ : Set ZFSet.{0}))).isTransitive _ (mem_aleph1.mpr ⟨⊥, rfl⟩) hz)
  exact not_lt_bot (pt_mem_pt.mp hz)

variable {F X : ZFSet.{0}} {f : OmegaOne → ℕ → ℕ}

/-- The relation coded by a set. -/
private def rel (X : ZFSet.{0}) (a b : OmegaOne) : Prop := ZFSet.pair (pt a) (pt b) ∈ X

private theorem fills_iff (hF : ∀ ξ n v, Val F (pt ξ) (zfNat n) (zfNat v) ↔ f ξ n = v) :
    FillsAt Set.univ ZFSet.omega (aleph1In Set.univ) F ↔
    FillingAxiom.Fills f := by
  rw [FillingAxiom.Fills, surjective_set.forall]
  simp only [FillsAt, mem_univ, true_imp_iff, forall_aleph1, exists_aleph1, forall_omega,
    exists_omega, forall_zfNat, pt_mem_pt, zfNat_mem_iff, hF, mem_ofPred_eq]

private theorem fillsRel_iff (hF : ∀ ξ n v, Val F (pt ξ) (zfNat n) (zfNat v) ↔ f ξ n = v) :
    FillsRelAt Set.univ ZFSet.omega (aleph1In Set.univ) F X ↔
    FillingAxiom.FillsRel f (rel X) := by
  rw [FillingAxiom.FillsRel, surjective_rel.forall]
  simp only [FillsRelAt, mem_univ, true_imp_iff, forall_aleph1, exists_aleph1, forall_omega,
    exists_omega, forall_zfNat, pt_mem_pt, zfNat_mem_iff, hF, mem_ofPred_eq, rel]

private theorem preorder_iff : PreorderAt (aleph1In Set.univ) ∅ X ↔
    FillingAxiom.IsPoset (rel X) := by
  simp only [PreorderAt, forall_aleph1, ← pt_bot]
  exact ⟨fun h ↦ ⟨h.1, fun {p q s} ↦ h.2.1 p q s, h.2.2⟩,
    fun h ↦ ⟨h.refl, fun _ _ _ ↦ h.trans, h.le_bot⟩⟩

private theorem filter_iff : FilterAt Set.univ (aleph1In Set.univ) X ↔
    ∀ D : OmegaOne → Set OmegaOne, (∀ γ p, ∃ q ∈ D γ, rel X q p) →
      ∃ H : Set OmegaOne, (∀ p ∈ H, ∀ q ∈ H, ∃ s ∈ H, rel X s p ∧ rel X s q) ∧
        ∀ γ, ∃ q ∈ H, q ∈ D γ := by
  have hD : Function.Surjective fun (W : ZFSet.{0}) (γ : OmegaOne) ↦
      {q | ZFSet.pair (pt γ) (pt q) ∈ W} := fun D ↦ by
    obtain ⟨W, hW⟩ := surjective_rel {p | p.2 ∈ D p.1}
    exact ⟨W, funext fun γ ↦ Set.ext fun q ↦ Set.ext_iff.mp hW (γ, q)⟩
  rw [hD.forall]
  simp only [surjective_set.exists]
  simp only [FilterAt, mem_univ, true_imp_iff, true_and, forall_aleph1, exists_aleph1,
    mem_ofPred_eq, rel]

end Bridge

end Filling

open Filling

/-- In the universe the internal axiom is Martin's axiom for filling posets. -/
theorem fillingMartinAxiomIn_univ_iff :
    FillingMartinAxiomIn (Set.univ : Set ZFSet.{0}) ↔ FillingAxiom.FillingMartinAxiom := by
  have key {F : ZFSet.{0}} {f : OmegaOne → ℕ → ℕ}
      (hF : ∀ ξ n v, Val F (pt ξ) (zfNat n) (zfNat v) ↔ f ξ n = v) :
      (∀ X ∈ (Set.univ : Set ZFSet.{0}), PreorderAt (aleph1In Set.univ) ∅ X →
        FillsRelAt Set.univ ZFSet.omega (aleph1In Set.univ) F X →
          FilterAt Set.univ (aleph1In Set.univ) X) ↔
      ∀ r, FillingAxiom.IsPoset r → FillingAxiom.FillsRel f r →
        ∀ D : OmegaOne → Set OmegaOne, (∀ γ p, ∃ q ∈ D γ, r q p) →
          ∃ H : Set OmegaOne, (∀ p ∈ H, ∀ q ∈ H, ∃ s ∈ H, r s p ∧ r s q) ∧
            ∀ γ, ∃ q ∈ H, q ∈ D γ := by
    have hr : Function.Surjective rel := fun r ↦ by
      obtain ⟨W, hW⟩ := surjective_rel {p | r p.1 p.2}
      exact ⟨W, funext fun a ↦ funext fun b ↦ propext (Set.ext_iff.mp hW (a, b))⟩
    rw [hr.forall]
    simp only [mem_univ, true_imp_iff, preorder_iff, fillsRel_iff hF, filter_iff]
  constructor
  · rintro ⟨F, -, hF, hfill, hM⟩
    simp only [forall_aleph1, forall_omega, exists_omega] at hF
    choose f hf hu using hF
    have hF (ξ : OmegaOne) (n v : ℕ) : Val F (pt ξ) (zfNat n) (zfNat v) ↔ f ξ n = v :=
      ⟨fun h ↦ (zfNat_injective (hu ξ n v h)).symm, fun h ↦ h ▸ hf ξ n⟩
    exact ⟨f, (fills_iff hF).mp hfill, (key hF).mp hM⟩
  · rintro ⟨f, hfill, hM⟩
    obtain ⟨F, hF⟩ := exists_code f
    refine ⟨F, mem_univ _, ?_, (fills_iff hF).mpr hfill, (key hF).mpr hM⟩
    simp only [forall_aleph1, forall_omega, exists_omega, hF]
    exact fun ξ n ↦ ⟨f ξ n, rfl, fun v hv ↦ hv ▸ rfl⟩

/-- A closed sentence expressing Martin's axiom for filling posets. -/
def fillingMartinAxiomSentence : ZFFormula := exists_sentence.choose

theorem satisfies_fillingMartinAxiomSentence_iff (N : Set ZFSet.{0}) [TransitiveModel N] :
    Satisfies N fillingMartinAxiomSentence ↔ FillingMartinAxiomIn N :=
  exists_sentence.choose_spec.2 N

/-- **It is consistent with ZFC that Martin's axiom holds for filling posets, `𝔱 > ℵ₁` and there
are no Souslin trees, while `MA(ℵ₁)` fails.** -/
def fillingMartinAxiomConsistent : ConsistentWithZFC (FillingAxiom.FillingMartinAxiom ∧
    ¬ towerNumber = Cardinal.aleph 1 ∧ ¬ SuslinLine.ExistsBinarySouslinTree ∧
      ¬ SetTheory.MartinsAxiomKappa (Cardinal.aleph 1)) where
  sentence := .and fillingMartinAxiomSentence (.and (.not towerNumberEqAleph1Sentence)
    (.and (.not existsBinarySouslinTreeSentence) (.not martinAxiomAleph1Sentence)))
  isSentence := by
    change max _ (max _ (max _ _)) = 0
    have h : fillingMartinAxiomSentence.freeBound = 0 := exists_sentence.choose_spec.1
    rw [h]
    rfl
  faithful := and_congr
    ((satisfies_fillingMartinAxiomSentence_iff Set.univ).trans fillingMartinAxiomIn_univ_iff)
    (and_congr (not_congr satisfies_towerNumberEqAleph1Sentence_univ_iff)
      (and_congr (not_congr satisfies_existsBinarySouslinTreeSentence_univ_iff)
        (not_congr satisfies_martinAxiomAleph1Sentence_univ_iff)))
  model := by
    obtain ⟨N, hF, ht, hN⟩ := exists_ctm_fillingMartinAxiom_largeTowerNumber.{0}
    exact ⟨N, (satisfies_fillingMartinAxiomSentence_iff N.carrier).mpr hF,
      fun h ↦ ht (satisfies_towerNumberEqAleph1Sentence_iff.mp h),
      fun h ↦ hN.souslinHypothesis.mp rfl (satisfies_existsBinarySouslinTreeSentence_iff.mp h),
      fun h ↦ Bool.false_ne_true (hN.martin.mpr (satisfies_martinAxiomAleph1Sentence_iff.mp h))⟩

end TopologyByExample.Forcing
