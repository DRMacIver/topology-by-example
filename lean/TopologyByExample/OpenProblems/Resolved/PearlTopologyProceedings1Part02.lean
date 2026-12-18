/-
Copyright (c) 2026 Evgenii Pavlov, David R. MacIver, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman
-/
module

public import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Logic.Equiv.Nat
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.Topology.Compactness.Lindelof
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.PiNat
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.Theorems.Consolidated.GeneralLayer034
public import TopologyByExample.Theorems.TinyBundle031

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.PearlTopologyProceedings1Part02`

Consolidated from 13 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp0536.lean
section _Consolidated_001

/-!
# TBE-OP-0536: A countable box product of compact LOTS that is not paracompact

This file disproves `PearlTopologyProceedings1.PearlD15BoxProductCountableCompactLotsParacompact`
(Scott Williams's question, Pearl 2003 Contributed Problems D15, p. 22) in ZFC, giving a
self-contained formalization confirming Kenneth Kunen's theorem (*Box products of ordered
spaces*, Topology and its Applications 20(3) (1985), 245–250).

## Proof overview

Let `Ω := TopologyByExample.OmegaOne` (the first uncountable ordinal `ω₁` in `Type 0`) and let
`L := (Ω → Bool) × Bool` with the lexicographic linear order and its order topology.
1. `L` is a complete linear order (suprema on `Ω → Bool` are constructed by well-founded
   recursion on `Ω`), hence `CompactSpace L` and `IsLots L`.
2. Let `P := ℕ → L` carry the countable box product topology `boxTopology (fun _ => L)`.
   Since `L` is Hausdorff, `P` is Hausdorff, so `ParacompactSpace P` implies `NormalSpace P`.
3. Since `ℵ₁ ≤ 𝔠 = #(ℕ → Bool)`, choose an injection `χ : Ω → (ℕ → Bool)` with `χ α 0 = false`
   and `χ α 1 = true` for all `α : Ω`. Define `x^{(n)} α := xor (x α) (χ α n)` and
   `Φ x n := ⟨x^{(n)}, true⟩`. Then `D := range Φ` is closed and discrete in `P`.
4. Let `E₁ := {x | ∃ n, ∀ α, x^{(n)} α = true}` (countable), and let `A, B ⊆ (Ω → Bool) \ E₁`
   be the disjoint sets of functions equal to `true` (resp. `false`) on a club in `Ω`. Then
   `Φ '' A` and `Φ '' B` are disjoint closed subsets of `P`. Any disjoint open separation
   assigns `γ : Ω` to each `x ∈ A` and `y ∈ B` such that `x` and `y` disagree below
   `max γ_x γ_y`, which is refuted by an `ω₁`-Baire club lemma on countable-support cylinders.

## Main result

* `disproved`: `¬ PearlD15BoxProductCountableCompactLotsParacompact`.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0536

open Cardinal Filter Set Topology TopologicalSpace
open TopologyByExample
open TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-! ### Part 1: The compact LOTS `LexL = (2^{ω₁} × 2)_{lex}` in `Type 0` -/

/-- Well-foundedness of `<` on `OmegaOne`. -/
private lemma wfOmega : WellFounded ((· < ·) : OmegaOne → OmegaOne → Prop) :=
  wellFounded_lt

/-- Functions `OmegaOne → Bool` ordered lexicographically. -/
private abbrev Seq : Type := OmegaOne → Bool

/-- Strict lexicographic order on `OmegaOne → Bool`. -/
private def seqLt (x y : Seq) : Prop :=
  ∃ α : OmegaOne, (∀ β < α, x β = y β) ∧ x α = false ∧ y α = true

/-- Non-strict lexicographic order on `OmegaOne → Bool`. -/
private def seqLe (x y : Seq) : Prop := x = y ∨ seqLt x y

private lemma seqLt_irrefl (x : Seq) : ¬ seqLt x x := by
  rintro ⟨α, _, hf, ht⟩
  exact Bool.false_ne_true (hf.symm.trans ht)

private lemma seqLt_trans {x y z : Seq} (hxy : seqLt x y) (hyz : seqLt y z) : seqLt x z := by
  rcases hxy with ⟨α, hα, hxα, hyα⟩
  rcases hyz with ⟨β, hβ, hyβ, hzβ⟩
  rcases lt_trichotomy α β with h | rfl | h
  · exact ⟨α, fun γ hγ => (hα γ hγ).trans (hβ γ (hγ.trans h)), hxα, (hβ α h) ▸ hyα⟩
  · exact absurd (hyβ.symm.trans hyα) Bool.false_ne_true
  · exact ⟨β, fun γ hγ => (hα γ (hγ.trans h)).trans (hβ γ hγ), (hα β h).trans hyβ, hzβ⟩

private lemma seqLt_trichotomy (x y : Seq) : seqLt x y ∨ x = y ∨ seqLt y x := by
  by_cases hxy : x = y
  · exact Or.inr (Or.inl hxy)
  · have hne : ∃ α : OmegaOne, x α ≠ y α := by
      by_contra hall
      push Not at hall
      exact hxy (funext hall)
    let wf := wfOmega
    let S : Set OmegaOne := {γ | x γ ≠ y γ}
    let α := wf.min S hne
    have hαne : x α ≠ y α := wf.min_mem S hne
    have hmin : ∀ β < α, x β = y β := by
      intro β hβ
      by_contra hne'
      exact wf.not_lt_min S hne' hβ
    cases hx : x α <;> cases hy : y α
    · exact absurd (hx.trans hy.symm) hαne
    · exact Or.inl ⟨α, hmin, hx, hy⟩
    · exact Or.inr (Or.inr ⟨α, fun β hβ => (hmin β hβ).symm, hy, hx⟩)
    · exact absurd (hx.trans hy.symm) hαne

private lemma seqLe_antisymm {x y : Seq} (h1 : seqLe x y) (h2 : seqLe y x) : x = y := by
  rcases h1 with rfl | hxy
  · rfl
  · rcases h2 with rfl | hyx
    · rfl
    · exact absurd (seqLt_trans hxy hyx) (seqLt_irrefl x)

private lemma seqLe_trans {x y z : Seq} (h1 : seqLe x y) (h2 : seqLe y z) : seqLe x z := by
  rcases h1 with rfl | hxy
  · exact h2
  · rcases h2 with rfl | hyz
    · exact Or.inr hxy
    · exact Or.inr (seqLt_trans hxy hyz)

private lemma seqLt_of_seqLe_of_seqLt {x y z : Seq} (h1 : seqLe x y) (h2 : seqLt y z) :
    seqLt x z := by
  rcases h1 with rfl | hxy
  · exact h2
  · exact seqLt_trans hxy h2

private lemma seqLt_of_seqLt_of_seqLe {x y z : Seq} (h1 : seqLt x y) (h2 : seqLe y z) :
    seqLt x z := by
  rcases h2 with rfl | hyz
  · exact h1
  · exact seqLt_trans h1 hyz

open Classical in
/-- Lexicographic supremum on `Seq = OmegaOne → Bool` by well-founded recursion on `OmegaOne`. -/
private def supSeq (S : Set Seq) : Seq :=
  wfOmega.fix fun α rec =>
    decide (∃ x ∈ S, (∀ β (hβ : β < α), x β = rec β hβ) ∧ x α = true)

open Classical in
private lemma supSeq_eq (S : Set Seq) (α : OmegaOne) :
    supSeq S α = decide (∃ x ∈ S, (∀ β < α, x β = supSeq S β) ∧ x α = true) :=
  WellFounded.fix_eq _ _ α

open Classical in
private lemma le_supSeq {S : Set Seq} {x : Seq} (hx : x ∈ S) : seqLe x (supSeq S) := by
  rcases seqLt_trichotomy x (supSeq S) with hlt | heq | hgt
  · exact Or.inr hlt
  · exact Or.inl heq
  · rcases hgt with ⟨α, hα, hsupf, hxt⟩
    have hsupt : supSeq S α = true := by
      rw [supSeq_eq]
      exact decide_eq_true ⟨x, hx, fun β hβ => (hα β hβ).symm, hxt⟩
    exact absurd (hsupf.symm.trans hsupt) Bool.false_ne_true

open Classical in
private lemma supSeq_le {S : Set Seq} {z : Seq} (hz : ∀ x ∈ S, seqLe x z) : seqLe (supSeq S) z := by
  rcases seqLt_trichotomy (supSeq S) z with hlt | heq | hgt
  · exact Or.inr hlt
  · exact Or.inl heq
  · rcases hgt with ⟨α, hα, hzf, hsupt⟩
    rw [supSeq_eq] at hsupt
    rcases of_decide_eq_true hsupt with ⟨x, hxS, hxpre, hxt⟩
    have hzx : seqLt z x := ⟨α, fun β hβ => (hα β hβ).trans (hxpre β hβ).symm, hzf, hxt⟩
    exact absurd (seqLt_of_seqLt_of_seqLe hzx (hz x hxS)) (seqLt_irrefl z)

/-- The compact LOTS `2^{ω₁ + 1}_{lex} = (OmegaOne → Bool) × Bool` in `Type 0`. -/
@[ext]
private structure LexL : Type where
  seq : Seq
  bit : Bool

private def lexLLt (a b : LexL) : Prop :=
  seqLt a.seq b.seq ∨ (a.seq = b.seq ∧ a.bit = false ∧ b.bit = true)

private def lexLLe (a b : LexL) : Prop := a = b ∨ lexLLt a b

private lemma lexLLt_irrefl (a : LexL) : ¬ lexLLt a a := by
  rintro (h | ⟨_, hf, ht⟩)
  · exact seqLt_irrefl _ h
  · exact Bool.false_ne_true (hf.symm.trans ht)

private lemma lexLLt_trans {a b c : LexL} (hab : lexLLt a b) (hbc : lexLLt b c) : lexLLt a c := by
  rcases hab with h1 | ⟨hseq1, hbf, hbt⟩
  · rcases hbc with h2 | ⟨hseq2, _, _⟩
    · exact Or.inl (seqLt_trans h1 h2)
    · exact Or.inl (hseq2 ▸ h1)
  · rcases hbc with h2 | ⟨hseq2, hbf2, hbt2⟩
    · exact Or.inl (hseq1.symm ▸ h2)
    · exact absurd (hbf2.symm.trans hbt) Bool.false_ne_true

private lemma lexLLt_trichotomy (a b : LexL) : lexLLt a b ∨ a = b ∨ lexLLt b a := by
  rcases seqLt_trichotomy a.seq b.seq with hlt | hseq | hgt
  · exact Or.inl (Or.inl hlt)
  · cases ha : a.bit <;> cases hb : b.bit
    · exact Or.inr (Or.inl (LexL.ext hseq (ha.trans hb.symm)))
    · exact Or.inl (Or.inr ⟨hseq, ha, hb⟩)
    · exact Or.inr (Or.inr (Or.inr ⟨hseq.symm, hb, ha⟩))
    · exact Or.inr (Or.inl (LexL.ext hseq (ha.trans hb.symm)))
  · exact Or.inr (Or.inr (Or.inl hgt))

@[instance_reducible]
private def lexLLinearOrder : LinearOrder LexL where
  le := lexLLe
  lt := lexLLt
  le_refl a := Or.inl rfl
  le_trans a b c hab hbc := by
    rcases hab with rfl | h1
    · exact hbc
    · rcases hbc with rfl | h2
      · exact Or.inr h1
      · exact Or.inr (lexLLt_trans h1 h2)
  lt_iff_le_not_ge a b := by
    constructor
    · intro h
      refine ⟨Or.inr h, ?_⟩
      rintro (rfl | hba)
      · exact lexLLt_irrefl _ h
      · exact lexLLt_irrefl _ (lexLLt_trans h hba)
    · rintro ⟨rfl | h, hnot⟩
      · exact absurd (Or.inl rfl) hnot
      · exact h
  le_antisymm a b hab hba := by
    rcases hab with rfl | h1
    · rfl
    · rcases hba with rfl | h2
      · rfl
      · exact absurd (lexLLt_trans h1 h2) (lexLLt_irrefl _)
  le_total a b := by
    rcases lexLLt_trichotomy a b with h | rfl | h
    · exact Or.inl (Or.inr h)
    · exact Or.inl (Or.inl rfl)
    · exact Or.inr (Or.inr h)
  toDecidableLE := Classical.decRel _

open Classical in
private def lexLSup (S : Set LexL) : LexL :=
  let y := supSeq (LexL.seq '' S)
  ⟨y, decide (⟨y, true⟩ ∈ S)⟩

open Classical in
private lemma le_lexLSup {S : Set LexL} {a : LexL} (ha : a ∈ S) : lexLLe a (lexLSup S) := by
  have hseq : seqLe a.seq (supSeq (LexL.seq '' S)) := le_supSeq ⟨a, ha, rfl⟩
  rcases hseq with heq | hlt
  · cases hb : a.bit
    · cases hsup : decide (⟨supSeq (LexL.seq '' S), true⟩ ∈ S)
      · exact Or.inl (LexL.ext heq (hb.trans hsup.symm))
      · exact Or.inr (Or.inr ⟨heq, hb, hsup⟩)
    · have hmem : ⟨supSeq (LexL.seq '' S), true⟩ ∈ S := by
        have haeq : a = ⟨supSeq (LexL.seq '' S), true⟩ := LexL.ext heq hb
        exact haeq ▸ ha
      have hsup : decide (⟨supSeq (LexL.seq '' S), true⟩ ∈ S) = true := decide_eq_true hmem
      exact Or.inl (LexL.ext heq (hb.trans hsup.symm))
  · exact Or.inr (Or.inl hlt)

open Classical in
private lemma lexLSup_le {S : Set LexL} {u : LexL} (hu : ∀ a ∈ S, lexLLe a u) :
    lexLLe (lexLSup S) u := by
  have hseq : seqLe (supSeq (LexL.seq '' S)) u.seq := by
    apply supSeq_le
    rintro _ ⟨a, ha, rfl⟩
    rcases hu a ha with rfl | (hlt | ⟨heq, _, _⟩)
    · exact Or.inl rfl
    · exact Or.inr hlt
    · exact Or.inl heq
  rcases hseq with heq | hlt
  · cases hsup : decide (⟨supSeq (LexL.seq '' S), true⟩ ∈ S)
    · cases hub : u.bit
      · exact Or.inl (LexL.ext heq (hsup.trans hub.symm))
      · exact Or.inr (Or.inr ⟨heq, hsup, hub⟩)
    · have hmem : ⟨supSeq (LexL.seq '' S), true⟩ ∈ S := of_decide_eq_true hsup
      have hle := hu _ hmem
      have hle' : lexLLe ⟨supSeq (LexL.seq '' S), true⟩ u := hle
      simpa only [lexLSup, hsup] using hle'
  · exact Or.inr (Or.inl hlt)

@[instance_reducible]
private def lexLCompleteLattice : CompleteLattice LexL :=
  @completeLatticeOfSup LexL lexLLinearOrder.toPartialOrder ⟨lexLSup⟩ fun _ =>
    ⟨fun _ ha => le_lexLSup ha, fun _ hu => lexLSup_le hu⟩

@[instance_reducible]
private def lexLConditionallyCompleteLinearOrder : ConditionallyCompleteLinearOrder LexL :=
  let _ : CompleteLattice LexL := lexLCompleteLattice
  { lexLCompleteLattice.toConditionallyCompleteLattice with
    toOrd := lexLLinearOrder.toOrd
    le_total := lexLLinearOrder.le_total
    toDecidableLE := lexLLinearOrder.toDecidableLE
    toDecidableEq := lexLLinearOrder.toDecidableEq
    toDecidableLT := lexLLinearOrder.toDecidableLT
    csSup_of_not_bddAbove := fun _ hs => absurd ⟨⊤, fun _ _ => le_top⟩ hs
    csInf_of_not_bddBelow := fun _ hs => absurd ⟨⊥, fun _ _ => bot_le⟩ hs
    compare_eq_compareOfLessAndEq := lexLLinearOrder.compare_eq_compareOfLessAndEq }

@[instance_reducible]
private def lexLTop : TopologicalSpace LexL :=
  @Preorder.topology LexL lexLLinearOrder.toPreorder

private lemma lexL_orderTopology : @OrderTopology LexL lexLTop lexLLinearOrder.toPreorder :=
  @OrderTopology.mk LexL lexLTop lexLLinearOrder.toPreorder rfl

private lemma lexL_isLots : @IsLots LexL lexLTop :=
  ⟨lexLLinearOrder, lexL_orderTopology⟩

private lemma lexL_compact : @CompactSpace LexL lexLTop := by
  let _ : ConditionallyCompleteLinearOrder LexL := lexLConditionallyCompleteLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  have _ : CompactIccSpace LexL := ConditionallyCompleteLinearOrder.toCompactIccSpace LexL
  refine ⟨?_⟩
  let botElem : LexL := ⟨fun _ => false, false⟩
  let topElem : LexL := ⟨fun _ => true, true⟩
  have hbot : ∀ a : LexL, botElem ≤ a := by
    intro a
    by_cases hseq : (fun _ => false) = a.seq
    · cases hb : a.bit
      · exact Or.inl (LexL.ext hseq hb.symm)
      · exact Or.inr (Or.inr ⟨hseq, rfl, hb⟩)
    · rcases seqLt_trichotomy (fun _ => false) a.seq with hlt | heq | hgt
      · exact Or.inr (Or.inl hlt)
      · exact absurd heq hseq
      · rcases hgt with ⟨α, _, _, hft⟩
        exact absurd hft Bool.false_ne_true
  have htop : ∀ a : LexL, a ≤ topElem := by
    intro a
    by_cases hseq : a.seq = (fun _ => true)
    · cases hb : a.bit
      · exact Or.inr (Or.inr ⟨hseq, hb, rfl⟩)
      · exact Or.inl (LexL.ext hseq hb)
    · rcases seqLt_trichotomy a.seq (fun _ => true) with hlt | heq | hgt
      · exact Or.inr (Or.inl hlt)
      · exact absurd heq hseq
      · rcases hgt with ⟨α, _, htf, _⟩
        exact absurd htf Bool.false_ne_true.symm
  have huniv : (Set.univ : Set LexL) = Set.Icc botElem topElem := by
    ext a
    exact ⟨fun _ => ⟨hbot a, htop a⟩, fun _ => trivial⟩
  rw [huniv]
  exact isCompact_Icc

private lemma lexL_t2 : @T2Space LexL lexLTop := by
  let _ : LinearOrder LexL := lexLLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  exact inferInstance

/-! ### Part 2: Box product `P = □_{n < ω} LexL` and basic open boxes -/

private abbrev BoxSpace : Type := ℕ → LexL

@[instance_reducible]
private def boxTop : TopologicalSpace BoxSpace :=
  @boxTopology ℕ (fun _ => LexL) (fun _ => lexLTop)

private lemma boxTop_t2 : @T2Space BoxSpace boxTop := by
  let _ : TopologicalSpace LexL := lexLTop
  have _ : T2Space LexL := lexL_t2
  let _ : TopologicalSpace BoxSpace := boxTop
  refine ⟨fun f g hfg => ?_⟩
  have hne : ∃ n : ℕ, f n ≠ g n := by
    by_contra hall
    push Not at hall
    exact hfg (funext hall)
  rcases hne with ⟨n₀, hn₀⟩
  obtain ⟨U₀, V₀, hU₀, hV₀, hfU, hgV, hdisj⟩ := t2_separation hn₀
  classical
  let U : ℕ → Set LexL := fun n => if n = n₀ then U₀ else univ
  let V : ℕ → Set LexL := fun n => if n = n₀ then V₀ else univ
  refine ⟨{h | ∀ n, h n ∈ U n}, {h | ∀ n, h n ∈ V n},
    GenerateOpen.basic _ ⟨U, fun n => by by_cases h : n = n₀ <;> simp [U, h, hU₀], rfl⟩,
    GenerateOpen.basic _ ⟨V, fun n => by by_cases h : n = n₀ <;> simp [V, h, hV₀], rfl⟩,
    fun n => by by_cases h : n = n₀ <;> simp [U, h, hfU],
    fun n => by by_cases h : n = n₀ <;> simp [V, h, hgV], ?_⟩
  rw [Set.disjoint_left]
  intro h hU hV
  have h1 : h n₀ ∈ U₀ := by simpa [U] using hU n₀
  have h2 : h n₀ ∈ V₀ := by simpa [V] using hV n₀
  exact Set.disjoint_left.1 hdisj h1 h2

private lemma exists_box_of_isOpen_boxTop {W : Set BoxSpace}
    (hW : @IsOpen BoxSpace boxTop W) {f : BoxSpace} (hf : f ∈ W) :
    ∃ U : ℕ → Set LexL, (∀ n, @IsOpen LexL lexLTop (U n)) ∧
      (∀ n, f n ∈ U n) ∧ {g : BoxSpace | ∀ n, g n ∈ U n} ⊆ W := by
  induction hW with
  | basic T hT =>
    rcases hT with ⟨U, hU, rfl⟩
    exact ⟨U, hU, hf, Subset.rfl⟩
  | univ =>
    exact ⟨fun _ => univ, fun _ => @isOpen_univ _ lexLTop, fun _ => trivial, subset_univ _⟩
  | inter T₁ T₂ _ _ ih₁ ih₂ =>
    rcases ih₁ hf.1 with ⟨U₁, hU₁, hf₁, hsub₁⟩
    rcases ih₂ hf.2 with ⟨U₂, hU₂, hf₂, hsub₂⟩
    exact ⟨fun n => U₁ n ∩ U₂ n, fun n => @IsOpen.inter _ lexLTop _ _ (hU₁ n) (hU₂ n),
      fun n => ⟨hf₁ n, hf₂ n⟩,
      fun g hg => ⟨hsub₁ fun n => (hg n).1, hsub₂ fun n => (hg n).2⟩⟩
  | sUnion 𝒮 _ ih =>
    rcases hf with ⟨T, hT, hfT⟩
    rcases ih T hT hfT with ⟨U, hU, hfU, hsub⟩
    exact ⟨U, hU, hfU, fun g hg => ⟨T, hT, hsub hg⟩⟩

/-! ### Part 3: XOR-twisted closed discrete set `D ⊆ BoxSpace` -/

/-- Injection `OmegaOne ↪ (ℕ → Bool)` with `χ α 0 = false` and `χ α 1 = true`. -/
private def chiEmb : OmegaOne ↪ (ℕ → Bool) := by
  have hle : #OmegaOne ≤ #(ℕ → Bool) := by
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    have h2 : #(ℕ → Bool) = 𝔠 := by
      simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const, lift_eq_id,
          id_eq, mk_eq_aleph0, two_power_aleph0]
    rw [h1, h2]
    exact Cardinal.aleph_one_le_continuum
  exact Classical.choice ((Cardinal.le_def OmegaOne (ℕ → Bool)).1 hle)

private def chi (α : OmegaOne) : ℕ → Bool
  | 0 => false
  | 1 => true
  | n + 2 => chiEmb α n

private lemma chi_zero (α : OmegaOne) : chi α 0 = false := rfl

private lemma chi_one (α : OmegaOne) : chi α 1 = true := rfl

private lemma chi_injective : Function.Injective chi := by
  intro α β h
  apply chiEmb.injective
  funext n
  have h' := congrFun h (n + 2)
  simpa only [chi] using h'

private lemma chi_ne_not_chi (α β : OmegaOne) : chi α ≠ fun n => !(chi β n) := by
  intro h
  have h0 := congrFun h 0
  simp only [chi, Bool.not_false, Bool.false_eq_true] at h0

/-- XOR twist of `x : Seq` at coordinate `n : ℕ`. -/
private def twist (x : Seq) (n : ℕ) : Seq :=
  fun α => xor (x α) (chi α n)

private lemma twist_invol (b c : Bool) : xor (xor b c) c = b := by
  cases b <;> cases c <;> rfl

private lemma twist_eq_iff (x y : Seq) (n : ℕ) (α : OmegaOne) :
    twist x n α = twist y n α ↔ x α = y α := by
  cases hx : x α <;> cases hy : y α <;> cases hc : chi α n <;> simp [twist, hx, hy, hc]

/-- The embedding `Φ : Seq → BoxSpace`, `Φ x n = ⟨x^{(n)}, true⟩`. -/
private def phi (x : Seq) : BoxSpace :=
  fun n => ⟨twist x n, true⟩

private lemma phi_injective : Function.Injective phi := by
  intro x y h
  funext α
  have h0 := congrFun (congrArg LexL.seq (congrFun h 0)) α
  simpa only [phi, twist, chi, Bool.bne_false] using h0

/-- Open right half-line `[(z, true), ∞) = Ioi (z, false)` in `LexL`. -/
private lemma isOpen_rightRay (z : Seq) :
    @IsOpen LexL lexLTop {p : LexL | seqLe z p.seq ∧ (p.seq = z → p.bit = true)} := by
  let _ : LinearOrder LexL := lexLLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  have heq : {p : LexL | seqLe z p.seq ∧ (p.seq = z → p.bit = true)} = Set.Ioi ⟨z, false⟩ := by
    ext ⟨w, b⟩
    simp only [mem_ofPred_eq, Set.mem_Ioi]
    constructor
    · rintro ⟨rfl | hlt, hbit⟩
      · exact Or.inr ⟨rfl, rfl, hbit rfl⟩
      · exact Or.inl hlt
    · rintro (hlt | ⟨heq, _, hbt⟩)
      · exact ⟨Or.inr hlt, fun h => absurd (h ▸ hlt) (seqLt_irrefl z)⟩
      · exact ⟨Or.inl heq, fun _ => hbt⟩
  rw [heq]
  exact isOpen_Ioi

/-- Open left half-line `(-∞, (z, false)] = Iio (z, true)` in `LexL`. -/
private lemma isOpen_leftRay (z : Seq) :
    @IsOpen LexL lexLTop {p : LexL | seqLe p.seq z ∧ (p.seq = z → p.bit = false)} := by
  let _ : LinearOrder LexL := lexLLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  have heq : {p : LexL | seqLe p.seq z ∧ (p.seq = z → p.bit = false)} = Set.Iio ⟨z, true⟩ := by
    ext ⟨w, b⟩
    simp only [mem_ofPred_eq, Set.mem_Iio]
    constructor
    · rintro ⟨rfl | hlt, hbit⟩
      · exact Or.inr ⟨rfl, hbit rfl, rfl⟩
      · exact Or.inl hlt
    · rintro (hlt | ⟨heq, hbf, _⟩)
      · exact ⟨Or.inr hlt, fun h => absurd (h ▸ hlt) (seqLt_irrefl z)⟩
      · exact ⟨Or.inl heq, fun _ => hbf⟩
  rw [heq]
  exact isOpen_Iio

/-- Pinning open neighborhood of `⟨z, d⟩` in `LexL` when `z ξ ≠ d`: forces any `⟨w, true⟩` in it
to agree with `z` on `≤ ξ`. -/
private lemma exists_pinOpen (z : Seq) (d : Bool) (ξ : OmegaOne) (hzd : z ξ ≠ d) :
    ∃ U : Set LexL, @IsOpen LexL lexLTop U ∧ ⟨z, d⟩ ∈ U ∧
      (∀ w : Seq, ⟨w, true⟩ ∈ U → ∀ θ ≤ ξ, w θ = z θ) := by
  let _ : LinearOrder LexL := lexLLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  classical
  cases d
  · have hzξ : z ξ = true := by cases h : z ξ <;> simp_all
    let v : Seq := fun θ => if θ < ξ then z θ else if θ = ξ then false else true
    have hvz : seqLt v z :=
      ⟨ξ, fun β hβ => by simp [v, hβ], by simp [v], hzξ⟩
    refine ⟨Set.Ioo ⟨v, true⟩ ⟨z, true⟩, isOpen_Ioo,
      ⟨Or.inl hvz, Or.inr ⟨rfl, rfl, rfl⟩⟩, fun w hw => ?_⟩
    have hvw : seqLt v w := by
      rcases hw.1 with hlt | ⟨_, htf, _⟩
      · exact hlt
      · exact absurd htf Bool.false_ne_true.symm
    have hwz : seqLt w z := by
      rcases hw.2 with hlt | ⟨_, htf, _⟩
      · exact hlt
      · exact absurd htf Bool.false_ne_true.symm
    have hlt_eq : ∀ θ < ξ, w θ = z θ := by
      by_contra hall
      push Not at hall
      let wf := wfOmega
      let S : Set OmegaOne := {γ | γ < ξ ∧ w γ ≠ z γ}
      let θ := wf.min S hall
      have hθmem : θ < ξ ∧ w θ ≠ z θ := wf.min_mem S hall
      have hθmin : ∀ β < θ, w β = z β := by
        intro β hβ
        by_contra hne
        exact wf.not_lt_min S ⟨hβ.trans hθmem.1, hne⟩ hβ
      cases hwθ : w θ <;> cases hzθ : z θ
      · exact hθmem.2 (hwθ.trans hzθ.symm)
      · have hwv : seqLt w v :=
          ⟨θ, fun β hβ => (hθmin β hβ).trans (by simp [v, hβ.trans hθmem.1]), hwθ,
            by simp only [Bool.ite_true_right, Bool.or_false, hθmem.1, ↓reduceIte, hzθ, v]⟩
        exact seqLt_irrefl w (seqLt_trans hwv hvw)
      · have hzw : seqLt z w := ⟨θ, fun β hβ => (hθmin β hβ).symm, hzθ, hwθ⟩
        exact seqLt_irrefl w (seqLt_trans hwz hzw)
      · exact hθmem.2 (hwθ.trans hzθ.symm)
    intro θ hθ
    rcases lt_or_eq_of_le hθ with h | hθeq
    · exact hlt_eq θ h
    · rw [hθeq]
      cases hwξ : w ξ
      · rcases hvw with ⟨γ, hγ, hvγ, hwγ⟩
        rcases lt_trichotomy γ ξ with h | rfl | h
        · have hvz' : v γ = z γ := by simp only [Bool.ite_true_right, Bool.or_false, h, ↓reduceIte,
            v]
          have hwz' : w γ = z γ := hlt_eq γ h
          exact absurd (hvγ.symm.trans (hvz'.trans (hwz'.symm.trans hwγ))) Bool.false_ne_true
        · exact absurd (hwξ.symm.trans hwγ) Bool.false_ne_true
        · have hv1 : v γ = true := by simp only [Bool.ite_true_right, Bool.or_false,
            not_lt.2 (le_of_lt h), ↓reduceIte, ne_of_gt h, decide_false, Bool.not_false, v]
          exact absurd (hvγ.symm.trans hv1) Bool.false_ne_true
      · exact hzξ.symm
  · have hzξ : z ξ = false := by cases h : z ξ <;> simp_all
    let u : Seq := fun θ => if θ < ξ then z θ else if θ = ξ then true else false
    have hzu : seqLt z u :=
      ⟨ξ, fun β hβ => by simp [u, hβ], hzξ, by simp [u]⟩
    refine ⟨Set.Ioo ⟨z, false⟩ ⟨u, false⟩, isOpen_Ioo,
      ⟨Or.inr ⟨rfl, rfl, rfl⟩, Or.inl hzu⟩, fun w hw => ?_⟩
    have hzw : seqLe z w := by
      rcases hw.1 with hlt | ⟨heq, _, _⟩
      · exact Or.inr hlt
      · exact Or.inl heq
    have hwu : seqLt w u := by
      rcases hw.2 with hlt | ⟨_, htf, _⟩
      · exact hlt
      · exact absurd htf Bool.false_ne_true.symm
    have hlt_eq : ∀ θ < ξ, w θ = z θ := by
      by_contra hall
      push Not at hall
      let wf := wfOmega
      let S : Set OmegaOne := {γ | γ < ξ ∧ w γ ≠ z γ}
      let θ := wf.min S hall
      have hθmem : θ < ξ ∧ w θ ≠ z θ := wf.min_mem S hall
      have hθmin : ∀ β < θ, w β = z β := by
        intro β hβ
        by_contra hne
        exact wf.not_lt_min S ⟨hβ.trans hθmem.1, hne⟩ hβ
      cases hwθ : w θ <;> cases hzθ : z θ
      · exact hθmem.2 (hwθ.trans hzθ.symm)
      · have hwz' : seqLt w z := ⟨θ, hθmin, hwθ, hzθ⟩
        exact seqLt_irrefl w (seqLt_of_seqLt_of_seqLe hwz' hzw)
      · have huw : seqLt u w :=
          ⟨θ, fun β hβ => by simp [u, hβ.trans hθmem.1, (hθmin β hβ).symm],
            by simp only [Bool.ite_false_right, Bool.and_true, hθmem.1, ↓reduceIte, hzθ, u], hwθ⟩
        exact seqLt_irrefl w (seqLt_trans hwu huw)
      · exact hθmem.2 (hwθ.trans hzθ.symm)
    intro θ hθ
    rcases lt_or_eq_of_le hθ with h | hθeq
    · exact hlt_eq θ h
    · rw [hθeq]
      cases hwξ : w ξ
      · exact hzξ.symm
      · rcases hwu with ⟨γ, hγ, hwγ, huγ⟩
        rcases lt_trichotomy γ ξ with h | rfl | h
        · have huz' : u γ = z γ := by simp only [Bool.ite_false_right, Bool.and_true, h,
            ↓reduceIte, u]
          have hwz' : w γ = z γ := hlt_eq γ h
          exact absurd (hwγ.symm.trans (hwz'.trans (huz'.symm.trans huγ))) Bool.false_ne_true
        · exact absurd (hwξ.symm.trans hwγ) Bool.false_ne_true.symm
        · have hu0 : u γ = false := by simp only [Bool.ite_false_right, Bool.and_true,
            not_lt.2 (le_of_lt h), ↓reduceIte, ne_of_gt h, decide_false, u]
          exact absurd (huγ.symm.trans hu0) Bool.false_ne_true.symm

