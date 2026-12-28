/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.FreeForm
public import TopologyByExample.Forcing.Model.Elements

/-!
# A relation, a family of sets of sets and a set of sets as one relation

A set `A` of natural numbers has two copies: `shift A` consists of the numbers `n + 1` with `n` in
`A`, and `mark A` contains the number `0` in addition. We use them to describe a relation `R`
between sets of natural numbers, a set `F` of pairs of such sets and a set `z` of such sets by one
relation `codeRel p R F z`. The three parts of the relation are given back by `relOf`, `famOf` and
`ultOf`. If a smaller model contains the restriction of the relation to its sets of natural
numbers, then the parts of the restriction are the restrictions of the parts.

We also give the formula which says that the first part has a free sequence of length `ω₁`.

This file was written by Claude (Anthropic's AI model) and refactored by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints

open TransitiveModel CanjarIteration FarRelationRows

variable {A B C C' F R a b n p x z : ZFSet.{u}}

/-- The numbers `n + 1` with `n` in `A`. -/
def shift (A : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun k ↦ ∃ n ∈ A, k = insert n n) ZFSet.omega

/-- The number `0` and the numbers `n + 1` with `n` in `A`. -/
def mark (A : ZFSet.{u}) : ZFSet.{u} := insert ∅ (shift A)

theorem empty_notMem_shift : ∅ ∉ shift A := fun h ↦ by
  obtain ⟨-, n, -, h⟩ := ZFSet.mem_sep.mp h
  exact ZFSet.notMem_empty n (h ▸ ZFSet.mem_insert _ _)

theorem shift_ne_mark : shift A ≠ mark B := fun h ↦
  empty_notMem_shift (A := A) (h ▸ ZFSet.mem_insert _ _)

theorem succ_mem_shift (hA : A ⊆ ZFSet.omega) : insert n n ∈ shift A ↔ n ∈ A := by
  refine ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.omega_succ (hA h), n, h, rfl⟩⟩
  rintro ⟨-, m, hm, h⟩
  exact eq_of_insert_self_eq h ▸ hm

theorem shift_inj (hA : A ⊆ ZFSet.omega) (hB : B ⊆ ZFSet.omega) : shift A = shift B ↔ A = B :=
  ⟨fun h ↦ ZFSet.ext fun n ↦ by rw [← succ_mem_shift hA, h, succ_mem_shift hB], fun h ↦ h ▸ rfl⟩

theorem mark_inj (hA : A ⊆ ZFSet.omega) (hB : B ⊆ ZFSet.omega) : mark A = mark B ↔ A = B := by
  refine ⟨fun h ↦ (shift_inj hA hB).mp (ZFSet.ext fun n ↦ ?_), fun h ↦ h ▸ rfl⟩
  have h' : n ∈ mark A ↔ n ∈ mark B := by rw [h]
  rw [mark, mark, ZFSet.mem_insert_iff, ZFSet.mem_insert_iff] at h'
  by_cases h0 : n = ∅
  · subst h0
    exact iff_of_false empty_notMem_shift empty_notMem_shift
  · rwa [or_iff_right h0, or_iff_right h0] at h'

/-! ### The formula for the copies -/

/-- The set `b` is `shift a`. -/
def IsShift (w a b : ZFSet.{u}) : Prop :=
  (∀ k ∈ b, k ∈ w ∧ ∃ n ∈ a, k = insert n n) ∧ ∀ k ∈ w, (∃ n ∈ a, k = insert n n) → k ∈ b

theorem isShift_iff : IsShift ZFSet.omega a b ↔ b = shift a := by
  constructor
  · exact fun ⟨h, h'⟩ ↦ ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_sep.mpr (h k hk), fun hk ↦
      h' k (ZFSet.mem_sep.mp hk).1 (ZFSet.mem_sep.mp hk).2⟩
  · rintro rfl
    exact ⟨fun k hk ↦ ZFSet.mem_sep.mp hk, fun k hk h ↦ ZFSet.mem_sep.mpr ⟨hk, h⟩⟩

theorem delta0_isShift (w a b : ℕ) :
    PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ IsShift (ρ w) (ρ a) (ρ b) := by
  have h (k a : ℕ) : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ ∃ n ∈ ρ a, ρ k = insert n n :=
    .bex a (.isSucc 0 (k + 1))
  exact .and (.ball b (.and (.mem 0 (w + 1)) (h 0 (a + 1))))
    (.ball w (.imp (h 0 (a + 1)) (.mem 0 (b + 1))))

section Model

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem shift_mem (hA : A ∈ V) : shift A ∈ V := by
  have h : Definable1 V fun k ↦ ∃ n ∈ A, k = insert n n :=
    .bex' (.const hA) (PureDelta0.isSucc 0 1).toDefinablePred
  exact sep_mem_of_definable h omega_mem

theorem shift_reals (hA : A ∈ V) : shift A ∈ powersetIn V ZFSet.omega :=
  (mem_powersetIn omega_mem).mpr ⟨shift_mem hA, ZFSet.sep_subset⟩

theorem mark_reals (hA : A ∈ V) : mark A ∈ powersetIn V ZFSet.omega := by
  refine (mem_powersetIn omega_mem).mpr ⟨insert_mem (empty_mem V) (shift_mem hA), fun k hk ↦ ?_⟩
  rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
  exacts [ZFSet.omega_zero, ZFSet.sep_subset hk]

theorem definable2_shift : Definable2 V fun b a ↦ b = shift a :=
  ((delta0_isShift 2 1 0).toDefinable2 (M := V) [ZFSet.omega] (by simp [omega_mem])).of_iff
    fun _ _ ↦ isShift_iff

theorem defTerm_shift {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : DefTerm V t) :
    DefTerm V fun ρ ↦ shift (t ρ) := .app1 definable2_shift (fun _ ↦ shift_mem) h

theorem defTerm_mark {t : (ℕ → ZFSet.{u}) → ZFSet.{u}} (h : DefTerm V t) :
    DefTerm V fun ρ ↦ mark (t ρ) := by
  refine .app1 (F := mark) ?_ (fun x hx ↦ insert_mem (empty_mem V) (shift_mem hx)) h
  have h : Definable2 V fun b a ↦ (∀ k ∈ b, k = ∅ ∨ k ∈ shift a) ∧ ∅ ∈ b ∧ ∀ k ∈ shift a, k ∈ b :=
    .and (.ball' (.var 0) (.or (.eq' (.var 0) (.const (empty_mem V)))
      (.mem' (.var 0) (defTerm_shift (.var 2))))) (.and (.mem' (.const (empty_mem V)) (.var 0))
        (.ball' (defTerm_shift (.var 1)) (.mem' (.var 0) (.var 1))))
  refine h.of_iff fun ρ _ ↦ ?_
  constructor
  · rintro ⟨h1, h2, h3⟩
    refine ZFSet.ext fun k ↦ ⟨fun hk ↦ ZFSet.mem_insert_iff.mpr (h1 k hk), fun hk ↦ ?_⟩
    rcases ZFSet.mem_insert_iff.mp hk with rfl | hk
    exacts [h2, h3 k hk]
  · intro h
    rw [h]
    exact ⟨fun k hk ↦ ZFSet.mem_insert_iff.mp hk, ZFSet.mem_insert _ _,
      fun k hk ↦ ZFSet.mem_insert_of_mem _ hk⟩

