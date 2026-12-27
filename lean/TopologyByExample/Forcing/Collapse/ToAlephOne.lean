/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Forces.Formula
public import TopologyByExample.Forcing.LargeCardinals.Laver.Formulas
public import TopologyByExample.Forcing.Names.Pools
public import TopologyByExample.Forcing.Preservation.KappaCCCardinals
public import TopologyByExample.Forcing.Proper.ClubWitness
public import TopologyByExample.Forcing.ProperForcingAxiom.Formulas
public import TopologyByExample.Forcing.ProperForcingAxiom.Sentence
public import TopologyByExample.Forcing.ProperForcingAxiom.Statement
public import TopologyByExample.Forcing.Submodels.FiniteCharacter
import TopologyByExample.Forcing.Boolean.Equality
import TopologyByExample.Forcing.Cardinals.CountablePowers
import TopologyByExample.Forcing.Cardinals.SplittingTower
import TopologyByExample.Forcing.Cardinals.UnderCH
import TopologyByExample.Forcing.Cohen.SplittingNumber
import TopologyByExample.Forcing.MartinAxiom.Definitions
import TopologyByExample.Forcing.MartinAxiom.MathiasPrikry
import TopologyByExample.Forcing.MartinAxiom.SmallSubposets
import TopologyByExample.Forcing.OpenColouring.Statement

/-!
# Collapsing a set to `ω₁`

We define the poset of countable partial functions from `ω₁` to a set `B`, ordered by reverse
inclusion. It is countably closed, and for every `y ∈ B` the conditions with `y` in their range are
dense.

This file was written by Gemini (Google's AI model) and refactored by Antigravity (Google's AI
model) and Claude (Anthropic's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section

/-- The `σ`-closed forcing poset `Col(ω₁, B)` of countable partial functions `ω₁^M ⇀ B`, ordered
by reverse inclusion (`p ≤ q ↔ q ⊆ p`) with top element `∅`. -/
def collOmega1Poset (M : Set ZFSet.{u}) [TransitiveModel M]
    (B : ZFSet.{u}) (hBM : B ∈ M) : ForcingPoset M where
  P := cntPartialFunsIn M (aleph1In M) B
  le := ZFSet.sep (fun pr =>
      ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
      ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
        pr = ZFSet.pair p q ∧ q ⊆ p)
    (ZFSet.prod (cntPartialFunsIn M (aleph1In M) B) (cntPartialFunsIn M (aleph1In M) B))
  one := ∅
  P_mem := cntPartialFunsIn_mem aleph1In_mem hBM
  le_mem := by
    have hTrans := TransitiveModel.trans (M := M)
    have hNe := TransitiveModel.nonempty (M := M)
    have hPM : cntPartialFunsIn M (aleph1In M) B ∈ M := cntPartialFunsIn_mem aleph1In_mem hBM
    have hP : Definable1 M (fun pr =>
        ∃ p ∈ cntPartialFunsIn M (aleph1In M) B,
        ∃ q ∈ cntPartialFunsIn M (aleph1In M) B,
          pr = ZFSet.pair p q ∧ q ⊆ p) :=
      (Delta0Pred.bex_const hTrans hPM
        (Delta0Pred.bex_const hTrans hPM
          ((Delta0Pred.isPair hTrans hNe 1 0 2).and
            (Delta0Pred.subset hTrans hNe 0 1)))).toDefinable
    exact TransitiveModel.sep_mem_of_definable hP (TransitiveModel.prod_mem hPM hPM)
  one_mem := TransitiveModel.empty_mem M
  one_mem_P := by
    rw [mem_cntPartialFunsIn aleph1In_mem hBM]
    refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
      ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩, ?_⟩
    have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
        exists_const]
    rw [hdom0]; exact isCountableIn_empty
  le_subset := ZFSet.sep_subset
  le_refl := fun p hp =>
    ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩, p, hp, p, hp, rfl, fun _ h => h⟩
  le_trans := fun p q r hpq hqr => by
    obtain ⟨_, p', hp', q', _, heq1, hsub1⟩ := ZFSet.mem_sep.mp hpq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq1
    obtain ⟨_, q'', _, r', hr', heq2, hsub2⟩ := ZFSet.mem_sep.mp hqr
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq2
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp', hr'⟩, p, hp', r, hr', rfl,
      fun x hx => hsub1 (hsub2 hx)⟩
  le_one := fun p hp => by
    have h0 : (∅ : ZFSet.{u}) ∈ cntPartialFunsIn M (aleph1In M) B := by
      rw [mem_cntPartialFunsIn aleph1In_mem hBM]
      refine ⟨TransitiveModel.empty_mem M, fun _ h => (ZFSet.notMem_empty _ h).elim,
        ⟨fun _ h => (ZFSet.notMem_empty _ h).elim, fun _ _ _ h => (ZFSet.notMem_empty _ h).elim⟩,
        ?_⟩
      have hdom0 : dom (∅ : ZFSet.{u}) = ∅ := by ext z; simp only [mem_dom, ZFSet.notMem_empty,
          exists_const]
      rw [hdom0]; exact isCountableIn_empty
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, h0⟩, p, hp, ∅, h0, rfl,
      fun _ h => (ZFSet.notMem_empty _ h).elim⟩

