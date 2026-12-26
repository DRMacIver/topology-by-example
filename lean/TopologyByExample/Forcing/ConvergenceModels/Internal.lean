/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Principle
public import TopologyByExample.Forcing.Layer009
public import TopologyByExample.Forcing.Bridge.Basic
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesBridge
import all TopologyByExample.Forcing.Bridge.MillerPrinciplesSyntax
import all TopologyByExample.Forcing.Bridge.AgreementInSyntax

/-!
# The splitting columns condition in a transitive model

The splitting columns condition, in the form with a single filter, is stated for a transitive model
of ZFC and expressed by a closed sentence of set theory. In the universe of all sets the sentence
is equivalent to the splitting columns condition.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel

/-- The set `F` of infinite sets of naturals is a filter of the model `M` containing the cofinite
sets. -/
@[expose] def FreeFilterIn (M : Set ZFSet.{u}) (F : ZFSet.{u}) : Prop :=
  ZFSet.omega ∈ F ∧ (∀ E ∈ F, IsInfiniteSubOmega E) ∧
    (∀ E ∈ F, ∀ E' ∈ F, ∃ X ∈ F, ∀ n ∈ X, n ∈ E ∧ n ∈ E') ∧
    ∀ X ∈ M, X ⊆ ZFSet.omega → ∀ E ∈ F, ∀ m ∈ ZFSet.omega, (∀ n ∈ E, m ∈ n → n ∈ X) → X ∈ F

/-- Every infinite set of naturals in `M` contains an infinite member of `K`. -/
@[expose] def DenseFamilyIn (M : Set ZFSet.{u}) (K : ZFSet.{u}) : Prop :=
  ∀ S ∈ M, IsInfiniteSubOmega S → ∃ T ∈ K, T ⊆ S ∧ IsInfiniteSubOmega T

/-- The set `T` meets both `A` and `B` in infinite sets. -/
@[expose] def MeetsBoth (T A B : ZFSet.{u}) : Prop :=
  (∀ m ∈ ZFSet.omega, ∃ n ∈ T, m ∈ n ∧ n ∈ A) ∧ ∀ m ∈ ZFSet.omega, ∃ n ∈ T, m ∈ n ∧ n ∈ B

/-- Some member of `K` meets `A` and `B` in infinite sets whenever `A` belongs to `F` and all
members of `C` containing `B` belong to `F`. -/
@[expose] def TestsIn (M : Set ZFSet.{u}) (F K C : ZFSet.{u}) : Prop :=
  ∀ A ∈ F, ∀ B ∈ M, B ⊆ ZFSet.omega → (∀ E ∈ C, B ⊆ E → E ∈ F) → ∃ T ∈ K, MeetsBoth T A B