/-- Refine a box neighborhood `H` of `z` by pinning at `min Cᶜ` whenever `Cᶜ` is nonempty. -/
private lemma exists_pinBox_at_min_compl (z : BoxSpace) (H : ℕ → Set LexL)
    (hH_open : ∀ n, @IsOpen LexL lexLTop (H n)) (hH_mem : ∀ n, z n ∈ H n) (C : Set OmegaOne) :
    ∃ V₁ : ℕ → Set LexL,
      (∀ n, @IsOpen LexL lexLTop (V₁ n)) ∧ (∀ n, z n ∈ V₁ n) ∧ (∀ n, V₁ n ⊆ H n) ∧
      (∀ β : OmegaOne, β ∉ C → (∀ θ < β, θ ∈ C) →
        ∀ n, (z n).seq β ≠ (z n).bit →
          ∀ w : Seq, ⟨w, true⟩ ∈ V₁ n → ∀ θ ≤ β, w θ = (z n).seq θ) := by
  by_cases hC : ∃ θ : OmegaOne, θ ∉ C
  · let wf := wfOmega
    let Cc : Set OmegaOne := {θ | θ ∉ C}
    let β := wf.min Cc hC
    have hβnot : β ∉ C := wf.min_mem Cc hC
    have hβmin : ∀ θ < β, θ ∈ C := by
      intro θ hθ
      by_contra hc
      exact wf.not_lt_min Cc hc hθ
    have hpin : ∀ n, ∃ W : Set LexL, @IsOpen LexL lexLTop W ∧ z n ∈ W ∧ W ⊆ H n ∧
        ((z n).seq β ≠ (z n).bit → ∀ w : Seq, ⟨w, true⟩ ∈ W → ∀ θ ≤ β, w θ = (z n).seq θ) := by
      intro n
      by_cases hne : (z n).seq β ≠ (z n).bit
      · obtain ⟨P, hPo, hPm, hPpin⟩ := exists_pinOpen (z n).seq (z n).bit β hne
        exact ⟨H n ∩ P, @IsOpen.inter _ lexLTop _ _ (hH_open n) hPo, ⟨hH_mem n, hPm⟩,
          inter_subset_left, fun _ w hw => hPpin w hw.2⟩
      · exact ⟨H n, hH_open n, hH_mem n, Subset.rfl, fun h => absurd h hne⟩
    choose V₁ hV₁o hV₁m hV₁H hV₁pin using hpin
    refine ⟨V₁, hV₁o, hV₁m, hV₁H, fun β' hβ' hβ'min n hne w hw => ?_⟩
    have hβeq : β' = β := by
      rcases lt_trichotomy β' β with h | rfl | h
      · exact absurd (hβmin β' h) hβ'
      · rfl
      · exact absurd (hβ'min β h) hβnot
    subst hβeq
    exact hV₁pin n hne w hw
  · refine ⟨H, hH_open, hH_mem, fun _ => Subset.rfl, fun β hβ => absurd ⟨β, hβ⟩ hC⟩

/-- Any point `z ∉ range phi` has a `boxTop`-open neighborhood disjoint from `range phi`. -/
private lemma exists_open_disjoint_range_phi (z : BoxSpace) (hrange : ¬ ∃ x : Seq, phi x = z) :
    ∃ W : Set BoxSpace, @IsOpen BoxSpace boxTop W ∧ z ∈ W ∧ ∀ y : Seq, phi y ∉ W := by
  classical
  let H : ℕ → Set LexL := fun n =>
    if (z n).bit = true then
      {p : LexL | seqLe (z n).seq p.seq ∧ (p.seq = (z n).seq → p.bit = true)}
    else
      {p : LexL | seqLe p.seq (z n).seq ∧ (p.seq = (z n).seq → p.bit = false)}
  have hH_open : ∀ n, @IsOpen LexL lexLTop (H n) := by
    intro n
    by_cases h : (z n).bit = true
    · simpa [H, h] using isOpen_rightRay (z n).seq
    · simpa [H, h] using isOpen_leftRay (z n).seq
  have hH_mem : ∀ n, z n ∈ H n := by
    intro n
    by_cases h : (z n).bit = true
    · simp only [seqLe, h, ↓reduceIte, mem_ofPred_eq, true_or, imp_self, and_self, H]
    · simp only [seqLe, h, Bool.false_eq_true, ↓reduceIte, mem_ofPred_eq, true_or, imp_self,
        and_self, H]
  -- Consistent coordinates `C`.
  let C : Set OmegaOne :=
    {θ | ∃ b : Bool, ∀ n : ℕ, xor ((z n).seq θ) (chi θ n) = b}
  rcases exists_pinBox_at_min_compl z H hH_open hH_mem C with ⟨V₁, hV₁o, hV₁m, hV₁H, hV₁pin⟩
  -- Refine `V₁ 0` at the unique `α₀` (if any) matching `δ := fun n => (z n).bit`.
  let δ : ℕ → Bool := fun n => (z n).bit
  have hV : ∃ V : ℕ → Set LexL,
      (∀ n, @IsOpen LexL lexLTop (V n)) ∧ (∀ n, z n ∈ V n) ∧ (∀ n, V n ⊆ V₁ n) ∧
      (∀ α : OmegaOne, (δ = chi α ∨ δ = fun n => !(chi α n)) →
        (z 0).seq α ≠ (z 0).bit → ∀ w : Seq, ⟨w, true⟩ ∈ V 0 → ∀ θ ≤ α, w θ = (z 0).seq θ) := by
    by_cases hαex : ∃ α : OmegaOne, δ = chi α ∨ δ = fun n => !(chi α n)
    · rcases hαex with ⟨α₀, hα₀⟩
      have huniq : ∀ α : OmegaOne, (δ = chi α ∨ δ = fun n => !(chi α n)) → α = α₀ := by
        intro α hα
        rcases hα with h1 | h1 <;> rcases hα₀ with h2 | h2
        · exact chi_injective (h1.symm.trans h2)
        · exact absurd (h1.symm.trans h2) (chi_ne_not_chi α α₀)
        · exact absurd (h2.symm.trans h1) (chi_ne_not_chi α₀ α)
        · apply chi_injective
          funext n
          simpa only [Bool.not_eq_eq_eq_not, Bool.not_not] using congrFun (h1.symm.trans h2) n
      by_cases hne : (z 0).seq α₀ ≠ (z 0).bit
      · obtain ⟨P, hPo, hPm, hPpin⟩ := exists_pinOpen (z 0).seq (z 0).bit α₀ hne
        let V : ℕ → Set LexL := fun n => if n = 0 then V₁ 0 ∩ P else V₁ n
        refine ⟨V,
          fun n => by
            by_cases h : n = 0
            · simpa only [h, ↓reduceIte, V] using @IsOpen.inter _ lexLTop _ _ (hV₁o 0) hPo
            · simp only [h, ↓reduceIte, hV₁o n, V],
          fun n => by
            by_cases h : n = 0
            · simp only [h, ↓reduceIte, mem_inter_iff, hV₁m 0, hPm, and_self, V]
            · simp only [h, ↓reduceIte, hV₁m n, V],
          fun n => by
            by_cases h : n = 0
            · simp only [V, h, ↓reduceIte]
              exact inter_subset_left
            · simp only [V, h, ↓reduceIte]
              exact Subset.rfl,
          fun α hα _ w hw => ?_⟩
        have hαeq : α = α₀ := huniq α hα
        subst hαeq
        have hwP : ⟨w, true⟩ ∈ P := (by simpa [V] using hw : ⟨w, true⟩ ∈ V₁ 0 ∩ P).2
        exact hPpin w hwP
      · refine ⟨V₁, hV₁o, hV₁m, fun _ => Subset.rfl, fun α hα hne' => ?_⟩
        exact absurd hne' (huniq α hα ▸ hne)
    · exact ⟨V₁, hV₁o, hV₁m, fun _ => Subset.rfl, fun α hα => absurd ⟨α, hα⟩ hαex⟩
  rcases hV with ⟨V, hVo, hVm, hVV₁, hVpin⟩
  refine ⟨{g | ∀ n, g n ∈ V n}, GenerateOpen.basic _ ⟨V, hVo, rfl⟩, hVm, fun y hg => ?_⟩
  have hgH : ∀ n, phi y n ∈ H n := fun n => hV₁H n (hVV₁ n (hg n))
  by_cases hE : ∃ θ : OmegaOne, ∃ n : ℕ, twist y n θ ≠ (z n).seq θ
  · let wf := wfOmega
    let E : Set OmegaOne := {θ | ∃ n : ℕ, twist y n θ ≠ (z n).seq θ}
    let α := wf.min E hE
    have hαE : ∃ n : ℕ, twist y n α ≠ (z n).seq α := wf.min_mem E hE
    have hαmin : ∀ θ < α, ∀ n : ℕ, twist y n θ = (z n).seq θ := by
      intro θ hθ n
      by_contra hne
      exact wf.not_lt_min E ⟨n, hne⟩ hθ
    have hltC : ∀ θ < α, θ ∈ C := by
      intro θ hθ
      refine ⟨y θ, fun n => ?_⟩
      rw [← hαmin θ hθ n, twist, twist_invol]
    by_cases hαC : α ∈ C
    · rcases hαC with ⟨b, hb⟩
      have hne_all : ∀ n : ℕ, twist y n α ≠ (z n).seq α := by
        rcases hαE with ⟨n₀, hn₀⟩
        have hyb : y α ≠ b := by
          intro hybeq
          apply hn₀
          have h1 := hb n₀
          rw [← hybeq] at h1
          have h2 := congrArg (fun t => xor t (chi α n₀)) h1
          simpa only [twist, Bool.bne_self_right] using h2.symm
        intro n heq
        have h1 := hb n
        rw [← heq, twist, twist_invol] at h1
        exact hyb h1
      have hz_eq : ∀ n : ℕ, (z n).seq α = !(δ n) := by
        intro n
        have hHn := hgH n
        by_cases hd : (z n).bit = true
        · simp only [H, hd, ↓reduceIte, mem_ofPred_eq, phi] at hHn
          have hle : seqLe (z n).seq (twist y n) := hHn.1
          rcases hle with heq | ⟨γ, hγ, hzγ, hyγ⟩
          · exact absurd (congrFun heq.symm α) (hne_all n)
          · have hγα : γ = α := by
              rcases lt_trichotomy γ α with h | rfl | h
              · exact absurd (hzγ.symm.trans ((hαmin γ h n).symm.trans hyγ)) Bool.false_ne_true
              · rfl
              · exact absurd (hγ α h).symm (hne_all n)
            rw [← hγα, hzγ]
            simp only [hd, Bool.not_true, δ]
        · have hdf : (z n).bit = false := by cases h : (z n).bit <;> simp_all
          simp only [H, hd, phi] at hHn
          have hle : seqLe (twist y n) (z n).seq := hHn.1
          rcases hle with heq | ⟨γ, hγ, hyγ, hzγ⟩
          · exact absurd (congrFun heq α) (hne_all n)
          · have hγα : γ = α := by
              rcases lt_trichotomy γ α with h | rfl | h
              · exact absurd (hyγ.symm.trans ((hαmin γ h n).trans hzγ)) Bool.false_ne_true
              · rfl
              · exact absurd (hγ α h) (hne_all n)
            rw [← hγα, hzγ]
            simp only [hdf, Bool.not_false, δ]
      have hδchi : δ = chi α ∨ δ = fun n => !(chi α n) := by
        cases b
        · right
          funext n
          have h1 := hb n
          rw [hz_eq n] at h1
          cases h1d : δ n <;> cases h1c : chi α n <;> simp [h1d, h1c] at h1 ⊢
        · left
          funext n
          have h1 := hb n
          rw [hz_eq n] at h1
          cases h1d : δ n <;> cases h1c : chi α n <;> simp [h1d, h1c] at h1 ⊢
      have h0ne : (z 0).seq α ≠ (z 0).bit := by
        rw [hz_eq 0]
        change (!(z 0).bit) ≠ (z 0).bit
        cases (z 0).bit <;> decide
      have hpin0 := hVpin α hδchi h0ne (twist y 0) (hg 0) α le_rfl
      exact hne_all 0 hpin0
    · -- `α ∉ C`, so `α = min Cᶜ`; show `twist y n α = (z n).seq α` for all `n`.
      rcases hαE with ⟨n, hn⟩
      by_cases hne : (z n).seq α ≠ (z n).bit
      · exact hn (hV₁pin α hαC hltC n hne (twist y n) (hVV₁ n (hg n)) α le_rfl)
      · push Not at hne
        have hHn := hgH n
        by_cases hd : (z n).bit = true
        · simp only [H, hd, ↓reduceIte, mem_ofPred_eq, phi] at hHn
          rcases hHn.1 with heq | ⟨γ, hγ, hzγ, hyγ⟩
          · exact hn (congrFun heq.symm α)
          · rcases lt_trichotomy γ α with h | rfl | h
            · exact absurd (hzγ.symm.trans ((hαmin γ h n).symm.trans hyγ)) Bool.false_ne_true
            · exact absurd (hzγ.symm.trans (hne.trans hd)) Bool.false_ne_true
            · exact hn (hγ α h).symm
        · have hdf : (z n).bit = false := by cases h : (z n).bit <;> simp_all
          simp only [H, hd, phi] at hHn
          rcases hHn.1 with heq | ⟨γ, hγ, hyγ, hzγ⟩
          · exact hn (congrFun heq α)
          · rcases lt_trichotomy γ α with h | rfl | h
            · exact absurd (hyγ.symm.trans ((hαmin γ h n).trans hzγ)) Bool.false_ne_true
            · exact absurd (hzγ.symm.trans (hne.trans hdf)) Bool.false_ne_true.symm
            · exact hn (hγ α h)
  · -- `E = ∅`: `z n = ⟨twist y n, δ n⟩` for all `n`; since `z ∉ range phi`, some `δ k = false`.
    push Not at hE
    have hδnot1 : ∃ k : ℕ, (z k).bit = false := by
      by_contra hall
      push Not at hall
      apply hrange
      refine ⟨y, funext fun n => ?_⟩
      apply LexL.ext
      · funext θ
        exact hE θ n
      · cases hb : (z n).bit
        · exact absurd hb (hall n)
        · rfl
    rcases hδnot1 with ⟨k, hk⟩
    have hHk := hgH k
    simp only [H, hk, Bool.false_eq_true, ↓reduceIte, phi] at hHk
    have hseqeq : twist y k = (z k).seq := funext fun θ => hE θ k
    exact Bool.false_ne_true.symm (hHk.2 hseqeq)

/-- Every subset of `range phi` is closed in `BoxSpace` (because `range phi` is closed and
discrete). -/
private lemma isClosed_image_phi (S : Set Seq) :
    @IsClosed BoxSpace boxTop (phi '' S) := by
  let _ : TopologicalSpace BoxSpace := boxTop
  rw [← isOpen_compl_iff]
  rw [isOpen_iff_forall_mem_open]
  intro z hz
  -- First treat the case `z ∈ range phi` (`z = phi x`, `x ∉ S`) via discreteness of `range phi`.
  by_cases hrange : ∃ x : Seq, phi x = z
  · rcases hrange with ⟨x, rfl⟩
    let U : ℕ → Set LexL := fun n =>
      {p : LexL | seqLe (twist x n) p.seq ∧ (p.seq = twist x n → p.bit = true)}
    refine ⟨{g | ∀ n, g n ∈ U n}, ?_,
      GenerateOpen.basic _ ⟨U, fun n => isOpen_rightRay (twist x n), rfl⟩,
      fun n => ⟨Or.inl rfl, fun _ => rfl⟩⟩
    rintro g hg ⟨y, hyS, rfl⟩
    have hne : x ≠ y := fun h => hz ⟨x, h ▸ hyS, rfl⟩
    have hdiff : ∃ α : OmegaOne, x α ≠ y α := by
      by_contra hall
      push Not at hall
      exact hne (funext hall)
    let wf := wfOmega
    let D : Set OmegaOne := {γ | x γ ≠ y γ}
    let α := wf.min D hdiff
    have hαne : x α ≠ y α := wf.min_mem D hdiff
    have hmin : ∀ β < α, x β = y β := by
      intro β hβ
      by_contra hne'
      exact wf.not_lt_min D hne' hβ
    have h0 : ∀ n : ℕ, twist x n α = false := by
      intro n
      have hle : seqLe (twist x n) (twist y n) := (hg n).1
      rcases hle with heq | ⟨γ, hγ, hxγ, hyγ⟩
      · exact absurd ((twist_eq_iff x y n α).1 (congrFun heq α)) hαne
      · have hγα : γ = α := by
          rcases lt_trichotomy γ α with h | rfl | h
          · have heqγ : twist x n γ = twist y n γ := (twist_eq_iff x y n γ).2 (hmin γ h)
            exact absurd (hxγ.symm.trans (heqγ.trans hyγ)) Bool.false_ne_true
          · rfl
          · have hαeq := hγ α h
            exact absurd ((twist_eq_iff x y n α).1 hαeq) hαne
        exact hγα ▸ hxγ
    have hc0 := h0 0
    have hc1 := h0 1
    cases hx : x α <;> simp [twist, chi, hx] at hc0 hc1
  · obtain ⟨W, hWo, hzW, hWdisj⟩ := exists_open_disjoint_range_phi z hrange
    exact ⟨W, fun g hg ⟨y, _, hy⟩ => hWdisj y (hy ▸ hg), hWo, hzW⟩

/-! ### Part 4: Club sets and the `ω₁`-Baire Club Lemma -/

/-- A subset of `OmegaOne` is a *club* if it is unbounded and closed under nonempty countable
suprema. -/
private def IsClub (C : Set OmegaOne) : Prop :=
  (∀ α : OmegaOne, ∃ β ∈ C, α < β) ∧
  ∀ s : Set OmegaOne, s.Nonempty → s.Countable → s ⊆ C → sSup s ∈ C

private lemma club_inter_nonempty {C₁ C₂ : Set OmegaOne} (h₁ : IsClub C₁) (h₂ : IsClub C₂) :
    (C₁ ∩ C₂).Nonempty := by
  have hstep : ∀ (n : ℕ) (α : OmegaOne),
      ∃ β : OmegaOne, α < β ∧ (if n % 2 = 0 then β ∈ C₁ else β ∈ C₂) := by
    intro n α
    by_cases h : n % 2 = 0
    · obtain ⟨β, hβ, hlt⟩ := h₁.1 α
      exact ⟨β, hlt, by simp only [h, ↓reduceIte, hβ]⟩
    · obtain ⟨β, hβ, hlt⟩ := h₂.1 α
      exact ⟨β, hlt, by simp only [h, ↓reduceIte, hβ]⟩
  choose f hf_lt hf_mem using hstep
  let a : ℕ → OmegaOne := Nat.rec (f 0 ⊥) (fun n prev => f (n + 1) prev)
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun n => hf_lt (n + 1) (a n)
  have ha_even : ∀ k : ℕ, a (2 * k) ∈ C₁ := by
    intro k
    cases k with
    | zero => simpa only [mul_zero, Nat.rec_zero, Nat.zero_mod, ↓reduceIte, a] using hf_mem 0 ⊥
    | succ k =>
      have hmod : (2 * k + 1 + 1) % 2 = 0 := by omega
      have := hf_mem (2 * k + 1 + 1) (a (2 * k + 1))
      simpa only [Nat.mul_succ, hmod, ↓reduceIte, a] using this
  have ha_odd : ∀ k : ℕ, a (2 * k + 1) ∈ C₂ := by
    intro k
    have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
    have := hf_mem (2 * k + 1) (a (2 * k))
    simpa only [Nat.mul_add_mod_self_left, Nat.mod_succ, one_ne_zero, ↓reduceIte] using this
  have hbdd : BddAbove (range a) := OmegaOne.bddAbove_of_countable (countable_range a)
  have hsup_eq : sSup (range fun k => a (2 * k)) = sSup (range fun k => a (2 * k + 1)) := by
    apply le_antisymm
    · apply csSup_le (range_nonempty _)
      rintro _ ⟨k, rfl⟩
      have hsub : (range fun j => a (2 * j + 1)) ⊆ range a := by
        rintro _ ⟨j, rfl⟩
        exact ⟨2 * j + 1, rfl⟩
      exact le_trans (le_of_lt (ha_mono (by omega : 2 * k < 2 * k + 1)))
        (le_csSup (hbdd.mono hsub) ⟨k, rfl⟩)
    · apply csSup_le (range_nonempty _)
      rintro _ ⟨k, rfl⟩
      have hsub : (range fun j => a (2 * j)) ⊆ range a := by
        rintro _ ⟨j, rfl⟩
        exact ⟨2 * j, rfl⟩
      exact le_trans (le_of_lt (ha_mono (by omega : 2 * k + 1 < 2 * (k + 1))))
        (le_csSup (hbdd.mono hsub) ⟨k + 1, rfl⟩)
  refine ⟨sSup (range fun k => a (2 * k)),
    h₁.2 _ (range_nonempty _) (countable_range _) (by rintro _ ⟨k, rfl⟩; exact ha_even k), ?_⟩
  rw [hsup_eq]
  exact h₂.2 _ (range_nonempty _) (countable_range _) (by rintro _ ⟨k, rfl⟩; exact ha_odd k)

/-- Countable-support cylinder `{z | ∀ α < η, z α = s α}` in `Seq`. -/
private def cyl (η : OmegaOne) (s : Seq) : Set Seq :=
  {z | ∀ α < η, z α = s α}

/-- `N` is nowhere dense inside `cyl η₀ s₀`. -/
private def IsNwdIn (η₀ : OmegaOne) (s₀ : Seq) (N : Set Seq) : Prop :=
  ∀ η : OmegaOne, η₀ ≤ η → ∀ s : Seq, (∀ α < η₀, s α = s₀ α) →
    ∃ η' : OmegaOne, η ≤ η' ∧ ∃ s' : Seq, (∀ α < η, s' α = s α) ∧ ∀ z ∈ cyl η' s', z ∉ N

/-- The countable set of `x : Seq` for which some twist `x^{(n)}` is identically `true`. -/
private def badSet : Set Seq :=
  {x | ∃ n : ℕ, ∀ α : OmegaOne, twist x n α = true}

/-- Extend any cylinder `(η₀, s₀)` to `(η_init, s_init)` avoiding `badSet`. -/
private lemma exists_init_avoid_badSet (η₀ : OmegaOne) (s₀ : Seq) :
    ∃ η_init : OmegaOne, η₀ ≤ η_init ∧ ∃ s_init : Seq,
      (∀ α < η₀, s_init α = s₀ α) ∧ ∀ z ∈ cyl η_init s_init, z ∉ badSet := by
  classical
  let seqN : ℕ → OmegaOne := Nat.rec (Order.succ η₀) (fun _ prev => Order.succ prev)
  have hseqN_mono : StrictMono seqN := strictMono_nat_of_lt_succ fun n => Order.lt_succ (seqN n)
  have hseqN_gt : ∀ n : ℕ, η₀ < seqN n := by
    intro n
    induction n with
    | zero => exact Order.lt_succ η₀
    | succ n ih => exact ih.trans (Order.lt_succ (seqN n))
  let η_init : OmegaOne := Order.succ (sSup (range seqN))
  have hbddN : BddAbove (range seqN) := OmegaOne.bddAbove_of_countable (countable_range seqN)
  have hseqN_lt : ∀ n : ℕ, seqN n < η_init := fun n =>
    lt_of_le_of_lt (le_csSup hbddN ⟨n, rfl⟩) (Order.lt_succ _)
  have hη₀_le_init : η₀ ≤ η_init := le_of_lt ((hseqN_gt 0).trans (hseqN_lt 0))
  let s_init : Seq := fun α =>
    if α < η₀ then s₀ α
    else @dite Bool (∃ n : ℕ, seqN n = α) (Classical.propDecidable _)
      (fun h => chi α h.choose) (fun _ => false)
  have hs_init_eq : ∀ α < η₀, s_init α = s₀ α := fun α hα => by simp only [hα, ↓reduceIte, s_init]
  have hs_init_avoid : ∀ z ∈ cyl η_init s_init, z ∉ badSet := by
    rintro z hz ⟨n, hn⟩
    have hlt := hseqN_lt n
    have hgt := hseqN_gt n
    have hzeq : z (seqN n) = s_init (seqN n) := hz (seqN n) hlt
    have hex : ∃ m : ℕ, seqN m = seqN n := ⟨n, rfl⟩
    have hchoose : hex.choose = n := hseqN_mono.injective hex.choose_spec
    have hsval : s_init (seqN n) = chi (seqN n) n := by
      simp only [s_init, not_lt.2 (le_of_lt hgt), ↓reduceIte, hex, ↓reduceDIte, hchoose]
    have htw : twist z n (seqN n) = false := by
      simp only [twist, hzeq, hsval, bne_self_eq_false]
    exact Bool.false_ne_true (htw.symm.trans (hn (seqN n)))
  exact ⟨η_init, hη₀_le_init, s_init, hs_init_eq, hs_init_avoid⟩

/-- A strictly increasing sequence `f` interleaved with `g` and continuous at limit stages has
club range in `OmegaOne`. -/
private lemma isClub_range_of_step (f g : OmegaOne → OmegaOne)
    (hf_strictMono : StrictMono f)
    (hid_le_f : ∀ ξ : OmegaOne, ξ ≤ f ξ)
    (hg_le_f : ∀ ξ ζ : OmegaOne, ζ < ξ → g ζ ≤ f ξ)
    (hf_lim : ∀ μ : OmegaOne, μ ≠ ⊥ → f μ = sSup {γ | ∃ ζ, ∃ _ : ζ < μ, g ζ = γ}) :
    IsClub (range f) := by
  refine ⟨fun α => ⟨f (Order.succ α), ⟨Order.succ α, rfl⟩,
      lt_of_lt_of_le (Order.lt_succ α) (hid_le_f (Order.succ α))⟩, ?_⟩
  intro S hSne hSc hSsub
  let I : Set OmegaOne := f ⁻¹' S
  have hIne : I.Nonempty := by
    rcases hSne with ⟨β, hβ⟩
    rcases hSsub hβ with ⟨ξ, rfl⟩
    exact ⟨ξ, hβ⟩
  have hIc : I.Countable := hSc.preimage hf_strictMono.injective
  let μ : OmegaOne := sSup I
  have hbddI : BddAbove I := OmegaOne.bddAbove_of_countable hIc
  have hbddS : BddAbove S := OmegaOne.bddAbove_of_countable hSc
  by_cases hμI : μ ∈ I
  · have hSupEq : sSup S = f μ := by
      apply le_antisymm
      · apply csSup_le hSne
        intro β hβ
        rcases hSsub hβ with ⟨ξ, rfl⟩
        exact hf_strictMono.monotone (le_csSup hbddI hβ)
      · exact le_csSup hbddS hμI
    exact hSupEq ▸ ⟨μ, rfl⟩
  · have hμne : μ ≠ ⊥ := by
      rcases hIne with ⟨ξ, hξ⟩
      have hlt : ξ < μ := lt_of_le_of_ne (le_csSup hbddI hξ) fun h => hμI (h ▸ hξ)
      exact ne_of_gt (lt_of_le_of_lt bot_le hlt)
    have hSupEq : sSup S = f μ := by
      apply le_antisymm
      · apply csSup_le hSne
        intro β hβ
        rcases hSsub hβ with ⟨ξ, rfl⟩
        exact hf_strictMono.monotone (le_csSup hbddI hβ)
      · rw [hf_lim μ hμne]
        apply csSup_le
        · exact ⟨g ⊥, ⊥, bot_lt_iff_ne_bot.2 hμne, rfl⟩
        · rintro γ ⟨ζ, hζ, rfl⟩
          have hexI : ∃ ξ ∈ I, ζ < ξ := by
            by_contra hall
            push Not at hall
            exact not_le_of_gt hζ (csSup_le hIne hall)
          rcases hexI with ⟨ξ, hξI, hζξ⟩
          exact le_trans (hg_le_f ξ ζ hζξ) (le_csSup hbddS hξI)
    exact hSupEq ▸ ⟨μ, rfl⟩

/-- `ω₁`-Baire Club Lemma: for any `b : Bool`, any cylinder `cyl η₀ s₀`, and any `OmegaOne`-indexed
family of sets nowhere dense inside `cyl η₀ s₀`, there exists `z ∈ cyl η₀ s₀ \ badSet` avoiding
every `N ξ` and equal to `b` on a club in `OmegaOne`. -/
private lemma club_baire (b : Bool) (η₀ : OmegaOne) (s₀ : Seq)
    (N : OmegaOne → Set Seq) (hN : ∀ ξ, IsNwdIn η₀ s₀ (N ξ)) :
    ∃ z ∈ cyl η₀ s₀, z ∉ badSet ∧ (∀ ξ, z ∉ N ξ) ∧
      ∃ C : Set OmegaOne, IsClub C ∧ ∀ α ∈ C, z α = b := by
  classical
  obtain ⟨η_init, hη₀_le_init, s_init, hs_init_eq, hs_init_avoid⟩ :=
    exists_init_avoid_badSet η₀ s₀
  -- Step 1: transfinite recursion on `ξ : OmegaOne` producing `(η_base ξ, η' ξ, s' ξ)`.
  let wf := wfOmega
  let step : ∀ ξ : OmegaOne, (∀ ζ, ζ < ξ → OmegaOne × OmegaOne × Seq) →
      OmegaOne × OmegaOne × Seq := fun ξ rec =>
    let η_base : OmegaOne :=
      if ξ = ⊥ then η_init
      else sSup {γ | ∃ ζ, ∃ hζ : ζ < ξ, (rec ζ hζ).2.1 = γ}
    let s_base : Seq := fun α =>
      if ξ = ⊥ then s_init α
      else if hex : ∃ ζ, ∃ hζ : ζ < ξ, α < (rec ζ hζ).2.1 then
        (rec hex.choose hex.choose_spec.choose).2.2 α
      else false
    let t : Seq := fun α => if α = η_base then b else s_base α
    (η_base,
      if hcond : η₀ ≤ Order.succ η_base ∧ (∀ α < η₀, t α = s₀ α) then
        let hex := hN ξ (Order.succ η_base) hcond.1 t hcond.2
        (hex.choose, hex.choose_spec.2.choose)
      else
        (Order.succ η_base, t))
  let R : OmegaOne → OmegaOne × OmegaOne × Seq := wf.fix step
  let f : OmegaOne → OmegaOne := fun ξ => (R ξ).1
  let g : OmegaOne → OmegaOne := fun ξ => (R ξ).2.1
  let s : OmegaOne → Seq := fun ξ => (R ξ).2.2
  have hf_eq_all : ∀ ξ : OmegaOne,
      f ξ = if ξ = ⊥ then η_init else sSup {γ | ∃ ζ, ∃ _ : ζ < ξ, g ζ = γ} :=
    fun ξ => congrArg Prod.fst (WellFounded.fix_eq wf step ξ)
  -- Prove the invariants by well-founded induction on `ξ`.
  have hinv : ∀ ξ : OmegaOne,
      η_init ≤ f ξ ∧
      Order.succ (f ξ) ≤ g ξ ∧
      (∀ ζ < ξ, g ζ ≤ f ξ) ∧
      (∀ α < η₀, s ξ α = s₀ α) ∧
      (∀ α < η_init, s ξ α = s_init α) ∧
      (∀ ζ < ξ, ∀ α < g ζ, s ξ α = s ζ α) ∧
      s ξ (f ξ) = b ∧
      (∀ z ∈ cyl (g ξ) (s ξ), z ∉ N ξ) := by
    intro ξ
    induction ξ using wf.induction with
    | h ξ ih =>
    -- Unfold `R ξ` cleanly.
    let η_base : OmegaOne :=
      if ξ = ⊥ then η_init
      else sSup {γ | ∃ ζ, ∃ _ : ζ < ξ, g ζ = γ}
    let s_base : Seq := fun α =>
      if ξ = ⊥ then s_init α
      else if hex : ∃ ζ, ∃ _ : ζ < ξ, α < g ζ then
        s hex.choose α
      else false
    let t : Seq := fun α => if α = η_base then b else s_base α
    have hR2equiv : (R ξ).2 =
        if hcond : η₀ ≤ Order.succ η_base ∧ (∀ α < η₀, t α = s₀ α) then
          let hex := hN ξ (Order.succ η_base) hcond.1 t hcond.2
          (hex.choose, hex.choose_spec.2.choose)
        else (Order.succ η_base, t) :=
      congrArg Prod.snd (WellFounded.fix_eq wf step ξ)
    have hbdd_prev : BddAbove {γ | ∃ ζ, ∃ _ : ζ < ξ, g ζ = γ} := by
      apply OmegaOne.bddAbove_of_countable
      have hsub : {γ | ∃ ζ, ∃ _ : ζ < ξ, g ζ = γ} ⊆ g '' Set.Iio ξ := by
        rintro γ ⟨ζ, hζ, rfl⟩
        exact ⟨ζ, hζ, rfl⟩
      exact ((OmegaOne.countable_Iio ξ).image g).mono hsub
    have hf_eq : f ξ = η_base := hf_eq_all ξ
    have hinit_le_base : η_init ≤ η_base := by
      by_cases hbot : ξ = ⊥
      · simp only [hbot, ↓reduceIte, Std.le_refl, η_base]
      · have hpos : ⊥ < ξ := bot_lt_iff_ne_bot.2 hbot
        simp only [η_base, hbot, ↓reduceIte]
        have hmem : g ⊥ ∈ {γ | ∃ ζ, ∃ _ : ζ < ξ, g ζ = γ} := ⟨⊥, hpos, rfl⟩
        have hih := ih ⊥ hpos
        exact le_trans (le_trans hih.1 (le_of_lt (Order.lt_succ _)))
          (le_trans hih.2.1 (le_csSup hbdd_prev hmem))
    have hg_le_base : ∀ ζ < ξ, g ζ ≤ η_base := by
      intro ζ hζ
      have hne : ξ ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le hζ)
      simp only [η_base, hne, ↓reduceIte]
      exact le_csSup hbdd_prev ⟨ζ, hζ, rfl⟩
    have hs_base_coh : ∀ ζ < ξ, ∀ α < g ζ, s_base α = s ζ α := by
      intro ζ hζ α hα
      have hne : ξ ≠ ⊥ := ne_of_gt (lt_of_le_of_lt bot_le hζ)
      have hex : ∃ ζ', ∃ _ : ζ' < ξ, α < g ζ' := ⟨ζ, hζ, hα⟩
      simp only [s_base, hne, ↓reduceIte, hex, ↓reduceDIte]
      let ζ₁ := hex.choose
      have hζ₁ : ζ₁ < ξ := hex.choose_spec.choose
      have hα₁ : α < g ζ₁ := hex.choose_spec.choose_spec
      rcases lt_trichotomy ζ₁ ζ with hlt | heq | hgt
      · exact ((ih ζ hζ).2.2.2.2.2.1 ζ₁ hlt α hα₁).symm
      · exact heq ▸ rfl
      · exact (ih ζ₁ hζ₁).2.2.2.2.2.1 ζ hgt α hα
    have hs_base_init : ∀ α < η_init, s_base α = s_init α := by
      intro α hα
      by_cases hbot : ξ = ⊥
      · simp only [hbot, ↓reduceIte, s_base]
      · have hpos : ⊥ < ξ := bot_lt_iff_ne_bot.2 hbot
        have hih := ih ⊥ hpos
        have hαg : α < g ⊥ := lt_of_lt_of_le hα
          (le_trans hih.1 (le_trans (le_of_lt (Order.lt_succ _)) hih.2.1))
        exact (hs_base_coh ⊥ hpos α hαg).trans (hih.2.2.2.2.1 α hα)
    have ht_init : ∀ α < η_init, t α = s_init α := by
      intro α hα
      have hne : α ≠ η_base := ne_of_lt (lt_of_lt_of_le hα hinit_le_base)
      simp only [hne, ↓reduceIte, hs_base_init α hα, t]
    have ht_s0 : ∀ α < η₀, t α = s₀ α := fun α hα =>
      (ht_init α (lt_of_lt_of_le hα hη₀_le_init)).trans (hs_init_eq α hα)
    have hcond : η₀ ≤ Order.succ η_base ∧ (∀ α < η₀, t α = s₀ α) :=
      ⟨le_trans hη₀_le_init (le_trans hinit_le_base (Order.le_succ _)), ht_s0⟩
    let hex := hN ξ (Order.succ η_base) hcond.1 t hcond.2
    have hR2val : (R ξ).2 = (hex.choose, hex.choose_spec.2.choose) := by
      rw [hR2equiv]
      exact dite_eq_left_of_eq_true (eq_true hcond)
    have hg_eq : g ξ = hex.choose := congrArg Prod.fst hR2val
    have hs_eq : s ξ = hex.choose_spec.2.choose := congrArg Prod.snd hR2val
    have hle_succ : Order.succ η_base ≤ g ξ := hg_eq ▸ hex.choose_spec.1
    have hs_agrees_t : ∀ α < Order.succ η_base, s ξ α = t α :=
      hs_eq ▸ hex.choose_spec.2.choose_spec.1
    have hs_avoids : ∀ z ∈ cyl (g ξ) (s ξ), z ∉ N ξ :=
      hg_eq ▸ hs_eq ▸ hex.choose_spec.2.choose_spec.2
    refine ⟨hf_eq ▸ hinit_le_base, hf_eq ▸ hle_succ, fun ζ hζ => hf_eq ▸ hg_le_base ζ hζ,
      fun α hα => (hs_agrees_t α (lt_of_lt_of_le hα hcond.1)).trans (ht_s0 α hα),
      fun α hα =>
        (hs_agrees_t α (lt_of_lt_of_le hα (le_trans hinit_le_base (Order.le_succ _)))).trans
          (ht_init α hα),
      fun ζ hζ α hα => ?_,
      ?_, hs_avoids⟩
    · have hα_lt : α < η_base := lt_of_lt_of_le hα (hg_le_base ζ hζ)
      have hα_succ : α < Order.succ η_base := hα_lt.trans (Order.lt_succ _)
      rw [hs_agrees_t α hα_succ]
      simp only [ne_of_lt hα_lt, ↓reduceIte, hs_base_coh ζ hζ α hα, t]
    · rw [hf_eq, hs_agrees_t η_base (Order.lt_succ η_base)]
      simp only [↓reduceIte, t]
  -- Step 2: Assemble `z := ⋃_ξ s ξ` and verify all properties.
  have hf_strictMono : StrictMono f := fun ζ ξ hlt =>
    lt_of_lt_of_le (lt_of_lt_of_le (Order.lt_succ (f ζ)) (hinv ζ).2.1) ((hinv ξ).2.2.1 ζ hlt)
  have hid_le_f : ∀ ξ : OmegaOne, ξ ≤ f ξ := by
    intro ξ
    induction ξ using wf.induction with
    | h ξ ih =>
    by_contra hlt
    push Not at hlt
    exact not_lt_of_ge (ih (f ξ) hlt) (hf_strictMono hlt)
  have hf_lt_g : ∀ ξ : OmegaOne, f ξ < g ξ := fun ξ =>
    lt_of_lt_of_le (Order.lt_succ (f ξ)) (hinv ξ).2.1
  let z : Seq := fun α => s (Order.succ α) α
  have hz_eq : ∀ ξ : OmegaOne, ∀ α < g ξ, z α = s ξ α := by
    intro ξ α hα
    have hα_lt_g : α < g (Order.succ α) :=
      lt_of_lt_of_le (Order.lt_succ α) (le_trans (hid_le_f (Order.succ α)) (le_of_lt (hf_lt_g _)))
    rcases lt_trichotomy (Order.succ α) ξ with hlt | heq | hgt
    · exact ((hinv ξ).2.2.2.2.2.1 (Order.succ α) hlt α hα_lt_g).symm
    · exact heq ▸ rfl
    · exact (hinv (Order.succ α)).2.2.2.2.2.1 ξ hgt α hα
  have hz_init : z ∈ cyl η_init s_init := by
    intro α hα
    have hαg : α < g ⊥ := lt_of_lt_of_le hα (le_trans (hinv ⊥).1 (le_of_lt (hf_lt_g ⊥)))
    exact (hz_eq ⊥ α hαg).trans ((hinv ⊥).2.2.2.2.1 α hα)
  have hz_cyl : z ∈ cyl η₀ s₀ := fun α hα =>
    (hz_init α (lt_of_lt_of_le hα hη₀_le_init)).trans (hs_init_eq α hα)
  have hz_not_bad : z ∉ badSet := hs_init_avoid z hz_init
  have hz_not_N : ∀ ξ, z ∉ N ξ := fun ξ =>
    (hinv ξ).2.2.2.2.2.2.2 z (fun α hα => hz_eq ξ α hα)
  have hz_b_on_f : ∀ ξ : OmegaOne, z (f ξ) = b := fun ξ =>
    (hz_eq ξ (f ξ) (hf_lt_g ξ)).trans (hinv ξ).2.2.2.2.2.2.1
  -- Show `range f` is a club on which `z` constantly takes the value `b`.
  have hclub_f : IsClub (range f) :=
    isClub_range_of_step f g hf_strictMono hid_le_f
      (fun ξ ζ h => (hinv ξ).2.2.1 ζ h)
      (fun μ hμ => by rw [hf_eq_all μ]; simp only [hμ, ↓reduceIte])
  exact ⟨z, hz_cyl, hz_not_bad, hz_not_N, range f, hclub_f, by rintro _ ⟨ξ, rfl⟩; exact hz_b_on_f ξ⟩