theorem mem_collOmega1Poset_P {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p : ZFSet.{u}} (hBM : B ∈ M) :
    p ∈ (collOmega1Poset M B hBM).P ↔
      p ∈ M ∧ p ⊆ ZFSet.prod (aleph1In M) B ∧ IsFunction p ∧ IsCountableIn M (dom p) :=
  mem_cntPartialFunsIn aleph1In_mem hBM

theorem collOmega1Poset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {B p q : ZFSet.{u}} (hBM : B ∈ M) :
    (collOmega1Poset M B hBM).Le p q ↔
      p ∈ (collOmega1Poset M B hBM).P ∧ q ∈ (collOmega1Poset M B hBM).P ∧ q ⊆ p := by
  change ZFSet.pair p q ∈ (collOmega1Poset M B hBM).le ↔ _
  dsimp only [collOmega1Poset]
  rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨⟨hp, hq⟩, p', _, q', _, heq, hsub⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
    exact ⟨hp, hq, hsub⟩
  · rintro ⟨hp, hq, hsub⟩
    exact ⟨⟨hp, hq⟩, p, hp, q, hq, rfl, hsub⟩

/-- `collOmega1Poset M B hBM` is `σ`-closed in `M` (hence proper). -/
theorem collOmega1Poset_isSigmaClosed {M : Set ZFSet.{u}} [TransitiveModel M]
    {B : ZFSet.{u}} (hBM : B ∈ M) : IsSigmaClosed M (collOmega1Poset M B hBM) := by
  intro s hsM hsFunc hdesc
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hsFn := isFunction_of_isFunc hsFunc
  have hsDom := dom_eq_of_isFunc hsFunc
  have hmono : ∀ m n : ℕ, n ≤ m → apply s (zfNat.{u} n) ⊆ apply s (zfNat.{u} m) := by
    intro m; induction m with
    | zero => intro n hn; have h0 : n = 0 := (by omega); rw [h0]
    | succ m ih =>
      intro n hn
      rcases Nat.eq_or_lt_of_le hn with rfl | hlt
      · exact fun _ h => h
      · exact fun x hx => ((collOmega1Poset_le_iff hBM).mp (hdesc m)).2.2
          (ih n (Nat.lt_succ_iff.mp hlt) hx)
  let q := ZFSet.sUnion (ran s)
  have hqM : q ∈ M := TransitiveModel.sUnion_mem (ran_mem hsM)
  have hranP : ∀ p ∈ ran s, p ∈ (collOmega1Poset M B hBM).P := fun p hp => by
    obtain ⟨w, hwp⟩ := mem_ran.mp hp; exact (ZFSet.pair_mem_prod.mp (hsFunc.1 hwp)).2
  have hqsub : q ⊆ ZFSet.prod (aleph1In M) B := fun z hz => by
    obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
    exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.1 hzp
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · obtain ⟨p, hp, hzp⟩ := ZFSet.mem_sUnion.mp hz
      exact ((mem_collOmega1Poset_P hBM).mp (hranP p hp)).2.2.1.1 z hzp
    · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
      obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
      obtain ⟨w₁, hw₁⟩ := mem_ran.mp hp₁
      obtain ⟨w₂, hw₂⟩ := mem_ran.mp hp₂
      obtain ⟨n₁, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₁, hw₁⟩)
      obtain ⟨n₂, rfl⟩ := mem_omega_iff.mp (hsDom ▸ mem_dom.mpr ⟨p₂, hw₂⟩)
      let m := max n₁ n₂
      have h1m : ZFSet.pair a b₁ ∈ apply s (zfNat.{u} m) :=
        hmono m n₁ (Nat.le_max_left n₁ n₂) ((apply_eq_of_mem hsFn hw₁) ▸ h1')
      have h2m : ZFSet.pair a b₂ ∈ apply s (zfNat.{u} m) :=
        hmono m n₂ (Nat.le_max_right n₁ n₂) ((apply_eq_of_mem hsFn hw₂) ▸ h2')
      exact ((mem_collOmega1Poset_P hBM).mp
        (apply_mem_codomain hsFunc (zfNat_mem_omega m))).2.2.1.2 a b₁ b₂ h1m h2m
  have hDomStepDef : Definable2 M (fun n d =>
      ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) :=
    (Delta0Pred.bex_const hTrans (ran_mem hsM)
      ((Delta0Pred.pair_mem_const hTrans hNe hsM 1 0).and
        (Delta0Pred.isDom hTrans hNe 0 2))).toDefinable
  let domAt : ZFSet.{u} → ZFSet.{u} := fun n =>
    open Classical in if n ∈ ZFSet.omega then dom (apply s n) else ∅
  have hDomAtDef : Definable2 M (fun n d => d = domAt n) := by
    have hD : Definable2 M (fun n d =>
        (n ∈ ZFSet.omega ∧ ∃ p ∈ ran s, ZFSet.pair n p ∈ s ∧ d = dom p) ∨
        (n ∉ ZFSet.omega ∧ d = ∅)) :=
      ((Delta0Pred.mem_const hW 0).toDefinable.and hDomStepDef).or
        (((Delta0Pred.mem_const hW 0).not.and (Delta0Pred.isEmpty hTrans hNe 1)).toDefinable)
    refine hD.of_iff fun ρ _ => ?_
    dsimp only [domAt]
    by_cases hn : ρ 0 ∈ ZFSet.omega
    · simp only [hn, ↓reduceIte, not_true_eq_false, false_and, or_false, true_and]
      refine ⟨fun ⟨p, _, hnp, hd⟩ => by rw [hd, apply_eq_of_mem hsFn hnp], fun hd => ?_⟩
      have hpair := pair_apply_mem hsFn (hsDom ▸ hn)
      exact ⟨apply s (ρ 0), mem_ran.mpr ⟨ρ 0, hpair⟩, hpair, hd⟩
    · simp only [hn, mem_ran, false_and, not_false_eq_true, true_and, false_or, ↓reduceIte]
  obtain ⟨F, hFM, hFFn, hFdom, hFapp⟩ := mkFuncIn_mem hW (fun n hn => by
    dsimp only [domAt]; split_ifs; exact dom_mem (apply_mem hsM (hTrans hW hn))) hDomAtDef
  have hdomq : dom q = ZFSet.sUnion (ran F) := by
    ext x; rw [mem_dom, ZFSet.mem_sUnion]; constructor
    · rintro ⟨y, hxy⟩
      obtain ⟨p, hp, hxyp⟩ := ZFSet.mem_sUnion.mp hxy
      obtain ⟨n, hnp⟩ := mem_ran.mp hp
      have hnw : n ∈ ZFSet.omega := hsDom ▸ mem_dom.mpr ⟨p, hnp⟩
      refine ⟨apply F n, mem_ran.mpr ⟨n, pair_apply_mem hFFn (hFdom ▸ hnw)⟩, ?_⟩
      rw [hFapp n hnw]; dsimp only [domAt]; split_ifs
      exact mem_dom.mpr ⟨y, (apply_eq_of_mem hsFn hnp) ▸ hxyp⟩
    · rintro ⟨d, hdran, hxd⟩
      obtain ⟨n, hnd⟩ := mem_ran.mp hdran
      have hnw : n ∈ ZFSet.omega := hFdom ▸ mem_dom.mpr ⟨d, hnd⟩
      have hdeq : d = dom (apply s n) := by
        have := (apply_eq_of_mem hFFn hnd).symm.trans (hFapp n hnw)
        dsimp only [domAt] at this; split_ifs at this; exact this
      obtain ⟨y, hxy⟩ := mem_dom.mp (hdeq ▸ hxd)
      exact ⟨y, ZFSet.mem_sUnion.mpr ⟨apply s n,
        mem_ran.mpr ⟨n, pair_apply_mem hsFn (hsDom ▸ hnw)⟩, hxy⟩⟩
  have hdomCnt : IsCountableIn M (dom q) := by
    rw [hdomq]
    refine hasInjectionIn_sUnion_of_indexed_countable hW hasInjectionIn_omega_prod_omega
      hFM hFFn hFdom fun n hn => ?_
    rw [hFapp n hn]; dsimp only [domAt]; split_ifs
    exact ((mem_collOmega1Poset_P hBM).mp (apply_mem_codomain hsFunc hn)).2.2.2
  have hqP : q ∈ (collOmega1Poset M B hBM).P :=
    (mem_collOmega1Poset_P hBM).mpr ⟨hqM, hqsub, hqFn, hdomCnt⟩
  exact ⟨q, hqP, fun n => (collOmega1Poset_le_iff hBM).mpr
    ⟨hqP, apply_mem_codomain hsFunc (zfNat_mem_omega n), fun z hz =>
      ZFSet.mem_sUnion.mpr ⟨apply s (zfNat.{u} n),
        mem_ran.mpr ⟨zfNat.{u} n, pair_apply_mem hsFn (hsDom ▸ zfNat_mem_omega n)⟩, hz⟩⟩⟩

/-- For every `y ∈ B`, the set of conditions in `collOmega1Poset M B hBM` containing `y` in their
range is in `M` and dense. -/
theorem collOmega1Poset_dense_ran {M : Set ZFSet.{u}} [TransitiveModel M]
    {B y : ZFSet.{u}} (hBM : B ∈ M) (hyB : y ∈ B) :
    let D := ZFSet.sep (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p)
      (collOmega1Poset M B hBM).P
    D ∈ M ∧ (collOmega1Poset M B hBM).IsDense D := by
  intro D
  have hTrans := TransitiveModel.trans (M := M)
  have hNe := TransitiveModel.nonempty (M := M)
  have hyM : y ∈ M := hTrans hBM hyB
  have hDM : D ∈ M := by
    have hP : Definable1 M (fun p => ∃ α ∈ aleph1In M, ZFSet.pair α y ∈ p) :=
      (Delta0Pred.bex_const hTrans aleph1In_mem
        ((Delta0Pred.pair_mem hTrans hNe 1 0 2).spec hyM)).toDefinable.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ]
    exact TransitiveModel.sep_mem_of_definable hP (collOmega1Poset M B hBM).P_mem
  refine ⟨hDM, fun p hpP => ?_⟩
  obtain ⟨hpM, hpsub, hpFn, hpCnt⟩ := (mem_collOmega1Poset_P hBM).mp hpP
  have hex : ∃ α ∈ aleph1In M, α ∉ dom p := by
    by_contra hno; push Not at hno
    exact not_isCountableIn_aleph1In (isCountableIn_of_hasInjectionIn aleph1In_mem (dom_mem hpM)
      (hasInjectionIn_of_subset aleph1In_mem hno) hpCnt)
  obtain ⟨α, hα1, hαdom⟩ := hex
  have hαM : α ∈ M := hTrans aleph1In_mem hα1
  let q := insert (ZFSet.pair α y) p
  have hqM : q ∈ M := TransitiveModel.insert_mem (TransitiveModel.pair_mem hαM hyM) hpM
  have hqFn : IsFunction q := by
    refine ⟨fun z hz => ?_, fun a b₁ b₂ h1 h2 => ?_⟩
    · rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
      · exact ⟨α, y, rfl⟩
      · exact hpFn.1 z h'
    · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1' <;>
        rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2'
      · exact (ZFSet.pair_inj.mp (h1'.trans h2'.symm)).2
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h1'; exact (hαdom (mem_dom.mpr ⟨b₂, h2'⟩)).elim
      · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp h2'; exact (hαdom (mem_dom.mpr ⟨b₁, h1'⟩)).elim
      · exact hpFn.2 a b₁ b₂ h1' h2'
  have hdomq : dom q = insert α (dom p) := by
    ext z; simp only [mem_dom, q, ZFSet.mem_insert_iff, ZFSet.pair_inj]
    exact ⟨fun ⟨v, h⟩ => h.elim (fun ⟨h1, _⟩ => Or.inl h1) (fun hp => Or.inr ⟨v, hp⟩),
      fun h => h.elim (fun h1 => ⟨y, Or.inl ⟨h1, rfl⟩⟩) (fun ⟨v, hp⟩ => ⟨v, Or.inr hp⟩)⟩
  have hqP : q ∈ (collOmega1Poset M B hBM).P := by
    rw [mem_collOmega1Poset_P hBM]
    refine ⟨hqM, fun z hz => ?_, hqFn, hdomq ▸ isCountableIn_insert hαM (dom_mem hpM) hpCnt⟩
    rcases ZFSet.mem_insert_iff.mp hz with rfl | h'
    · exact ZFSet.pair_mem_prod.mpr ⟨hα1, hyB⟩
    · exact hpsub h'
  exact ⟨q, ZFSet.mem_sep.mpr ⟨hqP, α, hα1, ZFSet.mem_insert _ _⟩,
    (collOmega1Poset_le_iff hBM).mpr ⟨hqP, hpP, fun z hz => ZFSet.mem_insert_of_mem _ hz⟩⟩

end

end TopologyByExample.Forcing