end Model

/-! ### Coding and decoding -/

/-- The relation which is described by `C`. -/
def relOf (p C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun a b ↦ ZFSet.pair (shift a) (shift b) ∈ C) p p

/-- The set of pairs which is described by `C`. -/
def famOf (p C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun x a ↦ ZFSet.pair (mark x) (shift a) ∈ C) p p

/-- The set of sets which is described by `C`. -/
def ultOf (p C : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun a ↦ ZFSet.pair (shift a) (mark a) ∈ C) p

/-- The relation which describes `R`, `F` and `z`. -/
def codeRel (p R F z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ a ∈ p, ∃ b ∈ p, (w = ZFSet.pair (shift a) (shift b) ∧ ZFSet.pair a b ∈ R) ∨
    (w = ZFSet.pair (mark a) (shift b) ∧ ZFSet.pair a b ∈ F) ∨
      (w = ZFSet.pair (shift a) (mark b) ∧ a = b ∧ a ∈ z)) (ZFSet.prod p p)

theorem mem_relOf : ZFSet.pair a b ∈ relOf p C ↔
    (a ∈ p ∧ b ∈ p) ∧ ZFSet.pair (shift a) (shift b) ∈ C := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨a, h.1, b, h.2, rfl, h'⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨⟨ha, hb⟩, h⟩