/-! ### Part 5: Non-normality of `BoxSpace` and disproof of TBE-OP-0536 -/

/-- From an open neighborhood `U` of `⟨x, true⟩` in `LexL` with `x ≠ const true`, extract a
coordinate `β` such that every `⟨w, true⟩` agreeing with `x` on `≤ β` with `x ≤_{lex} w` lies in
`U`. -/
private lemma exists_coord_of_isOpen_lexL {U : Set LexL} (hU : @IsOpen LexL lexLTop U)
    {x : Seq} (hx : ⟨x, true⟩ ∈ U) (hnot1 : ¬ ∀ α : OmegaOne, x α = true) :
    ∃ β : OmegaOne, ∀ w : Seq, (∀ α ≤ β, w α = x α) → seqLe x w → ⟨w, true⟩ ∈ U := by
  let _ : LinearOrder LexL := lexLLinearOrder
  let _ : TopologicalSpace LexL := lexLTop
  have _ : OrderTopology LexL := lexL_orderTopology
  -- Since `⟨x, false⟩ < ⟨x, true⟩ < ⟨const true, true⟩`, get `Ioo a b ⊆ U` around `⟨x, true⟩`.
  have hlt_top : (⟨x, true⟩ : LexL) < ⟨fun _ => true, true⟩ := by
    rcases seqLt_trichotomy x (fun _ => true) with hlt | heq | hgt
    · exact Or.inl hlt
    · exact absurd (fun α => congrFun heq α) hnot1
    · rcases hgt with ⟨α, _, htf, _⟩
      exact absurd htf Bool.false_ne_true.symm
  rcases (mem_nhds_iff_exists_Ioo_subset'
    ⟨⟨x, false⟩, Or.inr ⟨rfl, rfl, rfl⟩⟩ ⟨⟨fun _ => true, true⟩, hlt_top⟩).1 (hU.mem_nhds hx) with
    ⟨a, b, ⟨ha, hb⟩, habU⟩
  have hxb : seqLt x b.seq := by
    rcases hb with hlt | ⟨_, htf, _⟩
    · exact hlt
    · exact absurd htf Bool.false_ne_true.symm
  rcases hxb with ⟨β, hβpre, hxβ, hbβ⟩
  refine ⟨β, fun w hwpre hxw => habU ⟨?_, ?_⟩⟩
  · -- `a < ⟨x, true⟩ ≤ ⟨w, true⟩`
    have hle : (⟨x, true⟩ : LexL) ≤ ⟨w, true⟩ := by
      rcases hxw with rfl | hlt
      · exact Or.inl rfl
      · exact Or.inr (Or.inl hlt)
    exact lt_of_lt_of_le ha hle
  · -- `⟨w, true⟩ < b` since `w` agrees with `x` on `≤ β`, so `w <_{lex} b.seq` at `β`.
    exact Or.inl ⟨β, fun γ hγ => (hwpre γ (le_of_lt hγ)).trans (hβpre γ hγ),
      (hwpre β le_rfl).trans hxβ, hbβ⟩

/-- Extract a single `γ : OmegaOne` from a `boxTop`-open neighborhood `W` of `phi x`
(`x ∉ badSet`). -/
private lemma exists_gamma_of_isOpen_boxTop {W : Set BoxSpace} (hW : @IsOpen BoxSpace boxTop W)
    {x : Seq} (hx : phi x ∈ W) (hxbad : x ∉ badSet) :
    ∃ γ : OmegaOne, ∀ w : ℕ → Seq,
      (∀ n, (∀ α < γ, w n α = twist x n α) ∧ seqLe (twist x n) (w n)) →
      (fun n => (⟨w n, true⟩ : LexL)) ∈ W := by
  obtain ⟨U, hUo, hUm, hUsub⟩ := exists_box_of_isOpen_boxTop hW hx
  have hcoord : ∀ n : ℕ, ∃ β : OmegaOne,
      ∀ w : Seq, (∀ α ≤ β, w α = twist x n α) → seqLe (twist x n) w → ⟨w, true⟩ ∈ U n := by
    intro n
    have hnot1 : ¬ ∀ α : OmegaOne, twist x n α = true := fun h => hxbad ⟨n, h⟩
    exact exists_coord_of_isOpen_lexL (hUo n) (hUm n) hnot1
  choose β hβ using hcoord
  have hbdd : BddAbove (range β) := OmegaOne.bddAbove_of_countable (countable_range β)
  let γ : OmegaOne := Order.succ (sSup (range β))
  refine ⟨γ, fun w hw => hUsub fun n => ?_⟩
  have hβn_lt : β n < γ := lt_of_le_of_lt (le_csSup hbdd ⟨n, rfl⟩) (Order.lt_succ _)
  exact hβ n (w n) (fun α hα => (hw n).1 α (lt_of_le_of_lt hα hβn_lt)) (hw n).2

/-- The disjoint club subsets `A` (club of `true`) and `B` (club of `false`) outside `badSet`. -/
private def clubSet (b : Bool) : Set Seq :=
  {x | x ∉ badSet ∧ ∃ C : Set OmegaOne, IsClub C ∧ ∀ α ∈ C, x α = b}

private lemma disjoint_image_clubSets :
    Disjoint (phi '' clubSet true) (phi '' clubSet false) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, ⟨_, C₁, hC₁, hx₁⟩, rfl⟩ ⟨y, ⟨_, C₂, hC₂, hy₂⟩, hxy⟩
  have heq : y = x := phi_injective hxy
  subst heq
  rcases club_inter_nonempty hC₁ hC₂ with ⟨α, hα₁, hα₂⟩
  exact Bool.false_ne_true.symm ((hx₁ α hα₁).symm.trans (hy₂ α hα₂))

private lemma not_normal_boxTop : ¬ @NormalSpace BoxSpace boxTop := by
  let _ : TopologicalSpace BoxSpace := boxTop
  intro hNorm
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ :=
    normal_separation (isClosed_image_phi (clubSet true)) (isClosed_image_phi (clubSet false))
      disjoint_image_clubSets
  have hγA : ∀ x : Seq, x ∈ clubSet true →
      ∃ γ : OmegaOne, ∀ w : ℕ → Seq,
        (∀ n, (∀ α < γ, w n α = twist x n α) ∧ seqLe (twist x n) (w n)) →
        (fun n => (⟨w n, true⟩ : LexL)) ∈ U :=
    fun x hx => exists_gamma_of_isOpen_boxTop hU (hAU ⟨x, hx, rfl⟩) hx.1
  have hγB : ∀ y : Seq, y ∈ clubSet false →
      ∃ γ : OmegaOne, ∀ w : ℕ → Seq,
        (∀ n, (∀ α < γ, w n α = twist y n α) ∧ seqLe (twist y n) (w n)) →
        (fun n => (⟨w n, true⟩ : LexL)) ∈ V :=
    fun y hy => exists_gamma_of_isOpen_boxTop hV (hBV ⟨y, hy, rfl⟩) hy.1
  classical
  let γA : Seq → OmegaOne := fun x => if h : x ∈ clubSet true then (hγA x h).choose else ⊥
  let γB : Seq → OmegaOne := fun y => if h : y ∈ clubSet false then (hγB y h).choose else ⊥
  -- Key incompatibility: if `x ∈ clubSet true` and `y ∈ clubSet false`, they cannot agree below
  -- `max (γA x) (γB y)`.
  have hincompat : ∀ x ∈ clubSet true, ∀ y ∈ clubSet false,
      ¬ ∀ α < max (γA x) (γB y), x α = y α := by
    intro x hx y hy hagree
    let w : ℕ → Seq := fun n =>
      if seqLe (twist x n) (twist y n) then twist y n else twist x n
    have hwU : (fun n => (⟨w n, true⟩ : LexL)) ∈ U := by
      have hspec := (hγA x hx).choose_spec
      have hγx : (hγA x hx).choose = γA x := by simp only [hx, ↓reduceDIte, γA]
      rw [hγx] at hspec
      apply hspec w
      intro n
      constructor
      · intro α hα
        have hα' : α < max (γA x) (γB y) := lt_of_lt_of_le hα (le_max_left _ _)
        by_cases hle : seqLe (twist x n) (twist y n)
        · simp only [w, hle, ↓reduceIte]
          exact (twist_eq_iff y x n α).2 (hagree α hα').symm
        · simp only [hle, ↓reduceIte, w]
      · by_cases hle : seqLe (twist x n) (twist y n)
        · simp only [hle, ↓reduceIte, w]
        · simp only [w, hle, ↓reduceIte]
          exact Or.inl rfl
    have hwV : (fun n => (⟨w n, true⟩ : LexL)) ∈ V := by
      have hspec := (hγB y hy).choose_spec
      have hγy : (hγB y hy).choose = γB y := by simp only [hy, ↓reduceDIte, γB]
      rw [hγy] at hspec
      apply hspec w
      intro n
      constructor
      · intro α hα
        have hα' : α < max (γA x) (γB y) := lt_of_lt_of_le hα (le_max_right _ _)
        by_cases hle : seqLe (twist x n) (twist y n)
        · simp only [hle, ↓reduceIte, w]
        · simp only [w, hle, ↓reduceIte]
          exact (twist_eq_iff x y n α).2 (hagree α hα')
      · by_cases hle : seqLe (twist x n) (twist y n)
        · simp only [w, hle, ↓reduceIte]
          exact Or.inl rfl
        · simp only [w, hle, ↓reduceIte]
          rcases seqLt_trichotomy (twist x n) (twist y n) with hlt | heq | hgt
          · exact absurd (Or.inr hlt) hle
          · exact absurd (Or.inl heq) hle
          · exact Or.inr hgt
    exact Set.disjoint_left.1 hUV hwU hwV
  -- Apply the `ω₁`-Baire Club Lemma to `A = ⋃_γ A_γ` and then to `B = ⋃_δ B_δ`.
  let A_γ : OmegaOne → Set Seq := fun γ => {x | x ∈ clubSet true ∧ γA x = γ}
  let B_δ : OmegaOne → Set Seq := fun δ => {y | y ∈ clubSet false ∧ γB y = δ}
  have hnotAllA : ¬ ∀ γ : OmegaOne, IsNwdIn ⊥ (fun _ => false) (A_γ γ) := by
    intro hall
    obtain ⟨z, _, hzbad, hzN, C, hC, hzC⟩ := club_baire true ⊥ (fun _ => false) A_γ hall
    have hzA : z ∈ clubSet true := ⟨hzbad, C, hC, hzC⟩
    exact hzN (γA z) ⟨hzA, rfl⟩
  push Not at hnotAllA
  rcases hnotAllA with ⟨γ₀, hγ₀⟩
  unfold IsNwdIn at hγ₀
  push Not at hγ₀
  rcases hγ₀ with ⟨η₀, _, s₀, _, hA_dense⟩
  have hnotAllB : ¬ ∀ δ : OmegaOne, IsNwdIn η₀ s₀ (B_δ δ) := by
    intro hall
    obtain ⟨z, hz_cyl, hzbad, hzN, C, hC, hzC⟩ := club_baire false η₀ s₀ B_δ hall
    have hzB : z ∈ clubSet false := ⟨hzbad, C, hC, hzC⟩
    exact hzN (γB z) ⟨hzB, rfl⟩
  push Not at hnotAllB
  rcases hnotAllB with ⟨δ₀, hδ₀⟩
  unfold IsNwdIn at hδ₀
  push Not at hδ₀
  rcases hδ₀ with ⟨η₁, hη₀₁, s₁, hs₀₁, hB_dense⟩
  let η₂ : OmegaOne := max η₁ (max γ₀ δ₀)
  have hη₀₂ : η₀ ≤ η₂ := le_trans hη₀₁ (le_max_left _ _)
  have hη₁₂ : η₁ ≤ η₂ := le_max_left _ _
  rcases hA_dense η₂ hη₀₂ s₁ hs₀₁ with ⟨x, hx_cyl, hxA, hxγ⟩
  rcases hB_dense η₂ hη₁₂ s₁ (fun _ _ => rfl) with ⟨y, hy_cyl, hyB, hyδ⟩
  refine hincompat x hxA y hyB fun α hα => ?_
  have hα' : α < η₂ := by
    rw [hxγ, hyδ] at hα
    exact lt_of_lt_of_le hα (le_max_right _ _)
  exact (hx_cyl α hα').trans (hy_cyl α hα').symm

/-- **Disproof of TBE-OP-0536 (`PearlD15BoxProductCountableCompactLotsParacompact`)**:
the countable box product of copies of the compact LOTS `2^{ω₁ + 1}_{lex}` is not normal, hence
not paracompact (confirming K. Kunen, *Topology Appl.* 20(3) (1985), 245–250). -/
theorem disproved : ¬ PearlD15BoxProductCountableCompactLotsParacompact := by
  intro h
  have hPara : @ParacompactSpace BoxSpace boxTop :=
    @h (fun _ => LexL) (fun _ => lexLTop) (fun _ => ⟨lexL_compact, lexL_isLots⟩)
  let _ : TopologicalSpace BoxSpace := boxTop
  have _ : T2Space BoxSpace := boxTop_t2
  have _ : ParacompactSpace BoxSpace := hPara
  exact not_normal_boxTop inferInstance

end TopologyByExample.OpenProblems.Solutions.TbeOp0536

end
end _Consolidated_001

-- Source: TbeOp0808.lean
section _Consolidated_002

/-!
# TBE-OP-0808: finite intervals in the lattice of topologies

Problem TBE-OP-0808 (`PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop`)
asks whether every finite lattice is order-isomorphic to an interval `[t₁, t₂]` in the lattice
`TopologicalSpace X` of all topologies on some set `X` (Watson's Problem 4 in Pearl 2003,
*Topology Proceedings*, p. 103). The answer is no, in ZFC.

This problem was resolved in the negative by J. Reinhold, *Finite intervals in the lattice of
topologies*, Applied Categorical Structures 8 (2000), 367–376, who showed that the 5-element
modular non-distributive diamond lattice `M₃` cannot be realized as an interval in the lattice of
topologies on any set. The proof formalized here is a self-contained direct argument for `M₃`,
not claimed as new.

## The proof

Assume `M₃` is order-isomorphic to an interval `[τ₁, τ₀]` in `TopologicalSpace X` (in Mathlib's
order where finer topologies are smaller, so `τ₀` is coarsest, `τ₁` is finest, and `τₐ, τ_b, τ_c`
are three distinct immediate extensions of `τ₀` with pairwise suprema `τ₀` and pairwise infima
`τ₁`).

1. Every immediate extension `τ < τ₀` equals the simple extension `τ₀(U) = {O₁ ∪ (O₂ ∩ U)}` for
   any `U ∈ τ \ τ₀`, and determines a canonical nonempty `τ₀`-indistinguishable boundary set
   `B(τ) = U \ int_{τ₀}(U)` independent of `U`.
2. Expressing `U_c ∈ τ₁ = τₐ ⊓ τ_b` as a union of basic sets `W, W ∩ Uₐ, W ∩ U_b, W ∩ Uₐ ∩ U_b`
   (`W ∈ τ₀`) yields a 3-way trichotomy at every `x ∈ B_c`, which forces `Bₐ ∩ B_b ∩ B_c ≠ ∅`
   and then `Bₐ = B_b = B_c =: B`.
3. With `Bₐ = B_b = B_c = B`, the third case produces `W_c ∈ τ₀` with `B ⊆ W_c` and
   `W_c ∩ Oₐ ∩ O_b ⊆ O_c`. Meanwhile `W_{bc} = O_b ∪ O_c ∪ B ∈ τ_b ⊔ τ_c = τ₀` and similarly
   `W_{ca} ∈ τ₀`, so `V := W_c ∩ W_{bc} ∩ W_{ca} ∈ τ₀` satisfies `B ⊆ V ⊆ U_c`, forcing
   `U_c = O_c ∪ V ∈ τ₀`, a contradiction.

This file was written by Antigravity (Google's AI model) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0808

/-- The 5-element modular non-distributive diamond lattice `M₃ = {⊥, a, b, c, ⊤}`. -/
private inductive M3 : Type
  | bot | a | b | c | top
  deriving DecidableEq

private def m3ToFin : M3 → Fin 5
  | .bot => 0
  | .a => 1
  | .b => 2
  | .c => 3
  | .top => 4

private lemma m3ToFin_injective : Function.Injective m3ToFin := by
  intro x y h
  cases x <;> cases y <;> simp [m3ToFin] at h <;> rfl

private instance : Finite M3 := Finite.of_injective m3ToFin m3ToFin_injective

private def m3Le : M3 → M3 → Bool
  | .bot, _ => true
  | _, .top => true
  | .a, .a => true
  | .b, .b => true
  | .c, .c => true
  | _, _ => false

private def m3Sup : M3 → M3 → M3
  | .bot, x => x
  | x, .bot => x
  | .top, _ => .top
  | _, .top => .top
  | .a, .a => .a
  | .b, .b => .b
  | .c, .c => .c
  | _, _ => .top

private def m3Inf : M3 → M3 → M3
  | .top, x => x
  | x, .top => x
  | .bot, _ => .bot
  | _, .bot => .bot
  | .a, .a => .a
  | .b, .b => .b
  | .c, .c => .c
  | _, _ => .bot

private instance : Lattice M3 where
  le x y := m3Le x y = true
  le_refl x := by cases x <;> rfl
  le_trans x y z hxy hyz := by cases x <;> cases y <;> cases z <;> simp [m3Le] at hxy hyz ⊢
  le_antisymm x y hxy hyx := by cases x <;> cases y <;> simp [m3Le] at hxy hyx ⊢
  sup := m3Sup
  le_sup_left x y := by cases x <;> cases y <;> rfl
  le_sup_right x y := by cases x <;> cases y <;> rfl
  sup_le x y z hxz hyz := by cases x <;> cases y <;> cases z <;> simp [m3Le, m3Sup] at hxz hyz ⊢
  inf := m3Inf
  inf_le_left x y := by cases x <;> cases y <;> rfl
  inf_le_right x y := by cases x <;> cases y <;> rfl
  le_inf x y z hxy hxz := by cases x <;> cases y <;> cases z <;> simp [m3Le, m3Inf] at hxy hxz ⊢

private lemma isOpen_union_of {X : Type} (τ : TopologicalSpace X) {s t : Set X}
    (hs : τ.IsOpen s) (ht : τ.IsOpen t) : τ.IsOpen (s ∪ t) :=
  @IsOpen.union X s t τ hs ht

/-- Simple extension `τ₀(U) = {O₁ ∪ (O₂ ∩ U) | O₁, O₂ ∈ τ₀}`. -/
@[instance_reducible]
private def simpleExt {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) : TopologicalSpace X where
  IsOpen S := ∃ O₁ O₂ : Set X, τ₀.IsOpen O₁ ∧ τ₀.IsOpen O₂ ∧ S = O₁ ∪ (O₂ ∩ U)
  isOpen_univ := ⟨univ, ∅, τ₀.isOpen_univ, @isOpen_empty X τ₀, by simp⟩
  isOpen_inter s t := by
    rintro ⟨O₁, O₂, hO₁, hO₂, rfl⟩ ⟨P₁, P₂, hP₁, hP₂, rfl⟩
    refine ⟨O₁ ∩ P₁, (O₁ ∩ P₂) ∪ (O₂ ∩ P₁) ∪ (O₂ ∩ P₂),
      τ₀.isOpen_inter _ _ hO₁ hP₁, ?_, ?_⟩
    · have h1 : τ₀.IsOpen (O₁ ∩ P₂) := τ₀.isOpen_inter _ _ hO₁ hP₂
      have h2 : τ₀.IsOpen (O₂ ∩ P₁) := τ₀.isOpen_inter _ _ hO₂ hP₁
      have h3 : τ₀.IsOpen (O₂ ∩ P₂) := τ₀.isOpen_inter _ _ hO₂ hP₂
      exact isOpen_union_of τ₀ (isOpen_union_of τ₀ h1 h2) h3
    · ext x; simp only [mem_inter_iff, mem_union]; tauto
  isOpen_sUnion 𝒮 h𝒮 := by
    classical
    choose O₁ O₂ hO₁ hO₂ hEq using fun s : 𝒮 => h𝒮 s.val s.prop
    refine ⟨⋃ s : 𝒮, O₁ s, ⋃ s : 𝒮, O₂ s, ?_, ?_, ?_⟩
    · exact @isOpen_iUnion X 𝒮 τ₀ O₁ hO₁
    · exact @isOpen_iUnion X 𝒮 τ₀ O₂ hO₂
    · ext x
      simp only [mem_sUnion, mem_union, mem_inter_iff, mem_iUnion]
      constructor
      · rintro ⟨s, hs, hx⟩
        have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
        rw [hsEq] at hx
        rcases hx with h | ⟨h1, h2⟩
        · exact Or.inl ⟨⟨s, hs⟩, h⟩
        · exact Or.inr ⟨⟨⟨s, hs⟩, h1⟩, h2⟩
      · rintro (⟨⟨s, hs⟩, h⟩ | ⟨⟨⟨s, hs⟩, h1⟩, h2⟩)
        · have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
          refine ⟨s, hs, ?_⟩; rw [hsEq]; exact Or.inl h
        · have hsEq : s = O₁ ⟨s, hs⟩ ∪ O₂ ⟨s, hs⟩ ∩ U := hEq ⟨s, hs⟩
          refine ⟨s, hs, ?_⟩; rw [hsEq]; exact Or.inr ⟨h1, h2⟩

private lemma simpleExt_le {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) :
    simpleExt τ₀ U ≤ τ₀ := by
  intro S hS
  exact ⟨S, ∅, hS, @isOpen_empty X τ₀, by simp only [empty_subset, inf_of_le_left, sup_of_le_left]⟩

private lemma isOpen_self_simpleExt {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) :
    (simpleExt τ₀ U).IsOpen U :=
  ⟨∅, univ, @isOpen_empty X τ₀, τ₀.isOpen_univ, by simp⟩

private lemma le_simpleExt {X : Type} {τ τ₀ : TopologicalSpace X} {U : Set X}
    (hle : τ ≤ τ₀) (hU : τ.IsOpen U) : τ ≤ simpleExt τ₀ U := by
  rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩
  exact isOpen_union_of τ (hle O₁ hO₁) (τ.isOpen_inter _ _ (hle O₂ hO₂) hU)

/-- Explicit description of the infimum `simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub`. -/
@[instance_reducible]
private def doubleExt {X : Type} (τ₀ : TopologicalSpace X) (Ua Ub : Set X) :
    TopologicalSpace X where
  IsOpen S := ∀ x ∈ S, ∃ W : Set X, τ₀.IsOpen W ∧ x ∈ W ∧
    (W ⊆ S ∨ (x ∈ Ua ∧ W ∩ Ua ⊆ S) ∨ (x ∈ Ub ∧ W ∩ Ub ⊆ S) ∨
      (x ∈ Ua ∧ x ∈ Ub ∧ W ∩ Ua ∩ Ub ⊆ S))
  isOpen_univ x _ := ⟨univ, τ₀.isOpen_univ, mem_univ x, Or.inl (subset_refl _)⟩
  isOpen_inter s t hs ht x hx := by
    obtain ⟨W₁, hW₁, hx₁, h₁⟩ := hs x hx.1
    obtain ⟨W₂, hW₂, hx₂, h₂⟩ := ht x hx.2
    refine ⟨W₁ ∩ W₂, τ₀.isOpen_inter _ _ hW₁ hW₂, ⟨hx₁, hx₂⟩, ?_⟩
    rcases h₁ with h₁ | ⟨ha₁, h₁⟩ | ⟨hb₁, h₁⟩ | ⟨ha₁, hb₁, h₁⟩ <;>
    rcases h₂ with h₂ | ⟨ha₂, h₂⟩ | ⟨hb₂, h₂⟩ | ⟨ha₂, hb₂, h₂⟩
    · exact Or.inl fun y hy => ⟨h₁ hy.1, h₂ hy.2⟩
    · exact Or.inr <| Or.inl ⟨ha₂, fun y hy => ⟨h₁ hy.1.1, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₂, fun y hy => ⟨h₁ hy.1.1, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₂, fun y hy =>
        ⟨h₁ hy.1.1.1, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inl ⟨ha₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ hy.1.2⟩⟩
    · exact Or.inr <| Or.inl ⟨ha₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₂, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.1.2⟩, h₂ ⟨hy.1.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₂, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.1.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ hy.1.2⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₁, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.2⟩, h₂ ⟨hy.1.1.2, hy.1.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb₁, fun y hy => ⟨h₁ ⟨hy.1.1, hy.2⟩, h₂ ⟨hy.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₂, hb₁, fun y hy =>
        ⟨h₁ ⟨hy.1.1.1, hy.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ hy.1.1.2⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨hy.1.1.2, hy.1.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨hy.1.1.2, hy.2⟩⟩⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha₁, hb₁, fun y hy =>
        ⟨h₁ ⟨⟨hy.1.1.1, hy.1.2⟩, hy.2⟩, h₂ ⟨⟨hy.1.1.2, hy.1.2⟩, hy.2⟩⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨S, hS, hxS⟩ := hx
    obtain ⟨W, hW, hxW, h⟩ := h𝒮 S hS x hxS
    refine ⟨W, hW, hxW, ?_⟩
    rcases h with h | ⟨ha, h⟩ | ⟨hb, h⟩ | ⟨ha, hb, h⟩
    · exact Or.inl (h.trans (subset_sUnion_of_mem hS))
    · exact Or.inr <| Or.inl ⟨ha, h.trans (subset_sUnion_of_mem hS)⟩
    · exact Or.inr <| Or.inr <| Or.inl ⟨hb, h.trans (subset_sUnion_of_mem hS)⟩
    · exact Or.inr <| Or.inr <| Or.inr ⟨ha, hb, h.trans (subset_sUnion_of_mem hS)⟩

private lemma doubleExt_eq_inf {X : Type} (τ₀ : TopologicalSpace X) (Ua Ub : Set X) :
    doubleExt τ₀ Ua Ub = simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub := by
  apply le_antisymm
  · apply le_inf
    · rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩ x hx
      rcases hx with hx₁ | ⟨hx₂, hxa⟩
      · exact ⟨O₁, hO₁, hx₁, Or.inl subset_union_left⟩
      · exact ⟨O₂, hO₂, hx₂, Or.inr <| Or.inl ⟨hxa, subset_union_right⟩⟩
    · rintro S ⟨O₁, O₂, hO₁, hO₂, rfl⟩ x hx
      rcases hx with hx₁ | ⟨hx₂, hxb⟩
      · exact ⟨O₁, hO₁, hx₁, Or.inl subset_union_left⟩
      · exact ⟨O₂, hO₂, hx₂, Or.inr <| Or.inr <| Or.inl ⟨hxb, subset_union_right⟩⟩
  · intro S hS
    let τ₁ : TopologicalSpace X := simpleExt τ₀ Ua ⊓ simpleExt τ₀ Ub
    have hle₀ : τ₁ ≤ τ₀ := inf_le_left.trans (simpleExt_le τ₀ Ua)
    have hle_a : τ₁ ≤ simpleExt τ₀ Ua := inf_le_left
    have hle_b : τ₁ ≤ simpleExt τ₀ Ub := inf_le_right
    have hUa : τ₁.IsOpen Ua := hle_a Ua (isOpen_self_simpleExt τ₀ Ua)
    have hUb : τ₁.IsOpen Ub := hle_b Ub (isOpen_self_simpleExt τ₀ Ub)
    let _ : TopologicalSpace X := τ₁
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨W, hW, hxW, h⟩ := hS x hx
    rcases h with h | ⟨ha, h⟩ | ⟨hb, h⟩ | ⟨ha, hb, h⟩
    · exact ⟨W, h, hle₀ W hW, hxW⟩
    · exact ⟨W ∩ Ua, h, τ₁.isOpen_inter _ _ (hle₀ W hW) hUa, ⟨hxW, ha⟩⟩
    · exact ⟨W ∩ Ub, h, τ₁.isOpen_inter _ _ (hle₀ W hW) hUb, ⟨hxW, hb⟩⟩
    · exact ⟨W ∩ Ua ∩ Ub, h,
        τ₁.isOpen_inter _ _ (τ₁.isOpen_inter _ _ (hle₀ W hW) hUa) hUb, ⟨⟨hxW, ha⟩, hb⟩⟩

/-- Canonical boundary set `U \ int_{τ₀}(U)` of `U` relative to `τ₀`. -/
private def bdry {X : Type} (τ₀ : TopologicalSpace X) (U : Set X) : Set X :=
  U \ @interior X τ₀ U

private lemma bdry_nonempty {X : Type} {τ₀ : TopologicalSpace X} {U : Set X}
    (hU : ¬ τ₀.IsOpen U) : (bdry τ₀ U).Nonempty := by
  by_contra h
  rw [Set.not_nonempty_iff_eq_empty] at h
  have hsub : U ⊆ @interior X τ₀ U := sdiff_eq_empty.mp h
  have heq : U = @interior X τ₀ U := subset_antisymm hsub (@interior_subset X τ₀ U)
  apply hU
  rw [heq]
  exact @isOpen_interior X τ₀ U

/-- Indistinguishability of `bdry τ₀ U` under `τ₀`-open sets for an immediate extension `τ < τ₀`. -/
private lemma bdry_indist {X : Type} {τ τ₀ : TopologicalSpace X} {U W : Set X}
    (hle : τ ≤ τ₀)
    (himm : ∀ σ : TopologicalSpace X, τ ≤ σ → σ ≤ τ₀ → σ = τ ∨ σ = τ₀)
    (hU : τ.IsOpen U)
    (hW : τ₀.IsOpen W) :
    bdry τ₀ U ⊆ W ∨ Disjoint (bdry τ₀ U) W := by
  by_cases hUW : τ₀.IsOpen (U ∩ W)
  · right
    rw [Set.disjoint_left]
    intro x hxB hxW
    have hxint : x ∈ @interior X τ₀ U := by
      let _ : TopologicalSpace X := τ₀
      exact mem_interior.mpr ⟨U ∩ W, inter_subset_left, hUW, ⟨hxB.1, hxW⟩⟩
    exact hxB.2 hxint
  · left
    have hτUW : τ = simpleExt τ₀ (U ∩ W) := by
      have h1 : τ ≤ simpleExt τ₀ (U ∩ W) :=
        le_simpleExt hle (τ.isOpen_inter _ _ hU (hle W hW))
      rcases himm _ h1 (simpleExt_le τ₀ (U ∩ W)) with heq | heq
      · exact heq.symm
      · exfalso; apply hUW; rw [← heq]; exact isOpen_self_simpleExt τ₀ (U ∩ W)
    have hU' : (simpleExt τ₀ (U ∩ W)).IsOpen U := hτUW ▸ hU
    obtain ⟨O₁, O₂, hO₁, _, hEq⟩ := hU'
    intro y hy
    have hyU : y ∈ U := hy.1
    rw [hEq] at hyU
    rcases hyU with hy₁ | ⟨_, _, hyW⟩
    · exfalso
      have hyint : y ∈ @interior X τ₀ U := by
        let _ : TopologicalSpace X := τ₀
        exact mem_interior.mpr ⟨O₁, by rw [hEq]; exact subset_union_left, hO₁, hy₁⟩
      exact hy.2 hyint
    · exact hyW

/-- Step 3 trichotomy for `U_c ∈ τa ⊓ τb` at a point `x ∈ B_c`. -/
private lemma trichotomy {X : Type} {τ₀ τa τb τc : TopologicalSpace X}
    {Ua Ub Uc : Set X}
    (hle_a : τa ≤ τ₀) (hle_b : τb ≤ τ₀) (hle_c : τc ≤ τ₀)
    (himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀)
    (himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀)
    (himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀)
    (hUa : τa.IsOpen Ua) (hUa₀ : ¬ τ₀.IsOpen Ua)
    (hUb : τb.IsOpen Ub) (hUb₀ : ¬ τ₀.IsOpen Ub)
    (hUc : τc.IsOpen Uc) (hUc₀ : ¬ τ₀.IsOpen Uc)
    (hne_ac : τa ≠ τc) (hne_bc : τb ≠ τc)
    (hinf : τa ⊓ τb ≤ τc)
    {x : X} (hx : x ∈ bdry τ₀ Uc) :
    (x ∈ bdry τ₀ Ua ∧ bdry τ₀ Ua ⊂ bdry τ₀ Uc) ∨
    (x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ub ⊂ bdry τ₀ Uc) ∨
    (x ∈ bdry τ₀ Ua ∧ x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ua ∩ bdry τ₀ Ub ⊆ bdry τ₀ Uc ∧
      ∃ W : Set X, τ₀.IsOpen W ∧ bdry τ₀ Ua ⊆ W ∧ bdry τ₀ Ub ⊆ W ∧
        W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc) := by
  have hτa : τa = simpleExt τ₀ Ua := by
    rcases himm_a _ (le_simpleExt hle_a hUa) (simpleExt_le τ₀ Ua) with h | h
    · exact h.symm
    · exfalso; apply hUa₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Ua
  have hτb : τb = simpleExt τ₀ Ub := by
    rcases himm_b _ (le_simpleExt hle_b hUb) (simpleExt_le τ₀ Ub) with h | h
    · exact h.symm
    · exfalso; apply hUb₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Ub
  have hτc : τc = simpleExt τ₀ Uc := by
    rcases himm_c _ (le_simpleExt hle_c hUc) (simpleExt_le τ₀ Uc) with h | h
    · exact h.symm
    · exfalso; apply hUc₀; rw [← h]; exact isOpen_self_simpleExt τ₀ Uc
  have hdouble : (doubleExt τ₀ Ua Ub).IsOpen Uc := by
    rw [doubleExt_eq_inf, ← hτa, ← hτb]
    exact hinf Uc hUc
  -- Helper for Case I (and symmetrically Case II)
  have caseOne : ∀ (W : Set X), τ₀.IsOpen W → x ∈ W → x ∈ Ua → W ∩ Ua ⊆ Uc →
      x ∈ bdry τ₀ Ua ∧ bdry τ₀ Ua ⊂ bdry τ₀ Uc := by
    intro W hW hxW hxUa hWsub
    have hWOa : W ∩ @interior X τ₀ Ua ⊆ @interior X τ₀ Uc := by
      have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ua) :=
        τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua)
      exact @interior_maximal X τ₀ _ _
        ((inter_subset_inter_right W (@interior_subset X τ₀ Ua)).trans hWsub) hopen
    have hxBa : x ∈ bdry τ₀ Ua :=
      ⟨hxUa, fun hxOa => hx.2 (hWOa ⟨hxW, hxOa⟩)⟩
    have hBaW : bdry τ₀ Ua ⊆ W := by
      rcases bdry_indist hle_a himm_a hUa hW with h | h
      · exact h
      · exact absurd hxW (Set.disjoint_left.mp h hxBa)
    have hBaDisjOc : Disjoint (bdry τ₀ Ua) (@interior X τ₀ Uc) := by
      rcases bdry_indist hle_a himm_a hUa (@isOpen_interior X τ₀ Uc) with h | h
      · exact absurd (h hxBa) hx.2
      · exact h
    have hBaSubBc : bdry τ₀ Ua ⊆ bdry τ₀ Uc := fun y hy =>
      ⟨hWsub ⟨hBaW hy, hy.1⟩, Set.disjoint_left.mp hBaDisjOc hy⟩
    have hBaNeBc : bdry τ₀ Ua ≠ bdry τ₀ Uc := by
      intro heq
      have hUc_eq : Uc = @interior X τ₀ Uc ∪ (W ∩ Ua) := by
        ext z
        constructor
        · intro hz
          by_cases hzOc : z ∈ @interior X τ₀ Uc
          · exact Or.inl hzOc
          · have hzBc : z ∈ bdry τ₀ Uc := ⟨hz, hzOc⟩
            rw [← heq] at hzBc
            exact Or.inr ⟨hBaW hzBc, hzBc.1⟩
        · rintro (hzOc | hz)
          · exact @interior_subset X τ₀ Uc z hzOc
          · exact hWsub hz
      have hUc_a : τa.IsOpen Uc := by
        rw [hUc_eq]
        exact isOpen_union_of τa (hle_a _ (@isOpen_interior X τ₀ Uc))
          (τa.isOpen_inter _ _ (hle_a _ hW) hUa)
      have hτa_le_c : τa ≤ τc := by
        rw [hτc]; exact le_simpleExt hle_a hUc_a
      rcases himm_a τc hτa_le_c hle_c with h | h
      · exact hne_ac h.symm
      · exact hUc₀ (h ▸ hUc)
    exact ⟨hxBa, ssubset_iff_subset_ne.mpr ⟨hBaSubBc, hBaNeBc⟩⟩
  have caseTwo : ∀ (W : Set X), τ₀.IsOpen W → x ∈ W → x ∈ Ub → W ∩ Ub ⊆ Uc →
      x ∈ bdry τ₀ Ub ∧ bdry τ₀ Ub ⊂ bdry τ₀ Uc := by
    intro W hW hxW hxUb hWsub
    have hWOb : W ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc := by
      have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ub) :=
        τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ub)
      exact @interior_maximal X τ₀ _ _
        ((inter_subset_inter_right W (@interior_subset X τ₀ Ub)).trans hWsub) hopen
    have hxBb : x ∈ bdry τ₀ Ub :=
      ⟨hxUb, fun hxOb => hx.2 (hWOb ⟨hxW, hxOb⟩)⟩
    have hBbW : bdry τ₀ Ub ⊆ W := by
      rcases bdry_indist hle_b himm_b hUb hW with h | h
      · exact h
      · exact absurd hxW (Set.disjoint_left.mp h hxBb)
    have hBbDisjOc : Disjoint (bdry τ₀ Ub) (@interior X τ₀ Uc) := by
      rcases bdry_indist hle_b himm_b hUb (@isOpen_interior X τ₀ Uc) with h | h
      · exact absurd (h hxBb) hx.2
      · exact h
    have hBbSubBc : bdry τ₀ Ub ⊆ bdry τ₀ Uc := fun y hy =>
      ⟨hWsub ⟨hBbW hy, hy.1⟩, Set.disjoint_left.mp hBbDisjOc hy⟩
    have hBbNeBc : bdry τ₀ Ub ≠ bdry τ₀ Uc := by
      intro heq
      have hUc_eq : Uc = @interior X τ₀ Uc ∪ (W ∩ Ub) := by
        ext z
        constructor
        · intro hz
          by_cases hzOc : z ∈ @interior X τ₀ Uc
          · exact Or.inl hzOc
          · have hzBc : z ∈ bdry τ₀ Uc := ⟨hz, hzOc⟩
            rw [← heq] at hzBc
            exact Or.inr ⟨hBbW hzBc, hzBc.1⟩
        · rintro (hzOc | hz)
          · exact @interior_subset X τ₀ Uc z hzOc
          · exact hWsub hz
      have hUc_b : τb.IsOpen Uc := by
        rw [hUc_eq]
        exact isOpen_union_of τb (hle_b _ (@isOpen_interior X τ₀ Uc))
          (τb.isOpen_inter _ _ (hle_b _ hW) hUb)
      have hτb_le_c : τb ≤ τc := by
        rw [hτc]; exact le_simpleExt hle_b hUc_b
      rcases himm_b τc hτb_le_c hle_c with h | h
      · exact hne_bc h.symm
      · exact hUc₀ (h ▸ hUc)
    exact ⟨hxBb, ssubset_iff_subset_ne.mpr ⟨hBbSubBc, hBbNeBc⟩⟩
  obtain ⟨W, hW, hxW, hcase⟩ := hdouble x hx.1
  rcases hcase with hWsub | ⟨hxUa, hWsub⟩ | ⟨hxUb, hWsub⟩ | ⟨hxUa, hxUb, hWsub⟩
  · exfalso
    have hxOc : x ∈ @interior X τ₀ Uc := by
      let _ : TopologicalSpace X := τ₀
      exact mem_interior.mpr ⟨W, hWsub, hW, hxW⟩
    exact hx.2 hxOc
  · exact Or.inl (caseOne W hW hxW hxUa hWsub)
  · exact Or.inr <| Or.inl (caseTwo W hW hxW hxUb hWsub)
  · by_cases hxOa : x ∈ @interior X τ₀ Ua
    · refine Or.inr <| Or.inl (caseTwo (W ∩ @interior X τ₀ Ua) ?_ ⟨hxW, hxOa⟩ hxUb ?_)
      · exact τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua)
      · intro y ⟨⟨hyW, hyOa⟩, hyUb⟩
        exact hWsub ⟨⟨hyW, @interior_subset X τ₀ Ua y hyOa⟩, hyUb⟩
    · by_cases hxOb : x ∈ @interior X τ₀ Ub
      · refine Or.inl (caseOne (W ∩ @interior X τ₀ Ub) ?_ ⟨hxW, hxOb⟩ hxUa ?_)
        · exact τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ub)
        · intro y ⟨⟨hyW, hyOb⟩, hyUa⟩
          exact hWsub ⟨⟨hyW, hyUa⟩, @interior_subset X τ₀ Ub y hyOb⟩
      · right; right
        have hxBa : x ∈ bdry τ₀ Ua := ⟨hxUa, hxOa⟩
        have hxBb : x ∈ bdry τ₀ Ub := ⟨hxUb, hxOb⟩
        have hBaW : bdry τ₀ Ua ⊆ W := by
          rcases bdry_indist hle_a himm_a hUa hW with h | h
          · exact h
          · exact absurd hxW (Set.disjoint_left.mp h hxBa)
        have hBbW : bdry τ₀ Ub ⊆ W := by
          rcases bdry_indist hle_b himm_b hUb hW with h | h
          · exact h
          · exact absurd hxW (Set.disjoint_left.mp h hxBb)
        have hBaDisjOc : Disjoint (bdry τ₀ Ua) (@interior X τ₀ Uc) := by
          rcases bdry_indist hle_a himm_a hUa (@isOpen_interior X τ₀ Uc) with h | h
          · exact absurd (h hxBa) hx.2
          · exact h
        have hSub : bdry τ₀ Ua ∩ bdry τ₀ Ub ⊆ bdry τ₀ Uc := fun y ⟨hya, hyb⟩ =>
          ⟨hWsub ⟨⟨hBaW hya, hya.1⟩, hyb.1⟩, Set.disjoint_left.mp hBaDisjOc hya⟩
        have hWOaOb : W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub ⊆ @interior X τ₀ Uc := by
          have hopen : τ₀.IsOpen (W ∩ @interior X τ₀ Ua ∩ @interior X τ₀ Ub) :=
            τ₀.isOpen_inter _ _ (τ₀.isOpen_inter _ _ hW (@isOpen_interior X τ₀ Ua))
              (@isOpen_interior X τ₀ Ub)
          refine @interior_maximal X τ₀ _ _ ?_ hopen
          intro y ⟨⟨hyW, hyOa⟩, hyOb⟩
          exact hWsub ⟨⟨hyW, @interior_subset X τ₀ Ua y hyOa⟩, @interior_subset X τ₀ Ub y hyOb⟩
        exact ⟨hxBa, hxBb, hSub, W, hW, hBaW, hBbW, hWOaOb⟩

