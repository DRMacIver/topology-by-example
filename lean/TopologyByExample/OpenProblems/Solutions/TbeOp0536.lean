/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
import TopologyByExample.Spaces.OmegaOne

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
      simpa [lexLSup, hsup] using hle'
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
      simp [Cardinal.two_power_aleph0]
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
  simpa [chi] using h'

private lemma chi_ne_not_chi (α β : OmegaOne) : chi α ≠ fun n => !(chi β n) := by
  intro h
  have h0 := congrFun h 0
  simp [chi] at h0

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
  simpa [phi, twist, chi] using h0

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
            by simp [v, hθmem.1, hzθ]⟩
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
        · have hvz' : v γ = z γ := by simp [v, h]
          have hwz' : w γ = z γ := hlt_eq γ h
          exact absurd (hvγ.symm.trans (hvz'.trans (hwz'.symm.trans hwγ))) Bool.false_ne_true
        · exact absurd (hwξ.symm.trans hwγ) Bool.false_ne_true
        · have hv1 : v γ = true := by simp [v, not_lt.2 (le_of_lt h), ne_of_gt h]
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
            by simp [u, hθmem.1, hzθ], hwθ⟩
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
        · have huz' : u γ = z γ := by simp [u, h]
          have hwz' : w γ = z γ := hlt_eq γ h
          exact absurd (hwγ.symm.trans (hwz'.trans (huz'.symm.trans huγ))) Bool.false_ne_true
        · exact absurd (hwξ.symm.trans hwγ) Bool.false_ne_true.symm
        · have hu0 : u γ = false := by simp [u, not_lt.2 (le_of_lt h), ne_of_gt h]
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
    · simp [H, h, seqLe]
    · simp [H, h, seqLe]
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
          simpa using congrFun (h1.symm.trans h2) n
      by_cases hne : (z 0).seq α₀ ≠ (z 0).bit
      · obtain ⟨P, hPo, hPm, hPpin⟩ := exists_pinOpen (z 0).seq (z 0).bit α₀ hne
        let V : ℕ → Set LexL := fun n => if n = 0 then V₁ 0 ∩ P else V₁ n
        refine ⟨V,
          fun n => by
            by_cases h : n = 0
            · simpa [V, h] using @IsOpen.inter _ lexLTop _ _ (hV₁o 0) hPo
            · simp [V, h, hV₁o n],
          fun n => by
            by_cases h : n = 0
            · simp [V, h, hV₁m 0, hPm]
            · simp [V, h, hV₁m n],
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
          simpa [twist, twist_invol] using h2.symm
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
            simp [δ, hd]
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
            simp [δ, hdf]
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
      exact ⟨β, hlt, by simp [h, hβ]⟩
    · obtain ⟨β, hβ, hlt⟩ := h₂.1 α
      exact ⟨β, hlt, by simp [h, hβ]⟩
  choose f hf_lt hf_mem using hstep
  let a : ℕ → OmegaOne := Nat.rec (f 0 ⊥) (fun n prev => f (n + 1) prev)
  have ha_mono : StrictMono a := strictMono_nat_of_lt_succ fun n => hf_lt (n + 1) (a n)
  have ha_even : ∀ k : ℕ, a (2 * k) ∈ C₁ := by
    intro k
    cases k with
    | zero => simpa [a] using hf_mem 0 ⊥
    | succ k =>
      have hmod : (2 * k + 1 + 1) % 2 = 0 := by omega
      have := hf_mem (2 * k + 1 + 1) (a (2 * k + 1))
      simpa [a, hmod, Nat.mul_succ] using this
  have ha_odd : ∀ k : ℕ, a (2 * k + 1) ∈ C₂ := by
    intro k
    have hmod : (2 * k + 1) % 2 ≠ 0 := by omega
    have := hf_mem (2 * k + 1) (a (2 * k))
    simpa [a, hmod] using this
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
  have hs_init_eq : ∀ α < η₀, s_init α = s₀ α := fun α hα => by simp [s_init, hα]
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
      simp [twist, hzeq, hsval]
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
      · simp [η_base, hbot]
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
      · simp [s_base, hbot]
      · have hpos : ⊥ < ξ := bot_lt_iff_ne_bot.2 hbot
        have hih := ih ⊥ hpos
        have hαg : α < g ⊥ := lt_of_lt_of_le hα
          (le_trans hih.1 (le_trans (le_of_lt (Order.lt_succ _)) hih.2.1))
        exact (hs_base_coh ⊥ hpos α hαg).trans (hih.2.2.2.2.1 α hα)
    have ht_init : ∀ α < η_init, t α = s_init α := by
      intro α hα
      have hne : α ≠ η_base := ne_of_lt (lt_of_lt_of_le hα hinit_le_base)
      simp [t, hne, hs_base_init α hα]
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
      simp [t, ne_of_lt hα_lt, hs_base_coh ζ hζ α hα]
    · rw [hf_eq, hs_agrees_t η_base (Order.lt_succ η_base)]
      simp [t]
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
      have hγx : (hγA x hx).choose = γA x := by simp [γA, hx]
      rw [hγx] at hspec
      apply hspec w
      intro n
      constructor
      · intro α hα
        have hα' : α < max (γA x) (γB y) := lt_of_lt_of_le hα (le_max_left _ _)
        by_cases hle : seqLe (twist x n) (twist y n)
        · simp only [w, hle, ↓reduceIte]
          exact (twist_eq_iff y x n α).2 (hagree α hα').symm
        · simp [w, hle]
      · by_cases hle : seqLe (twist x n) (twist y n)
        · simp [w, hle]
        · simp only [w, hle, ↓reduceIte]
          exact Or.inl rfl
    have hwV : (fun n => (⟨w n, true⟩ : LexL)) ∈ V := by
      have hspec := (hγB y hy).choose_spec
      have hγy : (hγB y hy).choose = γB y := by simp [γB, hy]
      rw [hγy] at hspec
      apply hspec w
      intro n
      constructor
      · intro α hα
        have hα' : α < max (γA x) (γB y) := lt_of_lt_of_le hα (le_max_right _ _)
        by_cases hle : seqLe (twist x n) (twist y n)
        · simp [w, hle]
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