theorem mem_famOf : ZFSet.pair x a ∈ famOf p C ↔
    (x ∈ p ∧ a ∈ p) ∧ ZFSet.pair (mark x) (shift a) ∈ C := by
  refine ZFSet.mem_pairSep.trans ⟨?_, fun ⟨h, h'⟩ ↦ ⟨x, h.1, a, h.2, rfl, h'⟩⟩
  rintro ⟨a', ha, b', hb, he, h⟩
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨⟨ha, hb⟩, h⟩

theorem mem_ultOf : a ∈ ultOf p C ↔ a ∈ p ∧ ZFSet.pair (shift a) (mark a) ∈ C := ZFSet.mem_sep

theorem codeRel_subset : codeRel p R F z ⊆ ZFSet.prod p p := ZFSet.sep_subset

section Model

variable {V V' : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel V']

local notation "𝒫ω" => powersetIn V ZFSet.omega

theorem relOf_mem (hC : C ∈ V) : relOf 𝒫ω C ∈ V := by
  have hP := powersetIn_mem (omega_mem (M := V))
  have hd : Definable2 V fun a b ↦ ZFSet.pair (shift a) (shift b) ∈ C :=
    .mem' (.pair (defTerm_shift (.var 0)) (defTerm_shift (.var 1))) (.const hC)
  exact pairSep_mem hd hP hP

theorem famOf_mem (hC : C ∈ V) : famOf 𝒫ω C ∈ V := by
  have hP := powersetIn_mem (omega_mem (M := V))
  have hd : Definable2 V fun a b ↦ ZFSet.pair (mark a) (shift b) ∈ C :=
    .mem' (.pair (defTerm_mark (.var 0)) (defTerm_shift (.var 1))) (.const hC)
  exact pairSep_mem hd hP hP

theorem ultOf_mem (hC : C ∈ V) : ultOf 𝒫ω C ∈ V := by
  have hd : Definable1 V fun a ↦ ZFSet.pair (shift a) (mark a) ∈ C :=
    .mem' (.pair (defTerm_shift (.var 0)) (defTerm_mark (.var 0))) (.const hC)
  exact sep_mem_of_definable hd (powersetIn_mem omega_mem)