/-- Helper: `int(U₁) ∪ int(U₂) ∪ bdry(U₂)` is `τ₀`-open when `bdry(U₁) = bdry(U₂)` and
`τ₁ ⊔ τ₂ = τ₀`. -/
private lemma isOpen_int_union_bdry {X : Type} {τ₀ τ₁ τ₂ : TopologicalSpace X} {U₁ U₂ : Set X}
    (hle₁ : τ₁ ≤ τ₀) (hle₂ : τ₂ ≤ τ₀) (hsup : τ₁ ⊔ τ₂ = τ₀)
    (hU₁ : τ₁.IsOpen U₁) (hU₂ : τ₂.IsOpen U₂) (hBeq : bdry τ₀ U₁ = bdry τ₀ U₂) :
    τ₀.IsOpen (@interior X τ₀ U₁ ∪ @interior X τ₀ U₂ ∪ bdry τ₀ U₂) := by
  let O₁ := @interior X τ₀ U₁
  let O₂ := @interior X τ₀ U₂
  let B₂ := bdry τ₀ U₂
  have h1 : τ₁.IsOpen (O₁ ∪ O₂ ∪ B₂) := by
    have heq : O₁ ∪ O₂ ∪ B₂ = O₂ ∪ U₁ := by
      ext z
      simp only [mem_union]
      constructor
      · rintro ((hz | hz) | hz)
        · exact Or.inr (@interior_subset X τ₀ U₁ z hz)
        · exact Or.inl hz
        · exact Or.inr (hBeq.symm.subset hz).1
      · rintro (hz | hz)
        · exact Or.inl (Or.inr hz)
        · by_cases hzO₁ : z ∈ O₁
          · exact Or.inl (Or.inl hzO₁)
          · exact Or.inr (hBeq.subset ⟨hz, hzO₁⟩)
    rw [heq]
    exact isOpen_union_of τ₁ (hle₁ _ (@isOpen_interior X τ₀ U₂)) hU₁
  have h2 : τ₂.IsOpen (O₁ ∪ O₂ ∪ B₂) := by
    have heq : O₁ ∪ O₂ ∪ B₂ = O₁ ∪ U₂ := by
      ext z
      simp only [mem_union]
      constructor
      · rintro ((hz | hz) | hz)
        · exact Or.inl hz
        · exact Or.inr (@interior_subset X τ₀ U₂ z hz)
        · exact Or.inr hz.1
      · rintro (hz | hz)
        · exact Or.inl (Or.inl hz)
        · by_cases hzO₂ : z ∈ O₂
          · exact Or.inl (Or.inr hzO₂)
          · exact Or.inr ⟨hz, hzO₂⟩
    rw [heq]
    exact isOpen_union_of τ₂ (hle₂ _ (@isOpen_interior X τ₀ U₁)) hU₂
  have hsup_open : (τ₁ ⊔ τ₂).IsOpen (O₁ ∪ O₂ ∪ B₂) := ⟨h1, h2⟩
  rwa [hsup] at hsup_open

/-- Core contradiction from three distinct immediate extensions `τa, τb, τc < τ₀` forming `M₃`. -/
private lemma m3_contradiction {X : Type} {τ₀ τa τb τc : TopologicalSpace X}
    {Ua Ub Uc : Set X}
    (hle_a : τa ≤ τ₀) (hle_b : τb ≤ τ₀) (hle_c : τc ≤ τ₀)
    (himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀)
    (himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀)
    (himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀)
    (hne_ab : τa ≠ τb) (hne_bc : τb ≠ τc) (hne_ca : τc ≠ τa)
    (hinf_ab : τa ⊓ τb ≤ τc) (hinf_bc : τb ⊓ τc ≤ τa) (hinf_ca : τc ⊓ τa ≤ τb)
    (hsup_bc : τb ⊔ τc = τ₀) (hsup_ca : τc ⊔ τa = τ₀)
    (hUa : τa.IsOpen Ua) (hUa₀ : ¬ τ₀.IsOpen Ua)
    (hUb : τb.IsOpen Ub) (hUb₀ : ¬ τ₀.IsOpen Ub)
    (hUc : τc.IsOpen Uc) (hUc₀ : ¬ τ₀.IsOpen Uc) : False := by
  let Ba := bdry τ₀ Ua
  let Bb := bdry τ₀ Ub
  let Bc := bdry τ₀ Uc
  have hBa_ne : Ba.Nonempty := bdry_nonempty hUa₀
  have hBb_ne : Bb.Nonempty := bdry_nonempty hUb₀
  have hBc_ne : Bc.Nonempty := bdry_nonempty hUc₀
  have htri_c := fun {x : X} (hx : x ∈ Bc) =>
    trichotomy hle_a hle_b hle_c himm_a himm_b himm_c
      hUa hUa₀ hUb hUb₀ hUc hUc₀ hne_ca.symm hne_bc hinf_ab hx
  have htri_a := fun {x : X} (hx : x ∈ Ba) =>
    trichotomy hle_b hle_c hle_a himm_b himm_c himm_a
      hUb hUb₀ hUc hUc₀ hUa hUa₀ hne_ab.symm hne_ca hinf_bc hx
  have htri_b := fun {x : X} (hx : x ∈ Bb) =>
    trichotomy hle_c hle_a hle_b himm_c himm_a himm_b
      hUc hUc₀ hUa hUa₀ hUb hUb₀ hne_bc.symm hne_ab hinf_ca hx
  have hBc_sub : Bc ⊆ Ba ∪ Bb := fun x hx => by
    rcases htri_c hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hBa_sub : Ba ⊆ Bb ∪ Bc := fun x hx => by
    rcases htri_a hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hBb_sub : Bb ⊆ Bc ∪ Ba := fun x hx => by
    rcases htri_b hx with ⟨h, _⟩ | ⟨h, _⟩ | ⟨h, _, _, _⟩
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inl h
  have hinter_ne : (Ba ∩ Bb ∩ Bc).Nonempty := by
    by_contra hemp
    rw [Set.not_nonempty_iff_eq_empty] at hemp
    have hno3 : ∀ z, z ∈ Ba → z ∈ Bb → z ∈ Bc → False := fun z ha hb hc => by
      have : z ∈ (∅ : Set X) := hemp ▸ ⟨⟨ha, hb⟩, hc⟩
      exact this
    obtain ⟨x, hx⟩ := hBc_ne
    rcases htri_c hx with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨hxa, hxb, _, _⟩
    · obtain ⟨z, hzBa⟩ := hBa_ne
      have hzBc : z ∈ Bc := hss.1 hzBa
      have hzNotBb : z ∉ Bb := fun hzBb => hno3 z hzBa hzBb hzBc
      rcases htri_a hzBa with ⟨hzBb, _⟩ | ⟨_, hss'⟩ | ⟨hzBb, _, _, _⟩
      · exact hzNotBb hzBb
      · exact (hss.trans hss').ne rfl
      · exact hzNotBb hzBb
    · obtain ⟨z, hzBb⟩ := hBb_ne
      have hzBc : z ∈ Bc := hss.1 hzBb
      have hzNotBa : z ∉ Ba := fun hzBa => hno3 z hzBa hzBb hzBc
      rcases htri_b hzBb with ⟨_, hss'⟩ | ⟨hzBa, _⟩ | ⟨_, hzBa, _, _⟩
      · exact (hss.trans hss').ne rfl
      · exact hzNotBa hzBa
      · exact hzNotBa hzBa
    · exact hno3 x hxa hxb hx
  obtain ⟨x₀, ⟨hx₀a, hx₀b⟩, hx₀c⟩ := hinter_ne
  have hAB_C : Ba ∩ Bb ⊆ Bc := by
    rcases htri_c hx₀c with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hBC_A : Bb ∩ Bc ⊆ Ba := by
    rcases htri_a hx₀a with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hCA_B : Bc ∩ Ba ⊆ Bb := by
    rcases htri_b hx₀b with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, hsub, _⟩
    · exact inter_subset_left.trans hss.1
    · exact inter_subset_right.trans hss.1
    · exact hsub
  have hBa_eq_Bb : Ba = Bb := by
    apply subset_antisymm
    · intro y hy
      rcases hBa_sub hy with hyb | hyc
      · exact hyb
      · exact hCA_B ⟨hyc, hy⟩
    · intro y hy
      rcases hBb_sub hy with hyc | hya
      · exact hBC_A ⟨hy, hyc⟩
      · exact hya
  have hBb_eq_Bc : Bb = Bc := by
    apply subset_antisymm
    · intro y hy
      exact hAB_C ⟨hBa_eq_Bb.symm ▸ hy, hy⟩
    · intro y hy
      rcases hBc_sub hy with hya | hyb
      · exact hBa_eq_Bb ▸ hya
      · exact hyb
  rcases htri_c hx₀c with ⟨_, hss⟩ | ⟨_, hss⟩ | ⟨_, _, _, Wc, hWc, _, hBbWc, hWcOaOb⟩
  · exact hss.ne (hBa_eq_Bb.trans hBb_eq_Bc)
  · exact hss.ne hBb_eq_Bc
  · let Oa := @interior X τ₀ Ua
    let Ob := @interior X τ₀ Ub
    let Oc := @interior X τ₀ Uc
    let Wbc := Ob ∪ Oc ∪ Bc
    let Wca := Oa ∪ Oc ∪ Bc
    have hWbc₀ : τ₀.IsOpen Wbc :=
      isOpen_int_union_bdry hle_b hle_c hsup_bc hUb hUc hBb_eq_Bc
    have hWca₀ : τ₀.IsOpen Wca :=
      isOpen_int_union_bdry hle_a hle_c (by rw [sup_comm]; exact hsup_ca) hUa hUc
        (hBa_eq_Bb.trans hBb_eq_Bc)
    let V := Wc ∩ Wbc ∩ Wca
    have hV₀ : τ₀.IsOpen V := τ₀.isOpen_inter _ _ (τ₀.isOpen_inter _ _ hWc hWbc₀) hWca₀
    have hUc_eq : Uc = Oc ∪ V := by
      ext z
      constructor
      · intro hz
        by_cases hzOc : z ∈ Oc
        · exact Or.inl hzOc
        · have hzBc : z ∈ Bc := ⟨hz, hzOc⟩
          have hzBb : z ∈ Bb := hBb_eq_Bc.symm ▸ hzBc
          exact Or.inr ⟨⟨hBbWc hzBb, Or.inr hzBc⟩, Or.inr hzBc⟩
      · rintro (hzOc | ⟨⟨hzWc, hzWbc⟩, hzWca⟩)
        · exact @interior_subset X τ₀ Uc z hzOc
        · by_cases hzOc : z ∈ Oc
          · exact @interior_subset X τ₀ Uc z hzOc
          · by_cases hzBc : z ∈ Bc
            · exact hzBc.1
            · have hzOb : z ∈ Ob := by
                rcases hzWbc with (h | h) | h
                · exact h
                · exact absurd h hzOc
                · exact absurd h hzBc
              have hzOa : z ∈ Oa := by
                rcases hzWca with (h | h) | h
                · exact h
                · exact absurd h hzOc
                · exact absurd h hzBc
              exact @interior_subset X τ₀ Uc z (hWcOaOb ⟨⟨hzWc, hzOa⟩, hzOb⟩)
    apply hUc₀
    rw [hUc_eq]
    exact isOpen_union_of τ₀ (@isOpen_interior X τ₀ Uc) hV₀

/-- The 5-element diamond lattice `M₃` is not order-isomorphic to any interval `[t₁, t₂]` in
`TopologicalSpace X`: the negation of
`PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop`. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlNewClassicWatsonFiniteLatticeIntervalTop := by
  intro h
  obtain ⟨X, t₁, t₂, ht₁₂, ⟨e⟩⟩ := h M3
  let τ₀ : TopologicalSpace X := (e M3.top).val
  let τ₁ : TopologicalSpace X := (e M3.bot).val
  let τa : TopologicalSpace X := (e M3.a).val
  let τb : TopologicalSpace X := (e M3.b).val
  let τc : TopologicalSpace X := (e M3.c).val
  have he_le : ∀ p q : M3, p ≤ q → (e p).val ≤ (e q).val := fun p q hpq => e.monotone hpq
  have hle_a : τa ≤ τ₀ := he_le .a .top rfl
  have hle_b : τb ≤ τ₀ := he_le .b .top rfl
  have hle_c : τc ≤ τ₀ := he_le .c .top rfl
  have hbot_a : τ₁ ≤ τa := he_le .bot .a rfl
  have hbot_b : τ₁ ≤ τb := he_le .bot .b rfl
  have hbot_c : τ₁ ≤ τc := he_le .bot .c rfl
  have hne : ∀ p q : M3, p ≠ q → (e p).val ≠ (e q).val := fun p q hpq heq =>
    hpq (e.injective (Subtype.ext heq))
  have hne_a0 : τa ≠ τ₀ := hne .a .top (by decide)
  have hne_b0 : τb ≠ τ₀ := hne .b .top (by decide)
  have hne_c0 : τc ≠ τ₀ := hne .c .top (by decide)
  have hne_ab : τa ≠ τb := hne .a .b (by decide)
  have hne_bc : τb ≠ τc := hne .b .c (by decide)
  have hne_ca : τc ≠ τa := hne .c .a (by decide)
  have himm : ∀ p : M3, (∀ q : M3, p ≤ q → q = p ∨ q = M3.top) →
      ∀ σ : TopologicalSpace X, (e p).val ≤ σ → σ ≤ τ₀ → σ = (e p).val ∨ σ = τ₀ := by
    intro p hp σ h1 h2
    have hmem : t₁ ≤ σ ∧ σ ≤ t₂ :=
      ⟨(e p).prop.1.trans h1, h2.trans (e M3.top).prop.2⟩
    let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨σ, hmem⟩
    have hle' : p ≤ e.symm s := by
      rw [← e.symm_apply_apply p]
      exact e.symm.monotone h1
    rcases hp (e.symm s) hle' with hq | hq
    · left; exact congrArg Subtype.val (e.symm_apply_eq.mp hq)
    · right; exact congrArg Subtype.val (e.symm_apply_eq.mp hq)
  have himm_a : ∀ σ, τa ≤ σ → σ ≤ τ₀ → σ = τa ∨ σ = τ₀ :=
    himm .a (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have himm_b : ∀ σ, τb ≤ σ → σ ≤ τ₀ → σ = τb ∨ σ = τ₀ :=
    himm .b (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have himm_c : ∀ σ, τc ≤ σ → σ ≤ τ₀ → σ = τc ∨ σ = τ₀ :=
    himm .c (fun q hq => by cases q <;> simp [LE.le, m3Le] at hq ⊢)
  have hinf_eq : ∀ p q : M3, p ⊓ q = M3.bot → (e p).val ⊓ (e q).val = τ₁ := by
    intro p q hpq
    apply le_antisymm
    · have hmem : t₁ ≤ (e p).val ⊓ (e q).val ∧ (e p).val ⊓ (e q).val ≤ t₂ :=
        ⟨le_inf (e p).prop.1 (e q).prop.1, inf_le_left.trans (e p).prop.2⟩
      let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨(e p).val ⊓ (e q).val, hmem⟩
      have hsp' : s ≤ e p := show (e p).val ⊓ (e q).val ≤ (e p).val from inf_le_left
      have hsq' : s ≤ e q := show (e p).val ⊓ (e q).val ≤ (e q).val from inf_le_right
      have hsp : e.symm s ≤ p := by
        rw [← e.symm_apply_apply p]; exact e.symm.monotone hsp'
      have hsq : e.symm s ≤ q := by
        rw [← e.symm_apply_apply q]; exact e.symm.monotone hsq'
      have hsbot : e.symm s ≤ M3.bot := hpq ▸ le_inf hsp hsq
      have hle' : s ≤ e M3.bot := by
        have := e.monotone hsbot; simpa only [ge_iff_le, OrderIso.apply_symm_apply] using this
      exact hle'
    · exact le_inf (he_le .bot p (by cases p <;> rfl)) (he_le .bot q (by cases q <;> rfl))
  have hsup_eq : ∀ p q : M3, p ⊔ q = M3.top → (e p).val ⊔ (e q).val = τ₀ := by
    intro p q hpq
    apply le_antisymm
    · exact sup_le (he_le p .top (by cases p <;> rfl)) (he_le q .top (by cases q <;> rfl))
    · have hmem : t₁ ≤ (e p).val ⊔ (e q).val ∧ (e p).val ⊔ (e q).val ≤ t₂ :=
        ⟨(e p).prop.1.trans le_sup_left, sup_le (e p).prop.2 (e q).prop.2⟩
      let s : {t : TopologicalSpace X // t₁ ≤ t ∧ t ≤ t₂} := ⟨(e p).val ⊔ (e q).val, hmem⟩
      have hps' : e p ≤ s := show (e p).val ≤ (e p).val ⊔ (e q).val from le_sup_left
      have hqs' : e q ≤ s := show (e q).val ≤ (e p).val ⊔ (e q).val from le_sup_right
      have hps : p ≤ e.symm s := by
        rw [← e.symm_apply_apply p]; exact e.symm.monotone hps'
      have hqs : q ≤ e.symm s := by
        rw [← e.symm_apply_apply q]; exact e.symm.monotone hqs'
      have htop : M3.top ≤ e.symm s := hpq ▸ sup_le hps hqs
      have hle' : e M3.top ≤ s := by
        have := e.monotone htop; simpa only [ge_iff_le, OrderIso.apply_symm_apply] using this
      exact hle'
  have hinf_ab : τa ⊓ τb ≤ τc := (hinf_eq .a .b rfl).symm ▸ hbot_c
  have hinf_bc : τb ⊓ τc ≤ τa := (hinf_eq .b .c rfl).symm ▸ hbot_a
  have hinf_ca : τc ⊓ τa ≤ τb := (hinf_eq .c .a rfl).symm ▸ hbot_b
  have hsup_bc : τb ⊔ τc = τ₀ := hsup_eq .b .c rfl
  have hsup_ca : τc ⊔ τa = τ₀ := hsup_eq .c .a rfl
  -- Pick witnesses Ua ∈ τa \ τ₀, Ub ∈ τb \ τ₀, Uc ∈ τc \ τ₀
  have exists_witness : ∀ τ : TopologicalSpace X, τ ≤ τ₀ → τ ≠ τ₀ →
      ∃ U : Set X, τ.IsOpen U ∧ ¬ τ₀.IsOpen U := by
    intro τ hle hne'
    by_contra hall
    push Not at hall
    exact hne' (le_antisymm hle hall)
  obtain ⟨Ua, hUa, hUa₀⟩ := exists_witness τa hle_a hne_a0
  obtain ⟨Ub, hUb, hUb₀⟩ := exists_witness τb hle_b hne_b0
  obtain ⟨Uc, hUc, hUc₀⟩ := exists_witness τc hle_c hne_c0
  exact m3_contradiction hle_a hle_b hle_c himm_a himm_b himm_c
    hne_ab hne_bc hne_ca hinf_ab hinf_bc hinf_ca hsup_bc hsup_ca
    hUa hUa₀ hUb hUb₀ hUc hUc₀

end TopologyByExample.OpenProblems.Solutions.TbeOp0808

end
end _Consolidated_002

-- Source: TbeOp1231.lean
section _Consolidated_003

/-!
# Ntantu's compact-covering problem

Suppose Baire space maps continuously onto the Vietoris hyperspace of nonempty compact sets
of a Tychonoff space X. The codes of singletons map continuously onto X. Pairs of such codes
form a second-countable space, so countably many continuous functions separate the points
of X and give a continuous injection into the Hilbert cube.

Use each Baire sequence to code both a compact set K and a point of Cantor space. The
latter maps to the Hilbert cube. The codes for which the cube value lies in the image
of K form a closed set Z. The same closed-graph argument after restriction to any
closed subset of X shows that the resulting map from Z to X is continuous. Retract
Baire space onto Z. For each nonempty compact K, fixing one of its codes leaves a closed
subset of Cantor space mapping onto K. The retraction fixes every point of that compact lift.

Source: I. Ntantu, problem 26, *Topology Proceedings* 11 (1986), 418.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

section

open Set Filter Topology Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.Ntantu

abbrev B := ℕ → ℕ
abbrev H := ℕ → unitInterval
abbrev C := ℕ → Bool
abbrev K (X : Type) [TopologicalSpace X] :=
  {k : VietorisHyperspace X // IsCompact k.val}

variable {X : Type} [TopologicalSpace X]

theorem upper {f : B → K X} (hf : Continuous f) {U : Set X} (hU : IsOpen U) :
    IsOpen {a : B | (f a).val.val ⊆ U} := by
  have ho : IsOpen {k : VietorisHyperspace X | k.val ⊆ U} :=
    TopologicalSpace.GenerateOpen.basic _ (Or.inl ⟨U, hU, rfl⟩)
  exact (ho.preimage continuous_subtypeVal).preimage hf

/-- Codes of singletons give a countable separating family on the original space. -/
theorem cube_injection [T35Space X] {f : B → K X} (hf : Continuous f) (hs : Surjective f) :
    ∃ e : X → H, Continuous e ∧ Injective e := by
  classical
  let S := {a : B | ∃ x : X, (f a).val.val = {x}}
  let q (a : S) := a.property.choose
  have hq (a : S) : (f a.val).val.val = {q a} := a.property.choose_spec
  have hcq : Continuous q := by
    apply continuous_def.mpr
    intro U hU
    convert (upper hf hU).preimage
      (continuous_subtypeVal : Continuous (Subtype.val : S → B)) using 1
    ext a
    simp only [mem_preimage, preimage_ofPred_eq, hq, singleton_subset_iff, mem_ofPred_eq]
  have hsq : Surjective q := by
    intro x
    obtain ⟨a, ha⟩ := hs ⟨⟨{x}, isClosed_singleton, singleton_nonempty _⟩, isCompact_singleton⟩
    have h : (f a).val.val = {x} := by rw [ha]
    exact ⟨⟨a, x, h⟩, singleton_injective ((hq ⟨a, x, h⟩).symm.trans h)⟩
  let P := {p : S × S | q p.1 ≠ q p.2}
  let F := C(X, unitInterval)
  let V (g : F) := {p : S × S | g (q p.1) ≠ g (q p.2)}
  have ho (g : F) : IsOpen (V g) :=
    (isClosed_eq (g.continuous.comp (hcq.comp continuous_fst))
      (g.continuous.comp (hcq.comp continuous_snd))).isOpen_compl
  have hcover : P ⊆ ⋃ g : F, V g := by
    intro p hp
    obtain ⟨g, hc, hg⟩ := separatesPoints_continuous_of_t35Space_Icc hp
    exact mem_iUnion.mpr ⟨⟨g, hc⟩, hg⟩
  obtain ⟨d, hd, hh⟩ := (IsLindelof.of_coe (s := P)).elim_countable_subcover V ho hcover
  obtain ⟨v, hv⟩ := countable_iff_exists_subset_range.mp hd
  refine ⟨fun x i ↦ v i x, continuous_pi fun i ↦ (v i).continuous, ?_⟩
  intro x y he
  by_contra hxy
  obtain ⟨p, rfl⟩ := hsq x
  obtain ⟨r, rfl⟩ := hsq y
  obtain ⟨g, hg, hne⟩ := mem_iUnion₂.mp (hh (show (p, r) ∈ P from hxy))
  obtain ⟨i, rfl⟩ := hv hg
  exact hne (congrFun he i)

section

variable {T : Type} [TopologicalSpace T]
  {f : B → K X} {e : X → H} {a : T → B} {v : T → H}

def incidence (f : B → K X) (e : X → H) (a : T → B) (v : T → H) (Z : Set X) :=
  {t : T | ∃ x ∈ (f (a t)).val.val, x ∈ Z ∧ e x = v t}

/-- The graph remains closed when the possible values are restricted to any closed set. -/
theorem closed_incidence (hf : Continuous f) (he : Continuous e)
    (ha : Continuous a) (hv : Continuous v) {Z : Set X} (hZ : IsClosed Z) :
    IsClosed (incidence f e a v Z) := by
  apply isOpen_compl_iff.mp
  apply isOpen_iff_mem_nhds.mpr
  intro t ht
  let k := (f (a t)).val.val
  have hk : IsCompact (e '' (k ∩ Z)) := ((f (a t)).property.inter_right hZ).image he
  have hnot : v t ∉ e '' (k ∩ Z) := by
    rintro ⟨x, ⟨hx, hz⟩, h⟩
    exact ht ⟨x, hx, hz, h⟩
  obtain ⟨W, hW, hWc, hdis⟩ := exists_mem_nhds_isClosed_subset
    (hk.isClosed.isOpen_compl.mem_nhds hnot)
  let U := Zᶜ ∪ (e ⁻¹' W)ᶜ
  have hU : IsOpen U := hZ.isOpen_compl.union (hWc.preimage he).isOpen_compl
  have hsub : k ⊆ U := by
    intro x hx
    by_cases hz : x ∈ Z
    · exact Or.inr fun hw ↦ hdis hw ⟨x, ⟨hx, hz⟩, rfl⟩
    · exact Or.inl hz
  have hN := ((upper hf hU).preimage ha).mem_nhds hsub
  filter_upwards [hN, hv.continuousAt hW] with t' ht' hv'
  rintro ⟨x, hx, hz, hh⟩
  exact (ht' hx).elim (fun h ↦ h hz) (fun h ↦ h (show e x ∈ W by rw [hh]; exact hv'))

/-- A code in the incidence graph determines one point, continuously in the code. -/
theorem continuous_choice (hf : Continuous f) (he : Continuous e) (hinj : Injective e)
    (ha : Continuous a) (hv : Continuous v) :
    ∃ g : incidence f e a v univ → X, Continuous g ∧
      ∀ t, g t ∈ (f (a t.val)).val.val ∧ e (g t) = v t.val := by
  classical
  let g (t : incidence f e a v univ) := t.property.choose
  have hg (t) : g t ∈ (f (a t.val)).val.val ∧ e (g t) = v t.val :=
    ⟨t.property.choose_spec.1, t.property.choose_spec.2.2⟩
  refine ⟨g, continuous_iff_isClosed.mpr ?_, hg⟩
  intro Z hZ
  convert (closed_incidence hf he ha hv hZ).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : incidence f e a v univ → T)) using 1
  ext t
  constructor
  · intro h
    exact ⟨g t, (hg t).1, h, (hg t).2⟩
  · rintro ⟨x, _, hZx, hx⟩
    change g t ∈ Z
    rwa [hinj ((hg t).2.trans hx.symm)]

end

def address (t : B) : B := fun n ↦ (Equiv.boolProdNatEquivNat.symm (t n)).2
def bits (t : B) : C := fun n ↦ (Equiv.boolProdNatEquivNat.symm (t n)).1
def zip (a : B) (b : C) : B := fun n ↦ Equiv.boolProdNatEquivNat (b n, a n)

theorem address_zip (a : B) (b : C) : address (zip a b) = a := by
  funext n; simp only [address, zip, Equiv.boolProdNatEquivNat_apply, uncurry_apply_pair,
      Equiv.boolProdNatEquivNat_symm_apply, Nat.bodd_bit, Nat.div2_bit]

theorem bits_zip (a : B) (b : C) : bits (zip a b) = b := by
  funext n; simp only [bits, zip, Equiv.boolProdNatEquivNat_apply, uncurry_apply_pair,
      Equiv.boolProdNatEquivNat_symm_apply, Nat.bodd_bit, Nat.div2_bit]

theorem continuous_address : Continuous address :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : ℕ ↦
    (Equiv.boolProdNatEquivNat.symm x).2)).comp (continuous_apply n)

theorem continuous_bits : Continuous bits :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : ℕ ↦
    (Equiv.boolProdNatEquivNat.symm x).1)).comp (continuous_apply n)