/-- The splitting columns condition in the model `M`. -/
@[expose] def SplittingColumnsIn (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  (∀ S ∈ M, S ⊆ powersetIn M ZFSet.omega → ¬ HasInjectionIn M (powersetIn M ZFSet.omega) S →
      HasInjectionIn M (powersetIn M S) (powersetIn M ZFSet.omega)) ∧
    ∀ F ∈ M, ∀ K ∈ M, FreeFilterIn M F → K ⊆ powersetIn M ZFSet.omega → DenseFamilyIn M K →
      ∃ C ∈ M, C ⊆ powersetIn M ZFSet.omega ∧ ¬ HasInjectionIn M (powersetIn M ZFSet.omega) C ∧
        TestsIn M F K C

section Universe

open UniverseCode Set Filter Cardinal

private abbrev U := (univ : Set ZFSet.{0})
private abbrev R := nat.pow

private theorem subset_iff {A B : Set ℕ} : R.enc A ⊆ R.enc B ↔ A ⊆ B := by
  constructor
  · exact fun h _ hn ↦ nat.enc_mem.mp (h (nat.enc_mem.mpr hn))
  · intro h x hx
    obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hx
    exact nat.enc_mem.mpr (h hn)

private theorem infinite_inter_iff {T A : Set ℕ} :
    (∀ m ∈ ZFSet.omega, ∃ n ∈ R.enc T, m ∈ n ∧ n ∈ R.enc A) ↔ (T ∩ A).Infinite := by
  rw [nat.all_iff]
  constructor
  · intro h
    refine infinite_of_forall_exists_gt fun m ↦ ?_
    obtain ⟨n, hn, hmn, hnA⟩ := h m
    replace hn := nat.mem_subsetCode.mp hn
    obtain ⟨n, hn, rfl⟩ := hn
    exact ⟨n, ⟨hn, nat.enc_mem.mp hnA⟩, zfNat_mem_iff.mp hmn⟩
  · intro h m
    obtain ⟨n, hn, hmn⟩ := h.exists_gt m
    exact ⟨_, nat.enc_mem.mpr hn.1, zfNat_mem_iff.mpr hmn, nat.enc_mem.mpr hn.2⟩

private theorem freeFilter_iff {F : Set (Set ℕ)} : FreeFilterIn U (R.subsetCode F) ↔
    ∃ L : Filter ℕ, L.NeBot ∧ L ≤ cofinite ∧ L.sets = F := by
  have ho : ZFSet.omega.{0} = R.enc univ := by
    ext x
    exact ⟨fun hx ↦ let ⟨n, hn⟩ := (nat.mem_iff x).mp hx; hn ▸ nat.enc_mem.mpr (mem_univ n),
      fun hx ↦ let ⟨n, _, hn⟩ := nat.mem_subsetCode.mp hx; hn ▸ nat.mem n⟩
  constructor
  · rintro ⟨h₁, h₂, h₃, h₄⟩
    replace h₁ : (Set.univ : Set ℕ) ∈ F := R.enc_mem.mp
      (Eq.mp (congrArg (· ∈ R.subsetCode F) ho) h₁)
    have hinf {E : Set ℕ} (hE : E ∈ F) : E.Infinite :=
      MillerBridge.infinite_iff.mp (h₂ _ (R.enc_mem.mpr hE))
    have hup {E X : Set ℕ} (hE : E ∈ F) (m : ℕ) (h : ∀ n ∈ E, m < n → n ∈ X) : X ∈ F := by
      refine R.enc_mem.mp (h₄ (R.enc X) (mem_univ _) (mem_powersetIn_univ.mp (R.mem X)) _
        (R.enc_mem.mpr hE) _ (nat.mem m) fun x hx hmx ↦ ?_)
      obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hx
      exact nat.enc_mem.mpr (h n hn (zfNat_mem_iff.mp hmx))
    let L : Filter ℕ :=
      { sets := F
        univ_sets := h₁
        sets_of_superset := fun {E X} hE hX ↦ hup hE 0 fun n hn _ ↦ hX hn
        inter_sets := fun {E E'} hE hE' ↦ by
          obtain ⟨X, hX, h⟩ := h₃ _ (R.enc_mem.mpr hE) _ (R.enc_mem.mpr hE')
          rw [R.mem_subsetCode] at hX
          obtain ⟨X, hX, rfl⟩ := hX
          refine hup hX 0 fun n hn _ ↦ ?_
          obtain ⟨h₁, h₂⟩ := h _ (nat.enc_mem.mpr hn)
          exact ⟨nat.enc_mem.mp h₁, nat.enc_mem.mp h₂⟩ }
    refine ⟨L, ⟨fun hb ↦ ?_⟩, fun E hE ↦ ?_, rfl⟩
    · have he : ∅ ∈ L := hb ▸ mem_bot
      exact hinf he finite_empty
    · obtain ⟨m, hm⟩ := (mem_cofinite.mp hE).bddAbove
      refine hup h₁ m fun n _ hn ↦ ?_
      by_contra h
      exact (hm h).not_gt hn
  · rintro ⟨L, hL, hLc, rfl⟩
    have hinf {E : Set ℕ} (hE : E ∈ L) : E.Infinite := fun hf ↦ by
      have : ∅ ∈ L := by simpa using inter_mem hE (hLc hf.compl_mem_cofinite)
      exact hL.ne (empty_mem_iff_bot.mp this)
    refine ⟨Eq.mpr (congrArg (· ∈ R.subsetCode L.sets) ho) (R.enc_mem.mpr univ_mem), ?_, ?_, ?_⟩
    · intro E hE
      rw [R.mem_subsetCode] at hE
      obtain ⟨E, hE, rfl⟩ := hE
      exact MillerBridge.infinite_iff.mpr (hinf hE)
    · intro E hE E' hE'
      rw [R.mem_subsetCode] at hE
      obtain ⟨E, hE, rfl⟩ := hE
      rw [R.mem_subsetCode] at hE'
      obtain ⟨E', hE', rfl⟩ := hE'
      refine ⟨R.enc (E ∩ E'), R.enc_mem.mpr (inter_mem hE hE'), fun x hx ↦ ?_⟩
      obtain ⟨n, hn, rfl⟩ := nat.mem_subsetCode.mp hx
      exact ⟨nat.enc_mem.mpr hn.1, nat.enc_mem.mpr hn.2⟩
    · intro X _ hX E hE m hm h
      rw [R.mem_subsetCode] at hE
      obtain ⟨E, hE, rfl⟩ := hE
      obtain ⟨X, rfl⟩ := (R.mem_iff X).mp (mem_powersetIn_univ.mpr hX)
      obtain ⟨m, rfl⟩ := (nat.mem_iff m).mp hm
      refine R.enc_mem.mpr ?_
      filter_upwards [hE, hLc (finite_Iic m).compl_mem_cofinite] with n hn hmn
      exact nat.enc_mem.mp (h _ (nat.enc_mem.mpr hn) (zfNat_mem_iff.mpr (not_le.mp hmn)))

private theorem denseFamily_iff {K : Set (Set ℕ)} : DenseFamilyIn U (R.subsetCode K) ↔
    ∀ S : Set ℕ, S.Infinite → ∃ T ∈ K, T ⊆ S ∧ T.Infinite := by
  constructor
  · intro h S hS
    obtain ⟨T, hT, hTS, hTi⟩ := h _ (mem_univ _) (MillerBridge.infinite_iff.mpr hS)
    rw [R.mem_subsetCode] at hT
    obtain ⟨T, hT, rfl⟩ := hT
    exact ⟨T, hT, subset_iff.mp hTS, MillerBridge.infinite_iff.mp hTi⟩
  · intro h S _ hS
    obtain ⟨S, rfl⟩ := (R.mem_iff S).mp (mem_powersetIn_univ.mpr hS.1)
    obtain ⟨T, hT, hTS, hTi⟩ := h S (MillerBridge.infinite_iff.mp hS)
    exact ⟨_, R.enc_mem.mpr hT, subset_iff.mpr hTS, MillerBridge.infinite_iff.mpr hTi⟩

private theorem tests_iff {F K C : Set (Set ℕ)} :
    TestsIn U (R.subsetCode F) (R.subsetCode K) (R.subsetCode C) ↔
      ∀ A ∈ F, ∀ B : Set ℕ, (∀ E ∈ C, B ⊆ E → E ∈ F) →
        ∃ T ∈ K, (T ∩ A).Infinite ∧ (T ∩ B).Infinite := by
  refine R.all_subset_iff.trans (forall₂_congr fun A _ ↦ ?_)
  have h (B : Set ℕ) : (∀ E ∈ R.subsetCode C, R.enc B ⊆ E → E ∈ R.subsetCode F) ↔
      ∀ E ∈ C, B ⊆ E → E ∈ F :=
    R.all_subset_iff.trans (forall₂_congr fun E _ ↦ imp_congr subset_iff R.enc_mem)
  have h' (B : Set ℕ) : (∃ T ∈ R.subsetCode K, MeetsBoth T (R.enc A) (R.enc B)) ↔
      ∃ T ∈ K, (T ∩ A).Infinite ∧ (T ∩ B).Infinite :=
    R.ex_subset_iff.trans (exists_congr fun T ↦ and_congr_right fun _ ↦
      and_congr infinite_inter_iff infinite_inter_iff)
  constructor
  · exact fun hB B hC ↦ (h' B).mp (hB _ (mem_univ _) (mem_powersetIn_univ.mp (R.mem B))
      ((h B).mpr hC))
  · intro hB B _ hBo hC
    obtain ⟨B, rfl⟩ := (R.mem_iff B).mp (mem_powersetIn_univ.mpr hBo)
    exact (h' B).mpr (hB B ((h B).mp hC))

private theorem lt_iff {C : Set (Set ℕ)} :
    ¬ HasInjectionIn U (powersetIn U ZFSet.omega) (R.subsetCode C) ↔ #C < 𝔠 := by
  have hc : ZFSet.card (powersetIn U ZFSet.omega.{0}) = 𝔠 := by
    rw [powersetIn_univ, card_powerset_omega]
  rw [hasInjectionIn_univ_iff, R.card_subsetCode, hc, not_le]

private theorem power_iff {C : Set (Set ℕ)} :
    HasInjectionIn U (powersetIn U (R.subsetCode C)) (powersetIn U ZFSet.omega) ↔ 2 ^ #C ≤ 𝔠 := by
  have hc : ZFSet.card (powersetIn U ZFSet.omega.{0}) = 𝔠 := by
    rw [powersetIn_univ, card_powerset_omega]
  rw [hasInjectionIn_univ_iff, hc, powersetIn_univ, ZFSet.card_powerset, R.card_subsetCode]

private theorem exists_code {S : ZFSet.{0}} (h : S ⊆ powersetIn U ZFSet.omega) :
    ∃ C, R.subsetCode C = S := (R.pow.mem_iff _).mp (mem_powersetIn_univ.mpr h)

/-- In the universe of all sets the internal condition is the splitting columns condition. -/
theorem splittingColumnsIn_univ :
    SplittingColumnsIn (univ : Set ZFSet.{0}) ↔ TopologyByExample.SplittingColumns := by
  rw [splittingColumns_iff]
  have hsub (C : Set (Set ℕ)) : R.subsetCode C ⊆ powersetIn U ZFSet.omega :=
    mem_powersetIn_univ.mp (R.pow.mem C)
  constructor
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun κ hκ ↦ ?_, fun F K hF hFc hK ↦ ?_⟩
    · have h : κ ≤ #(Set ℕ) := by rw [mk_set, mk_nat, two_power_aleph0]; exact hκ.le
      obtain ⟨C, rfl⟩ := le_mk_iff_exists_set.mp h
      exact power_iff.mp (h₁ _ (mem_univ _) (hsub C) (lt_iff.mpr hκ))
    · obtain ⟨C, -, hC, hCc, hT⟩ := h₂ (R.subsetCode F.sets) (mem_univ _) (R.subsetCode K)
        (mem_univ _) (freeFilter_iff.mpr ⟨F, hF, hFc, rfl⟩) (hsub K) (denseFamily_iff.mpr hK)
      obtain ⟨C, rfl⟩ := exists_code hC
      exact ⟨C, lt_iff.mp hCc, tests_iff.mp hT⟩
  · rintro ⟨h₁, h₂⟩
    refine ⟨fun S _ hS hSc ↦ ?_, fun F _ K _ hF hKs hK ↦ ?_⟩
    · obtain ⟨C, rfl⟩ := exists_code hS
      exact power_iff.mpr (h₁ _ (lt_iff.mp hSc))
    · obtain ⟨F, rfl⟩ := exists_code fun E hE ↦ mem_powersetIn_univ.mpr (hF.2.1 E hE).1
      obtain ⟨K, rfl⟩ := exists_code hKs
      obtain ⟨L, hL, hLc, rfl⟩ := freeFilter_iff.mp hF
      obtain ⟨C, hC, h⟩ := h₂ L K hL hLc (denseFamily_iff.mp hK)
      exact ⟨_, mem_univ _, hsub C, lt_iff.mpr hC, tests_iff.mpr h⟩

end Universe

section Syntax

open ZFFormula hiding ball bex mem subset eq
open PureDelta0 MillerSyntax SparseAgreementIn

private theorem freeFilter_def (w F : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ ρ w ∈ ρ F ∧ (∀ E ∈ ρ F, InfiniteAt (ρ w) E) ∧
      (∀ E ∈ ρ F, ∀ E' ∈ ρ F, ∃ X ∈ ρ F, ∀ n ∈ X, n ∈ E ∧ n ∈ E') ∧
      ∀ X ∈ T, X ⊆ ρ w → ∀ E ∈ ρ F, ∀ m ∈ ρ w, (∀ n ∈ E, m ∈ n → n ∈ X) → X ∈ ρ F) := by
  have h₁ := ball.{u} F (ball (F + 1) (bex (F + 2) (ball 0 ((mem 0 3).and (mem 0 2)))))
  have h₂ := (subset.{u} 0 (w + 1)).imp (ball (F + 1) (ball (w + 2)
    ((ball 1 ((mem 1 0).imp (mem 0 3))).imp (mem 2 (F + 3)))))
  exact (mem w F).toPureFormula.and ((ball F (infinite_def (w + 1) 0)).toPureFormula.and
    (h₁.toPureFormula.and (.all h₂.toPureFormula)))

private theorem meetsBoth_def (w T A B : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    (∀ m ∈ ρ w, ∃ n ∈ ρ T, m ∈ n ∧ n ∈ ρ A) ∧ ∀ m ∈ ρ w, ∃ n ∈ ρ T, m ∈ n ∧ n ∈ ρ B) :=
  (ball w (bex (T + 1) ((mem 1 0).and (mem 0 (A + 2))))).and
    (ball w (bex (T + 1) ((mem 1 0).and (mem 0 (B + 2)))))

private def Statement : Body.{0} := fun M w _ P _ _ _ ↦
  (∀ S ∈ M, S ⊆ P → ¬ HasInjectionIn M P S → ∃ Q ∈ M, (∀ x ∈ M, x ∈ Q ↔ x ⊆ S) ∧
      HasInjectionIn M Q P) ∧
    ∀ F ∈ M, ∀ K ∈ M, (w ∈ F ∧ (∀ E ∈ F, InfiniteAt w E) ∧
      (∀ E ∈ F, ∀ E' ∈ F, ∃ X ∈ F, ∀ n ∈ X, n ∈ E ∧ n ∈ E') ∧
      ∀ X ∈ M, X ⊆ w → ∀ E ∈ F, ∀ m ∈ w, (∀ n ∈ E, m ∈ n → n ∈ X) → X ∈ F) → K ⊆ P →
      (∀ S ∈ M, InfiniteAt w S → ∃ T ∈ K, T ⊆ S ∧ InfiniteAt w T) →
      ∃ C ∈ M, C ⊆ P ∧ ¬ HasInjectionIn M P C ∧
        ∀ A ∈ F, ∀ B ∈ M, B ⊆ w → (∀ E ∈ C, B ⊆ E → E ∈ F) → ∃ T ∈ K,
          (∀ m ∈ w, ∃ n ∈ T, m ∈ n ∧ n ∈ A) ∧ ∀ m ∈ w, ∃ n ∈ T, m ∈ n ∧ n ∈ B

private theorem statement_def : Expressible Statement := by
  have h₁ := PureFormula.all ((subset.{0} 0 4).toPureFormula.imp ((hasInjection_def 4 0).not.imp
    (.ex ((PureFormula.all ((mem 0 1).iff (subset 0 2)).toPureFormula).and
      (hasInjection_def 0 5)))))
  have h₂ := PureFormula.all ((infinite_def.{0} 8 0).toPureFormula.imp
    (bex 1 ((subset 0 1).and (infinite_def 9 0))).toPureFormula)
  have h₃ := PureFormula.ball 2 (PureFormula.all ((subset.{0} 0 10).toPureFormula.imp
    ((ball 2 ((subset 1 0).imp (mem 0 5))).toPureFormula.imp
      (bex 3 (meetsBoth_def 11 0 2 1)).toPureFormula)))
  exact h₁.and (.all (.all ((freeFilter_def 7 1).imp ((subset 0 5).toPureFormula.imp (h₂.imp
    (.ex ((subset 0 6).toPureFormula.and ((hasInjection_def 6 0).not.and h₃))))))))

/-- A closed sentence expressing the splitting columns condition in every transitive model. -/
theorem SplittingColumnsIn.exists_sentence : ∃ φ : ZFFormula, φ.IsSentence ∧
    ∀ M : Set ZFSet.{0}, ∀ [TransitiveModel M], (Satisfies M φ ↔ SplittingColumnsIn M) := by
  refine MillerSyntax.closed statement_def SplittingColumnsIn fun M _ ↦ and_congr ?_ Iff.rfl
  refine forall₂_congr fun S hS ↦ imp_congr_right fun _ ↦ imp_congr_right fun _ ↦ ?_
  have hP {x : ZFSet.{0}} : x ∈ powersetIn M S ↔ x ∈ M ∧ x ⊆ S := mem_powersetIn hS
  constructor
  · rintro ⟨Q, hQ, h, hi⟩
    have : Q = powersetIn M S := by
      ext x
      rw [hP]
      exact ⟨fun hx ↦ ⟨trans hQ hx, (h x (trans hQ hx)).mp hx⟩, fun hx ↦ (h x hx.1).mpr hx.2⟩
    exact this ▸ hi
  · exact fun hi ↦ ⟨_, powersetIn_mem hS, fun x hx ↦ hP.trans (and_iff_right hx), hi⟩

end Syntax

end TopologyByExample.Forcing.SplittingColumns
