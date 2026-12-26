/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Data.List.GetD
public import TopologyByExample.Forcing.Constructible.StageOrder

/-!
# `L` is a model of ZFC

The reflection theorem for the constructible hierarchy: for every formula there are arbitrarily
large levels which agree with `L` about it. It follows that the constructible universe is a
transitive model of ZFC.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Every `ZFSet` membership subtype `{ x : ZFSet.{u} // x ∈ A }` is `Small.{u}`. -/
private theorem small_zfSet_mem (A : ZFSet.{u}) : Small.{u} { x : ZFSet.{u} // x ∈ A } := by
  induction A using Quotient.inductionOn with
  | _ p =>
    refine small_of_surjective (α := p.Type)
      (f := fun i => ⟨ZFSet.mk (p.Func i), ⟨i, PSet.Equiv.rfl⟩⟩) ?_
    rintro ⟨x, hx⟩
    induction x using Quotient.inductionOn with
    | _ q =>
      obtain ⟨i, hi⟩ := hx
      exact ⟨i, Subtype.ext (ZFSet.sound hi.symm)⟩

/-- Small-indexed strict ordinal supremum via `ZFSet.range` and `ZFSet.rank`. -/
private def ordSup {ι : Type*} [Small.{u} ι] (f : ι → Ordinal.{u}) : Ordinal.{u} :=
  (ZFSet.range (fun i : Shrink.{u} ι => (f ((equivShrink ι).symm i)).toZFSet)).rank

private theorem lt_ordSup {ι : Type*} [Small.{u} ι] (f : ι → Ordinal.{u}) (i : ι) :
    f i < ordSup f := by
  have hmem : (f i).toZFSet ∈
      ZFSet.range (fun j : Shrink.{u} ι => (f ((equivShrink ι).symm j)).toZFSet) :=
    ZFSet.mem_range.mpr ⟨equivShrink ι i, by simp only [Equiv.symm_apply_apply]⟩
  simpa only [ordSup, ZFSet.rank_range, Ordinal.rank_toZFSet, Order.succ_eq_add_one,
      Ordinal.lt_iSup_iff, Order.lt_add_one_iff] using ZFSet.rank_lt_of_mem hmem

private theorem le_of_lt_ordSup {ι : Type*} [Small.{u} ι] {f : ι → Ordinal.{u}} {γ : Ordinal.{u}}
    (h : γ < ordSup f) : ∃ i : ι, γ ≤ f i := by
  by_contra hnot
  push Not at hnot
  have hle : ordSup f ≤ γ := by
    rw [ordSup, ZFSet.rank_le_iff]
    intro y hy
    obtain ⟨j, rfl⟩ := ZFSet.mem_range.mp hy
    rw [toZFSet_rank_self]
    exact hnot ((equivShrink ι).symm j)
  exact not_lt_of_ge hle h

/-- The finite list of all subformulas of a `ZFFormula`. -/
def subformulas : ZFFormula → List ZFFormula
  | .mem i j => [.mem i j]
  | .eq i j => [.eq i j]
  | .not φ => .not φ :: subformulas φ
  | .and φ ψ => .and φ ψ :: (subformulas φ ++ subformulas ψ)
  | .ex φ => .ex φ :: subformulas φ

private theorem self_mem_subformulas (φ : ZFFormula) : φ ∈ subformulas φ := by
  cases φ <;> simp [subformulas]

private theorem subformulas_closed {φ ψ : ZFFormula} (h : ψ ∈ subformulas φ) :
    (∀ χ, ψ = .not χ → χ ∈ subformulas φ) ∧
    (∀ χ₁ χ₂, ψ = .and χ₁ χ₂ → χ₁ ∈ subformulas φ ∧ χ₂ ∈ subformulas φ) ∧
    (∀ χ, ψ = .ex χ → χ ∈ subformulas φ) := by
  induction φ with
  | mem i j => simp only [subformulas, List.mem_singleton] at h; subst h; simp only [reduceCtorEq,
      IsEmpty.forall_iff, implies_true, and_self]
  | eq i j => simp only [subformulas, List.mem_singleton] at h; subst h; simp only [reduceCtorEq,
      IsEmpty.forall_iff, implies_true, and_self]
  | not φ ih =>
    simp only [subformulas, List.mem_cons] at h
    rcases h with rfl | h
    · refine ⟨fun χ heq => ?_, fun _ _ heq => (by cases heq), fun _ heq => (by cases heq)⟩
      cases heq; exact List.mem_cons_of_mem _ (self_mem_subformulas φ)
    · have := ih h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (this.1 χ h'),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').1,
          List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').2⟩,
        fun χ h' => List.mem_cons_of_mem _ (this.2.2 χ h')⟩
  | and φ₁ φ₂ ih1 ih2 =>
    simp only [subformulas, List.mem_cons, List.mem_append] at h
    rcases h with rfl | h | h
    · refine ⟨fun _ heq => (by cases heq), fun χ₁ χ₂ heq => ?_, fun _ heq => (by cases heq)⟩
      cases heq
      exact ⟨List.mem_cons_of_mem _ (List.mem_append_left _ (self_mem_subformulas φ₁)),
        List.mem_cons_of_mem _ (List.mem_append_right _ (self_mem_subformulas φ₂))⟩
    · have := ih1 h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (List.mem_append_left _ (this.1 χ h')),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.1 χ₁ χ₂ h').1),
          List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.1 χ₁ χ₂ h').2)⟩,
        fun χ h' => List.mem_cons_of_mem _ (List.mem_append_left _ (this.2.2 χ h'))⟩
    · have := ih2 h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (List.mem_append_right _ (this.1 χ h')),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.1 χ₁ χ₂ h').1),
          List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.1 χ₁ χ₂ h').2)⟩,
        fun χ h' => List.mem_cons_of_mem _ (List.mem_append_right _ (this.2.2 χ h'))⟩
  | ex φ ih =>
    simp only [subformulas, List.mem_cons] at h
    rcases h with rfl | h
    · refine ⟨fun _ heq => (by cases heq), fun _ _ heq => (by cases heq), fun χ heq => ?_⟩
      cases heq; exact List.mem_cons_of_mem _ (self_mem_subformulas φ)
    · have := ih h
      exact ⟨fun χ h' => List.mem_cons_of_mem _ (this.1 χ h'),
        fun χ₁ χ₂ h' => ⟨List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').1,
          List.mem_cons_of_mem _ (this.2.1 χ₁ χ₂ h').2⟩,
        fun χ h' => List.mem_cons_of_mem _ (this.2.2 χ h')⟩