theorem continuous_zip (a : B) : Continuous (zip a) :=
  continuous_pi fun n ↦ (continuous_of_discreteTopology (f := fun x : Bool ↦
    Equiv.boolProdNatEquivNat (x, a n))).comp (continuous_apply n)

/-- Retraction preserves each compact set of codes that lifts a given compact set of X. -/
theorem compact_covering [T35Space X]
    {f : B → K X} (hf : Continuous f) (hs : Surjective f) :
    ∃ g : B → X, IsCompactCoveringMap g := by
  classical
  obtain ⟨e, he, hinj⟩ := cube_injection hf hs
  let v := cantorToHilbert ∘ bits
  have hv : Continuous v := cantorToHilbert_continuous.comp continuous_bits
  let Z := incidence f e address v univ
  have hcZ : IsClosed Z := closed_incidence hf he continuous_address hv isClosed_univ
  have inZ (a : B) (b : C) (x : X) (hx : x ∈ (f a).val.val)
      (hb : cantorToHilbert b = e x) : zip a b ∈ Z :=
    ⟨x, by rwa [address_zip], mem_univ _, by simp only [comp_apply, bits_zip, hb, v]⟩
  have hnZ : Z.Nonempty := by
    let a : B := fun _ ↦ 0
    obtain ⟨x, hx⟩ := (f a).val.property.2
    obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
    exact ⟨_, inZ a b x hx hb⟩
  obtain ⟨r, hr, _, hrc⟩ := PiNat.exists_retraction_subtype_of_isClosed hcZ hnZ
  obtain ⟨g, hgc, hg⟩ := continuous_choice hf he hinj continuous_address hv
  let G := g ∘ r
  have eval (a : B) (b : C) (x : X) (hx : x ∈ (f a).val.val)
      (hb : cantorToHilbert b = e x) : G (zip a b) = x := by
    let t : Z := ⟨_, inZ a b x hx hb⟩
    have heq : G (zip a b) = g t := congrArg g (hr t)
    exact heq.trans (hinj ((hg t).2.trans (by simp only [comp_apply, bits_zip, hb, v, t])))
  refine ⟨G, hgc.comp hrc, ?_, ?_⟩
  · intro x
    obtain ⟨a, ha⟩ := hs ⟨⟨{x}, isClosed_singleton, singleton_nonempty _⟩, isCompact_singleton⟩
    obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
    exact ⟨_, eval a b x (by rw [ha]; exact mem_singleton x) hb⟩
  · intro k hk
    rcases k.eq_empty_or_nonempty with rfl | hkn
    · exact ⟨∅, isCompact_empty, image_empty _⟩
    obtain ⟨a, ha⟩ := hs ⟨⟨k, hk.isClosed, hkn⟩, hk⟩
    let s := cantorToHilbert ⁻¹' (e '' k)
    have hsc : IsCompact s :=
      ((hk.image he).isClosed.preimage cantorToHilbert_continuous).isCompact
    refine ⟨zip a '' s, hsc.image (continuous_zip a), Subset.antisymm ?_ ?_⟩
    · rintro _ ⟨_, ⟨b, ⟨x, hx, heq⟩, rfl⟩, rfl⟩
      rwa [eval a b x (by rwa [ha]) heq.symm]
    · intro x hx
      obtain ⟨b, hb⟩ := cantorToHilbert_surjective (e x)
      exact ⟨zip a b, ⟨b, ⟨x, hx, hb.symm⟩, rfl⟩, eval a b x (by rwa [ha]) hb⟩

end TopologyByExample.OpenProblems.Solutions.Ntantu

end

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

/-- Every Tychonoff space with Baire-parametrized compact hyperspace is a compact-covering
image of Baire space. -/
theorem TbeOp1231.proved :
    PearlTopologyProceedings1.PearlP26HyperspaceCompactImageOfBaireCompCov := by
  intro X _ hX
  rintro ⟨f, hf, hs⟩
  exact Ntantu.compact_covering hf hs

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_003

-- Source: TbeOp3702.lean
section _Consolidated_004

/-!
TBE-OP-3702: the product of two CFC Hausdorff spaces is CFC (Osipov 2013).

Route: CFC ⇔ H-closed (cover form) ∧ c-semiregular; both are preserved by binary products.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3702