theorem codeRel_mem (hR : R ∈ V) (hF : F ∈ V) (hz : z ∈ V) : codeRel 𝒫ω R F z ∈ V := by
  have hP := powersetIn_mem (omega_mem (M := V))
  refine sep_mem_of_definable ?_ (prod_mem hP hP)
  have ha := defTerm_shift (V := V) (.var 1)
  have hb := defTerm_shift (V := V) (.var 0)
  exact .bex' (.const hP) (.bex' (.const hP) (.or
    (.and (.eq' (.var 2) (.pair ha hb)) (.mem' (.pair (.var 1) (.var 0)) (.const hR))) (.or
      (.and (.eq' (.var 2) (.pair (defTerm_mark (.var 1)) hb))
        (.mem' (.pair (.var 1) (.var 0)) (.const hF)))
      (.and (.eq' (.var 2) (.pair ha (defTerm_mark (.var 0))))
        (.and (.eq' (.var 1) (.var 0)) (.mem' (.var 1) (.const hz)))))))

/-- **The three parts of the relation.** -/
theorem mem_codeRel (ha : a ∈ 𝒫ω) (hb : b ∈ 𝒫ω) :
    (ZFSet.pair (shift a) (shift b) ∈ codeRel 𝒫ω R F z ↔ ZFSet.pair a b ∈ R) ∧
      (ZFSet.pair (mark a) (shift b) ∈ codeRel 𝒫ω R F z ↔ ZFSet.pair a b ∈ F) ∧
        (ZFSet.pair (shift a) (mark a) ∈ codeRel 𝒫ω R F z ↔ a ∈ z) := by
  have hs {a} (ha : a ∈ 𝒫ω) := (mem_powersetIn (omega_mem (M := V))).mp ha
  have h1 {a} (ha : a ∈ 𝒫ω) := shift_reals (hs ha).1
  have h2 {a} (ha : a ∈ 𝒫ω) := mark_reals (hs ha).1
  refine ⟨ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h1 ha, h1 hb⟩, a, ha, b, hb,
    .inl ⟨rfl, h⟩⟩⟩, ZFSet.mem_sep.trans ⟨?_, fun h ↦ ⟨ZFSet.pair_mem_prod.mpr ⟨h2 ha, h1 hb⟩, a,
      ha, b, hb, .inr (.inl ⟨rfl, h⟩)⟩⟩, ZFSet.mem_sep.trans ⟨?_, fun h ↦
        ⟨ZFSet.pair_mem_prod.mpr ⟨h1 ha, h2 ha⟩, a, ha, a, ha, .inr (.inr ⟨rfl, rfl, h⟩)⟩⟩⟩
  · rintro ⟨-, a', ha', b', hb', ⟨he, h⟩ | ⟨he, h⟩ | ⟨he, h⟩⟩ <;>
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
    · rwa [(shift_inj (hs ha).2 (hs ha').2).mp he1, (shift_inj (hs hb).2 (hs hb').2).mp he2]
    · exact (shift_ne_mark he1).elim
    · exact (shift_ne_mark he2).elim
  · rintro ⟨-, a', ha', b', hb', ⟨he, h⟩ | ⟨he, h⟩ | ⟨he, h⟩⟩ <;>
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
    · exact (shift_ne_mark he1.symm).elim
    · rwa [(mark_inj (hs ha).2 (hs ha').2).mp he1, (shift_inj (hs hb).2 (hs hb').2).mp he2]
    · exact (shift_ne_mark he1.symm).elim
  · rintro ⟨-, a', ha', b', hb', ⟨he, h⟩ | ⟨he, h⟩ | ⟨he, h⟩⟩ <;>
      obtain ⟨he1, he2⟩ := ZFSet.pair_inj.mp he
    · exact (shift_ne_mark he2.symm).elim
    · exact (shift_ne_mark he1).elim
    · rw [(shift_inj (hs ha).2 (hs ha').2).mp he1]
      exact h.2

/-- **The restriction to a smaller model.** If `C'` is the part of the relation which belongs to a
smaller model, then its three parts are the restrictions of `R`, `F` and `z`. -/
theorem mem_restrict_codeRel (hV : V' ⊆ V)
    (hC : ∀ w, w ∈ C' ↔ w ∈ codeRel 𝒫ω R F z ∧ w ∈ V')
    (ha : a ∈ powersetIn V' ZFSet.omega) (hb : b ∈ powersetIn V' ZFSet.omega) :
    (ZFSet.pair a b ∈ relOf (powersetIn V' ZFSet.omega) C' ↔ ZFSet.pair a b ∈ R) ∧
      (ZFSet.pair a b ∈ famOf (powersetIn V' ZFSet.omega) C' ↔ ZFSet.pair a b ∈ F) ∧
        (a ∈ ultOf (powersetIn V' ZFSet.omega) C' ↔ a ∈ z) := by
  have hs {a} (ha : a ∈ powersetIn V' ZFSet.omega) := (mem_powersetIn (omega_mem (M := V'))).mp ha
  have hup {a} (ha : a ∈ powersetIn V' ZFSet.omega) : a ∈ 𝒫ω :=
    (mem_powersetIn omega_mem).mpr ⟨hV (hs ha).1, (hs ha).2⟩
  have h1 {a} (ha : a ∈ powersetIn V' ZFSet.omega) : shift a ∈ V' := shift_mem (hs ha).1
  have h2 {a} (ha : a ∈ powersetIn V' ZFSet.omega) : mark a ∈ V' :=
    ((mem_powersetIn omega_mem).mp (mark_reals (hs ha).1)).1
  obtain ⟨h3, h4, h5⟩ := mem_codeRel (R := R) (F := F) (z := z) (hup ha) (hup hb)
  rw [mem_relOf, mem_famOf, mem_ultOf, hC, hC, hC, h3, h4, h5]
  have h6 := pair_mem (h1 ha) (h1 hb)
  have h7 := pair_mem (h2 ha) (h1 hb)
  have h8 := pair_mem (h1 ha) (h2 ha)
  tauto

end Model

/-! ### The formula -/

/-- The relation `R` is the first part of the relation `C`. -/
def RelF (w p C R : ZFSet.{u}) : Prop :=
  (∀ z ∈ R, ∃ a ∈ p, ∃ b ∈ p, z = ZFSet.pair a b) ∧ ∀ a ∈ p, ∀ b ∈ p, ∀ a' ∈ p, ∀ b' ∈ p,
    IsShift w a a' → IsShift w b b' → (ZFSet.pair a b ∈ R ↔ ZFSet.pair a' b' ∈ C)

variable {Ψ : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop}

/-- Apply `Ψ` to `ω`, the ground reals, the ground parameters and the decoded first relation. -/
def CodedF (Ψ : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ o ∈ T, ∃ p ∈ T, ∃ q ∈ T, ∃ C ∈ T, q = ZFSet.pair o p ∧ x = ZFSet.pair q C ∧
    ∃ w ∈ T, w = ZFSet.omega ∧ ∃ R ∈ T, RelF w p C R ∧ Ψ T w p q R

theorem pure_codedF (hΨ : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ Ψ T (ρ 1) (ρ 4) (ρ 3) (ρ 0)) :
    PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CodedF Ψ T (ρ 0) := by
  have h : PureDelta0 fun ρ : ℕ → ZFSet.{u} ↦ RelF (ρ 1) (ρ 4) (ρ 2) (ρ 0) :=
    .and (.ball 0 (.bex 5 (.bex 6 (.isPair 1 0 2)))) (.ball 4 (.ball 5 (.ball 6 (.ball 7
      (.imp (delta0_isShift 5 3 1) (.imp (delta0_isShift 5 2 0)
        (.iff (.pair_mem 3 2 4) (.pair_mem 1 0 6))))))))
  unfold CodedF
  exact pure_ex (pure_ex (pure_ex (pure_ex ((PureDelta0.isPair 3 2 1).toPureFormula.and
    ((PureDelta0.isPair 1 0 4).toPureFormula.and (pure_ex ((PureDelta0.isOmega 0).toPureFormula.and
      (pure_ex (h.toPureFormula.and hΨ)))))))))

/-- The set `x` consists of a cardinal, a set of sets of natural numbers and a relation, and the
first part of the relation has a free sequence. -/
def CodedFreeF : Set ZFSet.{u} → ZFSet.{u} → Prop :=
  CodedF (fun T _ _ q R ↦ ∃ y ∈ T, y = ZFSet.pair q R ∧ HasFreeF T y)

theorem pure_codedFreeF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ CodedFreeF T (ρ 0) :=
  pure_codedF (Ψ := fun T _ _ q R ↦ ∃ y ∈ T, y = ZFSet.pair q R ∧ HasFreeF T y)
    (pure_ex ((PureDelta0.isPair 4 1 0).toPureFormula.and (pure_hasFreeF.reindex fun _ ↦ 0)))

theorem relF_iff {V : Set ZFSet.{u}} [TransitiveModel V] :
    RelF ZFSet.omega (powersetIn V ZFSet.omega) C R ↔ R = relOf (powersetIn V ZFSet.omega) C := by
  have hs {a} (ha : a ∈ powersetIn V ZFSet.omega) :=
    shift_reals ((mem_powersetIn (omega_mem (M := V))).mp ha).1
  constructor
  · rintro ⟨h, h'⟩
    ext w
    constructor
    · intro hw
      obtain ⟨a, ha, b, hb, rfl⟩ := h w hw
      exact mem_relOf.mpr ⟨⟨ha, hb⟩, (h' a ha b hb _ (hs ha) _ (hs hb) (isShift_iff.mpr rfl)
        (isShift_iff.mpr rfl)).mp hw⟩
    · intro hw
      obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hw
      exact (h' a ha b hb _ (hs ha) _ (hs hb) (isShift_iff.mpr rfl) (isShift_iff.mpr rfl)).mpr
        (mem_relOf.mp hw).2
  · rintro rfl
    refine ⟨fun w hw ↦ ?_, fun a ha b hb a' _ b' _ h h' ↦ ?_⟩
    · obtain ⟨a, ha, b, hb, h, -⟩ := ZFSet.mem_pairSep.mp hw
      exact ⟨a, ha, b, hb, h⟩
    · rw [isShift_iff.mp h, isShift_iff.mp h', mem_relOf, and_iff_right ⟨ha, hb⟩]

/-- The meaning of a coded formula in any larger transitive model. -/
theorem codedF_iff {V T : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel T] (hV : V ⊆ T)
    {C : ZFSet.{u}} (hC : C ∈ V) :
    CodedF Ψ T (ZFSet.pair (ZFSet.pair (aleph1In V) (powersetIn V ZFSet.omega)) C) ↔
      Ψ T ZFSet.omega (powersetIn V ZFSet.omega)
        (ZFSet.pair (aleph1In V) (powersetIn V ZFSet.omega))
        (relOf (powersetIn V ZFSet.omega) C) := by
  have ho := hV (aleph1In_mem (M := V))
  have hp := hV (powersetIn_mem (omega_mem (M := V)))
  constructor
  · rintro ⟨o', -, p', -, _, -, C', -, rfl, h, _, -, rfl, R, -, hR, h'⟩
    obtain ⟨h1, rfl⟩ := ZFSet.pair_inj.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1
    exact relF_iff.mp hR ▸ h'
  · exact fun h ↦ ⟨_, ho, _, hp, _, pair_mem ho hp, C, hV hC, rfl, rfl, _, omega_mem, rfl,
      _, hV (relOf_mem hC), relF_iff.mpr rfl, h⟩

/-- **The meaning of the formula.** -/
theorem codedFreeF_iff {V T : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel T] (hV : V ⊆ T)
    (hC : C ∈ V) :
    CodedFreeF T (ZFSet.pair (ZFSet.pair (aleph1In V) (powersetIn V ZFSet.omega)) C) ↔
      HasFreeSequenceOver V T (relOf (powersetIn V ZFSet.omega) C) := by
  have ho := hV (aleph1In_mem (M := V))
  have hP := hV (powersetIn_mem (omega_mem (M := V)))
  have hR := hV (relOf_mem hC)
  rw [CodedFreeF, codedF_iff hV hC]
  constructor
  · rintro ⟨_, -, rfl, h'⟩
    exact (hasFreeF_iff ho hP hR).mp h'
  · exact fun h ↦ ⟨_, pair_mem (pair_mem ho hP) hR, rfl, (hasFreeF_iff ho hP hR).mpr h⟩

end TopologyByExample.Forcing.CompactPoints