/-- **Lévy–Montague Reflection Theorem for `constructibleClass`**: for any `φ : ZFFormula` and
initial ordinal `α₀`, there exists `β ≥ α₀` such that `lStage β` reflects `φ` (and all its
subformulas) relative to `constructibleClass`. -/
theorem reflect_constructibleClass (φ : ZFFormula) (α₀ : Ordinal.{u}) :
    ∃ β : Ordinal.{u}, α₀ ≤ β ∧ (∅ : ZFSet.{u}) ∈ lStage β ∧
      ∀ ψ ∈ subformulas φ, ∀ ρ : ℕ → ZFSet.{u}, (∀ i, ρ i ∈ lStage β) →
        (Realize { z : ZFSet.{u} | z ∈ lStage β } ψ ρ ↔
          Realize constructibleClass.{u} ψ ρ) := by
  classical
  let witnessOrd : ZFFormula → ZFSet.{u} → Ordinal.{u} := fun ψ s =>
    if h : ∃ x ∈ constructibleClass.{u},
        Realize constructibleClass.{u} ψ (envCons x (envOfFinSeq s))
    then Order.succ h.choose_spec.1.choose
    else 0
  let step : Ordinal.{u} → Ordinal.{u} := fun δ =>
    haveI : Small.{u} { s : ZFSet.{u} // s ∈ finSeqs (lStage δ) } :=
      small_zfSet_mem (finSeqs (lStage δ))
    max (Order.succ δ)
      (ordSup (fun p : { ψ // ψ ∈ subformulas φ } × { s : ZFSet.{u} // s ∈ finSeqs (lStage δ) } =>
        match p.1.val with
        | .ex χ => witnessOrd χ p.2.val
        | _ => 0))
  let seq : ℕ → Ordinal.{u} := fun n => Nat.rec (max α₀ 1) (fun _ d => step d) n
  have hMono : ∀ n, seq n < seq (n + 1) := fun n =>
    lt_of_lt_of_le (Order.lt_succ (seq n)) (le_max_left _ _)
  have hLe : ∀ m n, m ≤ n → seq m ≤ seq n := fun m n hmn => by
    induction hmn with
    | refl => exact le_rfl
    | step _ ih => exact le_trans ih (le_of_lt (hMono _))
  let β : Ordinal.{u} := ordSup seq
  have hSeqLt : ∀ n, seq n < β := fun n => lt_ordSup seq n
  have hα₀ : α₀ ≤ β := le_trans (le_max_left α₀ 1) (le_of_lt (hSeqLt 0))
  have h0β : (∅ : ZFSet.{u}) ∈ lStage β := by
    have h1 : (1 : Ordinal.{u}) ≤ β := le_trans (le_max_right α₀ 1) (le_of_lt (hSeqLt 0))
    exact lStage_mono h1
      (by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u}))
  have hLimMem : ∀ x ∈ lStage β, ∃ n : ℕ, x ∈ lStage (seq n) := by
    intro x hx
    have h0 : β ≠ 0 := ne_of_gt (lt_of_le_of_lt bot_le (hSeqLt 0))
    have hns : ∀ γ, β ≠ Order.succ γ := fun γ h => by
      have hlt : γ < β := h ▸ Order.lt_succ γ
      obtain ⟨n, hn⟩ := le_of_lt_ordSup hlt
      have h1 : Order.succ γ ≤ seq (n + 1) := Order.succ_le_of_lt (lt_of_le_of_lt hn (hMono n))
      exact not_lt_of_ge h1 (h ▸ hSeqLt (n + 1))
    obtain ⟨γ, hγ, hxγ⟩ := (mem_lStage_limit h0 hns).mp hx
    obtain ⟨n, hn⟩ := le_of_lt_ordSup hγ
    exact ⟨n, lStage_mono hn hxγ⟩
  refine ⟨β, hα₀, h0β, ?_⟩
  intro ψ
  induction ψ with
  | mem i j => intro _ _ _; rfl
  | eq i j => intro _ _ _; rfl
  | not χ ih =>
    intro hψ ρ hρ
    exact not_congr (ih ((subformulas_closed hψ).1 χ rfl) ρ hρ)
  | and χ₁ χ₂ ih1 ih2 =>
    intro hψ ρ hρ
    obtain ⟨h1, h2⟩ := (subformulas_closed hψ).2.1 χ₁ χ₂ rfl
    exact and_congr (ih1 h1 ρ hρ) (ih2 h2 ρ hρ)
  | ex χ ih =>
    intro hψ ρ hρ
    have hχSub : χ ∈ subformulas φ := (subformulas_closed hψ).2.2 χ rfl
    rw [realize_ex, realize_ex]
    constructor
    · rintro ⟨x, hxβ, hR⟩
      have hρ' : ∀ i, envCons x ρ i ∈ lStage β := fun i => by cases i <;> [exact hxβ; exact hρ _]
      exact ⟨x, ⟨β, hxβ⟩, (ih hχSub _ hρ').mp hR⟩
    · rintro ⟨x, hxL, hR⟩
      have hFinStage : ∀ k : ℕ, ∃ n : ℕ, ∀ i < k, ρ i ∈ lStage (seq n) := by
        intro k; induction k with
        | zero => exact ⟨0, fun _ hi => (Nat.not_lt_zero _ hi).elim⟩
        | succ k ihk =>
          obtain ⟨n₁, hn₁⟩ := ihk
          obtain ⟨n₂, hn₂⟩ := hLimMem (ρ k) (hρ k)
          refine ⟨max n₁ n₂, fun i hi => ?_⟩
          rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
          · exact lStage_mono (hLe _ _ (le_max_left n₁ n₂)) (hn₁ i hlt)
          · exact lStage_mono (hLe _ _ (le_max_right n₁ n₂)) hn₂
      obtain ⟨n, hn⟩ := hFinStage (ZFFormula.ex χ).freeBound
      let l : List ZFSet.{u} := (List.range (ZFFormula.ex χ).freeBound).map ρ
      have hl : ∀ z ∈ l, z ∈ lStage (seq n) := by
        intro z hz
        obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hz
        exact hn i (List.mem_range.mp hi)
      obtain ⟨s, hsF, hsEq⟩ := exists_finSeq_of_list l hl
      have hEnvAgree : ∀ i < (ZFFormula.ex χ).freeBound, envOfFinSeq s i = ρ i := fun i hi => by
        rw [hsEq i]
        have hiLen : i < l.length := by simp only [List.length_map, List.length_range, hi, l]
        rw [List.getD_eq_getElem l ∅ hiLen]
        simp only [List.getElem_map, List.getElem_range, l]
      have hExS : ∃ y ∈ constructibleClass.{u},
          Realize constructibleClass.{u} χ (envCons y (envOfFinSeq s)) := by
        refine ⟨x, hxL, (realize_congr fun i hi => ?_).mp hR⟩
        cases i with
        | zero => rfl
        | succ i =>
          exact (hEnvAgree i (by simp only [ZFFormula.freeBound]; omega)).symm
      let y := hExS.choose
      have hySpec := hExS.choose_spec
      have hyOrd : witnessOrd χ s < seq (n + 1) := by
        have : Small.{u} { s : ZFSet.{u} // s ∈ finSeqs (lStage (seq n)) } :=
          small_zfSet_mem (finSeqs (lStage (seq n)))
        let fSup : { ψ // ψ ∈ subformulas φ } ×
            { s : ZFSet.{u} // s ∈ finSeqs (lStage (seq n)) } → Ordinal.{u} := fun p =>
          match p.1.val with | .ex χ' => witnessOrd χ' p.2.val | _ => 0
        have hSup : witnessOrd χ s < ordSup fSup :=
          lt_ordSup fSup (⟨.ex χ, hψ⟩, ⟨s, hsF⟩)
        exact lt_of_lt_of_le hSup (le_max_right _ _)
      have hyIn : y ∈ lStage β := by
        have hW : witnessOrd χ s = Order.succ hySpec.1.choose := by
          dsimp only [witnessOrd]; split_ifs; rfl
        have hlt : hySpec.1.choose < β :=
          lt_trans (Order.lt_succ _) (lt_trans (hW ▸ hyOrd) (hSeqLt (n + 1)))
        exact lStage_mono (le_of_lt hlt) hySpec.1.choose_spec
      have hRy : Realize constructibleClass.{u} χ (envCons y ρ) := by
        refine (realize_congr fun i hi => ?_).mp hySpec.2
        cases i with
        | zero => rfl
        | succ i => exact hEnvAgree i (by simp only [ZFFormula.freeBound]; omega)
      have hρ' : ∀ i, envCons y ρ i ∈ lStage β := fun i => by cases i <;> [exact hyIn; exact hρ _]
      exact ⟨y, hyIn, (ih hχSub _ hρ').mpr hRy⟩

private theorem separation_constructibleClass (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    (hρ : ∀ i, ρ i ∈ constructibleClass.{u}) {a : ZFSet.{u}} (ha : a ∈ constructibleClass.{u}) :
    ∃ b ∈ constructibleClass.{u}, ∀ x : ZFSet.{u},
      x ∈ b ↔ x ∈ a ∧ Realize constructibleClass.{u} φ (envCons x ρ) := by
  obtain ⟨α₀, ha₀⟩ := ha
  have hFinStage : ∀ k : ℕ, ∃ γ : Ordinal.{u}, α₀ ≤ γ ∧ ∀ i < k, ρ i ∈ lStage γ := by
    intro k; induction k with
    | zero => exact ⟨α₀, le_rfl, fun _ hi => (Nat.not_lt_zero _ hi).elim⟩
    | succ k ihk =>
      obtain ⟨γ₁, hα₁, hγ₁⟩ := ihk
      obtain ⟨γ₂, hγ₂⟩ := hρ k
      refine ⟨max γ₁ γ₂, le_trans hα₁ (le_max_left _ _), fun i hi => ?_⟩
      rcases Nat.lt_succ_iff_lt_or_eq.mp hi with hlt | rfl
      · exact lStage_mono (le_max_left _ _) (hγ₁ i hlt)
      · exact lStage_mono (le_max_right _ _) hγ₂
  obtain ⟨γ₀, hα₀γ₀, hρFin⟩ := hFinStage φ.freeBound
  obtain ⟨β, hγ₀β, h0β, hRefl⟩ := reflect_constructibleClass φ γ₀
  let l : List ZFSet.{u} := a :: (List.range φ.freeBound).map ρ
  have hl : ∀ z ∈ l, z ∈ lStage β := by
    intro z hz
    rcases List.mem_cons.mp hz with rfl | hz'
    · exact lStage_mono (le_trans hα₀γ₀ hγ₀β) ha₀
    · obtain ⟨i, hi, rfl⟩ := List.mem_map.mp hz'
      exact lStage_mono hγ₀β (hρFin i (List.mem_range.mp hi))
  let b := ZFSet.sep (fun x => Realize constructibleClass.{u} φ (envCons x ρ)) a
  have hbSub : b ⊆ lStage β := fun x hx =>
    isTransitive_lStage β _ (lStage_mono (le_trans hα₀γ₀ hγ₀β) ha₀) (ZFSet.mem_sep.mp hx).1
  let ψ : ZFFormula := (ZFFormula.mem 0 1).and (φ.reindex (fun | 0 => 0 | i + 1 => i + 2))
  refine ⟨b, ⟨Order.succ β, ?_⟩, fun x => ZFSet.mem_sep⟩
  rw [lStage_succ]
  refine mem_defPowerset_of_list hbSub ψ l hl fun x hxβ => ?_
  rw [ZFSet.mem_sep]
  dsimp only [ψ]
  rw [realize_and, realize_mem, realize_reindex, envCons_zero, envCons_succ]
  have hl0 : envOfList l 0 = a := rfl
  rw [hl0]
  refine and_congr_right fun _ => ?_
  let σ : ℕ → ZFSet.{u} := fun i => if i < φ.freeBound then ρ i else ∅
  have hσβ : ∀ i, envCons x σ i ∈ lStage β := fun i => by
    cases i with
    | zero => exact hxβ
    | succ i =>
      simp only [envCons_succ, σ]
      split_ifs with hi
      · exact lStage_mono hγ₀β (hρFin i hi)
      · exact h0β
  have hCongrL : Realize constructibleClass.{u} φ (envCons x ρ) ↔
      Realize constructibleClass.{u} φ (envCons x σ) :=
    realize_congr fun i hi => by
      cases i with
      | zero => rfl
      | succ i => simp only [envCons_succ, σ]; split_ifs <;> [rfl; omega]
  have hCongrB : Realize { z : ZFSet.{u} | z ∈ lStage β } φ
        (envCons x (envOfList l) ∘ fun | 0 => 0 | i + 1 => i + 2) ↔
      Realize { z : ZFSet.{u} | z ∈ lStage β } φ (envCons x σ) :=
    realize_congr fun i hi => by
      cases i with
      | zero => rfl
      | succ i =>
        have hi' : i < φ.freeBound := by omega
        simp only [Function.comp, envCons_succ, envOfList, σ, l]
        split_ifs
        have hLen : i < ((List.range φ.freeBound).map ρ).length := by simpa only [List.length_map,
            List.length_range]
        rw [List.getD_cons_succ, List.getD_eq_getElem _ ∅ hLen]; simp only [List.getElem_map,
            List.getElem_range]
  rw [hCongrL, hCongrB]
  exact (hRefl φ (self_mem_subformulas φ) (envCons x σ) hσβ).symm

private theorem collection_constructibleClass (φ : ZFFormula) (ρ : ℕ → ZFSet.{u})
    {a : ZFSet.{u}}
    (hEx : ∀ x ∈ a, ∃ y ∈ constructibleClass.{u},
      Realize constructibleClass.{u} φ (envCons x (envCons y ρ))) :
    ∃ b ∈ constructibleClass.{u}, ∀ x ∈ a, ∃ y ∈ b,
      Realize constructibleClass.{u} φ (envCons x (envCons y ρ)) := by
  classical
  have : Small.{u} { x : ZFSet.{u} // x ∈ a } := small_zfSet_mem a
  let γ : Ordinal.{u} :=
    ordSup (fun x : { x : ZFSet.{u} // x ∈ a } => (hEx x.val x.prop).choose_spec.1.choose)
  refine ⟨lStage γ, ⟨Order.succ γ, lStage_mem_lStage_succ γ⟩, fun x hx => ?_⟩
  let y := (hEx x hx).choose
  have hySpec := (hEx x hx).choose_spec
  exact ⟨y, lStage_mono (le_of_lt (lt_ordSup _ ⟨x, hx⟩)) hySpec.1.choose_spec, hySpec.2⟩

/-- Partial order-isomorphism from a downward-closed subset of `(a, R)` to ordinals,
used to prove `TransitiveModel.choice` inside `constructibleClass`. -/
private def PartialIso (a R p : ZFSet.{u}) : Prop :=
  IsFunction p ∧
  (∀ x ∈ dom p, x ∈ a) ∧
  (∀ x ∈ dom p, ∀ y ∈ a, ZFSet.pair y x ∈ R → y ∈ dom p) ∧
  (∀ x ∈ dom p, ∀ v ∈ ran p, ZFSet.pair x v ∈ p →
    (∀ z ∈ v, ∃ y ∈ a, ZFSet.pair y x ∈ R ∧ ZFSet.pair y z ∈ p) ∧
    (∀ y ∈ a, ZFSet.pair y x ∈ R → ∀ z ∈ ran p, ZFSet.pair y z ∈ p → z ∈ v))

private theorem pureDelta0_partialIso (a R p : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} => PartialIso (ρ a) (ρ R) (ρ p)) := by
  have hFunc : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => IsFunction (ρ p)) :=
    ((PureDelta0.ball p (PureDelta0.bex_pair 0 (PureDelta0.eq 0 0))).and
      (PureDelta0.ball_pair_mem p (PureDelta0.ball_pair_mem (p + 2)
        (((PureDelta0.eq 3 1).imp (PureDelta0.eq 2 0)))))).of_iff fun ρ => by
      constructor
      · rintro ⟨h1, h2⟩
        refine ⟨fun q hq => by obtain ⟨x, y, h, _⟩ := h1 q hq; exact ⟨x, y, h⟩,
          fun x y z hxy hxz => h2 x y hxy x z hxz rfl⟩
      · rintro ⟨h1, h2⟩
        exact ⟨fun q hq => by obtain ⟨x, y, h⟩ := h1 q hq; exact ⟨x, y, h, rfl⟩,
          fun x y hxy x' z hxz hxx' => by
            simp only [envCons_zero, envCons_succ] at hxx' ⊢
            exact h2 x y z hxy (hxx' ▸ hxz)⟩
  have hDomSub : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∀ x ∈ dom (ρ p), x ∈ ρ a) :=
    (PureDelta0.ball_pair_mem p (PureDelta0.mem 1 (a + 2))).of_iff fun ρ =>
      ⟨fun h x hx => by obtain ⟨y, hxy⟩ := mem_dom.mp hx; exact h x y hxy,
       fun h x y hxy => h x (mem_dom.mpr ⟨y, hxy⟩)⟩
  have hDown : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ x ∈ dom (ρ p), ∀ y ∈ ρ a, ZFSet.pair y x ∈ ρ R → y ∈ dom (ρ p)) :=
    (PureDelta0.ball_pair_mem p (PureDelta0.ball (a + 2)
      ((PureDelta0.pair_mem 0 2 (R + 3)).imp
        (PureDelta0.bex_pair_mem (p + 3) (PureDelta0.eq 1 2))))).of_iff fun ρ => by
      constructor
      · intro h x hx y hya hyx
        obtain ⟨v, hxv⟩ := mem_dom.mp hx
        obtain ⟨y', w, hyw, hy'⟩ := h x v hxv y hya hyx
        simp only [envCons_zero, envCons_succ] at hy'
        exact mem_dom.mpr ⟨w, hy' ▸ hyw⟩
      · intro h x v hxv y hya hyx
        obtain ⟨w, hyw⟩ := mem_dom.mp (h x (mem_dom.mpr ⟨v, hxv⟩) y hya hyx)
        exact ⟨y, w, hyw, rfl⟩
  have hVal : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ∀ x ∈ dom (ρ p), ∀ v ∈ ran (ρ p), ZFSet.pair x v ∈ ρ p →
        (∀ z ∈ v, ∃ y ∈ ρ a, ZFSet.pair y x ∈ ρ R ∧ ZFSet.pair y z ∈ ρ p) ∧
        (∀ y ∈ ρ a, ZFSet.pair y x ∈ ρ R → ∀ z ∈ ran (ρ p), ZFSet.pair y z ∈ ρ p → z ∈ v)) :=
    (PureDelta0.ball_pair_mem p
      ((PureDelta0.ball 0 (PureDelta0.bex (a + 3)
        ((PureDelta0.pair_mem 0 3 (R + 4)).and (PureDelta0.pair_mem 0 1 (p + 4))))).and
       (PureDelta0.ball (a + 2) ((PureDelta0.pair_mem 0 2 (R + 3)).imp
        (PureDelta0.ball_ran (p + 3)
          ((PureDelta0.pair_mem 1 0 (p + 4)).imp (PureDelta0.mem 0 2))))))).of_iff fun ρ => by
      constructor
      · intro h x _ v _ hxv
        exact h x v hxv
      · intro h x v hxv
        exact h x (mem_dom.mpr ⟨v, hxv⟩) v (mem_ran.mpr ⟨x, hxv⟩) hxv
  exact hFunc.and (hDomSub.and (hDown.and hVal))

/-- Two `PartialIso a R` functions agree on their common domain when `R` is well-founded on `a`. -/
private theorem partialIso_agree {a R p₁ p₂ : ZFSet.{u}}
    (hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R))
    (hp₁ : PartialIso a R p₁) (hp₂ : PartialIso a R p₂)
    {x : ZFSet.{u}} (hx₁ : x ∈ dom p₁) (hx₂ : x ∈ dom p₂)
    {v₁ v₂ : ZFSet.{u}} (hv₁ : ZFSet.pair x v₁ ∈ p₁) (hv₂ : ZFSet.pair x v₂ ∈ p₂) :
    v₁ = v₂ := by
  have hAll : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      w.val ∈ dom p₁ → w.val ∈ dom p₂ → ∀ v₁ v₂,
        ZFSet.pair w.val v₁ ∈ p₁ → ZFSet.pair w.val v₂ ∈ p₂ → v₁ = v₂ := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } =>
        w.val ∈ dom p₁ → w.val ∈ dom p₂ → ∀ v₁ v₂,
          ZFSet.pair w.val v₁ ∈ p₁ → ZFSet.pair w.val v₂ ∈ p₂ → v₁ = v₂)
      hWf w fun w ih hw₁ hw₂ v₁ v₂ hv₁ hv₂ => by
        have h1 := hp₁.2.2.2 w.val hw₁ v₁ (mem_ran.mpr ⟨w.val, hv₁⟩) hv₁
        have h2 := hp₂.2.2.2 w.val hw₂ v₂ (mem_ran.mpr ⟨w.val, hv₂⟩) hv₂
        ext z
        constructor
        · intro hzv₁
          obtain ⟨y, hya, hyw, hyz⟩ := h1.1 z hzv₁
          have hy1 : y ∈ dom p₁ := mem_dom.mpr ⟨z, hyz⟩
          have hy2 : y ∈ dom p₂ := hp₂.2.2.1 w.val hw₂ y hya hyw
          obtain ⟨z', hyz'⟩ := mem_dom.mp hy2
          have heq : z = z' := ih ⟨y, hya⟩ hyw hy1 hy2 z z' hyz hyz'
          exact h2.2 y hya hyw z (mem_ran.mpr ⟨y, heq ▸ hyz'⟩) (heq ▸ hyz')
        · intro hzv₂
          obtain ⟨y, hya, hyw, hyz⟩ := h2.1 z hzv₂
          have hy2 : y ∈ dom p₂ := mem_dom.mpr ⟨z, hyz⟩
          have hy1 : y ∈ dom p₁ := hp₁.2.2.1 w.val hw₁ y hya hyw
          obtain ⟨z', hyz'⟩ := mem_dom.mp hy1
          have heq : z' = z := ih ⟨y, hya⟩ hyw hy1 hy2 z' z hyz' hyz
          exact h1.2 y hya hyw z (mem_ran.mpr ⟨y, heq ▸ hyz'⟩) (heq ▸ hyz')
  exact hAll ⟨x, hp₁.2.1 x hx₁⟩ hx₁ hx₂ v₁ v₂ hv₁ hv₂

/-- Union of all `PartialIso a R` members of a set `B ∈ constructibleClass`. -/
private theorem partialIso_sUnion_in_L {a R B : ZFSet.{u}}
    (haL : a ∈ constructibleClass.{u}) (hRL : R ∈ constructibleClass.{u})
    (hBL : B ∈ constructibleClass.{u})
    (hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R)) :
    ∃ U ∈ constructibleClass.{u}, PartialIso a R U ∧
      ∀ p ∈ B, PartialIso a R p → p ⊆ U := by
  have h0L : (∅ : ZFSet.{u}) ∈ constructibleClass.{u} :=
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩
  obtain ⟨φPI, hφPI⟩ := (pureDelta0_partialIso.{u} 1 2 0).toPureFormula
  obtain ⟨B', hB'L, hB'⟩ := separation_constructibleClass φPI (envOfList [a, R])
    (fun i => by rcases i with _ | _ | i <;> [exact haL; exact hRL; exact h0L]) hBL
  have hB'Iff : ∀ p, p ∈ B' ↔ p ∈ B ∧ PartialIso a R p := fun p => by
    rw [hB' p]
    refine and_congr_right fun hpB => ?_
    have hρL : ∀ i, envCons p (envOfList [a, R]) i ∈ constructibleClass.{u} := fun i => by
      rcases i with _ | _ | _ | i
      · exact isTransitiveClass_constructibleClass hBL hpB
      · exact haL
      · exact hRL
      · exact h0L
    simpa [envOfList] using hφPI constructibleClass.{u} isTransitiveClass_constructibleClass
      (envCons p (envOfList [a, R])) hρL
  obtain ⟨γ, hB'γ⟩ := hB'L
  refine ⟨ZFSet.sUnion B', ⟨Order.succ γ, sUnion_mem_lStage_succ hB'γ⟩,
    ⟨⟨fun q hq => ?_, fun x v₁ v₂ h1 h2 => ?_⟩,
      fun x hx => ?_, fun x hx y hya hyx => ?_, fun x hx v _ hxv => ⟨?_, ?_⟩⟩,
    fun p hpB hpI q hqp => ZFSet.mem_sUnion.mpr ⟨p, (hB'Iff p).mpr ⟨hpB, hpI⟩, hqp⟩⟩
  · obtain ⟨p, hpB', hqp⟩ := ZFSet.mem_sUnion.mp hq
    exact ((hB'Iff p).mp hpB').2.1.1 q hqp
  · obtain ⟨p₁, hp₁, h1'⟩ := ZFSet.mem_sUnion.mp h1
    obtain ⟨p₂, hp₂, h2'⟩ := ZFSet.mem_sUnion.mp h2
    exact partialIso_agree hWf ((hB'Iff p₁).mp hp₁).2 ((hB'Iff p₂).mp hp₂).2
      (mem_dom.mpr ⟨v₁, h1'⟩) (mem_dom.mpr ⟨v₂, h2'⟩) h1' h2'
  · obtain ⟨v, hxv⟩ := mem_dom.mp hx
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    exact ((hB'Iff p).mp hpB').2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩)
  · obtain ⟨v, hxv⟩ := mem_dom.mp hx
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    obtain ⟨w, hyw⟩ := mem_dom.mp
      (((hB'Iff p).mp hpB').2.2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩) y hya hyx)
    exact mem_dom.mpr ⟨w, ZFSet.mem_sUnion.mpr ⟨p, hpB', hyw⟩⟩
  · intro z hzv
    obtain ⟨p, hpB', hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    have hpI := ((hB'Iff p).mp hpB').2
    obtain ⟨y, hya, hyx, hyz⟩ :=
      (hpI.2.2.2 x (mem_dom.mpr ⟨v, hxv'⟩) v (mem_ran.mpr ⟨x, hxv'⟩) hxv').1 z hzv
    exact ⟨y, hya, hyx, ZFSet.mem_sUnion.mpr ⟨p, hpB', hyz⟩⟩
  · intro y hya hyx z _ hyz
    obtain ⟨p₁, hp₁, hxv'⟩ := ZFSet.mem_sUnion.mp hxv
    obtain ⟨p₂, hp₂, hyz'⟩ := ZFSet.mem_sUnion.mp hyz
    have hp₁I := ((hB'Iff p₁).mp hp₁).2
    have hp₂I := ((hB'Iff p₂).mp hp₂).2
    have hy1 : y ∈ dom p₁ := hp₁I.2.2.1 x (mem_dom.mpr ⟨v, hxv'⟩) y hya hyx
    obtain ⟨z', hyz1⟩ := mem_dom.mp hy1
    have hzz' : z' = z := partialIso_agree hWf hp₁I hp₂I hy1 (mem_dom.mpr ⟨z, hyz'⟩) hyz1 hyz'
    exact (hp₁I.2.2.2 x (mem_dom.mpr ⟨v, hxv'⟩) v (mem_ran.mpr ⟨x, hxv'⟩) hxv').2 y hya hyx z
      (mem_ran.mpr ⟨y, hzz' ▸ hyz1⟩) (hzz' ▸ hyz1)

/-- Existence of a full `PartialIso a R` function in `constructibleClass` with `dom g = a`. -/
private theorem exists_global_partialIso_in_L {δ : Ordinal.{u}} {a : ZFSet.{u}}
    (haδ : a ∈ lStage δ) :
    ∃ g ∈ constructibleClass.{u}, PartialIso a (lOrder δ) g ∧ ∀ x ∈ a, x ∈ dom g := by
  let R := lOrder δ
  have haL : a ∈ constructibleClass.{u} := ⟨δ, haδ⟩
  have hRL : R ∈ constructibleClass.{u} := ⟨_, lOrder_mem_lStage δ⟩
  have h0L : (∅ : ZFSet.{u}) ∈ constructibleClass.{u} :=
    ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩
  have hUp : ∀ x ∈ constructibleClass.{u}, ∀ y ∈ constructibleClass.{u},
      ({x, y} : ZFSet.{u}) ∈ constructibleClass.{u} := fun _ ⟨α, hx⟩ _ ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  have hUn : ∀ x ∈ constructibleClass.{u}, ZFSet.sUnion x ∈ constructibleClass.{u} :=
    fun _ ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  have hWO : IsStrictWellOrder (lStage δ) R := (lOrder_props δ).1
  have haSub : a ⊆ lStage δ := fun z hz => isTransitive_lStage δ _ haδ hz
  have hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) := by
    refine ⟨fun x => ?_⟩
    have hAcc := hWO.2.2.2.2.apply ⟨x.val, haSub x.prop⟩
    suffices ∀ (w : { z : ZFSet.{u} // z ∈ lStage δ }),
        Acc (fun u v : { z : ZFSet.{u} // z ∈ lStage δ } => ZFSet.pair u.val v.val ∈ R) w →
        ∀ (hw : w.val ∈ a),
          Acc (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) ⟨w.val, hw⟩ from
      this ⟨x.val, haSub x.prop⟩ hAcc x.prop
    intro w hacc; induction hacc with
    | intro w _ ih => intro hw; exact ⟨_, fun y hy => ih ⟨y.val, haSub y.prop⟩ hy y.prop⟩
  have hCollFormula : ∃ ψ : ZFFormula, ∀ x ∈ constructibleClass.{u}, ∀ p ∈ constructibleClass.{u},
      Realize constructibleClass.{u} ψ (envCons x (envCons p (envOfList [a, R]))) ↔
        (PartialIso a R p ∧ x ∈ dom p) := by
    have hP : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        PartialIso (ρ 2) (ρ 3) (ρ 1) ∧ ∃ v ∈ ran (ρ 1), ZFSet.pair (ρ 0) v ∈ ρ 1) :=
      (pureDelta0_partialIso 2 3 1).and (PureDelta0.bex_ran 1 (PureDelta0.pair_mem 1 0 2))
    obtain ⟨ψ, hψ⟩ := hP.toPureFormula
    refine ⟨ψ, fun x hxL p hpL => ?_⟩
    have hρL : ∀ i, envCons x (envCons p (envOfList [a, R])) i ∈ constructibleClass.{u} :=
      fun i => by
        rcases i with _ | _ | _ | _ | i <;> [exact hxL; exact hpL; exact haL; exact hRL; exact h0L]
    rw [hψ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL]
    simp only [envCons_zero, envCons_succ, envOfList, List.getD, List.getElem?_cons_zero,
      List.getElem?_cons_succ, Option.getD_some, mem_dom]
    exact and_congr_right fun _ =>
      ⟨fun ⟨v, _, hxv⟩ => ⟨v, hxv⟩, fun ⟨v, hxv⟩ => ⟨v, mem_ran.mpr ⟨x, hxv⟩, hxv⟩⟩
  obtain ⟨ψPI, hψPI⟩ := hCollFormula
  have hExAt : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      ∃ p ∈ constructibleClass.{u}, PartialIso a R p ∧ w.val ∈ dom p := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } =>
        ∃ p ∈ constructibleClass.{u}, PartialIso a R p ∧ w.val ∈ dom p)
      hWf w fun w ih => by
        obtain ⟨φLt, hφLt⟩ := (PureDelta0.pair_mem.{u} 0 1 2).toPureFormula
        obtain ⟨predW, hpredWL, hpredW⟩ := separation_constructibleClass φLt (envOfList [w.val, R])
          (fun i => by rcases i with _ | _ | i <;>
            [exact isTransitiveClass_constructibleClass haL w.prop; exact hRL; exact h0L]) haL
        have hpredIff : ∀ y, y ∈ predW ↔ y ∈ a ∧ ZFSet.pair y w.val ∈ R := fun y => by
          rw [hpredW y]
          refine and_congr_right fun hya => ?_
          have hρL : ∀ i, envCons y (envOfList [w.val, R]) i ∈ constructibleClass.{u} :=
            fun i => by rcases i with _ | _ | _ | i <;>
              [exact isTransitiveClass_constructibleClass haL hya;
               exact isTransitiveClass_constructibleClass haL w.prop; exact hRL; exact h0L]
          simpa [envOfList] using hφLt constructibleClass.{u} isTransitiveClass_constructibleClass
            (envCons y (envOfList [w.val, R])) hρL
        obtain ⟨B, hBL, hB⟩ := collection_constructibleClass ψPI (envOfList [a, R]) fun y hy => by
          obtain ⟨hya, hyw⟩ := (hpredIff y).mp hy
          obtain ⟨p, hpL, hpI, hyp⟩ := ih ⟨y, hya⟩ hyw
          exact ⟨p, hpL, (hψPI y (isTransitiveClass_constructibleClass haL hya) p hpL).mpr
            ⟨hpI, hyp⟩⟩
        obtain ⟨U, hUL, hUI, hUsub⟩ := partialIso_sUnion_in_L haL hRL hBL hWf
        have hPredSub : ∀ y ∈ a, ZFSet.pair y w.val ∈ R → y ∈ dom U := fun y hya hyw => by
          obtain ⟨p, hpB, hRp⟩ := hB y ((hpredIff y).mpr ⟨hya, hyw⟩)
          have hpL := isTransitiveClass_constructibleClass hBL hpB
          obtain ⟨hpI, hyp⟩ := (hψPI y (isTransitiveClass_constructibleClass haL hya) p hpL).mp hRp
          obtain ⟨v, hyv⟩ := mem_dom.mp hyp
          exact mem_dom.mpr ⟨v, hUsub p hpB hpI hyv⟩
        by_cases hwU : w.val ∈ dom U
        · exact ⟨U, hUL, hUI, hwU⟩
        · have hRanL : ran U ∈ constructibleClass.{u} := by
            obtain ⟨γ, hUγ⟩ := hUL
            have hSub : ran U ⊆ lStage γ := fun z hz => by
              obtain ⟨y, hyz⟩ := mem_ran.mp hz
              have hpair := isTransitive_lStage γ _ hUγ hyz
              exact isTransitive_lStage γ _
                (isTransitive_lStage γ _ hpair
                  (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
                (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
            have hEq : ran U = ZFSet.sep (fun z => z ∈ ran U) (lStage γ) := by
              ext z; rw [ZFSet.mem_sep]; exact ⟨fun h => ⟨hSub h, h⟩, And.right⟩
            rw [hEq]
            exact ⟨Order.succ γ, sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.mem_ran 0 1) [U]
              (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hUγ)⟩
          obtain ⟨φξ, hφξ⟩ := (PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 0 1 3)).toPureFormula
          obtain ⟨ξ, hξL, hξ⟩ := separation_constructibleClass φξ (envOfList [predW, U])
            (fun i => by rcases i with _ | _ | i <;> [exact hpredWL; exact hUL; exact h0L]) hRanL
          have hξIff : ∀ z, z ∈ ξ ↔ ∃ y ∈ a, ZFSet.pair y w.val ∈ R ∧ ZFSet.pair y z ∈ U := by
            intro z; rw [hξ z]
            constructor
            · rintro ⟨hzR, hΦ⟩
              have hρL : ∀ i, envCons z (envOfList [predW, U]) i ∈ constructibleClass.{u} :=
                fun i => by rcases i with _ | _ | _ | i <;>
                  [exact isTransitiveClass_constructibleClass hRanL hzR;
                   exact hpredWL; exact hUL; exact h0L]
              rw [hφξ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL] at hΦ
              obtain ⟨y, hyp, hyz⟩ := hΦ
              simp only [envCons_zero, envCons_succ, envOfList, List.getD,
                List.getElem?_cons_zero, List.getElem?_cons_succ, Option.getD_some] at hyp hyz
              obtain ⟨hya, hyw⟩ := (hpredIff y).mp hyp
              exact ⟨y, hya, hyw, hyz⟩
            · rintro ⟨y, hya, hyw, hyz⟩
              have hzR : z ∈ ran U := mem_ran.mpr ⟨y, hyz⟩
              refine ⟨hzR, ?_⟩
              have hρL : ∀ i, envCons z (envOfList [predW, U]) i ∈ constructibleClass.{u} :=
                fun i => by rcases i with _ | _ | _ | i <;>
                  [exact isTransitiveClass_constructibleClass hRanL hzR;
                   exact hpredWL; exact hUL; exact h0L]
              rw [hφξ constructibleClass.{u} isTransitiveClass_constructibleClass _ hρL]
              exact ⟨y, by simpa [envOfList] using (hpredIff y).mpr ⟨hya, hyw⟩,
                by simpa only [envOfList_cons, envCons_succ, envCons_zero] using hyz⟩
          let pNew := insert (ZFSet.pair w.val ξ) U
          have hpNewL : pNew ∈ constructibleClass.{u} :=
            insert_mem_of_closed hUp hUn
              (pair_mem_of_closed hUp (isTransitiveClass_constructibleClass haL w.prop) hξL) hUL
          refine ⟨pNew, hpNewL, ⟨⟨fun q hq => ?_, fun x v₁ v₂ h1 h2 => ?_⟩,
            fun x hx => ?_, fun x hx y hya hyx => ?_, fun x hx v _ hxv => ⟨?_, ?_⟩⟩,
            mem_dom.mpr ⟨ξ, ZFSet.mem_insert _ _⟩⟩
          · rcases ZFSet.mem_insert_iff.mp hq with rfl | hqU
            · exact ⟨w.val, ξ, rfl⟩
            · exact hUI.1.1 q hqU
          · rcases ZFSet.mem_insert_iff.mp h1 with h1' | h1U <;>
              rcases ZFSet.mem_insert_iff.mp h2 with h2' | h2U
            · exact (ZFSet.pair_inj.mp h1').2.trans (ZFSet.pair_inj.mp h2').2.symm
            · exact (hwU ((ZFSet.pair_inj.mp h1').1 ▸ mem_dom.mpr ⟨v₂, h2U⟩)).elim
            · exact (hwU ((ZFSet.pair_inj.mp h2').1 ▸ mem_dom.mpr ⟨v₁, h1U⟩)).elim
            · exact hUI.1.2 x v₁ v₂ h1U h2U
          · obtain ⟨v, hxv⟩ := mem_dom.mp hx
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · exact (ZFSet.pair_inj.mp hp).1 ▸ w.prop
            · exact hUI.2.1 x (mem_dom.mpr ⟨v, hxvU⟩)
          · obtain ⟨v, hxv⟩ := mem_dom.mp hx
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨z, hyz⟩ := mem_dom.mp (hPredSub y hya hyx)
              exact mem_dom.mpr ⟨z, ZFSet.mem_insert_of_mem _ hyz⟩
            · obtain ⟨z, hyz⟩ := mem_dom.mp (hUI.2.2.1 x (mem_dom.mpr ⟨v, hxvU⟩) y hya hyx)
              exact mem_dom.mpr ⟨z, ZFSet.mem_insert_of_mem _ hyz⟩
          · intro z hzv
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              obtain ⟨y, hya, hyw, hyz⟩ := (hξIff z).mp hzv
              exact ⟨y, hya, hyw, ZFSet.mem_insert_of_mem _ hyz⟩
            · obtain ⟨y, hya, hyx, hyz⟩ :=
                (hUI.2.2.2 x (mem_dom.mpr ⟨v, hxvU⟩) v (mem_ran.mpr ⟨x, hxvU⟩) hxvU).1 z hzv
              exact ⟨y, hya, hyx, ZFSet.mem_insert_of_mem _ hyz⟩
          · intro y hya hyx z _ hyz
            rcases ZFSet.mem_insert_iff.mp hxv with hp | hxvU
            · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
              rcases ZFSet.mem_insert_iff.mp hyz with hyw | hyzU
              · exact (hWO.2.1 w.val (haSub w.prop) ((ZFSet.pair_inj.mp hyw).1 ▸ hyx)).elim
              · exact (hξIff z).mpr ⟨y, hya, hyx, hyzU⟩
            · rcases ZFSet.mem_insert_iff.mp hyz with hyw | hyzU
              · exfalso
                obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hyw
                exact hwU (hUI.2.2.1 x (mem_dom.mpr ⟨v, hxvU⟩) w.val hya hyx)
              · exact (hUI.2.2.2 x (mem_dom.mpr ⟨v, hxvU⟩) v (mem_ran.mpr ⟨x, hxvU⟩) hxvU).2
                  y hya hyx z (mem_ran.mpr ⟨y, hyzU⟩) hyzU
  obtain ⟨Ball, hBallL, hBall⟩ :=
    collection_constructibleClass ψPI (envOfList [a, R]) fun x hx => by
    obtain ⟨p, hpL, hpI, hxp⟩ := hExAt ⟨x, hx⟩
    exact ⟨p, hpL, (hψPI x (isTransitiveClass_constructibleClass haL hx) p hpL).mpr ⟨hpI, hxp⟩⟩
  obtain ⟨g, hgL, hgI, hgSub⟩ := partialIso_sUnion_in_L haL hRL hBallL hWf
  refine ⟨g, hgL, hgI, fun x hx => ?_⟩
  obtain ⟨p, hpB, hRp⟩ := hBall x hx
  have hpL := isTransitiveClass_constructibleClass hBallL hpB
  obtain ⟨hpI, hxp⟩ := (hψPI x (isTransitiveClass_constructibleClass haL hx) p hpL).mp hRp
  obtain ⟨v, hxv⟩ := mem_dom.mp hxp
  exact mem_dom.mpr ⟨v, hgSub p hpB hpI hxv⟩

/-- Axiom of Choice inside `constructibleClass`. -/
private theorem choice_constructibleClass {a : ZFSet.{u}} (ha : a ∈ constructibleClass.{u}) :
    ∃ α ∈ constructibleClass.{u}, ZFSet.IsOrdinal α ∧ ∃ f ∈ constructibleClass.{u},
      ZFSet.IsFunc α a f ∧ ∀ y ∈ a, ∃ ξ ∈ α, ZFSet.pair ξ y ∈ f := by
  obtain ⟨δ, haδ⟩ := ha
  let R := lOrder δ
  have hWO : IsStrictWellOrder (lStage δ) R := (lOrder_props δ).1
  have haSub : a ⊆ lStage δ := fun z hz => isTransitive_lStage δ _ haδ hz
  obtain ⟨g, hgL, hgI, hdomG⟩ := exists_global_partialIso_in_L haδ
  have hMono : ∀ x ∈ a, ∀ y ∈ a, ZFSet.pair y x ∈ R →
      ∀ u v, ZFSet.pair y u ∈ g → ZFSet.pair x v ∈ g → u ∈ v := fun x hx y hya hyx u v hyu hxv =>
    (hgI.2.2.2 x (hdomG x hx) v (mem_ran.mpr ⟨x, hxv⟩) hxv).2 y hya hyx u
      (mem_ran.mpr ⟨y, hyu⟩) hyu
  have hWf : WellFounded (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) := by
    refine ⟨fun x => ?_⟩
    have hAcc := hWO.2.2.2.2.apply ⟨x.val, haSub x.prop⟩
    suffices ∀ (w : { z : ZFSet.{u} // z ∈ lStage δ }),
        Acc (fun u v : { z : ZFSet.{u} // z ∈ lStage δ } => ZFSet.pair u.val v.val ∈ R) w →
        ∀ (hw : w.val ∈ a),
          Acc (fun y x : { z : ZFSet.{u} // z ∈ a } => ZFSet.pair y.val x.val ∈ R) ⟨w.val, hw⟩ from
      this ⟨x.val, haSub x.prop⟩ hAcc x.prop
    intro w hacc; induction hacc with
    | intro w _ ih => intro hw; exact ⟨_, fun y hy => ih ⟨y.val, haSub y.prop⟩ hy y.prop⟩
  have hValOrd : ∀ (w : { z : ZFSet.{u} // z ∈ a }),
      ∀ v, ZFSet.pair w.val v ∈ g → ZFSet.IsOrdinal v := fun w =>
    WellFounded.induction
      (C := fun w : { z : ZFSet.{u} // z ∈ a } => ∀ v, ZFSet.pair w.val v ∈ g → ZFSet.IsOrdinal v)
      hWf w fun w ih v hwv => by
        have hI := hgI.2.2.2 w.val (hdomG w.val w.prop) v (mem_ran.mpr ⟨w.val, hwv⟩) hwv
        rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
        refine ⟨fun u hu z hzu => ?_, fun u hu => ?_⟩
        · obtain ⟨y, hya, hyw, hyu⟩ := hI.1 u hu
          have hIy := hgI.2.2.2 y (hdomG y hya) u (mem_ran.mpr ⟨y, hyu⟩) hyu
          obtain ⟨y', hy'a, hy'y, hy'z⟩ := hIy.1 z hzu
          exact hI.2 y' hy'a
            (hWO.2.2.1 y' (haSub hy'a) y (haSub hya) w.val (haSub w.prop) hy'y hyw) z
            (mem_ran.mpr ⟨y', hy'z⟩) hy'z
        · obtain ⟨y, hya, hyw, hyu⟩ := hI.1 u hu
          exact ih ⟨y, hya⟩ hyw u hyu
  let α := ran g
  have hαL : α ∈ constructibleClass.{u} := by
    obtain ⟨γ, hgγ⟩ := hgL
    have hSub : α ⊆ lStage γ := fun z hz => by
      obtain ⟨y, hyz⟩ := mem_ran.mp hz
      have hpair := isTransitive_lStage γ _ hgγ hyz
      exact isTransitive_lStage γ _
        (isTransitive_lStage γ _ hpair (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl)))
        (ZFSet.mem_insert_of_mem _ (ZFSet.mem_singleton.mpr rfl))
    have hEq : α = ZFSet.sep (fun z => z ∈ ran g) (lStage γ) := by
      ext z; rw [ZFSet.mem_sep]; exact ⟨fun h => ⟨hSub h, h⟩, And.right⟩
    rw [hEq]
    exact ⟨Order.succ γ, sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.mem_ran 0 1) [g]
      (by simpa only [List.mem_cons, List.not_mem_nil, or_false, forall_eq] using hgγ)⟩
  have hαOrd : ZFSet.IsOrdinal α := by
    rw [ZFSet.isOrdinal_iff_forall_mem_isOrdinal]
    refine ⟨fun u hu z hzu => ?_, fun u hu => ?_⟩
    · obtain ⟨x, hxu⟩ := mem_ran.mp hu
      have hxa := hgI.2.1 x (mem_dom.mpr ⟨u, hxu⟩)
      obtain ⟨y, _, _, hyz⟩ := (hgI.2.2.2 x (hdomG x hxa) u hu hxu).1 z hzu
      exact mem_ran.mpr ⟨y, hyz⟩
    · obtain ⟨x, hxu⟩ := mem_ran.mp hu
      have hxa := hgI.2.1 x (mem_dom.mpr ⟨u, hxu⟩)
      exact hValOrd ⟨x, hxa⟩ u hxu
  obtain ⟨γ₁, hαγ₁⟩ := hαL
  obtain ⟨γ₂, hgγ₂⟩ := hgL
  let γ := max (max δ γ₁) γ₂
  let f := ZFSet.sep (fun q => ∃ ξ y, q = ZFSet.pair ξ y ∧ ZFSet.pair y ξ ∈ g)
    (lStage (ordAddNat γ 2))
  have hfL : f ∈ constructibleClass.{u} :=
    ⟨ordAddNat γ 3, sep_mem_lStage_succ_of_pureDelta0
      (PureDelta0.bex_pair 0 (PureDelta0.pair_mem 0 1 3)) [g]
      (by intro p hp; simp only [List.mem_cons, List.not_mem_nil, or_false] at hp
          exact hp ▸ lStage_mono
            (le_trans (le_max_right _ _) (ordAddNat_le_of_le (by omega : 0 ≤ 2))) hgγ₂)⟩
  have hfIff : ∀ q, q ∈ f ↔ ∃ ξ y, q = ZFSet.pair ξ y ∧ ZFSet.pair y ξ ∈ g := fun q => by
    simp only [f, ZFSet.mem_sep]
    refine ⟨And.right, fun h => ⟨?_, h⟩⟩
    obtain ⟨ξ, y, rfl, hyξ⟩ := h
    exact pair_mem_lStage_add_two
      (isTransitive_lStage γ _
        (lStage_mono (le_trans (le_max_right δ γ₁) (le_max_left _ _)) hαγ₁)
        (mem_ran.mpr ⟨y, hyξ⟩))
      (isTransitive_lStage γ _
        (lStage_mono (le_trans (le_max_left δ γ₁) (le_max_left _ _)) haδ)
        (hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)))
  refine ⟨α, ⟨γ₁, hαγ₁⟩, hαOrd, f, hfL, ⟨fun q hq => ?_, fun ξ hξ => ?_⟩, fun y hya => ?_⟩
  · obtain ⟨ξ, y, rfl, hyξ⟩ := (hfIff q).mp hq
    exact ZFSet.pair_mem_prod.mpr ⟨mem_ran.mpr ⟨y, hyξ⟩, hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)⟩
  · obtain ⟨y, hyξ⟩ := mem_ran.mp hξ
    have hya := hgI.2.1 y (mem_dom.mpr ⟨ξ, hyξ⟩)
    refine ⟨y, (hfIff _).mpr ⟨ξ, y, rfl, hyξ⟩, fun y' hy' => ?_⟩
    obtain ⟨ξ', y'', hp, hy''ξ'⟩ := (hfIff _).mp hy'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    have hy'a := hgI.2.1 y' (mem_dom.mpr ⟨ξ, hy''ξ'⟩)
    rcases hWO.2.2.2.1 y' (haSub hy'a) y (haSub hya) with hlt | rfl | hgt
    · exact (ZFSet.mem_irrefl ξ (hMono y hya y' hy'a hlt ξ ξ hy''ξ' hyξ)).elim
    · rfl
    · exact (ZFSet.mem_irrefl ξ (hMono y' hy'a y hya hgt ξ ξ hyξ hy''ξ')).elim
  · obtain ⟨ξ, hyξ⟩ := mem_dom.mp (hdomG y hya)
    exact ⟨ξ, mem_ran.mpr ⟨y, hyξ⟩, (hfIff _).mpr ⟨ξ, y, rfl, hyξ⟩⟩

/-- Gödel's constructible universe `constructibleClass` is a `TransitiveModel` of ZFC. -/
instance instTransitiveModelConstructibleClass : TransitiveModel constructibleClass.{u} where
  trans := isTransitiveClass_constructibleClass
  nonempty :=
    ⟨∅, ⟨1, by simpa [Order.succ_eq_add_one] using empty_mem_lStage_succ (0 : Ordinal.{u})⟩⟩
  upair_mem := fun _ _ ⟨α, hx⟩ ⟨β, hy⟩ =>
    ⟨Order.succ (max α β), upair_mem_lStage_succ
      (lStage_mono (le_max_left _ _) hx) (lStage_mono (le_max_right _ _) hy)⟩
  sUnion_mem := fun _ ⟨α, hx⟩ => ⟨Order.succ α, sUnion_mem_lStage_succ hx⟩
  omega_mem := ⟨Order.succ Ordinal.omega0, omega_mem_lStage_omega_succ⟩
  powerset := fun x ⟨α, hxα⟩ => by
    classical
    let p := ZFSet.sep (fun y => y ∈ constructibleClass.{u}) x.powerset
    have : Small.{u} { y : ZFSet.{u} // y ∈ p } := small_zfSet_mem p
    let γ : Ordinal.{u} :=
      max α (ordSup (fun y : { y : ZFSet.{u} // y ∈ p } => (ZFSet.mem_sep.mp y.prop).2.choose))
    have hpSub : p ⊆ lStage γ := fun y hy =>
      lStage_mono (le_trans (le_of_lt (lt_ordSup _ ⟨y, hy⟩)) (le_max_right α _))
        (ZFSet.mem_sep.mp hy).2.choose_spec
    have hpEq : p = ZFSet.sep (fun y => y ⊆ x) (lStage γ) := by
      ext y; simp only [p, ZFSet.mem_sep, ZFSet.mem_powerset]
      exact ⟨fun ⟨hyx, hyL⟩ => ⟨hpSub (ZFSet.mem_sep.mpr ⟨ZFSet.mem_powerset.mpr hyx, hyL⟩), hyx⟩,
        fun ⟨hyγ, hyx⟩ => ⟨hyx, ⟨γ, hyγ⟩⟩⟩
    refine ⟨p, ⟨Order.succ γ, ?_⟩, fun y => ?_⟩
    · rw [hpEq]
      exact sep_mem_lStage_succ_of_pureDelta0 (PureDelta0.subset 0 1) [x]
        (by intro z hz; simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
            exact hz ▸ lStage_mono (le_max_left α _) hxα)
    · simp only [p, ZFSet.mem_sep, ZFSet.mem_powerset, and_comm]
  separation := fun φ ρ hρ _ ha => separation_constructibleClass φ ρ hρ ha
  collection := fun φ ρ _ _ _ hEx => collection_constructibleClass φ ρ hEx
  choice := fun _ ha => choice_constructibleClass ha

end TopologyByExample.Forcing