/-- H-closed, in the finite-dense-subcover form. -/
def HClosed (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (ι : Type) (U : ι → Set X), (∀ i, IsOpen (U i)) → (∀ x, ∃ i, x ∈ U i) →
    ∃ s : Finset ι, Dense (⋃ i ∈ s, U i)

/-- c-semiregular: compact sets have arbitrarily small regular open neighbourhoods. -/
def CSR (X : Type) [TopologicalSpace X] : Prop :=
  ∀ K O : Set X, IsCompact K → IsOpen O → K ⊆ O →
    ∃ W, IsOpen W ∧ K ⊆ W ∧ interior (closure W) ⊆ O

/-- The map part of CFC. -/
def CfcMaps (X : Type) [TopologicalSpace X] : Prop :=
  ∀ (Y : Type) [TopologicalSpace Y] (f : X → Y),
      T2Space Y → Continuous f → (∀ y : Y, IsCompact (f ⁻¹' {y})) → IsClosedMap f

variable {X : Type} [TopologicalSpace X]

set_option linter.unusedSectionVars false

/-! ### H-closed and c-semiregular imply CFC -/

theorem cfcMaps_of (hH : HClosed X) (hC : CSR X) : CfcMaps X := by
  intro Y _ f hY hf hfib F hF
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  have hKF : f ⁻¹' {y} ⊆ Fᶜ := by
    intro x hx hxF
    exact hy ⟨x, hxF, hx⟩
  obtain ⟨W, hWo, hKW, hWF⟩ := hC _ _ (hfib y) hF.isOpen_compl hKF
  have hsep : ∀ z : Y, ∃ A B : Set Y, IsOpen A ∧ IsOpen B ∧ y ∈ B ∧ Disjoint A B ∧
      (z ≠ y → z ∈ A) := by
    intro z
    by_cases hz : z = y
    · exact ⟨∅, univ, isOpen_empty, isOpen_univ, mem_univ _, Set.empty_disjoint _,
        fun h => (h hz).elim⟩
    · obtain ⟨A, B, hA, hB, hzA, hyB, hAB⟩ := t2_separation hz
      exact ⟨A, B, hA, hB, hyB, hAB, fun _ => hzA⟩
  choose A B hA hB hyB hAB hzA using hsep
  obtain ⟨s, hs⟩ := hH X (fun x => interior (closure W) ∪ f ⁻¹' A (f x))
    (fun x => isOpen_interior.union ((hA _).preimage hf)) (by
      intro x
      refine ⟨x, ?_⟩
      by_cases hx : f x = y
      · exact Or.inl (hWo.subset_interior_closure (hKW hx))
      · exact Or.inr (hzA _ hx))
  have hFD : F ⊆ closure (⋃ x ∈ s, f ⁻¹' A (f x)) := by
    have hO' : IsOpen (closure W)ᶜ := isClosed_closure.isOpen_compl
    have h1 : (closure W)ᶜ ⊆ closure (⋃ x ∈ s, f ⁻¹' A (f x)) := by
      refine (hs.open_subset_closure_inter hO').trans (closure_mono ?_)
      rintro z ⟨hz1, hz2⟩
      simp only [mem_iUnion] at hz2
      obtain ⟨x, hx, hz | hz⟩ := hz2
      · exact (hz1 (interior_subset hz)).elim
      · exact mem_iUnion₂.2 ⟨x, hx, hz⟩
    intro z hz
    have : z ∈ closure (closure W)ᶜ := by
      rw [closure_compl]
      intro hzV
      exact hWF hzV hz
    exact closure_minimal h1 isClosed_closure this
  have hNo : IsOpen (⋂ x ∈ s, B (f x)) := isOpen_biInter_finset fun x _ => hB _
  have hdis : Disjoint (⋂ x ∈ s, B (f x)) (⋃ x ∈ s, A (f x)) := by
    rw [disjoint_iUnion₂_right]
    intro x hx
    exact (hAB _).symm.mono_left (biInter_subset_of_mem hx)
  refine ⟨⋂ x ∈ s, B (f x), ?_, hNo, mem_iInter₂.2 fun x _ => hyB _⟩
  intro p hN hp
  obtain ⟨z, hzF, rfl⟩ := hp
  have h2 : f z ∈ closure (⋃ x ∈ s, A (f x)) := by
    have := image_closure_subset_closure_image hf ⟨z, hFD hzF, rfl⟩
    refine closure_mono ?_ this
    rintro _ ⟨w, hw, rfl⟩
    simp only [mem_iUnion, mem_preimage] at hw ⊢
    exact hw
  exact Set.disjoint_left.1 (hdis.closure_right hNo) hN h2

/-! ### Products -/

theorem hClosed_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    (h₁ : HClosed X₁) (h₂ : HClosed X₂) : HClosed (X₁ × X₂) := by
  intro ι U hUo hcov
  have hbox : ∀ x : X₁, ∀ y : X₂, ∃ i, ∃ A : Set X₁, ∃ B : Set X₂,
      IsOpen A ∧ IsOpen B ∧ x ∈ A ∧ y ∈ B ∧ A ×ˢ B ⊆ U i := by
    intro x y
    obtain ⟨i, hi⟩ := hcov (x, y)
    obtain ⟨A, B, hA, hB, hxA, hyB, hAB⟩ := isOpen_prod_iff.1 (hUo i) x y hi
    exact ⟨i, A, B, hA, hB, hxA, hyB, hAB⟩
  choose I A B hA hB hxA hyB hAB using hbox
  have ht : ∀ x : X₁, ∃ t : Finset X₂, Dense (⋃ y ∈ t, B x y) := fun x =>
    h₂ X₂ (B x) (hB x) (fun y => ⟨y, hyB x y⟩)
  choose t ht using ht
  obtain ⟨s, hs⟩ := h₁ X₁ (fun x => ⋂ y ∈ t x, A x y)
    (fun x => isOpen_biInter_finset fun y _ => hA x y)
    (fun x => ⟨x, mem_iInter₂.2 fun y _ => hxA x y⟩)
  classical
  refine ⟨s.biUnion fun x => (t x).image (I x), ?_⟩
  rw [dense_iff_inter_open]
  rintro O hO ⟨⟨a, b⟩, hab⟩
  obtain ⟨P, Q, hP, hQ, haP, hbQ, hPQ⟩ := isOpen_prod_iff.1 hO a b hab
  obtain ⟨a', ha'P, ha'C⟩ := hs.inter_open_nonempty P hP ⟨a, haP⟩
  simp only [mem_iUnion] at ha'C
  obtain ⟨x, hx, ha'x⟩ := ha'C
  obtain ⟨b', hb'Q, hb'B⟩ := (ht x).inter_open_nonempty Q hQ ⟨b, hbQ⟩
  simp only [mem_iUnion] at hb'B
  obtain ⟨y, hy, hb'y⟩ := hb'B
  refine ⟨(a', b'), hPQ ⟨ha'P, hb'Q⟩, ?_⟩
  simp only [mem_iUnion, Finset.mem_biUnion, Finset.mem_image]
  exact ⟨I x y, ⟨x, hx, y, hy, rfl⟩, hAB x y ⟨mem_iInter₂.1 ha'x y hy, hb'y⟩⟩

theorem csr_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    [T2Space X₁] [T2Space X₂] (h₁ : CSR X₁) (h₂ : CSR X₂) : CSR (X₁ × X₂) := by
  intro G U hG hU hGU
  have hG1 : IsCompact (Prod.fst '' G) := hG.image continuous_fst
  have hG2 : IsCompact (Prod.snd '' G) := hG.image continuous_snd
  have hF : IsCompact ((Prod.fst '' G) ×ˢ (Prod.snd '' G)) := hG1.prod hG2
  have hFU : IsCompact ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    hF.inter_right hU.isClosed_compl
  have hdisj : Disjoint G ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    Set.disjoint_left.2 fun z hz h => h.2 (hGU hz)
  obtain ⟨V₀, V', hV₀, hV', hGV₀, hFV', hVV'⟩ :=
    SeparatedNhds.of_isCompact_isCompact hG hFU hdisj
  have hVo : IsOpen (V₀ ∩ U) := hV₀.inter hU
  have hGV : G ⊆ V₀ ∩ U := fun z hz => ⟨hGV₀ hz, hGU hz⟩
  have hclV : Disjoint (closure (V₀ ∩ U)) ((Prod.fst '' G) ×ˢ (Prod.snd '' G) ∩ Uᶜ) :=
    ((hVV'.symm.closure_right hV').symm.mono_left (closure_mono inter_subset_left)).mono_right
      hFV'
  have hS : IsClosed (closure (V₀ ∩ U) ∩ Uᶜ) := isClosed_closure.inter hU.isClosed_compl
  have hFS : (Prod.fst '' G) ×ˢ (Prod.snd '' G) ⊆ (closure (V₀ ∩ U) ∩ Uᶜ)ᶜ :=
    fun z hzF hzS => Set.disjoint_left.1 hclV hzS.1 ⟨hzF, hzS.2⟩
  obtain ⟨U₁, U₂, hU₁, hU₂, hGU₁, hGU₂, hU₁₂⟩ :=
    generalized_tube_lemma hG1 hG2 hS.isOpen_compl hFS
  obtain ⟨W₁, hW₁, hGW₁, hW₁U⟩ := h₁ _ _ hG1 hU₁ hGU₁
  obtain ⟨W₂, hW₂, hGW₂, hW₂U⟩ := h₂ _ _ hG2 hU₂ hGU₂
  refine ⟨(V₀ ∩ U) ∩ W₁ ×ˢ W₂, hVo.inter (hW₁.prod hW₂),
    fun z hz => ⟨hGV hz, hGW₁ ⟨z, hz, rfl⟩, hGW₂ ⟨z, hz, rfl⟩⟩, ?_⟩
  intro z hz
  have hz1 : z ∈ closure (V₀ ∩ U) := closure_mono inter_subset_left (interior_subset hz)
  have hz2 : z ∈ interior (closure (W₁ ×ˢ W₂)) :=
    interior_mono (closure_mono inter_subset_right) hz
  rw [closure_prod_eq, interior_prod_eq] at hz2
  have hz3 : z ∈ (closure (V₀ ∩ U) ∩ Uᶜ)ᶜ := hU₁₂ ⟨hW₁U hz2.1, hW₂U hz2.2⟩
  by_contra hzU
  exact hz3 ⟨hz1, hzU⟩

/-! ### CFC implies H-closed: the one-point extension -/

section Ext

variable {ι : Type} (U : ι → Set X)

/-- `X` with one extra point. -/
def Ext (_U : ι → Set X) : Type := Option X

/-- The embedding. -/
def emb (x : X) : Ext U := some x

/-- The extra point. -/
def extNone : Ext U := (none : Option X)

instance extTop : TopologicalSpace (Ext U) where
  IsOpen A := IsOpen (emb U ⁻¹' A) ∧
    (extNone U ∈ A → ∃ s : Finset ι, (closure (⋃ i ∈ s, U i))ᶜ ⊆ emb U ⁻¹' A)
  isOpen_univ := ⟨isOpen_univ, fun _ => ⟨∅, fun _ _ => trivial⟩⟩
  isOpen_inter A B hA hB := ⟨hA.1.inter hB.1, fun h => by
    classical
    obtain ⟨s, hs⟩ := hA.2 h.1
    obtain ⟨t, ht⟩ := hB.2 h.2
    refine ⟨s ∪ t, fun z hz => ⟨hs ?_, ht ?_⟩⟩
    · refine fun hz' => hz (closure_mono ?_ hz')
      intro w hw
      simp only [mem_iUnion] at hw ⊢
      obtain ⟨i, hi, h⟩ := hw
      exact ⟨i, Finset.mem_union_left _ hi, h⟩
    · refine fun hz' => hz (closure_mono ?_ hz')
      intro w hw
      simp only [mem_iUnion] at hw ⊢
      obtain ⟨i, hi, h⟩ := hw
      exact ⟨i, Finset.mem_union_right _ hi, h⟩⟩
  isOpen_sUnion S hS := ⟨by
      rw [preimage_sUnion]; exact isOpen_biUnion fun A hA => (hS A hA).1,
    fun h => by
      obtain ⟨A, hAS, hA⟩ := h
      obtain ⟨s, hs⟩ := (hS A hAS).2 hA
      exact ⟨s, hs.trans (preimage_mono (subset_sUnion_of_mem hAS))⟩⟩

theorem isOpen_ext_iff {A : Set (Ext U)} : IsOpen A ↔ (IsOpen (emb U ⁻¹' A) ∧
    (extNone U ∈ A → ∃ s : Finset ι, (closure (⋃ i ∈ s, U i))ᶜ ⊆ emb U ⁻¹' A)) := Iff.rfl

/-- Lift a set of `X`, deciding membership of the extra point by `b`. -/
def lift (S : Set X) (b : Prop) : Set (Ext U) := {p | Option.elim (p : Option X) b (· ∈ S)}

omit [TopologicalSpace X] in
theorem lift_disjoint {S T : Set X} {b c : Prop} (h : Disjoint S T) (hb : ¬ (b ∧ c)) :
    Disjoint (lift U S b) (lift U T c) := by
  rw [Set.disjoint_left]
  intro p hp hq
  match p, hp, hq with
  | none, hp, hq => exact hb ⟨hp, hq⟩
  | some x, hp, hq => exact Set.disjoint_left.1 h hp hq

theorem ext_t2 [T2Space X] (hUo : ∀ i, IsOpen (U i)) (hcov : ∀ x, ∃ i, x ∈ U i) :
    T2Space (Ext U) := by
  have key : ∀ x : X, ∃ u v : Set (Ext U), IsOpen u ∧ IsOpen v ∧ emb U x ∈ u ∧
      extNone U ∈ v ∧ Disjoint u v := by
    intro x
    obtain ⟨i, hi⟩ := hcov x
    refine ⟨lift U (U i) False, lift U (closure (U i))ᶜ True,
      (isOpen_ext_iff U).2 ⟨hUo i, fun h => h.elim⟩,
      (isOpen_ext_iff U).2 ⟨isClosed_closure.isOpen_compl, fun _ => ⟨{i}, ?_⟩⟩, hi, trivial,
      lift_disjoint U (Set.disjoint_left.2 fun z hz h => h (subset_closure hz))
        (fun h => h.1)⟩
    change (closure (⋃ j ∈ ({i} : Finset ι), U j))ᶜ ⊆ (closure (U i))ᶜ
    simp only [Finset.mem_singleton, iUnion_iUnion_eq_left, Std.le_refl]
  refine ⟨fun a b hab => ?_⟩
  match a, b, hab with
  | none, none, hab => exact (hab rfl).elim
  | none, some b, _ =>
    obtain ⟨u, v, hu, hv, hbu, hav, huv⟩ := key b
    exact ⟨v, u, hv, hu, hav, hbu, huv.symm⟩
  | some a, none, _ => exact key a
  | some a, some b, hab =>
    have hab' : a ≠ b := fun h => hab (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab'
    exact ⟨lift U u False, lift U v False, (isOpen_ext_iff U).2 ⟨hu, False.elim⟩,
      (isOpen_ext_iff U).2 ⟨hv, False.elim⟩, hau, hbv, lift_disjoint U huv (fun h => h.1)⟩

end Ext

theorem hClosed_of_cfcMaps [T2Space X] (h : CfcMaps X) : HClosed X := by
  intro ι U hUo hcov
  by_contra hnot
  push Not at hnot
  have := ext_t2 U hUo hcov
  have hcont : Continuous (emb U) := continuous_def.2 fun A hA => ((isOpen_ext_iff U).1 hA).1
  have hfib : ∀ p, IsCompact (emb U ⁻¹' {p}) := fun p =>
    Set.Subsingleton.isCompact (fun x hx y hy => Option.some_injective _ (hx.trans hy.symm))
  have hcl := h (Ext U) (emb U) inferInstance hcont hfib univ isClosed_univ
  have ho := (isOpen_ext_iff U).1 hcl.isOpen_compl
  obtain ⟨s, hs⟩ := ho.2 (by
    rintro ⟨x, -, hx⟩
    exact Option.some_ne_none x hx)
  apply hnot s
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun x => ?_)
  by_contra hx
  exact hs hx ⟨x, mem_univ _, rfl⟩

/-! ### CFC implies c-semiregular: collapsing a compact set -/

section Collapse

/-- Collapse `K` to a point. -/
def cs (K : Set X) : Setoid X where
  r x y := x = y ∨ (x ∈ K ∧ y ∈ K)
  iseqv := {
    refl := fun _ => Or.inl rfl
    symm := fun h => h.elim (fun h => Or.inl h.symm) (fun h => Or.inr ⟨h.2, h.1⟩)
    trans := fun {x y z} h1 h2 => by
      rcases h1 with rfl | ⟨hx, hy⟩
      · exact h2
      · rcases h2 with rfl | ⟨_, hz⟩
        · exact Or.inr ⟨hx, hy⟩
        · exact Or.inr ⟨hx, hz⟩ }

/-- The collapsed space. -/
def Collapse (K : Set X) : Type := Quotient (cs K)

/-- The collapsing map. -/
def cq (K : Set X) (x : X) : Collapse K := Quotient.mk (cs K) x

omit [TopologicalSpace X] in
theorem cq_eq {K : Set X} {x y : X} : cq K x = cq K y ↔ x = y ∨ (x ∈ K ∧ y ∈ K) :=
  Quotient.eq (r := cs K)

omit [TopologicalSpace X] in
theorem cq_surj (K : Set X) : Function.Surjective (cq K) := Quotient.mk_surjective

/-- `S` contains a regular open neighbourhood of `K`. -/
def Good (K S : Set X) : Prop := ∃ W, IsOpen W ∧ K ⊆ W ∧ interior (closure W) ⊆ S

instance collapseTop (K : Set X) : TopologicalSpace (Collapse K) where
  IsOpen A := IsOpen (cq K ⁻¹' A) ∧ ∀ k ∈ K, cq K k ∈ A → Good K (cq K ⁻¹' A)
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ => ⟨univ, isOpen_univ, subset_univ _,
    fun _ _ => trivial⟩⟩
  isOpen_inter A B hA hB := ⟨hA.1.inter hB.1, fun k hk h => by
    obtain ⟨W₁, h1, h1K, h1A⟩ := hA.2 k hk h.1
    obtain ⟨W₂, h2, h2K, h2B⟩ := hB.2 k hk h.2
    exact ⟨W₁ ∩ W₂, h1.inter h2, subset_inter h1K h2K, fun z hz =>
      ⟨h1A (interior_mono (closure_mono inter_subset_left) hz),
        h2B (interior_mono (closure_mono inter_subset_right) hz)⟩⟩⟩
  isOpen_sUnion S hS := ⟨by
      rw [preimage_sUnion]; exact isOpen_biUnion fun A hA => (hS A hA).1,
    fun k hk h => by
      obtain ⟨A, hAS, hA⟩ := h
      obtain ⟨W, hW, hKW, hWA⟩ := (hS A hAS).2 k hk hA
      exact ⟨W, hW, hKW, hWA.trans (preimage_mono (subset_sUnion_of_mem hAS))⟩⟩

theorem isOpen_collapse_iff {K : Set X} {A : Set (Collapse K)} :
    IsOpen A ↔ (IsOpen (cq K ⁻¹' A) ∧ ∀ k ∈ K, cq K k ∈ A → Good K (cq K ⁻¹' A)) := Iff.rfl

omit [TopologicalSpace X] in
theorem cq_preimage_image {K S : Set X} (hsat : ∀ x ∈ S, x ∈ K → K ⊆ S) :
    cq K ⁻¹' (cq K '' S) = S := by
  ext x
  constructor
  · rintro ⟨y, hy, hxy⟩
    rcases cq_eq.1 hxy with rfl | ⟨hyK, hxK⟩
    · exact hy
    · exact hsat y hy hyK hxK
  · intro hx
    exact ⟨x, hx, rfl⟩

theorem isOpen_cq_image {K S : Set X} (hS : IsOpen S) (hsat : ∀ x ∈ S, x ∈ K → K ⊆ S)
    (hgood : (∃ k ∈ K, k ∈ S) → Good K S) : IsOpen (cq K '' S) := by
  refine isOpen_collapse_iff.2 ⟨by rw [cq_preimage_image hsat]; exact hS, fun k hk h => ?_⟩
  have hkS : k ∈ S := by rw [← cq_preimage_image hsat]; exact h
  rw [cq_preimage_image hsat]
  exact hgood ⟨k, hk, hkS⟩

omit [TopologicalSpace X] in
theorem disjoint_cq_image {K S T : Set X} (hT : ∀ x ∈ T, x ∈ K → K ⊆ T)
    (h : Disjoint S T) : Disjoint (cq K '' S) (cq K '' T) := by
  rw [Set.disjoint_left]
  rintro _ ⟨x, hx, rfl⟩ hxT
  have : x ∈ T := by rw [← cq_preimage_image hT]; exact hxT
  exact Set.disjoint_left.1 h hx this

theorem collapse_t2 [T2Space X] {K : Set X} (hK : IsCompact K) : T2Space (Collapse K) := by
  have hKc : IsClosed K := hK.isClosed
  have key : ∀ a b, a ∉ K → b ∈ K → ∃ u v : Set (Collapse K), IsOpen u ∧ IsOpen v ∧
      cq K a ∈ u ∧ cq K b ∈ v ∧ Disjoint u v := by
    intro a b ha hb
    obtain ⟨A, B, hA, hB, haA, hKB, hAB⟩ :=
      SeparatedNhds.of_isCompact_isCompact isCompact_singleton hK (disjoint_singleton_left.2 ha)
    have hAK : ∀ x ∈ A, x ∉ K := fun x hx hxK => Set.disjoint_left.1 hAB hx (hKB hxK)
    have hKV : K ⊆ interior (closure B) := hKB.trans hB.subset_interior_closure
    refine ⟨cq K '' A, cq K '' interior (closure B),
      isOpen_cq_image hA (fun x hx hxK => (hAK x hx hxK).elim)
        (fun ⟨k, hk, hkA⟩ => (hAK k hkA hk).elim),
      isOpen_cq_image isOpen_interior (fun _ _ _ => hKV) (fun _ => ⟨B, hB, hKB, subset_rfl⟩),
      ⟨a, haA rfl, rfl⟩, ⟨b, hKV hb, rfl⟩,
      disjoint_cq_image (fun _ _ _ => hKV) ((hAB.closure_right hA).mono_right interior_subset)⟩
  refine ⟨fun p q hpq => ?_⟩
  obtain ⟨a, rfl⟩ := cq_surj K p
  obtain ⟨b, rfl⟩ := cq_surj K q
  by_cases ha : a ∈ K <;> by_cases hb : b ∈ K
  · exact (hpq (cq_eq.2 (Or.inr ⟨ha, hb⟩))).elim
  · obtain ⟨u, v, hu, hv, hbu, hav, huv⟩ := key b a hb ha
    exact ⟨v, u, hv, hu, hav, hbu, huv.symm⟩
  · exact key a b ha hb
  · have hab : a ≠ b := fun h => hpq (h ▸ rfl)
    obtain ⟨u, v, hu, hv, hau, hbv, huv⟩ := t2_separation hab
    have hsu : ∀ x ∈ u ∩ Kᶜ, x ∈ K → K ⊆ u ∩ Kᶜ := fun x hx hxK => (hx.2 hxK).elim
    have hsv : ∀ x ∈ v ∩ Kᶜ, x ∈ K → K ⊆ v ∩ Kᶜ := fun x hx hxK => (hx.2 hxK).elim
    exact ⟨cq K '' (u ∩ Kᶜ), cq K '' (v ∩ Kᶜ),
      isOpen_cq_image (hu.inter hKc.isOpen_compl) hsu (fun ⟨k, hk, hkS⟩ => (hkS.2 hk).elim),
      isOpen_cq_image (hv.inter hKc.isOpen_compl) hsv (fun ⟨k, hk, hkS⟩ => (hkS.2 hk).elim),
      ⟨a, ⟨hau, ha⟩, rfl⟩, ⟨b, ⟨hbv, hb⟩, rfl⟩,
      disjoint_cq_image hsv (huv.mono inter_subset_left inter_subset_left)⟩

end Collapse

theorem csr_of_cfcMaps [T2Space X] (h : CfcMaps X) : CSR X := by
  intro K O hK hO hKO
  by_contra hnot
  rcases K.eq_empty_or_nonempty with rfl | ⟨k, hk⟩
  · exact hnot ⟨∅, isOpen_empty, subset_rfl, by simp⟩
  have := collapse_t2 hK
  have hcont : Continuous (cq K) :=
    continuous_def.2 fun A hA => (isOpen_collapse_iff.1 hA).1
  have hfib : ∀ p, IsCompact (cq K ⁻¹' {p}) := by
    intro p
    obtain ⟨x, rfl⟩ := cq_surj K p
    by_cases hx : x ∈ K
    · convert hK using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, cq_eq]
      constructor
      · rintro (rfl | ⟨hy, -⟩) <;> assumption
      · intro hy
        exact Or.inr ⟨hy, hx⟩
    · convert isCompact_singleton (x := x) using 1
      ext y
      simp only [mem_preimage, mem_singleton_iff, cq_eq]
      constructor
      · rintro (rfl | ⟨-, hxK⟩)
        · rfl
        · exact (hx hxK).elim
      · rintro rfl
        exact Or.inl rfl
  have hcl := h (Collapse K) (cq K) inferInstance hcont hfib Oᶜ hO.isClosed_compl
  have hsat : ∀ x ∈ Oᶜ, x ∈ K → K ⊆ Oᶜ := fun x hx hxK => (hx (hKO hxK)).elim
  have hopen := isOpen_collapse_iff.1 hcl.isOpen_compl
  have hpre : cq K ⁻¹' (cq K '' Oᶜ)ᶜ = O := by
    rw [preimage_compl, cq_preimage_image hsat, compl_compl]
  obtain ⟨W, hW, hKW, hWO⟩ := hopen.2 k hk (by
    rw [← mem_preimage, hpre]; exact hKO hk)
  rw [hpre] at hWO
  exact hnot ⟨W, hW, hKW, hWO⟩

theorem cfcMaps_prod {X₁ X₂ : Type} [TopologicalSpace X₁] [TopologicalSpace X₂]
    [T2Space X₁] [T2Space X₂] (h₁ : CfcMaps X₁) (h₂ : CfcMaps X₂) : CfcMaps (X₁ × X₂) :=
  cfcMaps_of (hClosed_prod (hClosed_of_cfcMaps h₁) (hClosed_of_cfcMaps h₂))
    (csr_prod (csr_of_cfcMaps h₁) (csr_of_cfcMaps h₂))

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-3702. -/
public theorem proved : PearlC50ProductOfCfcSpacesIsCfc := by
  intro X₁ X₂ _ _ h₁ h₂
  obtain ⟨t1, c1⟩ := h₁
  obtain ⟨t2, c2⟩ := h₂
  exact ⟨inferInstance, cfcMaps_prod c1 c2⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3702

end _Consolidated_004

-- Source: TbeOp3784.lean
section _Consolidated_005

/-!
# Pluming degree at most `κ` gives compact sets of type at most `κ`

We prove that in a regular space `X` with a pluming `{𝒢 i : i ∈ ι}` (a family of open covers such
that, whenever `x ∈ G i ∈ 𝒢 i` for all `i`, the set `C = ⋂ i, closure (G i)` is compact and every
open set containing `C` contains a finite intersection of the sets `closure (G i)`), every compact
set `K` lies in a compact set `L` having a neighbourhood base of cardinality at most
`max ℵ₀ #ι`. The `T₁` axiom is not used.

Source question: A. García-Máynez, "A characterization of `T₃` spaces of countable type",
*Topology Proceedings* 10 (1985), 151–158: the question is on p. 152 and the definition of a
pluming on p. 153 (both read). It is also Contributed Problem A20 in E. Pearl, *Problems from
Topology Proceedings* (2003).

The argument: work in `P = K × X`, which is regular, and let `D` be the diagonal of `K`, a compact
subset of `P`. For each `i`, finitely many open sets `V` cover `K`, each with `closure V ⊆ G` for
some `G ∈ 𝒢 i`; the union of the rectangles `(K ∩ V) × V` is an open neighbourhood `R i 0` of `D`.
Regularity gives open neighbourhoods `R i (n + 1)` of `D` with `closure (R i (n + 1)) ⊆ R i n`.
Every ultrafilter containing all `R i n` converges to a point of `M = ⋂ i n, R i n`: its first
projection converges to some `p ∈ K`; for each `i` it contains one rectangle, which places `p` in
a member `G i` of `𝒢 i` whose closure lies in the second projection; the pluming condition at `p`
then makes the second projection converge to a point `q`, and `(p, q) ∈ M`. Hence `M` is compact
and every open set containing `M` contains a finite intersection of the `R i n`. Then
`L = Prod.snd '' M` and the images of the finite intersections form the required base.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. No published source recording this answer was
found; the argument may well be known. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology Cardinal TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3784

section Ultra

variable {P : Type*} [TopologicalSpace P]

/-- A point to which an ultrafilter converges lies in the closure of each member. -/
theorem mem_closure_of_ultrafilter {𝒰 : Ultrafilter P} {z : P} (h : (𝒰 : Filter P) ≤ 𝓝 z)
    {s : Set P} (hs : s ∈ 𝒰) : z ∈ closure s :=
  mem_closure_iff_nhds.2 fun _ ht => Ultrafilter.nonempty_of_mem (Filter.inter_mem (h ht) hs)

/-- An ultrafilter containing every open neighbourhood of a compact set `C` converges to a point
of `C`. -/
theorem exists_le_nhds_of_isCompact {C : Set P} (hC : IsCompact C) (𝒱 : Ultrafilter P)
    (h : ∀ W, IsOpen W → C ⊆ W → W ∈ 𝒱) : ∃ q ∈ C, (𝒱 : Filter P) ≤ 𝓝 q := by
  by_contra! hne
  have hO : ∀ q ∈ C, ∃ O : Set P, IsOpen O ∧ q ∈ O ∧ O ∉ 𝒱 := by
    intro q hq
    obtain ⟨O, hO, hOV⟩ := Filter.not_le.1 (hne q hq)
    obtain ⟨O', hO'O, hO'o, hqO'⟩ := mem_nhds_iff.1 hO
    exact ⟨O', hO'o, hqO', fun h' => hOV (mem_of_superset h' hO'O)⟩
  choose! O hOo hqO hOV using hO
  obtain ⟨t, htC, hCt⟩ :=
    hC.elim_nhds_subcover O fun q hq => (hOo q hq).mem_nhds (hqO q hq)
  have hmem := h _ (isOpen_biUnion fun q hq => hOo q (htC q hq)) hCt
  obtain ⟨q, hq, hqV⟩ := (Ultrafilter.finite_biUnion_mem_iff t.finite_toSet).1 hmem
  exact hOV q (htC q hq) hqV

end Ultra

/-- The core construction: a compact set `K` in a regular space with a pluming indexed by `ι`
lies in a compact set `L` with a neighbourhood base indexed by `Finset (ι × ℕ)`. -/
theorem exists_compact_nhds_base {X : Type} [TopologicalSpace X] [RegularSpace X] {ι : Type}
    (𝒢 : ι → Set (Set X)) (h𝒢 : ∀ i, (∀ U ∈ 𝒢 i, IsOpen U) ∧ ⋃₀ 𝒢 i = Set.univ)
    (hpl : ∀ (x : X) (G : ι → Set X), (∀ i, G i ∈ 𝒢 i ∧ x ∈ G i) →
        IsCompact (⋂ i, closure (G i)) ∧
        ∀ W : Set X, IsOpen W → (⋂ i, closure (G i)) ⊆ W →
          ∃ F : Finset ι, (⋂ i ∈ F, closure (G i)) ⊆ W)
    {K : Set X} (hK : IsCompact K) :
    ∃ L : Set X, IsCompact L ∧ K ⊆ L ∧
      ∃ B : Finset (ι × ℕ) → Set X, (∀ F, IsOpen (B F) ∧ L ⊆ B F) ∧
        ∀ W : Set X, IsOpen W → L ⊆ W → ∃ F, B F ⊆ W := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  -- Step 1: finite covers of `K` by sets whose closures lie in members of `𝒢 i`.
  have h1 : ∀ i (x : X), ∃ G V : Set X, G ∈ 𝒢 i ∧ IsOpen V ∧ x ∈ V ∧ closure V ⊆ G := by
    intro i x
    have hx : x ∈ ⋃₀ 𝒢 i := by rw [(h𝒢 i).2]; trivial
    obtain ⟨G, hG, hxG⟩ := hx
    obtain ⟨t, ht, htc, htG⟩ :=
      exists_mem_nhds_isClosed_subset (((h𝒢 i).1 G hG).mem_nhds hxG)
    exact ⟨G, interior t, hG, isOpen_interior, mem_interior_iff_mem_nhds.2 ht,
      (closure_minimal interior_subset htc).trans htG⟩
  choose G V hG hVo hxV hVG using h1
  have h2 : ∀ i, ∃ T : Finset X, K ⊆ ⋃ x ∈ T, V i x := fun i => by
    obtain ⟨T, -, hT⟩ :=
      hK.elim_nhds_subcover (V i) fun x _ => (hVo i x).mem_nhds (hxV i x)
    exact ⟨T, hT⟩
  choose T hT using h2
  let D : Set (K × X) := range fun k : K => (k, (k : X))
  have hDc : IsCompact D := isCompact_range (by fun_prop)
  let R0 : ι → Set (K × X) := fun i => ⋃ x ∈ T i, (Subtype.val ⁻¹' V i x) ×ˢ V i x
  have hR0o : ∀ i, IsOpen (R0 i) := fun i =>
    isOpen_biUnion fun x _ => ((hVo i x).preimage continuous_subtypeVal).prod (hVo i x)
  have hR0D : ∀ i, D ⊆ R0 i := by
    rintro i _ ⟨k, rfl⟩
    obtain ⟨x, hx, hkx⟩ := mem_iUnion₂.1 (hT i k.property)
    exact mem_iUnion₂.2 ⟨x, hx, hkx, hkx⟩
  -- Step 2: shrinking neighbourhoods of the diagonal.
  have hshr : ∀ S : Set (K × X), IsOpen S ∧ D ⊆ S →
      ∃ S' : Set (K × X), (IsOpen S' ∧ D ⊆ S') ∧ closure S' ⊆ S := fun S hS => by
    obtain ⟨S', h1, h2, h3⟩ := hDc.exists_isOpen_closure_subset (hS.1.mem_nhdsSet.2 hS.2)
    exact ⟨S', ⟨h1, h2⟩, h3⟩
  choose! sh hsh hshc using hshr
  let R : ι → ℕ → Set (K × X) := fun i n => sh^[n] (R0 i)
  have hRgood : ∀ i n, IsOpen (R i n) ∧ D ⊆ R i n := by
    intro i n
    induction n with
    | zero => exact ⟨hR0o i, hR0D i⟩
    | succ n ih =>
      simp only [R, Function.iterate_succ_apply'] at ih ⊢
      exact hsh _ ih
  have hRcl : ∀ i n, closure (R i (n + 1)) ⊆ R i n := by
    intro i n
    simp only [R, Function.iterate_succ_apply']
    exact hshc _ (hRgood i n)
  let M : Set (K × X) := ⋂ i, ⋂ n, R i n
  -- Step 3: ultrafilters containing every `R i n` converge to points of `M`.
  have key : ∀ 𝒰 : Ultrafilter (K × X), (∀ i n, R i n ∈ 𝒰) →
      ∃ z ∈ M, (𝒰 : Filter (K × X)) ≤ 𝓝 z := by
    intro 𝒰 h𝒰
    obtain ⟨p, -, hp⟩ := isCompact_univ.ultrafilter_le_nhds (𝒰.map Prod.fst) (by simp)
    have hj : ∀ i, ∃ x ∈ T i, (Subtype.val ⁻¹' V i x) ×ˢ V i x ∈ 𝒰 := fun i =>
      (Ultrafilter.finite_biUnion_mem_iff (T i).finite_toSet).1 (h𝒰 i 0)
    choose j hjT hj𝒰 using hj
    have hpG : ∀ i, G i (j i) ∈ 𝒢 i ∧ (p : X) ∈ G i (j i) := fun i => by
      refine ⟨hG i (j i), hVG i (j i) ?_⟩
      have hmem : Subtype.val ⁻¹' V i (j i) ∈ 𝒰.map Prod.fst :=
        Ultrafilter.mem_map.2 (mem_of_superset (hj𝒰 i) fun z hz => hz.1)
      exact map_mem_closure continuous_subtypeVal (mem_closure_of_ultrafilter hp hmem)
        fun z hz => hz
    obtain ⟨hCc, hCW⟩ := hpl p (fun i => G i (j i)) hpG
    obtain ⟨q, -, hq⟩ := exists_le_nhds_of_isCompact hCc (𝒰.map Prod.snd)
      fun W hW hCW' => by
        obtain ⟨F, hF⟩ := hCW W hW hCW'
        refine mem_of_superset ((Filter.biInter_finset_mem F).2 fun i _ => ?_) hF
        exact Ultrafilter.mem_map.2 (mem_of_superset (hj𝒰 i) fun z hz =>
          subset_closure (hVG i (j i) (subset_closure hz.2)))
    have hz : (𝒰 : Filter (K × X)) ≤ 𝓝 (p, q) := by
      rw [nhds_prod_eq]
      rw [Ultrafilter.coe_map] at hp hq
      exact le_prod.2 ⟨hp, hq⟩
    refine ⟨(p, q), mem_iInter₂.2 fun i n => hRcl i n ?_, hz⟩
    exact mem_closure_of_ultrafilter hz (h𝒰 i (n + 1))
  -- Step 4: `M` is compact and has the finite intersections of the `R i n` as a base.
  have hMc : IsCompact M := isCompact_iff_ultrafilter_le_nhds'.2 fun 𝒰 hM =>
    key 𝒰 fun i n => mem_of_superset hM (iInter_subset_of_subset i (iInter_subset _ n))
  let RF : Finset (ι × ℕ) → Set (K × X) := fun F => ⋂ a ∈ F, R a.1 a.2
  have hfin : ∀ O : Set (K × X), IsOpen O → M ⊆ O → ∃ F, RF F ⊆ O := by
    intro O hO hMO
    by_contra! hne
    let f : Finset (ι × ℕ) → Filter (K × X) := fun F => 𝓟 (RF F \ O)
    have hd : Directed (· ≥ ·) f := by
      apply Antitone.directed_ge
      intro F F' hFF'
      exact principal_mono.2 (sdiff_subset_sdiff_left (biInter_subset_biInter_left hFF'))
    have : NeBot (⨅ F, f F) :=
      iInf_neBot_of_directed' hd fun F => principal_neBot_iff.2 (sdiff_nonempty.2 (hne F))
    let 𝒰 := Ultrafilter.of (⨅ F, f F)
    have hmem : ∀ F, RF F \ O ∈ 𝒰 := fun F =>
      Ultrafilter.of_le (⨅ F, f F) (mem_iInf_of_mem F (mem_principal_self _))
    obtain ⟨z, hzM, hz⟩ := key 𝒰 fun i n =>
      mem_of_superset (hmem {(i, n)}) fun w hw => by simpa only [Finset.mem_singleton,
          iInter_iInter_eq_left, RF] using hw.1
    have h1 : O ∈ 𝒰 := hz (hO.mem_nhds (hMO hzM))
    have h2 : Oᶜ ∈ 𝒰 := mem_of_superset (hmem ∅) fun w hw => hw.2
    exact Ultrafilter.compl_notMem_iff.2 h1 h2
  -- Step 5: project to `X`.
  refine ⟨Prod.snd '' M, hMc.image continuous_snd, fun k hk =>
    ⟨(⟨k, hk⟩, k), mem_iInter₂.2 fun i n => (hRgood i n).2 ⟨⟨k, hk⟩, rfl⟩, rfl⟩,
    fun F => Prod.snd '' RF F, fun F => ⟨isOpenMap_snd _
      (isOpen_biInter_finset fun a _ => (hRgood a.1 a.2).1),
      image_mono (subset_iInter₂ fun a _ =>
        iInter_subset_of_subset a.1 (iInter_subset _ a.2))⟩, ?_⟩
  intro W hW hLW
  obtain ⟨F, hF⟩ := hfin (Prod.snd ⁻¹' W) (hW.preimage continuous_snd)
    fun z hz => hLW ⟨z, hz, rfl⟩
  exact ⟨F, image_subset_iff.2 hF⟩

/-- `#(Finset (ι × ℕ)) ≤ κ` for every infinite `κ ≥ #ι`. -/
theorem mk_finset_prod_nat_le {ι : Type} {κ : Cardinal.{0}} (hι : #ι ≤ κ) (hκ : ℵ₀ ≤ κ) :
    #(Finset (ι × ℕ)) ≤ κ := by
  classical
  calc #(Finset (ι × ℕ)) ≤ #(List (ι × ℕ)) :=
        mk_le_of_surjective (f := List.toFinset) fun s => ⟨s.toList, Finset.toList_toFinset s⟩
    _ ≤ max ℵ₀ #(ι × ℕ) := mk_list_le_max _
    _ ≤ κ := by
      refine max_le hκ ?_
      rw [mk_prod, lift_id, lift_id, mk_nat]
      exact (mul_le_mul' hι hκ).trans (mul_eq_self hκ).le

/-- García-Máynez's question (Pearl A20) has a positive answer: in a regular space of pluming
degree at most `κ`, every compact set lies in a compact set with a neighbourhood base of
cardinality at most `κ`. -/
theorem proved : PearlTopologyProceedings1.PearlA20PlumingDegreeCompactNeighborhoodBase := by
  intro X _ κ hreg _ hκ hpl K hK
  obtain ⟨ι, 𝒢, hι, h𝒢, hpl⟩ := hpl
  obtain ⟨L, hL, hKL, B, hB, hBW⟩ := exists_compact_nhds_base 𝒢 h𝒢 hpl hK
  refine ⟨L, hL, hKL, range B, mk_range_le.trans (mk_finset_prod_nat_le hι hκ), ?_, ?_⟩
  · rintro _ ⟨F, rfl⟩
    exact hB F
  · intro W hW hLW
    obtain ⟨F, hF⟩ := hBW W hW hLW
    exact ⟨B F, ⟨F, rfl⟩, hF⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3784

end
end _Consolidated_005

-- Source: TbeOp3878.lean
section _Consolidated_006

/-!
# Resolution of TBE-OP-3878

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Topology Filter Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3878

/-- Neighbourhoods in `J → ℝ` contain a box on finitely many coordinates. -/
lemma box_of_nhds {J : Type} (g : J → ℝ) {W : Set (J → ℝ)} (hW : W ∈ 𝓝 g) :
    ∃ L : Finset J, ∃ ε > 0, ∀ y : J → ℝ, (∀ j ∈ L, |y j - g j| < ε) → y ∈ W := by
  rw [nhds_pi, Filter.mem_pi'] at hW
  obtain ⟨I, t, ht, hsub⟩ := hW
  have : ∀ i, ∃ δ > 0, Metric.ball (g i) δ ⊆ t i := fun i => Metric.mem_nhds_iff.1 (ht i)
  choose δ hδ hball using this
  have hev : ∀ᶠ ε in 𝓝[>] (0:ℝ), ∀ i ∈ I, ε < δ i :=
    (Finset.eventually_all I).2 fun i _ => nhdsWithin_le_nhds (gt_mem_nhds (hδ i))
  obtain ⟨ε, hε, hεpos⟩ := (hev.and (self_mem_nhdsWithin (s := Ioi (0:ℝ)))).exists
  refine ⟨I, ε, hεpos, fun y hy => hsub fun i hi => hball i ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact (hy i hi).trans (hε i hi)

/-- Continuity of a real function on a subspace of `J → ℝ` at a point, via finitely many
coordinates. -/
lemma loc_of_cont {J : Type} {P : (J → ℝ) → Prop} (φ : {f // P f} → ℝ) (hφ : Continuous φ)
    (z : {f // P f}) (ε : ℝ) (hε : 0 < ε) :
    ∃ L : Finset J, ∀ w : {f // P f}, (∀ j ∈ L, w.val j = z.val j) → |φ w - φ z| < ε := by
  have h : φ ⁻¹' Metric.ball (φ z) ε ∈ 𝓝 z := hφ.continuousAt (Metric.ball_mem_nhds _ hε)
  rw [mem_nhds_subtype] at h
  obtain ⟨u, hu, hus⟩ := h
  obtain ⟨L, δ, hδ, hL⟩ := box_of_nhds _ hu
  refine ⟨L, fun w hw => ?_⟩
  have : w ∈ φ ⁻¹' Metric.ball (φ z) ε := hus (hL _ fun j hj => by simp [hw j hj, hδ])
  simpa only [gt_iff_lt, mem_preimage, Metric.mem_ball, Real.dist_eq] using this

lemma tests_countable {J : Type} {D : Set J} (hD : D.Countable) :
    {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ D}.Countable := by
  have h := (Set.countable_ofPred_finite_subset (hD.prod (Set.countable_univ (α := ℚ)))).preimage
    (f := ((↑) : Finset (J × ℚ) → Set (J × ℚ))) Finset.coe_injective
  refine h.mono fun s hs => ?_
  exact ⟨s.finite_toSet, fun p hp => ⟨hs p hp, trivial⟩⟩

/-- The closing-off lemma. -/
lemma closing {J : Type} (w : Finset (J × ℚ) → ℕ → Set J) (hw : ∀ s n, (w s n).Countable) :
    ∃ C : Set J, C.Countable ∧
      ∀ s : Finset (J × ℚ), (∀ p ∈ s, p.1 ∈ C) → ∀ n, w s n ⊆ C := by
  let seq : ℕ → Set J := fun k => Nat.rec ∅
    (fun _ D => D ∪ ⋃ s ∈ {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ D}, ⋃ n : ℕ, w s n) k
  have hseq0 : seq 0 = ∅ := rfl
  have hseqS : ∀ k, seq (k + 1) =
      seq k ∪ ⋃ s ∈ {s : Finset (J × ℚ) | ∀ p ∈ s, p.1 ∈ seq k}, ⋃ n : ℕ, w s n := fun k => rfl
  have hcount : ∀ k, (seq k).Countable := by
    intro k
    induction k with
    | zero => rw [hseq0]; exact Set.countable_empty
    | succ k ih =>
      rw [hseqS]
      exact ih.union ((tests_countable ih).biUnion fun s _ => Set.countable_iUnion fun n => hw s n)
  have hmono : Monotone seq := monotone_nat_of_le_succ fun k => by
    rw [hseqS]; exact Set.subset_union_left
  refine ⟨⋃ k, seq k, Set.countable_iUnion hcount, fun s hs n => ?_⟩
  have hfin : ∃ k, ∀ p ∈ s, p.1 ∈ seq k := by
    classical
    induction s using Finset.induction_on with
    | empty => exact ⟨0, by simp only [Finset.notMem_empty, IsEmpty.forall_iff, implies_true]⟩
    | insert a s _ ih =>
      obtain ⟨k, hk⟩ := ih fun p hp => hs p (Finset.mem_insert_of_mem hp)
      obtain ⟨k', hk'⟩ := Set.mem_iUnion.1 (hs a (Finset.mem_insert_self a s))
      refine ⟨max k k', fun p hp => ?_⟩
      rcases Finset.mem_insert.1 hp with rfl | hp
      · exact hmono (le_max_right _ _) hk'
      · exact hmono (le_max_left _ _) (hk p hp)
  obtain ⟨k, hk⟩ := hfin
  intro j hj
  refine Set.mem_iUnion.2 ⟨k + 1, ?_⟩
  rw [hseqS]
  exact Or.inr (Set.mem_biUnion (x := s) hk (Set.mem_iUnion.2 ⟨n, hj⟩))

/-- `C_p(I | X)` for the Fortissimo space: functions constant off a countable set. -/
abbrev ZZ (I : Type) := {f : I → ℝ // ∃ c : ℝ, {i : I | f i ≠ c}.Countable}

/-- The `Σ`-product of real lines about `0`. -/
abbrev SS (J : Type) := {f : J → ℝ // {x : J | f x ≠ 0}.Countable}

lemma cmem {I : Type} (f : I → ℝ) (T : Set I) (hT : T.Countable) (h : ∀ i ∉ T, f i = 0) :
    ∃ c : ℝ, {i | f i ≠ c}.Countable :=
  ⟨0, hT.mono fun i hi => by by_contra h'; exact hi (h i h')⟩

/-- Part A: the space of functions constant off a countable set is not normal. -/
theorem not_normal {I : Type} (X1 X2 : Set I) (h1 : ¬ X1.Countable) (h2 : ¬ X2.Countable)
    (hd : Disjoint X1 X2) : ¬ NormalSpace (ZZ I) := by
  classical
  intro hN
  let F1 : Set (ZZ I) := {f | ∀ i ∈ X1, f.val i = 0}
  let F2 : Set (ZZ I) := {f | ∀ i ∈ X2, f.val i = 1}
  have hF1 : IsClosed F1 := by
    simp only [F1, Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hF2 : IsClosed F2 := by
    simp only [F2, Set.ofPred_forall]
    exact isClosed_iInter fun i => isClosed_iInter fun _ =>
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hdis : Disjoint F1 F2 := by
    rw [Set.disjoint_left]
    intro f hf1 hf2
    obtain ⟨c, hc⟩ := f.property
    obtain ⟨i, hi1, hic⟩ : ∃ i ∈ X1, f.val i = c := by
      by_contra h; push Not at h; exact h1 (hc.mono fun i hi => h i hi)
    obtain ⟨j, hj2, hjc⟩ : ∃ j ∈ X2, f.val j = c := by
      by_contra h; push Not at h; exact h2 (hc.mono fun i hi => h i hi)
    have a := hf1 i hi1
    have b := hf2 j hj2
    linarith
  obtain ⟨φ, hφ0, hφ1, -⟩ := exists_continuous_zero_one_of_isClosed hF1 hF2 hdis
  have loc : ∀ (z : ZZ I) (ε : ℝ), 0 < ε →
      ∃ L : Finset I, ∀ w : ZZ I, (∀ j ∈ L, w.val j = z.val j) → |φ w - φ z| < ε :=
    fun z ε hε => loc_of_cont φ φ.continuous z ε hε
  let dfun : Finset I → I → ℝ := fun s i => if i ∈ s then 1 else 0
  let d : Finset I → ZZ I := fun s =>
    ⟨dfun s, cmem _ (↑s) s.countable_toSet fun i hi => by
      simp only [Finset.mem_coe] at hi; simp only [hi, ↓reduceIte, dfun]⟩
  choose K hK using fun (s : Finset (I × ℚ)) (n : ℕ) =>
    loc (d (s.image Prod.fst)) (1 / ((n : ℝ) + 1)) (by positivity)
  obtain ⟨C, hCc, hC⟩ := closing (fun s n => (K s n : Set I)) (fun s n => (K s n).countable_toSet)
  -- the key claim: `φ x = φ x_C` for finitely supported 0/1 functions
  have claim : ∀ (x : ZZ I) (S : Finset I), (∀ i ∉ S, x.val i = 0) →
      (∀ i, x.val i = 0 ∨ x.val i = 1) → ∀ z : ZZ I,
      (∀ i, z.val i = if i ∈ C then x.val i else 0) → φ x = φ z := by
    intro x S hS h01 z hz
    by_contra hne
    have hpos : 0 < |φ x - φ z| := abs_pos.2 (sub_ne_zero.2 hne)
    set ε := |φ x - φ z| / 3 with hεdef
    have hε : 0 < ε := by positivity
    obtain ⟨M, hM⟩ := loc x ε hε
    obtain ⟨L, hL⟩ := loc z ε hε
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
    let T : Finset I := (M ∪ L).filter (fun j => j ∈ C ∧ x.val j = 1)
    let s : Finset (I × ℚ) := T.image (fun j => (j, (0 : ℚ)))
    have hsT : s.image Prod.fst = T := by
      ext j; simp only [Finset.mem_image, exists_exists_and_eq_and, exists_eq_right, s]
    have hsC : ∀ p ∈ s, p.1 ∈ C := by
      intro p hp
      simp only [s, Finset.mem_image] at hp
      obtain ⟨j, hj, rfl⟩ := hp
      exact (Finset.mem_filter.1 hj).2.1
    have hKC := hC s hsC n
    have hKd := hK s n
    rw [hsT] at hKd
    let wfun : I → ℝ := fun i => if i ∈ M ∧ i ∉ C then x.val i else dfun T i
    let w : ZZ I := ⟨wfun, cmem _ (↑S ∪ ↑T) (S.countable_toSet.union T.countable_toSet) (by
      intro i hi
      simp only [Set.mem_union, Finset.mem_coe, not_or] at hi
      simp only [wfun, dfun, hi.2, ite_false]
      split_ifs <;> simp [hS i hi.1])⟩
    have e1 : |φ w - φ x| < ε := hM w fun j hj => by
      simp only [w, wfun, dfun, T, Finset.mem_filter, Finset.mem_union, hj, true_or, true_and]
      by_cases hjC : j ∈ C
      · simp only [hjC, not_true_eq_false, ite_false, true_and]
        rcases h01 j with h | h <;> simp [h]
      · simp only [hjC, not_false_eq_true, ↓reduceIte, ne_eq]
    have e2 : |φ w - φ (d T)| < 1 / ((n : ℝ) + 1) := hKd w fun j hj => by
      have jC : j ∈ C := hKC hj
      simp only [ne_eq, jC, not_true_eq_false, and_false, ↓reduceIte, wfun, w, d]
    have e3 : |φ (d T) - φ z| < ε := hL (d T) fun j hj => by
      rw [hz j]
      simp only [d, dfun, T, Finset.mem_filter, Finset.mem_union, hj, or_true, true_and]
      by_cases hjC : j ∈ C
      · simp only [hjC, true_and, ite_true]
        rcases h01 j with h | h <;> simp [h]
      · simp only [hjC, ne_eq, false_and, ↓reduceIte]
    rw [abs_lt] at e1 e2 e3
    have : |φ x - φ z| < 3 * ε := by rw [abs_lt]; constructor <;> linarith
    linarith
  -- the contradiction
  let vfun : I → ℝ := fun i => if i ∈ C ∧ i ∈ X1 then 0 else 1
  have hv : ∃ c : ℝ, {i | vfun i ≠ c}.Countable :=
    ⟨1, hCc.mono fun i hi => by
      by_contra h; apply hi; simp only [h, false_and, ↓reduceIte, vfun]⟩
  let v : ZZ I := ⟨vfun, hv⟩
  let u : ZZ I := ⟨fun i => if i ∈ C then vfun i else 0, cmem _ C hCc fun i hi => by simp [hi]⟩
  have hv1 : φ v = 1 := hφ1 (show v ∈ F2 from fun i hi => by
    have : i ∉ X1 := fun h => Set.disjoint_left.1 hd h hi
    simp only [this, and_false, ↓reduceIte, vfun, v])
  have hu0 : φ u = 0 := hφ0 (show u ∈ F1 from fun i hi => by
    simp only [u, vfun]; split_ifs <;> simp_all)
  obtain ⟨M, hM⟩ := loc v (1/4) (by norm_num)
  obtain ⟨L, hL⟩ := loc u (1/4) (by norm_num)
  let N := M ∪ L
  let vN : ZZ I := ⟨fun i => if i ∈ N then vfun i else 0,
    cmem _ (↑N) N.countable_toSet fun i hi => by
      simp only [Finset.mem_coe] at hi; simp only [hi, ↓reduceIte]⟩
  let vNC : ZZ I := ⟨fun i => if i ∈ C then vN.val i else 0, cmem _ C hCc fun i hi => by simp [hi]⟩
  have hA : |φ vN - φ v| < 1/4 := hM vN fun j hj => by
    change (if j ∈ N then vfun j else 0) = vfun j
    simp only [Finset.mem_union, hj, true_or, ↓reduceIte, N]
  have hB : |φ vNC - φ u| < 1/4 := hL vNC fun j hj => by
    simp only [vNC, vN, u, N, Finset.mem_union, hj, or_true, ite_true]
  have hcl : φ vN = φ vNC := claim vN N (fun i hi => by simp only [hi, ↓reduceIte, vN])
    (fun i => by simp only [vN, vfun]; split_ifs <;> simp) vNC (fun i => rfl)
  rw [hv1] at hA
  rw [hu0, ← hcl] at hB
  rw [abs_lt] at hA hB
  linarith [hA.1, hB.2]

/-- Part B: `Σ`-products of real lines are normal. -/
theorem normal_SS (J : Type) : NormalSpace (SS J) := by
  classical
  refine ⟨fun F G hF hG hFG => ?_⟩
  let box : Finset (J × ℚ) → ℕ → Set (J → ℝ) :=
    fun s n => {y | ∀ p ∈ s, |y p.1 - p.2| < 1 / ((n : ℝ) + 1)}
  have hw : ∀ (P : Set (SS J)) (s : Finset (J × ℚ)) (n : ℕ), ∃ W : Set J, W.Countable ∧
      ((∃ y ∈ P, y.val ∈ box s n) → ∃ y ∈ P, y.val ∈ box s n ∧ ∀ j, y.val j ≠ 0 → j ∈ W) := by
    intro P s n
    by_cases h : ∃ y ∈ P, y.val ∈ box s n
    · obtain ⟨y, hy, hyb⟩ := h
      exact ⟨_, y.property, fun _ => ⟨y, hy, hyb, fun j hj => hj⟩⟩
    · exact ⟨∅, Set.countable_empty, fun h' => absurd h' h⟩
  choose WF hWFc hWF using hw F
  choose WG hWGc hWG using hw G
  obtain ⟨A, hAc, hA⟩ :=
    closing (fun s n => WF s n ∪ WG s n) (fun s n => (hWFc s n).union (hWGc s n))
  have : Countable A := hAc.to_subtype
  let r : SS J → (A → ℝ) := fun x a => x.val a
  have hr : Continuous r :=
    continuous_pi fun a => (continuous_apply (a : J)).comp continuous_subtypeVal
  let ext : (A → ℝ) → SS J := fun a =>
    ⟨fun j => if h : j ∈ A then a ⟨j, h⟩ else 0,
      hAc.mono (by intro j hj; by_contra h; simp [h] at hj)⟩
  have key : ∀ P : Set (SS J), IsClosed P →
      (∀ s n, (∀ p ∈ s, p.1 ∈ A) → (∃ y ∈ P, y.val ∈ box s n) →
        ∃ y ∈ P, y.val ∈ box s n ∧ ∀ j, y.val j ≠ 0 → j ∈ A) →
      ∀ a ∈ closure (r '' P), ext a ∈ P := by
    intro P hP hWP a ha
    apply hP.closure_subset
    rw [mem_closure_iff_nhds]
    intro W hW
    rw [nhds_subtype_eq_comap, Filter.mem_comap] at hW
    obtain ⟨W', hW', hW'W⟩ := hW
    obtain ⟨L, ε, hε, hLW⟩ := box_of_nhds _ hW'
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (half_pos hε)
    set η : ℝ := 1 / ((n : ℝ) + 1) with hηdef
    have hη : 0 < η := by positivity
    have hq : ∀ j : J, ∃ q : ℚ, |(ext a).val j - q| < η / 2 := fun j => by
      obtain ⟨q, h1, h2⟩ := exists_rat_btwn
        (show (ext a).val j - η / 2 < (ext a).val j + η / 2 by linarith)
      exact ⟨q, by rw [abs_lt]; constructor <;> linarith⟩
    choose q hq using hq
    have hnb : ∀ᶠ b in 𝓝 a, ∀ j ∈ L, ∀ h : j ∈ A, |b ⟨j, h⟩ - a ⟨j, h⟩| < η / 2 := by
      rw [Finset.eventually_all]
      intro j _
      by_cases hj : j ∈ A
      · have := (continuous_apply (⟨j, hj⟩ : A)).continuousAt.eventually
          (Metric.ball_mem_nhds (a ⟨j, hj⟩) (half_pos hη))
        filter_upwards [this] with b hb h'
        simpa only [Real.dist_eq] using hb
      · exact Filter.Eventually.of_forall fun b h => absurd h hj
    obtain ⟨_, hbx, ⟨x, hxP, rfl⟩⟩ := mem_closure_iff_nhds.1 ha _ hnb
    let s : Finset (J × ℚ) := (L.filter (· ∈ A)).image (fun j => (j, q j))
    have hsA : ∀ p ∈ s, p.1 ∈ A := by
      intro p hp
      simp only [s, Finset.mem_image, Finset.mem_filter] at hp
      obtain ⟨j, ⟨_, hjA⟩, rfl⟩ := hp
      exact hjA
    have hxb : x.val ∈ box s n := by
      intro p hp
      simp only [s, Finset.mem_image, Finset.mem_filter] at hp
      obtain ⟨j, ⟨hjL, hjA⟩, rfl⟩ := hp
      have h1 := hbx j hjL hjA
      have h2 := hq j
      simp only [ext, dite_eq_left hjA] at h2
      simp only [r] at h1
      rw [abs_lt] at h1 h2 ⊢
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    obtain ⟨y, hyP, hyb, hysupp⟩ := hWP s n hsA ⟨x, hxP, hxb⟩
    refine ⟨y, hW'W (hLW _ ?_), hyP⟩
    intro j hj
    by_cases hjA : j ∈ A
    · have h1 := hyb (j, q j) (Finset.mem_image_of_mem _ (Finset.mem_filter.2 ⟨hj, hjA⟩))
      have h2 := hq j
      rw [abs_lt] at h1 h2 ⊢
      constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]
    · have hy0 : y.val j = 0 := by
        by_contra h; exact hjA (hysupp j h)
      simp only [ne_eq, hy0, hjA, ↓reduceDIte, sub_self, abs_zero, hε]
  have hFext := key F hF fun s n hs h => by
    obtain ⟨y, hy, hyb, hys⟩ := hWF s n h
    exact ⟨y, hy, hyb, fun j hj => hA s hs n (Or.inl (hys j hj))⟩
  have hGext := key G hG fun s n hs h => by
    obtain ⟨y, hy, hyb, hys⟩ := hWG s n h
    exact ⟨y, hy, hyb, fun j hj => hA s hs n (Or.inr (hys j hj))⟩
  have hdisj : Disjoint (closure (r '' F)) (closure (r '' G)) :=
    Set.disjoint_left.2 fun a h1 h2 => Set.disjoint_left.1 hFG (hFext a h1) (hGext a h2)
  obtain ⟨U, V, hU, hV, hFU, hGV, hUV⟩ := normal_separation isClosed_closure isClosed_closure hdisj
  exact ⟨r ⁻¹' U, r ⁻¹' V, hU.preimage hr, hV.preimage hr,
    fun x hx => hFU (subset_closure ⟨x, hx, rfl⟩),
    fun x hx => hGV (subset_closure ⟨x, hx, rfl⟩), hUV.preimage r⟩

open TopologyByExample.OpenProblems.PearlTopologyProceedings1 in
/-- Verified resolution of TBE-OP-3878. -/
public theorem disproved : ¬ PearlL42FortissimoRestrictionCpHomeoSigmaProd := by
  intro h
  have hR : ¬ Countable (ℝ ⊕ ℝ) := by
    intro hc
    exact Cardinal.not_countable_real (Set.countable_univ_iff.2
      (Function.Injective.countable (Sum.inl_injective : Function.Injective (Sum.inl : ℝ → ℝ ⊕ ℝ))))
  obtain ⟨e⟩ := h (ℝ ⊕ ℝ) hR
  have := normal_SS (Option (ℝ ⊕ ℝ))
  have h1 : ¬ (Set.range (Sum.inl : ℝ → ℝ ⊕ ℝ)).Countable := by
    intro hc
    apply Cardinal.not_countable_real
    simpa only [preimage_range] using hc.preimage Sum.inl_injective
  have h2 : ¬ (Set.range (Sum.inr : ℝ → ℝ ⊕ ℝ)).Countable := by
    intro hc
    apply Cardinal.not_countable_real
    simpa only [preimage_range] using hc.preimage Sum.inr_injective
  have hd : Disjoint (Set.range (Sum.inl : ℝ → ℝ ⊕ ℝ)) (Set.range Sum.inr) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, rfl⟩ ⟨b, hb⟩
    cases hb
  exact not_normal _ _ h1 h2 hd e.isClosedEmbedding.normalSpace

end TopologyByExample.OpenProblems.Solutions.TbeOp3878

end _Consolidated_006

-- Source: TbeOp4263.lean
section _Consolidated_007

/-!
# TBE-OP-4263: a closed section of `□^ω (ℕ^ℕ)` with dense image in `∇^ω (ℕ^ℕ)`

Lawrence's Problem P30 (Pearl, *Problems from Topology Proceedings*, Contributed Problems,
p. 49) asks the question of P29 with the irrationals in place of the rationals: if
`σ : □^ω P → ∇^ω P` is the quotient of the box power by the relation "differ in only finitely
many coordinates", is there a closed `C ⊆ □^ω P` meeting each fibre of `σ` in at most one point
with `σ[C]` dense? For `P = ℕ^ℕ` (the irrationals) the answer is yes (`proved`).

A point `r ∈ ℕ^ℕ` codes a matrix whose row `0` is `r` and whose row `n + 1` is `row n r`: the
first `r⟨n, 0⟩` digits are `r⟨n, 1⟩, r⟨n, 2⟩, …`, and the digit at a later position `k` is
`r((unpair k).1)`. Each `row n` is continuous and injective (every digit of `r` is repeated at
arbitrarily late positions), so the set `C` of these matrices is closed in the box topology (an
intersection of equalizers), and two of its members that agree in one row of positive index are
equal; hence `C` meets each fibre at most once. Since `r` can prescribe an arbitrary finite
prefix in every row, every basic box meets the `σ`-saturation of `C`, so `σ[C]` is dense.

For the question as printed the answer is elementary. No published source recording it was
found; it may well be known. The argument and its Lean proof were written by an AI model
(OpenAI's Codex, GPT-6.2 Astra) and checked by Claude agents and by Lean; they have not been
checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4263

open Set TopologicalSpace Filter Topology
open PearlTopologyProceedings1

private abbrev P := ℕ → ℕ
/-- `ℕ → P` with the box topology (a type synonym, so that the product topology on `ℕ → P` is
not in scope). -/
private def Matrix := ℕ → P

private instance : TopologicalSpace Matrix := boxTopology (fun _ : ℕ ↦ P)

private def boxes : Set (Set Matrix) :=
  {B | ∃ U : ℕ → Set P, (∀ n, IsOpen (U n)) ∧ B = {x | ∀ n, x n ∈ U n}}

private theorem box_basis : IsTopologicalBasis boxes := by
  have hu : (univ : Set Matrix) ∈ boxes :=
    ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by ext; simp only [mem_univ, implies_true, ofPred_true]⟩
  rw [← insert_eq_of_mem hu]
  apply isTopologicalBasis_of_subbasis_of_inter (show _ = generateFrom boxes from rfl)
  rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩
  exact ⟨fun n ↦ U n ∩ V n, fun n ↦ (hU n).inter (hV n), by ext; simp [forall_and]⟩

private theorem project_cont (n : ℕ) : Continuous (fun x : Matrix ↦ x n) := by
  apply continuous_def.mpr
  intro V hV
  apply box_basis.isOpen
  refine ⟨fun j ↦ if j = n then V else univ, fun j ↦ ?_, ?_⟩
  · by_cases h : j = n <;> simp [h, hV]
  · ext x
    change x n ∈ V ↔ ∀ j, x j ∈ (if j = n then V else univ)
    constructor
    · intro hx j
      by_cases h : j = n <;> simp [h, hx]
    · intro hx
      simpa only [↓reduceIte] using hx n

private def row (n : ℕ) (r : P) : P := fun k ↦
  if k < r (Nat.pair n 0) then r (Nat.pair n (k + 1)) else r (Nat.unpair k).1

private theorem row_cont (n : ℕ) : Continuous (row n) := by
  apply continuous_pi
  intro k
  have h : IsClopen {r : P | k < r (Nat.pair n 0)} :=
    (isClopen_discrete (Ioi k)).preimage (continuous_apply (Nat.pair n 0))
  exact Continuous.if (fun r hr ↦ (h.frontier_eq ▸ hr : r ∈ (∅ : Set P)).elim)
    (continuous_apply _) (continuous_apply _)

private theorem row_injective (n : ℕ) : Function.Injective (row n) := by
  intro r s h
  funext j
  let b := max (r (Nat.pair n 0)) (s (Nat.pair n 0))
  have h₁ : r (Nat.pair n 0) ≤ Nat.pair j b := (le_max_left ..).trans (Nat.right_le_pair j b)
  have h₂ : s (Nat.pair n 0) ≤ Nat.pair j b := (le_max_right ..).trans (Nat.right_le_pair j b)
  simpa only [row, not_lt.mpr h₁, ↓reduceIte, Nat.unpair_pair,
      not_lt.mpr h₂] using congrFun h (Nat.pair j b)

private def sectionSet : Set Matrix := {x | ∀ n, x (n + 1) = row n (x 0)}

private theorem section_closed : IsClosed sectionSet := by
  rw [sectionSet, ofPred_forall]
  exact isClosed_iInter fun n ↦ isClosed_eq (project_cont (n + 1))
    ((row_cont n).comp (project_cont 0))

private def modFinite : Setoid Matrix where
  r a b := a =ᶠ[cofinite] b
  iseqv := ⟨fun _ ↦ .rfl, fun h ↦ h.symm, fun h k ↦ h.trans k⟩

private abbrev proj := @Quotient.mk' Matrix modFinite

private theorem proj_eq (a b : Matrix) : proj a = proj b ↔ {n | a n ≠ b n}.Finite :=
  Quotient.eq'.trans eventually_cofinite

private theorem section_injective {a b : Matrix} (ha : a ∈ sectionSet) (hb : b ∈ sectionSet)
    (he : proj a = proj b) : a = b := by
  have h : a =ᶠ[cofinite] b := Quotient.exact' he
  obtain ⟨n, hn, h0⟩ := (h.and (eventually_cofinite_ne 0)).exists
  obtain ⟨n, rfl⟩ := Nat.exists_eq_succ_of_ne_zero h0
  have hab := row_injective n ((ha n).symm.trans (hn.trans (hb n)))
  funext j
  cases j with
  | zero => exact hab
  | succ n => rw [ha n, hb n, hab]

private theorem section_dense : Dense (proj '' sectionSet) := by
  apply dense_iff_inter_open.mpr
  rintro W hW ⟨q, hq⟩
  obtain ⟨x, rfl⟩ := (show Function.Surjective proj from @Quotient.mk'_surjective _ modFinite) q
  have ho : IsOpen (proj ⁻¹' W) := hW.preimage (continuous_quotient_mk' (s := modFinite))
  obtain ⟨_, ⟨U, hU, rfl⟩, hx, hsub⟩ := box_basis.exists_subset_of_mem_open hq ho
  have hc (n : ℕ) : ∃ l, PiNat.cylinder (x (n + 1)) l ⊆ U (n + 1) := by
    obtain ⟨_, ⟨z, l, rfl⟩, hz, hs⟩ := (PiNat.isTopologicalBasis_cylinders (fun _ ↦ ℕ))
      |>.exists_subset_of_mem_open (hx (n + 1)) (hU (n + 1))
    exact ⟨l, (PiNat.mem_cylinder_iff_eq.mp hz) ▸ hs⟩
  choose l hl using hc
  let data (n : ℕ) : ℕ → ℕ
    | 0 => l n
    | k + 1 => x (n + 1) k
  let r : P := fun j ↦ data (Nat.unpair j).1 (Nat.unpair j).2
  have hr (n k : ℕ) : r (Nat.pair n k) = data n k := by simp only [Nat.unpair_pair, r]
  have hrow (n : ℕ) : row n r ∈ U (n + 1) := by
    apply hl
    exact PiNat.mem_cylinder_iff.mpr fun k hk ↦ by simp only [row, hr, hk, ↓reduceIte, data]
  let a : Matrix := fun j ↦ Nat.casesOn j r (fun n ↦ row n r)
  let b : Matrix := fun j ↦ Nat.casesOn j (x 0) (fun n ↦ row n r)
  have hb : b ∈ proj ⁻¹' W := hsub fun n ↦ by cases n <;> first | exact hx 0 | apply hrow
  have he : proj a = proj b := (proj_eq _ _).mpr ((finite_singleton 0).subset (by
    intro j hj
    cases j with
    | zero => rfl
    | succ n => exact (hj rfl).elim))
  exact ⟨proj a, he ▸ hb, a, fun _ ↦ rfl, rfl⟩

/-- The box power of the irrationals has a closed partial section with dense image modulo
finite changes of coordinates. -/
theorem proved : PearlP30BoxIrrationalsClosedSectionDenseNabla :=
  ⟨Quotient modFinite, inferInstance, proj, sectionSet, isQuotientMap_quotient_mk' (X := Matrix),
    proj_eq, section_closed, section_dense, fun _ ha _ hb ↦ section_injective ha hb⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4263

end
end _Consolidated_007

-- Source: TbeOp4299.lean
section _Consolidated_008

/-!
# The translation `x ↦ x + 1` of the `2`-adic integers is not linearizable

We disprove `PearlTopologyProceedings1.PearlH02CompactFiniteDimIsometryLinearizes`, the question
(Janos, problem H2 of Pearl's *Problems from Topology Proceedings*) whether every surjective
isometry `f` of a compact finite-dimensional metric space `X` admits a topological embedding
`i : X → ℝᵐ` and a linear map `L` of `ℝᵐ` with `L ∘ i = i ∘ f`.

The counterexample is the compact, zero-dimensional group `ℤ₂` of `2`-adic integers with the
isometry `f x = x + 1`.

## Proof

Suppose `i` and `L` exist. Then `Lⁿ (i x) = i (x + n)` for all `n`, so `L` maps the span `V` of
the image of `i` into itself. Write `A` for the restriction of `L` to `V` and
`Bⱼ = A^(2^j) - 1`, an operator on the finite-dimensional normed space `V`.

* Since `2^j → 0` in `ℤ₂`, the vectors `Bⱼ (i x) = i (x + 2^j) - i x` tend to `0`; choosing a
  basis of `V` among the points of `i(X)` gives `‖Bⱼ‖ → 0`.
* `B_{j+1} = 2 Bⱼ + Bⱼ²`, so `‖B_{j+1}‖ ≥ ‖Bⱼ‖ (2 - ‖Bⱼ‖) ≥ ‖Bⱼ‖` as long as `‖Bⱼ‖ ≤ 1`.

Taking `k` with `‖Bⱼ‖ ≤ 1` for all `j ≥ k`, the norms `‖Bⱼ‖` (`j ≥ k`) are nondecreasing and tend
to `0`, so `B_k = 0`. Then `i (x + 2^k) = i x`, and injectivity of `i` gives `2^k = 0` in `ℤ₂`,
which is false. The argument is the no-small-subgroups property of linear groups, specialised to
the closure of the powers of `f`, which is a copy of `ℤ₂`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4299

/-- The `2`-adic integers form a zero-dimensional space: metric balls are clopen. -/
instance zeroDimensionalSpace_padicInt : ZeroDimensionalSpace ℤ_[2] := by
  rw [zeroDimensionalSpace_iff_nhds_hasBasis_isClopen]
  refine fun x ↦ ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨s, ⟨hs, hx⟩, hst⟩ ↦
    Filter.mem_of_superset (hs.isOpen.mem_nhds hx) hst⟩⟩
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 ht
  exact ⟨Metric.ball x ε, ⟨IsUltrametricDist.isClopen_ball x ε, Metric.mem_ball_self hε⟩, hball⟩

/-- The `2`-adic integers have covering dimension `0`. -/
theorem coveringDimLe_zero_padicInt : CoveringDimLe 0 ℤ_[2] := by
  intro k U hUo hUcov
  obtain ⟨V, hVo, hVU, hVcov, hord⟩ :=
    TopologyByExample.PolishSpaces.zeroDimensional_lindelof_coveringDimLe_zero (X := ℤ_[2])
      k U hUo hUcov
  exact ⟨k, V, fun j ↦ ⟨hVo j, j, hVU j⟩, hVcov, hord⟩

/-- No topological embedding of `ℤ₂` into a Euclidean space conjugates `x ↦ x + 1` to a linear
map. -/
theorem not_linearizable {m : ℕ} (i : ℤ_[2] → (Fin m → ℝ)) (hi : Continuous i)
    (hinj : Injective i) (L : (Fin m → ℝ) →ₗ[ℝ] (Fin m → ℝ)) (hL : ∀ x, L (i x) = i (x + 1)) :
    False := by
  classical
  -- Powers of `L` act on the image of `i` by translation.
  have hpow : ∀ (n : ℕ) (x : ℤ_[2]), (L ^ n) (i x) = i (x + n) := by
    intro n
    induction n with
    | zero => intro x; simp only [pow_zero, one_apply_eq_self, CharP.cast_eq_zero, add_zero]
    | succ n ih =>
      intro x
      rw [pow_succ', mul_apply_eq_comp, ih, hL]
      push_cast
      ring_nf
  -- A basis of the span of the image, made of points of the image.
  obtain ⟨κ, a, -, hspan, hli⟩ := exists_linearIndependent' ℝ i
  have : Finite κ := hli.finite
  let : Fintype κ := Fintype.ofFinite κ
  set V : Submodule ℝ (Fin m → ℝ) := Submodule.span ℝ (range (i ∘ a)) with hV
  have hmemV : ∀ x, i x ∈ V := fun x ↦ by
    rw [hspan]; exact Submodule.subset_span (mem_range_self x)
  have hmaps : ∀ v ∈ V, L v ∈ V := by
    intro v hv
    rw [hspan] at hv ⊢
    induction hv using Submodule.span_induction with
    | mem w hw =>
      obtain ⟨x, rfl⟩ := hw
      rw [hL]; exact Submodule.subset_span (mem_range_self _)
    | zero => simp only [map_zero, zero_mem]
    | add u w _ _ hu hw => rw [map_add]; exact add_mem hu hw
    | smul c u _ hu => rw [map_smul]; exact Submodule.smul_mem _ c hu
  let A : V →ₗ[ℝ] V := L.restrict hmaps
  have hApow : ∀ (n : ℕ) (w : V), ((A ^ n) w : Fin m → ℝ) = (L ^ n) (w : Fin m → ℝ) := by
    intro n
    induction n with
    | zero => intro w; simp only [pow_zero, one_apply_eq_self]
    | succ n ih =>
      intro w
      rw [pow_succ', mul_apply_eq_comp, pow_succ', mul_apply_eq_comp, ← ih]
      rfl
  let toC : (V →ₗ[ℝ] V) → (V →L[ℝ] V) := fun g ↦ LinearMap.toContinuousLinearMap g
  have htoC_mul : ∀ g h : V →ₗ[ℝ] V, toC (g * h) = toC g * toC h := fun _ _ ↦ rfl
  have htoC_add : ∀ g h : V →ₗ[ℝ] V, toC (g + h) = toC g + toC h := fun _ _ ↦ by
    simp only [map_add, toC]
  let D : ℕ → V →ₗ[ℝ] V := fun j ↦ A ^ (2 ^ j) - 1
  let B : ℕ → V →L[ℝ] V := fun j ↦ toC (D j)
  -- The doubling identity `B (j + 1) = B j + B j + B j * B j`.
  have hrec : ∀ j, B (j + 1) = B j + B j + B j * B j := by
    intro j
    have hD : D (j + 1) = D j + D j + D j * D j := by
      simp only [D, pow_succ, pow_mul]
      noncomm_ring
    simp only [B, hD, htoC_add, htoC_mul]
  -- Hence `‖B (j + 1)‖ ≥ ‖B j‖` whenever `‖B j‖ ≤ 1`.
  have hgrow : ∀ j, ‖B j‖ ≤ 1 → ‖B j‖ ≤ ‖B (j + 1)‖ := by
    intro j hj
    have h1 : ‖B j + B j‖ = 2 * ‖B j‖ := by rw [← two_smul ℝ (B j), norm_smul]; norm_num
    have h2 : ‖B j * B j‖ ≤ ‖B j‖ * ‖B j‖ := norm_mul_le _ _
    have h3 : ‖B j + B j‖ - ‖B j * B j‖ ≤ ‖B j + B j + B j * B j‖ := by
      have := norm_sub_norm_le (B j + B j + B j * B j) (B j * B j)
      have h4 : ‖B j + B j‖ ≤ ‖B j + B j + B j * B j‖ + ‖B j * B j‖ := by
        calc ‖B j + B j‖ = ‖(B j + B j + B j * B j) + -(B j * B j)‖ := by abel_nf
          _ ≤ _ := by rw [← norm_neg (B j * B j)]; exact norm_add_le _ _
      linarith
    rw [hrec]
    nlinarith [norm_nonneg (B j)]
  -- `B j → 0`.
  have h2pow : Tendsto (fun j : ℕ ↦ (2 : ℤ_[2]) ^ j) atTop (𝓝 0) := by
    apply tendsto_pow_atTop_nhds_zero_of_norm_lt_one
    have := PadicInt.norm_p (p := 2)
    norm_num at this ⊢
    rw [this]; norm_num
  have hBapply : ∀ (j : ℕ) (x : ℤ_[2]),
      ((B j ⟨i x, hmemV x⟩ : V) : Fin m → ℝ) = i (x + 2 ^ j) - i x := by
    intro j x
    change (((A ^ (2 ^ j) - 1 : V →ₗ[ℝ] V)) ⟨i x, hmemV x⟩ : Fin m → ℝ) = _
    rw [LinearMap.sub_apply, Submodule.coe_sub, hApow, hpow]
    push_cast
    rfl
  have hBpt : ∀ x, Tendsto (fun j ↦ ‖B j ⟨i x, hmemV x⟩‖) atTop (𝓝 0) := by
    intro x
    have hcont : Tendsto (fun j : ℕ ↦ i (x + 2 ^ j) - i x) atTop (𝓝 (i x - i x)) := by
      refine Tendsto.sub_const ?_ _
      refine (hi.tendsto x).comp ?_
      simpa only [add_zero] using (tendsto_const_nhds (x := x)).add h2pow
    rw [sub_self] at hcont
    have := hcont.norm
    simp only [norm_zero] at this
    refine this.congr fun j ↦ ?_
    rw [← hBapply]; rfl
  let bas := Module.Basis.span hli
  have hbas : ∀ l, bas l = ⟨i (a l), hmemV (a l)⟩ := fun l ↦ by
    simp only [Module.Basis.span_apply, comp_apply, bas]
  set K := Fintype.card κ • ‖bas.equivFunL.toContinuousLinearMap‖ with hK
  have hBle : ∀ j, ‖B j‖ ≤ K * ∑ l, ‖B j (bas l)‖ := fun j ↦
    bas.opNorm_le (Finset.sum_nonneg fun l _ ↦ norm_nonneg _)
      fun l ↦ Finset.single_le_sum (f := fun l ↦ ‖B j (bas l)‖)
        (fun l _ ↦ norm_nonneg _) (Finset.mem_univ l)
  have hBto : Tendsto (fun j ↦ ‖B j‖) atTop (𝓝 0) := by
    have hsum : Tendsto (fun j ↦ K * ∑ l, ‖B j (bas l)‖) atTop (𝓝 (K * ∑ _l : κ, 0)) := by
      refine Tendsto.const_mul _ (tendsto_finsetSum _ fun l _ ↦ ?_)
      rw [hbas]; exact hBpt (a l)
    simp only [Finset.sum_const_zero, mul_zero] at hsum
    exact squeeze_zero (fun _ ↦ norm_nonneg _) hBle hsum
  -- Conclusion.
  obtain ⟨k, hk⟩ := eventually_atTop.1 (hBto.eventually (ge_mem_nhds zero_lt_one))
  have hmono : ∀ n, ‖B k‖ ≤ ‖B (k + n)‖ := by
    intro n
    induction n with
    | zero => simp only [add_zero, Std.le_refl]
    | succ n ih => exact ih.trans (hgrow _ (hk _ (by omega)))
  have hBk : ‖B k‖ = 0 := by
    by_contra hne
    have hpos : 0 < ‖B k‖ := lt_of_le_of_ne (norm_nonneg _) (Ne.symm hne)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hBto.eventually (gt_mem_nhds hpos))
    have := hmono N
    have := hN (k + N) (by omega)
    linarith
  have hzero : i (0 + 2 ^ k) - i 0 = 0 := by
    rw [← hBapply, norm_eq_zero.1 hBk]; rfl
  have heq : (0 : ℤ_[2]) + 2 ^ k = 0 := hinj (sub_eq_zero.1 hzero)
  rw [zero_add] at heq
  exact pow_ne_zero k two_ne_zero heq

/-- Janos's linearization problem has a negative answer: the translation `x ↦ x + 1` of the
`2`-adic integers is a surjective isometry of a compact zero-dimensional metric space that is
not conjugate to a linear map under any embedding into a Euclidean space. -/
theorem disproved :
    ¬ PearlTopologyProceedings1.PearlH02CompactFiniteDimIsometryLinearizes := by
  intro h
  obtain ⟨m, i, L, hemb, hadd, hsmul, hcomm⟩ :=
    h ℤ_[2] (· + 1) 0 inferInstance coveringDimLe_zero_padicInt
      (IsometryEquiv.addRight (1 : ℤ_[2])).isometry (Equiv.addRight (1 : ℤ_[2])).surjective
  let L' : (Fin m → ℝ) →ₗ[ℝ] (Fin m → ℝ) :=
    { toFun := L, map_add' := hadd, map_smul' := hsmul }
  exact not_linearizable i hemb.continuous hemb.injective L' hcomm

end TopologyByExample.OpenProblems.Solutions.TbeOp4299

end
end _Consolidated_008

-- Source: TbeOp4304/Generating.lean
section _Consolidated_009

/-!
# Generating sequences from asymptotic pseudo-orbits

Support for TBE-OP-4304. In Wilson's terminology (contributed problems H17 and H18 of the
*Topology Proceedings* problem list), a sequence `S = (sₙ)` in `A × [0, 1]` is a generating
sequence for `g : A → A` if `A × {0}` is the derived set of `S`, the shift `sₙ ↦ sₙ₊₁` is
continuous on `S` and extends continuously to the closure of `S`, agreeing with `g` on `A × {0}`.

`generatingSequence`: if `A` is a compact metric space, `g` is continuous, and `(xₙ)` is a
sequence every point of `A` is a cluster point of, with `dist (g xₙ) xₙ₊₁ → 0`, then
`sₙ = (xₙ, 1 / (n + 1))` is a generating sequence for `g`. The extension is obtained by inverting
the first projection of the closure of the graph of the shift, a continuous bijection from a
compact space onto a Hausdorff space.

The argument and its formalization were written by an AI model (OpenAI's Codex,
GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by Codex (OpenAI's AI model, GPT-6.2 Astra) and checked and edited by
Claude (Anthropic's AI model), working under the direction of Lucas Wiman (lucaswiman).
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4304

open Filter Set Topology

private theorem cluster_of_closure {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    {v : ℕ → Y} {s : Set Y} (hs : s ⊆ range v) {y : Y} (hy : y ∈ closure s) (hn : y ∉ s) :
    MapClusterPt y atTop v := by
  apply mapClusterPt_atTop_iff_forall_mem_closure.mpr
  intro N
  let F := (v '' Iio N) \ {y}
  have hF : F.Finite := ((finite_lt_nat N).image v).subset sdiff_subset
  have hsub : s ⊆ F ∪ v '' Ici N := by
    intro z hz
    obtain ⟨n, rfl⟩ := hs hz
    by_cases h : n < N
    · exact Or.inl ⟨mem_image_of_mem _ h, fun he ↦ hn (he ▸ hz)⟩
    · exact Or.inr (mem_image_of_mem _ (le_of_not_gt h))
  have H := closure_mono hsub hy
  rw [closure_union, hF.isClosed.closure_eq] at H
  exact H.resolve_left (fun h ↦ h.2 rfl)

private noncomputable def height (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · exact (div_le_one (by positivity)).mpr (by linarith [Nat.cast_nonneg (α := ℝ) n])⟩

private theorem height_lim : Tendsto height atTop (𝓝 0) :=
  tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat

private theorem height_ne (n : ℕ) : height n ≠ 0 := fun h ↦ by
  have H := congrArg Subtype.val h
  change 1 / ((n : ℝ) + 1) = 0 at H
  exact (ne_of_gt (by positivity)) H

private theorem height_inj : Function.Injective height := by
  intro i j h
  have H := congrArg Subtype.val h
  simpa only [height, one_div, inv_inj, add_left_inj, Nat.cast_inj] using H

/-- An asymptotic pseudo-orbit whose tails are dense gives an elevated generating
sequence. The extension is obtained by inverting the first projection of its closed graph. -/
public theorem generatingSequence {A : Type} [MetricSpace A] [CompactSpace A]
    {g : A → A} (hg : Continuous g) {x : ℕ → A} (hd : ∀ a, MapClusterPt a atTop x)
    (herr : Tendsto (fun n ↦ dist (g (x n)) (x (n + 1))) atTop (𝓝 0)) :
    ∃ (s : ℕ → A × unitInterval) (T : ↥(closure (range s)) → ↥(closure (range s))),
      (∀ a : A, (a, (0 : unitInterval)) ∈ closure (range s)) ∧
      (∀ b ∈ closure (range s), b.2 = 0 ↔ b ∈ closure (range s \ {b})) ∧ Continuous T ∧
      (∀ n, (T ⟨s n, subset_closure (mem_range_self n)⟩).val = s (n + 1)) ∧
      (∀ a : A, ∀ h : (a, (0 : unitInterval)) ∈ closure (range s),
        (T ⟨(a, 0), h⟩).val = (g a, 0)) := by
  classical
  let s := fun n ↦ (x n, height n)
  let edge := fun n ↦ (s n, s (n + 1))
  let C := closure (range s)
  let G := closure (range edge)
  have hbase (a : A) : (a, 0) ∈ C := by
    obtain ⟨f, hx, hf⟩ := (hd a).exists_seq_tendsto
    exact mem_closure_of_tendsto (hx.prodMk_nhds (height_lim.comp hf))
      (.of_forall fun n ↦ mem_range_self (f n))
  have htrace {z : (A × unitInterval) × (A × unitInterval)} (hz : z ∈ G) :
      (∃ n, z = edge n) ∨ (z.1.2 = 0 ∧ z.2 = (g z.1.1, 0)) := by
    by_cases h : z ∈ range edge
    · exact Or.inl (by simpa only [mem_range, eq_comm] using h)
    obtain ⟨f, ht, hf⟩ := (cluster_of_closure Subset.rfl hz h).exists_seq_tendsto
    have h0 := height_lim.comp hf
    have h1 := height_lim.comp ((tendsto_add_atTop_nat 1).comp hf)
    have ht' : Tendsto (fun k ↦ x (f k)) atTop (𝓝 z.1.1) := ht.fst_nhds.fst_nhds
    have hnext : Tendsto (fun k ↦ x (f k + 1)) atTop (𝓝 (g z.1.1)) :=
      ((hg.tendsto _).comp ht').congr_dist (herr.comp hf)
    exact Or.inr ⟨tendsto_nhds_unique ht.fst_nhds.snd_nhds h0,
      Prod.ext (tendsto_nhds_unique ht.snd_nhds.fst_nhds hnext)
        (tendsto_nhds_unique ht.snd_nhds.snd_nhds h1)⟩
  have uniq {z w : (A × unitInterval) × (A × unitInterval)} (hz : z ∈ G) (hw : w ∈ G)
      (h : z.1 = w.1) : z = w := by
    obtain ⟨i, rfl⟩ | ⟨hz0, hzs⟩ := htrace hz <;>
      obtain ⟨j, rfl⟩ | ⟨hw0, hws⟩ := htrace hw
    · rw [height_inj (congrArg Prod.snd h : height i = height j)]
    · exact (height_ne i ((congrArg Prod.snd h).trans hw0)).elim
    · exact (height_ne j ((congrArg Prod.snd h.symm).trans hz0)).elim
    · exact Prod.ext h (hzs.trans (by rw [h, hws]))
  have hproj {i : ((A × unitInterval) × (A × unitInterval)) → A × unitInterval}
      (hi : Continuous i) (hi' : ∀ n, i (edge n) ∈ C) : MapsTo i G C :=
    (isClosed_closure.preimage hi).closure_subset_iff.mpr (by simpa [range_subset_iff] using hi')
  let proj : G → C := fun z ↦ ⟨z.val.1, hproj continuous_fst
    (fun n ↦ subset_closure (mem_range_self n)) z.property⟩
  have hp : Continuous proj := (continuous_fst.comp continuous_subtypeVal).subtype_mk _
  have : CompactSpace G := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have hsur : Function.Surjective proj := by
    have hclosed : IsClosed (range (fun z : G ↦ z.val.1)) :=
      (isCompact_range (continuous_fst.comp continuous_subtypeVal)).isClosed
    have hsub : C ⊆ range (fun z : G ↦ z.val.1) := hclosed.closure_subset_iff.mpr (by
      rintro _ ⟨n, rfl⟩
      exact ⟨⟨edge n, subset_closure (mem_range_self n)⟩, rfl⟩)
    intro b
    obtain ⟨z, hz⟩ := hsub b.property
    exact ⟨z, Subtype.ext hz⟩
  have hinj : Function.Injective proj := fun v w h ↦
    Subtype.ext (uniq v.property w.property (congrArg Subtype.val h))
  let e : G ≃ₜ C := Continuous.homeoOfEquivCompactToT2
    (f := Equiv.ofBijective proj ⟨hinj, hsur⟩) hp
  let second : G → C := fun z ↦ ⟨z.val.2, hproj continuous_snd
    (fun n ↦ subset_closure (mem_range_self (n + 1))) z.property⟩
  have es (z : C) : (e.symm z).val.1 = z.val := congrArg Subtype.val (e.apply_symm_apply z)
  refine ⟨s, second ∘ e.symm, hbase, ?_, ?_, ?_, ?_⟩
  · intro b hb
    constructor
    · intro hb0
      apply closure_mono _ hb
      rintro _ ⟨n, rfl⟩
      exact ⟨mem_range_self n, fun he ↦ height_ne n ((congrArg Prod.snd he).trans hb0)⟩
    · intro h
      obtain ⟨f, ht, hf⟩ := (cluster_of_closure sdiff_subset h
        (fun h ↦ h.2 rfl)).exists_seq_tendsto
      exact tendsto_nhds_unique ht.snd_nhds (height_lim.comp hf)
  · exact ((continuous_snd.comp continuous_subtypeVal).subtype_mk _).comp e.symm.continuous
  · intro n
    let z : G := ⟨edge n, subset_closure (mem_range_self n)⟩
    exact congrArg (fun v : (A × unitInterval) × (A × unitInterval) ↦ v.2)
      (uniq (e.symm _).property z.property (es _))
  · intro a ha
    let b : C := ⟨(a, 0), ha⟩
    have hz := es b
    obtain ⟨n, h⟩ | ⟨_, h⟩ := htrace (e.symm b).property
    · exact (height_ne n (congrArg Prod.snd (h ▸ hz))).elim
    · exact h.trans (by rw [hz])

end TopologyByExample.OpenProblems.Solutions.TbeOp4304

end _Consolidated_009

-- Source: TbeOp4305.lean
section _Consolidated_010

/-!
# Not every separable compactum is an image of a countably dense homogeneous compactum

Problem TBE-OP-4305 (problem H35 of Nyikos's problem section, contributed by Arhangel'skii)
asks whether every nonempty separable compact Hausdorff space is a continuous image of a countably
dense homogeneous (CDH) compact Hausdorff space. The answer is no, by a cardinality bound of
Arhangel'skii and van Mill: a Hausdorff CDH space has at most continuum many points. The space of
ultrafilters on `ℕ` is a separable compact Hausdorff space with `2 ^ 𝔠` points, so it is not a
continuous image of any Hausdorff CDH space.

The bound is proved by coding. Fix a countable dense set `D`. For a point `x ∉ D`, the set
`D ∪ {x}` is countable and dense, so some homeomorphism `h` carries it onto `D`. The partial map
`D → D` given by `h⁻¹` (undefined at the single point of `D` sent outside `D`) determines `h⁻¹` on
the dense set `h '' D`, hence determines `h`, hence determines `x`. There are only continuum many
such partial maps.

## Main results

* `mk_le_continuum_of_isCountablyDenseHomogeneous`: a Hausdorff CDH space has cardinality at most
  `𝔠`.
* `disproved`: the negation of the problem.

Theorem 2.1 of Arhangel'skii and van Mill (Proc. Amer. Math. Soc. 141 (2013), p. 4032) and its
proof, and problem H35 (Topology Proc. 20 (1995), p. 300), were read directly; the coding argument
above is their proof of Theorem 2.1, specialised to CDH spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal Set Function Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4305

variable {X : Type*} [TopologicalSpace X]

/-- The code of a homeomorphism relative to a set `D`: its inverse restricted to `D`, recorded
only where it lands back in `D`. -/
noncomputable def code (D : Set X) (h : X ≃ₜ X) : D → Option D := by
  classical
  exact fun d => if hd : h.symm d ∈ D then some ⟨h.symm d, hd⟩ else none

/-- If two homeomorphisms carry `D ∪ {x}` and `D ∪ {y}` onto a dense set `D`, with `x ∉ D`,
and have the same code relative to `D`, then `x = y`. -/
theorem eq_of_code_eq [T2Space X] {D : Set X} (hD : Dense D) {x y : X} (hx : x ∉ D)
    {g h : X ≃ₜ X} (hg : g '' insert x D = D) (hh : h '' insert y D = D)
    (hc : code D g = code D h) : x = y := by
  classical
  have hgD : g '' D ⊆ D :=
    calc g '' D ⊆ g '' insert x D := image_mono (subset_insert x D)
      _ = D := hg
  have hdense : Dense (g '' D) := g.isQuotientMap.surjective.denseRange.dense_image
    g.continuous hD
  have heq : EqOn g.symm h.symm (g '' D) := by
    rintro _ ⟨d, hd, rfl⟩
    have hz : g d ∈ D := hgD ⟨d, hd, rfl⟩
    have := congrFun hc ⟨g d, hz⟩
    simp only [code, Homeomorph.symm_apply_apply, hd, dite_true] at this
    split_ifs at this with h'
    · simp only [Option.some.injEq, Subtype.mk.injEq] at this
      rw [g.symm_apply_apply]
      exact this
  have hsymm : g.symm = h.symm :=
    Homeomorph.ext (congrFun (Continuous.ext_on hdense g.symm.continuous h.symm.continuous heq))
  have hgh : g = h := by
    rw [← g.symm_symm, hsymm, h.symm_symm]
  subst hgh
  have hins : insert x D = insert y D :=
    g.injective.image_injective (hg.trans hh.symm)
  have : x ∈ insert y D := hins ▸ mem_insert x D
  rcases this with h1 | h1
  · exact h1
  · exact absurd h1 hx

/-- **Arhangel'skii–van Mill.** A Hausdorff countably dense homogeneous space has at most
continuum many points. -/
theorem mk_le_continuum_of_isCountablyDenseHomogeneous [T2Space X]
    (hX : IsCountablyDenseHomogeneous X) : #X ≤ 𝔠 := by
  classical
  obtain ⟨hsep, hhom⟩ := hX
  obtain ⟨D, hDc, hD⟩ := hsep.exists_countable_dense
  have hcount : ∀ x, (insert x D).Countable ∧ Dense (insert x D) :=
    fun x => ⟨hDc.insert x, hD.mono (subset_insert x D)⟩
  choose hom hhom' using fun x => hhom _ D (hcount x).1 (hcount x).2 hDc hD
  have : Countable D := hDc.to_subtype
  let F : X → D ⊕ (D → Option D) := fun x =>
    if hx : x ∈ D then Sum.inl ⟨x, hx⟩ else Sum.inr (code D (hom x))
  have hF : Injective F := by
    intro x y hxy
    by_cases hx : x ∈ D <;> by_cases hy : y ∈ D
    · simpa only [F, hx, hy, ↓reduceDIte, Sum.inl.injEq, Subtype.mk.injEq] using hxy
    · simp only [F, hx, hy, ↓reduceDIte, reduceCtorEq] at hxy
    · simp only [F, hx, hy, ↓reduceDIte, reduceCtorEq] at hxy
    · simp only [F, hx, hy, ↓reduceDIte, Sum.inr.injEq] at hxy
      exact eq_of_code_eq hD hx (hhom' x) (hhom' y) hxy
  calc #X ≤ #(D ⊕ (D → Option D)) := mk_le_of_injective hF
    _ = #D + #(Option D) ^ #D := by simp only [mk_sum, lift_eq_id, id_eq, mk_pi, mk_option,
        prod_const]
    _ ≤ ℵ₀ + ℵ₀ ^ ℵ₀ := by
        have hD0 : #D ≤ ℵ₀ := mk_le_aleph0
        have hO : #(Option D) ≤ ℵ₀ := mk_le_aleph0
        exact add_le_add hD0
          ((power_le_power_right hO).trans (power_le_power_left aleph0_ne_zero hD0))
    _ = 𝔠 := by rw [aleph0_power_aleph0, aleph0_add_continuum]

/-- The space of ultrafilters on `ℕ` is separable: the principal ultrafilters are dense. -/
theorem separableSpace_ultrafilter_nat : SeparableSpace (Ultrafilter ℕ) :=
  ⟨⟨range pure, countable_range _, denseRange_pure⟩⟩

/-- **TBE-OP-4305** fails: the space of ultrafilters on `ℕ` is a nonempty separable compact
Hausdorff space that is not a continuous image of a countably dense homogeneous compact Hausdorff
space, since it has `2 ^ 𝔠` points while such spaces have at most `𝔠`. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlH35SeparableCompactImageOfCdhCompact := by
  intro H
  obtain ⟨X, _, f, -, hT2, hcdh, -, hf⟩ := H (Ultrafilter ℕ) ⟨pure 0⟩ inferInstance inferInstance
    separableSpace_ultrafilter_nat
  have h1 : #(Ultrafilter ℕ) ≤ #X := mk_le_of_surjective hf
  have h2 := mk_le_continuum_of_isCountablyDenseHomogeneous hcdh
  rw [UltrafilterCardinalities.stoneCech] at h1
  exact (cantor 𝔠).not_ge (h1.trans h2)

end TopologyByExample.OpenProblems.Solutions.TbeOp4305

end
end _Consolidated_010

-- Source: TbeOp4343.lean
section _Consolidated_011

/-!
# TBE-OP-4343: no nondegenerate connected normal `T₁` space is weakly `σ`-discrete

We disprove `PearlTopologyProceedings1.PearlK03WeaklySigmaDiscreteConnectedNormal`, Nyikos's
question (Problem K3 in Pearl's *Problems from Topology Proceedings*) whether some connected
normal space is weakly `σ`-discrete, that is, the union of discrete subspaces `D 0, D 1, …` such
that each finite union `⋃ i < n, D i` is closed.

Given two points, separate them by disjoint closed sets and enlarge these along the exhaustion.
At each step, the part of the new layer outside the interiors of the two closed sets is closed and
discrete, so all of its subsets are closed; normality assigns its points to the two sides and
enlarges both sets. The unions of the interiors split the space.

The argument is elementary for the question as printed; no published source recording this answer
was found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4343

variable {X : Type*} [TopologicalSpace X]

private structure Separation (F : Set X) where
  left : Set X
  right : Set X
  closedLeft : IsClosed left
  closedRight : IsClosed right
  separate : Disjoint left right
  cover : F ⊆ interior left ∪ interior right

private theorem extend [NormalSpace X] {F D : Set X} (p : Separation F)
    (hc : IsClosed (F ∪ D)) (hd : IsDiscrete D) :
    ∃ q : Separation (F ∪ D), p.left ⊆ interior q.left ∧ p.right ⊆ interior q.right := by
  classical
  let R := (F ∪ D) \ (interior p.left ∪ interior p.right)
  have hRc : IsClosed R := hc.sdiff (isOpen_interior.union isOpen_interior)
  have hRD : R ⊆ D := fun _ h ↦ h.1.resolve_left (fun hf ↦ h.2 (p.cover hf))
  let : DiscreteTopology R := (hd.mono hRD).to_subtype
  have hclosed : IsClosed (R \ p.right) := by
    have h := hRc.isClosedEmbedding_subtypeVal.isClosedMap
      (Subtype.val ⁻¹' p.rightᶜ : Set R) (isClosed_discrete _)
    simpa only [Subtype.image_preimage_coe, inter_comm, sdiff_eq] using h
  let A := p.left ∪ (R \ p.right)
  have hA : IsClosed A := p.closedLeft.union hclosed
  have hAB : A ⊆ p.rightᶜ := by
    rintro _ (hl | hr)
    · exact fun h ↦ disjoint_left.mp p.separate hl h
    · exact hr.2
  obtain ⟨U, hUo, hAU, hUB⟩ := normal_exists_closure_subset hA p.closedRight.isOpen_compl hAB
  obtain ⟨V, hVo, hBV, hVU⟩ := normal_exists_closure_subset p.closedRight
    (s := p.right) (t := (closure U)ᶜ) isClosed_closure.isOpen_compl
    (fun _ hb hu ↦ hUB hu hb)
  have hA' : A ⊆ interior (closure U) :=
    hAU.trans (interior_maximal subset_closure hUo)
  have hB' : p.right ⊆ interior (closure V) :=
    hBV.trans (interior_maximal subset_closure hVo)
  refine ⟨⟨closure U, closure V, isClosed_closure, isClosed_closure,
    disjoint_left.mpr (fun _ hu hv ↦ hVU hv hu), ?_⟩, subset_union_left.trans hA', hB'⟩
  intro x hx
  by_cases hr : x ∈ p.right
  · exact Or.inr (hB' hr)
  · apply Or.inl
    apply hA'
    by_cases hl : x ∈ p.left
    · exact Or.inl hl
    · exact Or.inr ⟨⟨hx, fun h ↦ h.elim (fun hi ↦ hl (interior_subset hi))
        (fun hi ↦ hr (interior_subset hi))⟩, hr⟩

/-- A connected normal T₁ space with the stated discrete exhaustion is a subsingleton. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlK03WeaklySigmaDiscreteConnectedNormal := by
  classical
  rintro ⟨X, t, D, hnt, hnormal, ht1, hconn, hdisc, hclosed, hcover⟩
  obtain ⟨a, b, hab⟩ := exists_pair_ne X
  let F (n : ℕ) := ⋃ i < n, D i
  have hstep (n : ℕ) (p : Separation (F n)) :
      ∃ q : Separation (F (n + 1)), p.left ⊆ interior q.left ∧ p.right ⊆ interior q.right := by
    have he : F (n + 1) = F n ∪ D n := biUnion_lt_succ D n
    have hc : IsClosed (F (n + 1)) := hclosed _
    rw [he] at hc ⊢
    exact extend p hc (hdisc n)
  let start : Separation (F 0) :=
    ⟨{a}, {b}, isClosed_singleton, isClosed_singleton, disjoint_singleton.mpr hab, by simp [F]⟩
  let seq : (n : ℕ) → Separation (F n) := Nat.rec start (fun n p ↦ (hstep n p).choose)
  have hg (n : ℕ) : (seq n).left ⊆ interior (seq (n + 1)).left ∧
      (seq n).right ⊆ interior (seq (n + 1)).right := (hstep n (seq n)).choose_spec
  have hL : Monotone (fun n ↦ (seq n).left) :=
    monotone_nat_of_le_succ fun n ↦ (hg n).1.trans interior_subset
  have hR : Monotone (fun n ↦ (seq n).right) :=
    monotone_nat_of_le_succ fun n ↦ (hg n).2.trans interior_subset
  let U := ⋃ n, interior (seq n).left
  let V := ⋃ n, interior (seq n).right
  have hd : Disjoint U V := by
    apply disjoint_left.mpr
    intro x hx hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (seq (max i j)).separate
      (hL (le_max_left i j) (interior_subset hi)) (hR (le_max_right i j) (interior_subset hj))
  have hc : univ ⊆ U ∪ V := by
    intro x _
    obtain ⟨n, hn⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
    have hx : x ∈ F (n + 1) := mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self n, hn⟩
    exact ((seq (n + 1)).cover hx).imp (fun h ↦ mem_iUnion.mpr ⟨n + 1, h⟩)
      (fun h ↦ mem_iUnion.mpr ⟨n + 1, h⟩)
  have ha : a ∈ U := mem_iUnion.mpr ⟨1, (hg 0).1 (mem_singleton a)⟩
  have hb : b ∈ V := mem_iUnion.mpr ⟨1, (hg 0).2 (mem_singleton b)⟩
  rcases isPreconnected_univ.subset_or_subset (isOpen_iUnion fun _ ↦ isOpen_interior)
    (isOpen_iUnion fun _ ↦ isOpen_interior) hd hc with h | h
  · exact disjoint_left.mp hd (h (mem_univ b)) hb
  · exact disjoint_left.mp hd ha (h (mem_univ a))

end TopologyByExample.OpenProblems.Solutions.TbeOp4343

end
end _Consolidated_011

-- Source: TbeOp4385.lean
section _Consolidated_012

/-!
# No small family of unary factors at a singular cardinal

Ball and Yokura asked whether the small-cardinal restriction in their factorization
result for a one-point compactified discrete space can be dropped. Take the disjoint
union of sets of cardinalities ℵₙ, for n a natural number. Every continuous real function
is constant off a countable set. Diagonalizing against the supports of proposed factors
gives an injective sequence no single support contains. A null sequence of nonzero values
on these points extends by zero to a continuous function.

This obstruction also follows from Proposition 14 of Ziqin Feng and Paul Gartside,
*Minimal Size of Basic Families* (arXiv:0909.4563), which permits even finite sums
of unary compositions.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4385

open Set Function Cardinal Filter Topology _root_.OnePoint
open scoped Cardinal

private theorem support_countable {K : Type} [TopologicalSpace K] [DiscreteTopology K]
    (f : C(OnePoint K, ℝ)) : {x : K | f x ≠ f ∞}.Countable := by
  have ht := (continuous_iff_from_discrete _).mp f.continuous
  let B (n : ℕ) := {x : K | ¬ dist (f x) (f ∞) < 1 / (n + 1 : ℝ)}
  have hb (n : ℕ) : (B n).Finite :=
    eventually_cofinite.mp ((Metric.tendsto_nhds.mp ht) _ Nat.one_div_pos_of_nat)
  apply (countable_iUnion fun n => (hb n).countable).mono
  intro x hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hx)
  exact mem_iUnion.mpr ⟨n, hn.not_gt⟩

private theorem exists_spikes {K : Type} [TopologicalSpace K] [DiscreteTopology K]
    (s : ℕ → K) (hs : Injective s) :
    ∃ g : C(OnePoint K, ℝ), ∀ n, g (s n) ≠ g ∞ := by
  classical
  let p (x : K) : ℝ := if h : x ∈ range s then 1 / (↑h.choose + 1) else 0
  have hp (n : ℕ) : p (s n) = 1 / (n + 1 : ℝ) := by
    dsimp only [p]
    rw [dite_eq_left (mem_range_self n), hs (mem_range_self (f := s) n).choose_spec]
  have ht : Tendsto p cofinite (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    intro ε hε
    obtain ⟨N, hN⟩ := eventually_atTop.mp (Metric.tendsto_nhds.mp
      (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)) ε hε)
    filter_upwards [((finite_lt_nat N).image s).eventually_cofinite_notMem] with x hx
    by_cases h : x ∈ range s
    · obtain ⟨n, rfl⟩ := h
      rw [hp]
      exact hN n (le_of_not_gt fun hlt => hx (mem_image_of_mem s hlt))
    · simpa only [p, dite_eq_right h, dist_self] using hε
  exact ⟨continuousMapMkDiscrete p 0 ht, fun n =>
    show p (s n) ≠ 0 from hp n ▸ Nat.one_div_pos_of_nat.ne'⟩

private abbrev Layer (n : ℕ) := (Cardinal.aleph.{0} n).out
private abbrev D := (n : ℕ) × Layer n

private instance (n : ℕ) : Infinite (Layer n) :=
  Cardinal.infinite_iff.mpr (by simpa only [Layer, Cardinal.mk_out] using aleph0_le_aleph n)

private theorem escape (B : D → ℕ → D) :
    ∃ s : ℕ → D, Injective s ∧ ∀ n (a : Layer n), s n ∉ range (B ⟨n, a⟩) := by
  classical
  have hlt (n : ℕ) : #(Layer n × ℕ) < #(Layer (n + 1)) := by
    simp only [Layer, mk_prod, lift_id, mk_nat, mk_out, mul_eq_max (aleph0_le_aleph _) le_rfl,
      max_eq_left (aleph0_le_aleph _), aleph_lt_aleph]
    exact_mod_cast Nat.lt_succ_self n
  let q n := invFun (Sigma.mk (β := Layer) (n + 1))
  have hr (n : ℕ) (x : Layer (n + 1)) : q n ⟨n + 1, x⟩ = x :=
    leftInverse_invFun (fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.mp h).2) _
  have he (n : ℕ) : ∃ x : Layer (n + 1),
      x ∉ range (fun p : Layer n × ℕ => q n (B ⟨n, p.1⟩ p.2)) := by
    by_contra! h
    exact (hlt n).not_ge (mk_le_of_surjective h)
  choose x hx using he
  refine ⟨fun n => ⟨n + 1, x n⟩, fun i j h => Nat.succ.inj (congrArg Sigma.fst h), ?_⟩
  intro n a ⟨k, hk⟩
  exact hx n ⟨(a, k), (congrArg (q n) hk).trans (hr _ _)⟩

/-- At the supremum of the finite-index alephs, a family of size at most the size of
the discrete space cannot generate all continuous real functions by unary composition. -/
theorem disproved : ¬ PearlTopologyProceedings1.PearlH08OnePointCompactDiscreteFunctionFactor := by
  classical
  intro H
  let : TopologicalSpace D := ⊥
  let : DiscreteTopology D := ⟨rfl⟩
  let : Infinite D := Infinite.of_injective (Sigma.mk (β := Layer) 0)
    (fun _ _ h => eq_of_heq (Sigma.mk.inj_iff.mp h).2)
  obtain ⟨F, hF, hfactor⟩ := H D inferInstance inferInstance
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hF
  choose b hb using fun f : F => countable_iff_exists_subset_range.mp (support_countable f.val)
  let B (d : D) := if h : d ∈ range e then b h.choose else fun _ => d
  have hB (f : F) : B (e f) = b f := by
    dsimp only [B]
    rw [dite_eq_left (mem_range_self f), e.injective (mem_range_self (f := e) f).choose_spec]
  obtain ⟨s, hs, hmiss⟩ := escape B
  obtain ⟨g, hg⟩ := exists_spikes s hs
  obtain ⟨f, hf, h, hh⟩ := hfactor g
  let f' : F := ⟨f, hf⟩
  obtain ⟨n, a, he⟩ : ∃ n a, e f' = ⟨n, a⟩ := ⟨_, _, rfl⟩
  apply hmiss n a
  rw [← he, hB]
  apply hb f'
  intro hconst
  apply hg n
  exact (hh _).trans ((congrArg h hconst).trans (hh _).symm)

end TopologyByExample.OpenProblems.Solutions.TbeOp4385

end
end _Consolidated_012

-- Source: TbeOp3948.lean
section _Consolidated_013

/-!
# A quasigroup whose divisions are separately but not jointly continuous

van Douwen asked (Pearl (ed.), *Problems from Topology Proceedings*, Topology Atlas 2003,
Contributed Problems L5(2)) whether there is a quasigroup carrying a topology in which the
multiplication is jointly continuous and the divisions `/` and `\` are separately continuous
but not jointly continuous. The answer is yes: on `G = ℤ^ℕ × V`, with `V` the finitely
supported real sequences under the sup norm, a multiplication twisted by coordinate
contractions is jointly continuous, its right division is jointly continuous, and its left
division is separately but not jointly continuous (see the construction file for details).
The compact case asked for as preferable cannot occur: for a compact Hausdorff quasigroup with
continuous multiplication, both divisions have closed graphs and so are continuous. The printed
"are not jointly continuous" is read here as "not both jointly continuous"; the stronger reading,
that neither division is jointly continuous, is
`TopologyByExample.OpenProblems.Solutions.TbeOp3948.neither_div_jointly_continuous`, for the
product of this quasigroup with its opposite. No published source recording this answer was
found.

The construction was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on
this problem, and checked by the agents and by Lean. Not claimed as new. Not checked by a
human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3948

open TopologyByExample.OpenProblems.PearlTopologyProceedings1

/-- There is a Hausdorff quasigroup with jointly continuous multiplication and separately
continuous divisions, whose divisions are not both jointly continuous. -/
theorem proved : PearlL05CompactQuasigroupJointMulSeparateDiv :=
  ⟨G, inferInstance, mul, ldiv, rdiv, inferInstance, continuous_mul',
    fun a => ⟨continuous_ldiv_right a, continuous_ldiv_left a⟩,
    fun a => ⟨continuous_rdiv.comp (Continuous.prodMk_right a),
      continuous_rdiv.comp (Continuous.prodMk_left a)⟩,
    fun a b => ⟨mul_rdiv a b, fun _ h => eq_rdiv_of_mul_eq h⟩,
    fun a b => ⟨mul_ldiv a b, fun _ h => eq_ldiv_of_mul_eq h⟩,
    fun h => not_continuous_ldiv h.1⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3948

end
end _Consolidated_013
