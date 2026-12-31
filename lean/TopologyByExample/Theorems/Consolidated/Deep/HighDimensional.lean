/-
Copyright (c) 2026 Lucas Wiman, David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman, David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesBrouwerDim
public import TopologyByExample.Theorems.PolishSpacesOperators
import all TopologyByExample.Spaces.RSWPol
import all TopologyByExample.Theorems.PolishSpacesDimDecomp

/-!
# Finite-dimensional totally disconnected Polish spaces of arbitrarily high dimension

This shared module constructs, for every `d : ℕ`, a totally separated, countable-dimensional Polish
space `FinRSW d` whose covering dimension is at least `d` (for `d = n + 1`,
`¬CoveringDimLe (FinRSW (n + 1)) n`), by carrying out the Rubin–Schori–Walsh lexicographic-minimum
`G_δ` selection on the finite cube `Fin d → unitInterval`.

Taking the countable disjoint sum `HighDimTDSum := Σ n : ℕ, FinRSW (n + 1)` yields a single Polish
space that is:

* totally disconnected (hence `HasCountableDispersionSet`),
* `CountableDimensionalSpace` (hence `WeaklyInfiniteDimensionalSpace`), and
* `¬FiniteDimensionalSpace` (hence `¬DimAtMostOneSpace`).

This unlocks TBE-OP-5394, TBE-OP-5425, and TBE-OP-5508 simultaneously.

This file was written by Gemini (Google DeepMind's AI model, via Antigravity) working
under the direction of Lucas Wiman (lucaswiman).

This module was split out by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

open Set Filter Topology TopologicalSpace Function unitInterval
open TopologyByExample TopologyByExample.PolishSpaces TopologyByExample.RSWPol

/-! ### Part 1: Eilenberg–Otto partition theorem from `CoveringDimLe` -/

/-- In a normal space with `CoveringDimLe X n`, any `n + 1` pairs of disjoint closed sets have
closed partitions with empty total intersection. -/
theorem exists_empty_iInter_partitions_of_coveringDimLe {X : Type*} [TopologicalSpace X]
    [NormalSpace X] {n : ℕ} (hdim : CoveringDimLe X n) (A B : Fin (n + 1) → Set X)
    (hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i)) :
    ∃ L : Fin (n + 1) → Set X,
      (∀ i, IsPartitionBetween (L i) (A i) (B i)) ∧ (⋂ i, L i) = ∅ := by
  let A' : ℕ → Set X := fun m ↦ if h : m < n + 1 then A ⟨m, h⟩ else ∅
  let B' : ℕ → Set X := fun m ↦ if h : m < n + 1 then B ⟨m, h⟩ else ∅
  have hAC : ∀ m, IsClosed (A' m) ∧ IsClosed (B' m) ∧ Disjoint (A' m) (B' m) := fun m ↦ by
    by_cases hm : m < n + 1
    · simp only [A', B', hm, ↓reduceDIte]
      exact hAB ⟨m, hm⟩
    · simp only [A', B', hm, ↓reduceDIte]
      exact ⟨isClosed_empty, isClosed_empty, disjoint_empty _⟩
  have hne : Nonempty (SepSeq A' B') := (nonempty_sepSeq A' B' hAC).to_subtype
  have hdense : Dense (AvoidCenter A' B' (Finset.range (n + 1))) :=
    dense_avoidCenter hdim A' B' (Finset.range (n + 1)) (Finset.card_range (n + 1))
  obtain ⟨g, δ, hδpos, hg⟩ := hdense.nonempty
  refine ⟨fun i ↦ {x : X | g.val i.val x = 1 / 2}, fun i ↦ ?_, ?_⟩
  · have hcont : Continuous (g.val i.val) := (g.val i.val).continuous
    refine ⟨isClosed_eq hcont continuous_const,
      {x : X | g.val i.val x < 1 / 2}, {x : X | 1 / 2 < g.val i.val x},
      isOpen_lt hcont continuous_const, isOpen_lt continuous_const hcont,
      Set.disjoint_left.2 fun _ h1 h2 ↦ lt_asymm (show g.val i.val _ < 1 / 2 from h1) h2,
      ?_, ?_, ?_⟩
    · intro x hxA
      have h0 : g.val i.val x = 0 := (g.property i.val).2.1 x (by
        simp only [A', i.isLt, ↓reduceDIte]; exact hxA)
      change g.val i.val x < 1 / 2
      linarith
    · intro x hxB
      have h1 : g.val i.val x = 1 := (g.property i.val).2.2 x (by
        simp only [B', i.isLt, ↓reduceDIte]; exact hxB)
      change 1 / 2 < g.val i.val x
      linarith
    · ext x
      simp only [mem_union, mem_ofPred_eq, mem_compl_iff]
      exact ne_iff_lt_or_gt.symm
  · refine eq_empty_iff_forall_notMem.2 fun x hx ↦ ?_
    obtain ⟨m, hmI, hmd⟩ := hg x
    have hm : m < n + 1 := Finset.mem_range.1 hmI
    have heq : g.val m x = 1 / 2 := mem_iInter.1 hx ⟨m, hm⟩
    rw [heq, sub_self, abs_zero] at hmd
    linarith

/-! ### Part 2: Finite-cube Rubin–Schori–Walsh space `FinRSW d` -/

section FinCubeRSW

variable (d : ℕ)

/-- The `d`-dimensional unit cube `[0, 1]^d`. -/
private abbrev Cube := Fin d → unitInterval

/-- Cantor code indexing pairs of basic open sets for the `d` coordinate pairs. -/
private abbrev Code := (Fin d × ℕ × Bool) → Bool

/-- Compact metrizable ambient space `Cube d × Code d × ConvSeq`. -/
private abbrev Amb := Cube d × Code d × ConvSeq

private lemma exists_nat_basis_amb :
    ∃ W : ℕ → Set (Amb d), (∀ k, IsOpen (W k)) ∧
      ∀ U : Set (Amb d), IsOpen U → ∀ y ∈ U, ∃ k, y ∈ W k ∧ W k ⊆ U := by
  obtain ⟨B, hBc, -, hBbas⟩ := TopologicalSpace.exists_countable_basis (Amb d)
  have _ : Countable B := hBc.to_subtype
  have hBne : B.Nonempty := by
    obtain ⟨V, hVB, _, _⟩ :=
      hBbas.exists_subset_of_mem_open (mem_univ ((fun _ ↦ 0 : Cube d), (fun _ ↦ false), s₀))
        isOpen_univ
    exact ⟨V, hVB⟩
  have _ : Nonempty B := hBne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat B
  refine ⟨fun k ↦ (e k).val, fun k ↦ hBbas.isOpen (e k).property, fun U hUo y hy ↦ ?_⟩
  obtain ⟨V, hVB, hyV, hVU⟩ := hBbas.exists_subset_of_mem_open hy hUo
  obtain ⟨k, hk⟩ := he ⟨V, hVB⟩
  exact ⟨k, by simpa only [hk] using hyV, by simpa only [hk] using hVU⟩

private def fBasisW : ℕ → Set (Amb d) := (exists_nat_basis_amb d).choose

private lemma isOpen_fBasisW (k : ℕ) : IsOpen (fBasisW d k) :=
  (exists_nat_basis_amb d).choose_spec.1 k

private lemma exists_fBasisW_subset {U : Set (Amb d)} (hUo : IsOpen U) {y : Amb d} (hy : y ∈ U) :
    ∃ k, y ∈ fBasisW d k ∧ fBasisW d k ⊆ U :=
  (exists_nat_basis_amb d).choose_spec.2 U hUo y hy

private def fSliceU (c : Code d) (i : Fin d) : Set (Cube d) :=
  {x | ∃ k, c (i, k, false) = true ∧ (x, c, s₀) ∈ fBasisW d k}

private def fSliceV (c : Code d) (i : Fin d) : Set (Cube d) :=
  {x | ∃ k, c (i, k, true) = true ∧ (x, c, s₀) ∈ fBasisW d k}

private def fSliceL (c : Code d) (i : Fin d) : Set (Cube d) :=
  (fSliceU d c i ∪ fSliceV d c i)ᶜ

private def fFaceA (i : Fin d) : Set (Cube d) := {x | x i = 0}

private def fFaceB (i : Fin d) : Set (Cube d) := {x | x i = 1}

private def fCGood : Set (Code d) :=
  {c | ∀ i : Fin d, Disjoint (fSliceU d c i) (fSliceV d c i) ∧
            Disjoint (fSliceU d c i) (fFaceB d i) ∧
            Disjoint (fSliceV d c i) (fFaceA d i)}

private lemma isOpen_fSliceU (c : Code d) (i : Fin d) : IsOpen (fSliceU d c i) := by
  have heq : fSliceU d c i =
      ⋃ (k : ℕ) (_ : c (i, k, false) = true), (fun x : Cube d ↦ (x, c, s₀)) ⁻¹' fBasisW d k := by
    ext x; simp only [fSliceU, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_fBasisW d k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isOpen_fSliceV (c : Code d) (i : Fin d) : IsOpen (fSliceV d c i) := by
  have heq : fSliceV d c i =
      ⋃ (k : ℕ) (_ : c (i, k, true) = true), (fun x : Cube d ↦ (x, c, s₀)) ⁻¹' fBasisW d k := by
    ext x; simp only [fSliceV, mem_ofPred_eq, mem_iUnion, mem_preimage, exists_prop]
  rw [heq]
  exact isOpen_iUnion fun k ↦ isOpen_iUnion fun _ ↦
    (isOpen_fBasisW d k).preimage (continuous_id.prodMk (continuous_const.prodMk continuous_const))

private lemma isClosed_fSliceL (c : Code d) (i : Fin d) : IsClosed (fSliceL d c i) :=
  ((isOpen_fSliceU d c i).union (isOpen_fSliceV d c i)).isClosed_compl

private lemma isClosed_fCGood : IsClosed (fCGood d) := by
  rw [← isOpen_compl_iff]
  have heq : (fCGood d)ᶜ =
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ j : ℕ, ⋃ x : Cube d,
        {c : Code d | c (i, k, false) = true} ∩
        {c : Code d | c (i, j, true) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k ∩ fBasisW d j}) ∪
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ x : Cube d, ⋃ (_ : x ∈ fFaceB d i),
        {c : Code d | c (i, k, false) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k}) ∪
      (⋃ i : Fin d, ⋃ k : ℕ, ⋃ x : Cube d, ⋃ (_ : x ∈ fFaceA d i),
        {c : Code d | c (i, k, true) = true} ∩
        {c : Code d | (x, c, s₀) ∈ fBasisW d k}) := by
    ext c
    simp only [fCGood, mem_compl_iff, mem_ofPred_eq, not_forall, not_and_or,
      Set.not_disjoint_iff, fSliceU, fSliceV, mem_union, mem_iUnion, mem_inter_iff]
    constructor
    · rintro ⟨i, (⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩ | ⟨x, ⟨k, hk1, hk2⟩, hxB⟩ |
        ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
      · exact Or.inl (Or.inl ⟨i, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩)
      · exact Or.inl (Or.inr ⟨i, k, x, hxB, hk1, hk2⟩)
      · exact Or.inr ⟨i, k, x, hxA, hk1, hk2⟩
    · rintro ((⟨i, k, j, x, ⟨hk1, hj1⟩, hk2, hj2⟩ | ⟨i, k, x, hxB, hk1, hk2⟩) |
        ⟨i, k, x, hxA, hk1, hk2⟩)
      · exact ⟨i, Or.inl ⟨x, ⟨k, hk1, hk2⟩, ⟨j, hj1, hj2⟩⟩⟩
      · exact ⟨i, Or.inr (Or.inl ⟨x, ⟨k, hk1, hk2⟩, hxB⟩)⟩
      · exact ⟨i, Or.inr (Or.inr ⟨x, ⟨k, hk1, hk2⟩, hxA⟩)⟩
  rw [heq]
  have hbit : ∀ a, IsOpen {c : Code d | c a = true} := fun a ↦ by
    change IsOpen ((fun c : Code d ↦ c a) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage (continuous_apply a)
  have hpt : ∀ (x : Cube d) {U : Set (Amb d)}, IsOpen U →
      IsOpen {c : Code d | (x, c, s₀) ∈ U} := fun x _ hUo ↦
    hUo.preimage (continuous_const.prodMk (continuous_id.prodMk continuous_const))
  refine ((isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun j ↦
      isOpen_iUnion fun x ↦ ((hbit _).inter (hbit _)).inter
        (hpt x ((isOpen_fBasisW d k).inter (isOpen_fBasisW d j)))).union
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦
      isOpen_iUnion fun _ ↦ (hbit _).inter (hpt x (isOpen_fBasisW d k)))).union
    (isOpen_iUnion fun _ ↦ isOpen_iUnion fun k ↦ isOpen_iUnion fun x ↦
      isOpen_iUnion fun _ ↦ (hbit _).inter (hpt x (isOpen_fBasisW d k)))

private def fXSet : Set (Cube d × Code d) :=
  {p | p.2 ∈ fCGood d ∧ p.1 ∈ ⋂ i : Fin d, fSliceL d p.2 i}

private lemma isClosed_fXSet : IsClosed (fXSet d) := by
  have heq : fXSet d = (Prod.snd ⁻¹' fCGood d) ∩
      ⋂ i : Fin d, ({p : Cube d × Code d | p.1 ∈ fSliceU d p.2 i} ∪
        {p : Cube d × Code d | p.1 ∈ fSliceV d p.2 i})ᶜ := by
    ext ⟨x, c⟩
    simp only [fXSet, fSliceL, compl_sup, mem_iInter, mem_inter_iff, mem_compl_iff, mem_ofPred_eq,
        mem_preimage]
  rw [heq]
  have hbit : ∀ a, IsOpen {p : Cube d × Code d | p.2 a = true} := fun a ↦ by
    change IsOpen ((fun p : Cube d × Code d ↦ p.2 a) ⁻¹' {true})
    exact (isOpen_discrete ({true} : Set Bool)).preimage ((continuous_apply a).comp continuous_snd)
  have hbasis : ∀ k : ℕ, IsOpen {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k} := fun k ↦
    (isOpen_fBasisW d k).preimage (continuous_fst.prodMk (continuous_snd.prodMk continuous_const))
  refine ((isClosed_fCGood d).preimage continuous_snd).inter (isClosed_iInter fun i ↦ ?_)
  refine IsOpen.isClosed_compl (IsOpen.union ?_ ?_)
  · have hU : {p : Cube d × Code d | p.1 ∈ fSliceU d p.2 i} =
        ⋃ k : ℕ, ({p : Cube d × Code d | p.2 (i, k, false) = true} ∩
          {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k}) := by
      ext p; simp only [fSliceU, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hU]
    exact isOpen_iUnion fun k ↦ (hbit (i, k, false)).inter (hbasis k)
  · have hV : {p : Cube d × Code d | p.1 ∈ fSliceV d p.2 i} =
        ⋃ k : ℕ, ({p : Cube d × Code d | p.2 (i, k, true) = true} ∩
          {p : Cube d × Code d | (p.1, p.2, s₀) ∈ fBasisW d k}) := by
      ext p; simp only [fSliceV, mem_ofPred_eq, mem_iUnion, mem_inter_iff]
    rw [hV]
    exact isOpen_iUnion fun k ↦ (hbit (i, k, true)).inter (hbasis k)

private lemma fNonempty_fiber {c : Code d} (hc : c ∈ fCGood d) :
    (⋂ i : Fin d, fSliceL d c i).Nonempty := by
  obtain ⟨x, hx⟩ := fin_cube_avoid_opposite_faces d (fSliceU d c) (fSliceV d c)
    (isOpen_fSliceU d c) (isOpen_fSliceV d c)
    (fun i ↦ (hc i).1) (fun i ↦ (hc i).2.1) (fun i ↦ (hc i).2.2)
  exact ⟨x, mem_iInter.2 fun i h ↦ h.elim (hx i).1 (hx i).2⟩

private def fIsLexMin (K : Set (Cube d)) (x : Cube d) : Prop :=
  x ∈ K ∧ ∀ y ∈ K, ∀ i : Fin d, (∀ j : Fin d, j < i → y j = x j) → (x i : ℝ) ≤ (y i : ℝ)

private lemma fIsLexMin_unique {K : Set (Cube d)} {x y : Cube d}
    (hx : fIsLexMin d K x) (hy : fIsLexMin d K y) : x = y := by
  funext i
  have hrec : ∀ k (hk : k < d), x ⟨k, hk⟩ = y ⟨k, hk⟩ := by
    intro k
    induction k using Nat.strong_induction_on with
    | ind k ih =>
      intro hk
      have h1 : (x ⟨k, hk⟩ : ℝ) ≤ (y ⟨k, hk⟩ : ℝ) :=
        hx.2 y hy.1 ⟨k, hk⟩ fun j hj ↦ (ih j.val hj j.isLt).symm
      have h2 : (y ⟨k, hk⟩ : ℝ) ≤ (x ⟨k, hk⟩ : ℝ) :=
        hy.2 x hx.1 ⟨k, hk⟩ fun j hj ↦ ih j.val hj j.isLt
      exact Subtype.ext (le_antisymm h1 h2)
  exact hrec i.val i.isLt

private def fLexStage (K : Set (Cube d)) : ℕ → Set (Cube d)
  | 0 => K
  | n + 1 =>
    if h : n < d then
      {x ∈ fLexStage K n | ∀ y ∈ fLexStage K n, (x ⟨n, h⟩ : ℝ) ≤ (y ⟨n, h⟩ : ℝ)}
    else
      fLexStage K n

private lemma fLexStage_closed_nonempty {K : Set (Cube d)} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∀ n, IsClosed (fLexStage d K n) ∧ (fLexStage d K n).Nonempty
  | 0 => ⟨hKc, hKne⟩
  | n + 1 => by
    obtain ⟨hnc, hnne⟩ := fLexStage_closed_nonempty hKc hKne n
    dsimp only [fLexStage]
    split_ifs with h
    · have hcont : Continuous (fun x : Cube d ↦ (x ⟨n, h⟩ : ℝ)) :=
        continuous_subtypeVal.comp (continuous_apply (⟨n, h⟩ : Fin d))
      obtain ⟨x₀, hx₀, hmin⟩ := hnc.isCompact.exists_isMinOn hnne hcont.continuousOn
      have heq : {x ∈ fLexStage d K n | ∀ y ∈ fLexStage d K n, (x ⟨n, h⟩ : ℝ) ≤ (y ⟨n, h⟩ : ℝ)} =
          fLexStage d K n ∩ {x : Cube d | (x ⟨n, h⟩ : ℝ) ≤ (x₀ ⟨n, h⟩ : ℝ)} := by
        ext x; simp only [mem_ofPred_eq, mem_inter_iff]
        exact ⟨fun ⟨h1, h2⟩ ↦ ⟨h1, h2 x₀ hx₀⟩, fun ⟨h1, h2⟩ ↦ ⟨h1, fun y hy ↦ h2.trans (hmin hy)⟩⟩
      constructor
      · rw [heq]
        exact hnc.inter (isClosed_le hcont continuous_const)
      · exact ⟨x₀, hx₀, fun y hy ↦ hmin hy⟩
    · exact ⟨hnc, hnne⟩

private lemma fExists_isLexMin {K : Set (Cube d)} (hKc : IsClosed K) (hKne : K.Nonempty) :
    ∃ x : Cube d, fIsLexMin d K x := by
  obtain ⟨x, hx⟩ := (fLexStage_closed_nonempty d hKc hKne d).2
  have hmono : ∀ {a b}, a ≤ b → fLexStage d K b ⊆ fLexStage d K a := by
    intro a b hab
    induction b, hab using Nat.le_induction with
    | base => exact Subset.rfl
    | succ k _ ih =>
      refine Subset.trans ?_ ih
      dsimp only [fLexStage]
      split_ifs
      · exact fun _ hz ↦ hz.1
      · exact Subset.rfl
  have hx_stage : ∀ k ≤ d, x ∈ fLexStage d K k := fun k hk ↦ hmono hk hx
  have hy_stage : ∀ y ∈ K, ∀ k ≤ d, (∀ j : Fin d, j.val < k → y j = x j) →
      y ∈ fLexStage d K k := by
    intro y hyK k
    induction k with
    | zero => intro _ _; exact hyK
    | succ k ih =>
      intro hk hlt
      have hkd : k < d := by omega
      have hyk : y ∈ fLexStage d K k := ih (by omega) fun j hj ↦ hlt j (Nat.lt_succ_of_lt hj)
      have hyeq : y ⟨k, hkd⟩ = x ⟨k, hkd⟩ := hlt ⟨k, hkd⟩ (Nat.lt_succ_self k)
      dsimp only [fLexStage]
      simp only [hkd, ↓reduceDIte]
      refine ⟨hyk, fun z hz ↦ ?_⟩
      rw [hyeq]
      have hx1 := hx_stage (k + 1) hk
      dsimp only [fLexStage] at hx1
      simp only [hkd, ↓reduceDIte] at hx1
      exact hx1.2 z hz
  refine ⟨x, hx_stage 0 (Nat.zero_le d), fun y hyK i hlt ↦ ?_⟩
  have hx1 := hx_stage (i.val + 1) i.isLt
  dsimp only [fLexStage] at hx1
  simp only [i.isLt, ↓reduceDIte] at hx1
  exact hx1.2 y (hy_stage y hyK i.val i.isLt.le fun j hj ↦ hlt j hj)

private def fM₀ : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ z.2.1 ∈ fCGood d ∧ fIsLexMin d (⋂ i, fSliceL d z.2.1 i) z.1}

private def fXYSet : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ (z.1, z.2.1) ∈ fXSet d}

private lemma isClosed_fXYSet : IsClosed (fXYSet d) := by
  have heq : fXYSet d = {z : Amb d | z.2.2 = s₀} ∩ (fun z : Amb d ↦ (z.1, z.2.1)) ⁻¹' fXSet d := by
    ext z; simp only [fXYSet, mem_ofPred_eq, mem_inter_iff, mem_preimage]
  rw [heq]
  exact (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).inter
    ((isClosed_fXSet d).preimage (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private def fBadLexSet (i : Fin d) (m : ℕ) : Set (Amb d) :=
  {z | z.2.2 = s₀ ∧ ∃ y : Cube d, (y, z.2.1) ∈ fXSet d ∧
    (∀ j : Fin d, j < i → y j = z.1 j) ∧ (y i : ℝ) + 1 / (m + 1 : ℝ) ≤ (z.1 i : ℝ)}

private lemma isClosed_fBadLexSet (i : Fin d) (m : ℕ) : IsClosed (fBadLexSet d i m) := by
  let B : Set (Cube d × Amb d) :=
    {p | p.2.2.2 = s₀} ∩
    {p | (p.1, p.2.2.1) ∈ fXSet d} ∩
    {p | ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} ∩
    {p | (p.1 i : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 i : ℝ)}
  have hBc : IsClosed B := by
    have h1 : IsClosed {p : Cube d × Amb d | p.2.2.2 = s₀} :=
      isClosed_eq ((continuous_snd.comp continuous_snd).comp continuous_snd) continuous_const
    have h2 : IsClosed {p : Cube d × Amb d | (p.1, p.2.2.1) ∈ fXSet d} :=
      (isClosed_fXSet d).preimage
        (continuous_fst.prodMk ((continuous_fst.comp continuous_snd).comp continuous_snd))
    have h3 : IsClosed {p : Cube d × Amb d |
        ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} := by
      have heq : {p : Cube d × Amb d | ∀ j : {j : Fin d // j < i}, p.1 j.val = p.2.1 j.val} =
          ⋂ j : {j : Fin d // j < i}, {p : Cube d × Amb d | p.1 j.val = p.2.1 j.val} := by
        ext p; simp only [Subtype.forall, mem_ofPred_eq, mem_iInter]
      rw [heq]
      exact isClosed_iInter fun j ↦ isClosed_eq
        ((continuous_apply j.val).comp continuous_fst)
        ((continuous_apply j.val).comp (continuous_fst.comp continuous_snd))
    have h4 : IsClosed {p : Cube d × Amb d |
        (p.1 i : ℝ) + 1 / (m + 1 : ℝ) ≤ (p.2.1 i : ℝ)} :=
      isClosed_le
        ((continuous_subtypeVal.comp ((continuous_apply i).comp continuous_fst)).add
          continuous_const)
        (continuous_subtypeVal.comp
          ((continuous_apply i).comp (continuous_fst.comp continuous_snd)))
    exact ((h1.inter h2).inter h3).inter h4
  have himg : Prod.snd '' B = fBadLexSet d i m := by
    ext z
    simp only [mem_image, B, fBadLexSet, mem_inter_iff, mem_ofPred_eq]
    constructor
    · rintro ⟨⟨y, z'⟩, ⟨⟨⟨hs, hX⟩, hlt⟩, hle⟩, rfl⟩
      exact ⟨hs, y, hX, fun j hj ↦ hlt ⟨j, hj⟩, hle⟩
    · rintro ⟨hs, y, hX, hlt, hle⟩
      exact ⟨(y, z), ⟨⟨⟨hs, hX⟩, fun j ↦ hlt j.val j.property⟩, hle⟩, rfl⟩
  rw [← himg]
  exact (hBc.isCompact.image continuous_snd).isClosed

private lemma fM₀_eq_inter :
    fM₀ d = fXYSet d ∩ ⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ := by
  ext ⟨x, c, s⟩
  simp only [fM₀, fXYSet, fXSet, fIsLexMin, fBadLexSet, mem_ofPred_eq, mem_inter_iff, mem_iInter,
    mem_compl_iff, not_and, not_exists, Prod.forall]
  constructor
  · rintro ⟨rfl, hc, hxL, hmin⟩
    refine ⟨⟨rfl, hc, hxL⟩, fun i m _ y hyX hlt hle ↦ ?_⟩
    have hxy : (x i : ℝ) ≤ (y i : ℝ) := hmin y hyX.2 i hlt
    have hpos : (0 : ℝ) < 1 / (m + 1 : ℝ) := by positivity
    linarith
  · rintro ⟨⟨rfl, hc, hxL⟩, hnotbad⟩
    refine ⟨rfl, hc, hxL, fun y hyL i hlt ↦ ?_⟩
    by_contra hgt
    push Not at hgt
    obtain ⟨m, hm⟩ := exists_nat_one_div_lt (sub_pos.2 hgt)
    have hle : (y i : ℝ) + 1 / (m + 1 : ℝ) ≤ (x i : ℝ) := by linarith
    exact hnotbad i m rfl y ⟨hc, hyL⟩ hlt hle

private lemma exists_dense_seq_cube_code :
    ∃ f : ℕ → Cube d × Code d, DenseRange f :=
  TopologicalSpace.exists_dense_seq (Cube d × Code d)

private def fDenseAll : ℕ → Cube d × Code d := (exists_dense_seq_cube_code d).choose

private lemma denseRange_fDenseAll : DenseRange (fDenseAll d) :=
  (exists_dense_seq_cube_code d).choose_spec

private def fClampCoord (i : Fin d) (b : Bool) (p : Cube d × Code d) : Cube d × Code d :=
  (Function.update p.1 i (if b then 1 else 0), p.2)

private lemma continuous_fClampCoord (i : Fin d) (b : Bool) :
    Continuous (fClampCoord d i b) := by
  refine Continuous.prodMk ?_ continuous_snd
  refine continuous_pi fun k ↦ ?_
  by_cases h : k = i
  · subst h
    have : (fun p : Cube d × Code d ↦ Function.update p.1 k (if b then 1 else 0) k) =
        fun _ ↦ (if b then 1 else 0) := funext fun _ ↦ Function.update_self _ _ _
    rw [this]; exact continuous_const
  · have : (fun p : Cube d × Code d ↦ Function.update p.1 i (if b then 1 else 0) k) =
        fun p ↦ p.1 k := funext fun _ ↦ Function.update_of_ne h _ _
    rw [this]; exact (continuous_apply k).comp continuous_fst

private def fSeed (j : ℕ) : Cube d × Code d :=
  let a := (Nat.unpair j).1
  let tag := (Nat.unpair a).1
  let k := (Nat.unpair a).2
  if h : tag / 2 < d then
    fClampCoord d ⟨tag / 2, h⟩ (tag % 2 == 0) (fDenseAll d k)
  else
    fDenseAll d k

private lemma fSeed_hits_open_face {i : Fin d} {b : Bool} {p : Cube d × Code d}
    (hp : p.1 i = if b then 1 else 0) {U : Set (Amb d)} (hUo : IsOpen U)
    (hpU : (p.1, p.2, s₀) ∈ U) :
    ∃ j : ℕ, ((fSeed d j).1, (fSeed d j).2, sIso j) ∈ U ∧
      (fSeed d j).1 i = if b then 1 else 0 := by
  let g : (Cube d × Code d) × ConvSeq → Amb d := fun q ↦ (q.1.1, q.1.2, q.2)
  have hg : Continuous g :=
    (continuous_fst.comp continuous_fst).prodMk
      ((continuous_snd.comp continuous_fst).prodMk continuous_snd)
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hpW₁, hsW₂, hWsub⟩ :=
    isOpen_prod_iff.1 (hUo.preimage hg) p s₀ hpU
  have hp_clamp : fClampCoord d i b p = p := by
    refine Prod.ext (funext fun k ↦ ?_) rfl
    by_cases h : k = i
    · subst h; simp only [fClampCoord, update_self, hp]
    · simp only [fClampCoord, ne_eq, h, not_false_eq_true, update_of_ne]
  have hpre_o : IsOpen (fClampCoord d i b ⁻¹' W₁) := hW₁o.preimage (continuous_fClampCoord d i b)
  obtain ⟨k, hk⟩ := (denseRange_fDenseAll d).exists_mem_open hpre_o
    ⟨p, by simpa only [mem_preimage, hp_clamp] using hpW₁⟩
  obtain ⟨R, hR⟩ := eventually_atTop.1 (tendsto_sIso.eventually (hW₂o.mem_nhds hsW₂))
  let tag : ℕ := if b then 2 * i.val else 2 * i.val + 1
  let a := Nat.pair tag k
  let j := Nat.pair a R
  have hjR : R ≤ j := Nat.right_le_pair a R
  have hseed : fSeed d j = fClampCoord d i b (fDenseAll d k) := by
    have hdiv : tag / 2 = i.val := by
      cases b
      · change (2 * i.val + 1) / 2 = i.val; omega
      · change (2 * i.val) / 2 = i.val; omega
    have hlt : tag / 2 < d := hdiv ▸ i.isLt
    have hmod : (tag % 2 == 0) = b := by
      cases b
      · change ((2 * i.val + 1) % 2 == 0) = false; simp only [Nat.mul_add_mod_self_left,
          Nat.mod_succ, Nat.reduceBEq]
      · change ((2 * i.val) % 2 == 0) = true; simp only [Nat.mul_mod_right, BEq.rfl]
    simp only [fSeed, j, a, Nat.unpair_pair, hlt, ↓reduceDIte, hmod]
    have hfin : (⟨tag / 2, hlt⟩ : Fin d) = i := Fin.ext hdiv
    rw [hfin]
  refine ⟨j, ?_, ?_⟩
  · rw [hseed]; exact hWsub (Set.mk_mem_prod hk (hR j hjR))
  · rw [hseed]; simp only [fClampCoord, update_self]

private def fDIso : Set (Amb d) :=
  range fun j : ℕ ↦ ((fSeed d j).1, (fSeed d j).2, sIso j)

private def fKYSet : Set (Amb d) :=
  {z : Amb d | z.2.2 = s₀} ∪ fDIso d

/-- Underlying set of the `d`-dimensional totally separated Rubin–Schori–Walsh space. -/
private def FinRSWSet : Set (Amb d) := fM₀ d ∪ fDIso d

private lemma isClosed_fKYSet : IsClosed (fKYSet d) := by
  rw [← isOpen_compl_iff]
  have heq : (fKYSet d)ᶜ = ⋃ j : ℕ,
      ((fun z : Amb d ↦ z.2.2) ⁻¹' ({sIso j} : Set ConvSeq)) ∩
      ((fun z : Amb d ↦ (z.1, z.2.1)) ⁻¹' ({fSeed d j} : Set (Cube d × Code d))ᶜ) := by
    ext ⟨x, c, s⟩
    simp only [fKYSet, fDIso, mem_compl_iff, mem_union, mem_ofPred_eq, mem_range, mem_iUnion,
      mem_inter_iff, mem_preimage, mem_singleton_iff, not_or, not_exists]
    constructor
    · rintro ⟨hs0, hnotD⟩
      rcases convSeq_eq_s₀_or_sIso s with rfl | ⟨j, rfl⟩
      · exact (hs0 rfl).elim
      · refine ⟨j, rfl, fun heq ↦ hnotD j ?_⟩
        have hx : (fSeed d j).1 = x := congrArg Prod.fst heq.symm
        have hc : (fSeed d j).2 = c := congrArg Prod.snd heq.symm
        exact Prod.ext hx (Prod.ext hc rfl)
    · rintro ⟨j, rfl, hne⟩
      refine ⟨sIso_ne_s₀ j, fun k hk ↦ ?_⟩
      have hkj : k = j := sIso_injective (congrArg (fun z : Amb d ↦ z.2.2) hk)
      subst hkj
      exact hne (Prod.ext (congrArg Prod.fst hk).symm (congrArg (fun z : Amb d ↦ z.2.1) hk).symm)
  rw [heq]
  exact isOpen_iUnion fun j ↦
    ((isOpen_singleton_sIso j).preimage (continuous_snd.comp continuous_snd)).inter
      (isClosed_singleton.isOpen_compl.preimage
        (continuous_fst.prodMk (continuous_fst.comp continuous_snd)))

private lemma isGδ_finRSWSet : IsGδ (FinRSWSet d) := by
  have hEq : FinRSWSet d = fKYSet d ∩ (fXYSet d ∪ {z : Amb d | z.2.2 ≠ s₀}) ∩
      ⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ := by
    ext z
    simp only [FinRSWSet, fKYSet, fM₀_eq_inter, mem_union, mem_inter_iff, mem_ofPred_eq,
      mem_iInter, mem_compl_iff]
    constructor
    · rintro (⟨hXY, hnotbad⟩ | ⟨j, rfl⟩)
      · exact ⟨⟨Or.inl hXY.1, Or.inl hXY⟩, hnotbad⟩
      · exact ⟨⟨Or.inr ⟨j, rfl⟩, Or.inr (sIso_ne_s₀ j)⟩, fun p hbad ↦ sIso_ne_s₀ j hbad.1⟩
    · rintro ⟨⟨hzKY, hXY_or⟩, hnotbad⟩
      by_cases hs : z.2.2 = s₀
      · rcases hXY_or with hXY | hne
        · exact Or.inl ⟨hXY, hnotbad⟩
        · exact (hne hs).elim
      · rcases hzKY with hs0 | hD
        · exact (hs hs0).elim
        · exact Or.inr hD
  rw [hEq]
  have h1 : IsGδ (fKYSet d) := (isClosed_fKYSet d).isGδ
  have h2 : IsGδ (fXYSet d ∪ {z : Amb d | z.2.2 ≠ s₀}) := by
    obtain ⟨S, hSo, hSc, hSeq⟩ := (isClosed_fXYSet d).isGδ
    refine ⟨(fun U ↦ U ∪ {z : Amb d | z.2.2 ≠ s₀}) '' S, ?_, hSc.image _, ?_⟩
    · rintro _ ⟨U, hUS, rfl⟩
      exact (hSo U hUS).union
        (isClosed_eq (continuous_snd.comp continuous_snd) continuous_const).isOpen_compl
    · ext z
      simp only [mem_sInter, mem_image, forall_exists_index, and_imp, forall_apply_eq_imp_iff₂,
        mem_union, mem_ofPred_eq, hSeq]
      by_cases hs : z.2.2 = s₀ <;> simp [hs]
  have h3 : IsGδ (⋂ p : Fin d × ℕ, (fBadLexSet d p.1 p.2)ᶜ) :=
    IsGδ.iInter_of_isOpen fun p ↦ (isClosed_fBadLexSet d p.1 p.2).isOpen_compl
  exact (h1.inter h2).inter h3

/-- The `d`-dimensional totally separated Rubin–Schori–Walsh Polish space. -/
private abbrev FinRSW : Type := {z : Amb d // z ∈ FinRSWSet d}

private theorem finRSW_polish : PolishSpace (FinRSW d) := by
  have _ : IsCompletelyMetrizableSpace (FinRSW d) := (isGδ_finRSWSet d).isCompletelyMetrizableSpace
  infer_instance

private theorem finRSW_totallySeparated : TotallySeparatedSpace (FinRSW d) := by
  have _ : TotallySeparatedSpace ConvSeq := totallySeparatedSpace_convSeq
  have _ : TotallySeparatedSpace (Code d × ConvSeq) := inferInstance
  let proj : FinRSW d → Code d × ConvSeq := fun y ↦ (y.val.2.1, y.val.2.2)
  have hproj_cont : Continuous proj :=
    ((continuous_fst.comp continuous_snd).comp continuous_subtypeVal).prodMk
      ((continuous_snd.comp continuous_snd).comp continuous_subtypeVal)
  have hproj_inj : Injective proj := by
    rintro ⟨⟨x₁, c₁, s₁⟩, h₁⟩ ⟨⟨x₂, c₂, s₂⟩, h₂⟩ hEq
    have hc : c₁ = c₂ := congrArg Prod.fst hEq
    have hs : s₁ = s₂ := congrArg Prod.snd hEq
    subst hc; subst hs
    apply Subtype.ext
    rcases h₁ with ⟨hs₀, _, hmin₁⟩ | ⟨j₁, hj₁⟩ <;> rcases h₂ with ⟨hs₀', _, hmin₂⟩ | ⟨j₂, hj₂⟩
    · exact Prod.ext (fIsLexMin_unique d hmin₁ hmin₂) rfl
    · exact (sIso_ne_s₀ j₂ ((congrArg (fun z : Amb d ↦ z.2.2) hj₂).trans hs₀)).elim
    · exact (sIso_ne_s₀ j₁ ((congrArg (fun z : Amb d ↦ z.2.2) hj₁).trans hs₀')).elim
    · have hj : j₁ = j₂ := sIso_injective
        ((congrArg (fun z : Amb d ↦ z.2.2) hj₁).trans (congrArg (fun z : Amb d ↦ z.2.2) hj₂).symm)
      subst hj
      exact hj₁.symm.trans hj₂
  refine ⟨fun y₁ _ y₂ _ hyne ↦ ?_⟩
  obtain ⟨U, V, hUo, hVo, h1, h2, hcov, hUV⟩ :=
    TotallySeparatedSpace.isTotallySeparated_univ (mem_univ (proj y₁)) (mem_univ (proj y₂))
      (fun heq ↦ hyne (hproj_inj heq))
  exact ⟨proj ⁻¹' U, proj ⁻¹' V, hUo.preimage hproj_cont, hVo.preimage hproj_cont, h1, h2,
    fun z _ ↦ hcov (mem_univ (proj z)), hUV.preimage proj⟩

private theorem finRSW_countableDimensional : CountableDimensionalSpace (FinRSW d) := by
  have _ : CountableDimensionalSpace (Cube d) := countableDimensional_fin_unitInterval d
  have _ : ZeroDimensionalSpace (Code d) := inferInstance
  have _ : CountableDimensionalSpace (Code d) := zeroDimensional_countableDimensional
  have _ : Countable ConvSeq := by
    have hsub : ConvSeq ⊆ insert (0 : unitInterval) (range sIsoVal) := Subset.rfl
    exact ((countable_range sIsoVal).insert 0).to_subtype
  have _ : Nonempty ConvSeq := ⟨s₀⟩
  have _ : CountableDimensionalSpace ConvSeq := by
    obtain ⟨e, he⟩ := exists_surjective_nat ConvSeq
    refine ⟨fun n ↦ {e n}, eq_univ_of_forall fun x ↦ ?_, fun _ ↦ inferInstance⟩
    obtain ⟨n, rfl⟩ := he x
    exact mem_iUnion.2 ⟨n, rfl⟩
  have _ : CountableDimensionalSpace (Code d × ConvSeq) := prod_countableDimensional
  have _ : CountableDimensionalSpace (Amb d) := prod_countableDimensional
  exact countableDimensionalSpace_of_isEmbedding Topology.IsEmbedding.subtypeVal

private theorem finRSW_not_coveringDimLe (n : ℕ) : ¬CoveringDimLe (FinRSW (n + 1)) n := by
  classical
  intro hdim
  let d := n + 1
  let A : Fin d → Set (FinRSW d) := fun i ↦ {y | y.val.1 i = 0}
  let B : Fin d → Set (FinRSW d) := fun i ↦ {y | y.val.1 i = 1}
  have hAB : ∀ i, IsClosed (A i) ∧ IsClosed (B i) ∧ Disjoint (A i) (B i) := fun i ↦ by
    have hcont : Continuous (fun y : FinRSW d ↦ y.val.1 i) :=
      (continuous_apply i).comp (continuous_fst.comp continuous_subtypeVal)
    refine ⟨isClosed_eq hcont continuous_const, isClosed_eq hcont continuous_const,
      Set.disjoint_left.2 fun y hyA hyB ↦ ?_⟩
    have h01 : (0 : unitInterval) = 1 := hyA.symm.trans hyB
    have := congrArg Subtype.val h01
    norm_num at this
  obtain ⟨L, hLpart, hLempty⟩ := exists_empty_iInter_partitions_of_coveringDimLe hdim A B hAB
  have hext : ∀ i : Fin d, ∃ UV : Set (Amb d) × Set (Amb d),
      IsOpen UV.1 ∧ IsOpen UV.2 ∧ Disjoint UV.1 UV.2 ∧
      (∀ y ∈ A i, y.val ∈ UV.1) ∧ (∀ y ∈ B i, y.val ∈ UV.2) ∧
      Subtype.val ⁻¹' (UV.1 ∪ UV.2) = (L i)ᶜ := fun i ↦ by
    obtain ⟨_, U, V, hUo, hVo, hUV, hAU, hBV, hUVL⟩ := hLpart i
    let _ : MetricSpace (Amb d) := TopologicalSpace.metrizableSpaceMetric (Amb d)
    obtain ⟨U', V', hU'o, hV'o, hU'V', hpreU, hpreV⟩ := extend_disjoint_open hUo hVo hUV
    refine ⟨(U', V'), hU'o, hV'o, hU'V',
      fun y hy ↦ by rw [← mem_preimage, hpreU]; exact hAU hy,
      fun y hy ↦ by rw [← mem_preimage, hpreV]; exact hBV hy, ?_⟩
    rw [preimage_union, hpreU, hpreV, hUVL]
  choose UV hUo hVo hUV hAU hBV hUVL using hext
  let Utilde : Fin d → Set (Amb d) := fun i ↦ (UV i).1
  let Vtilde : Fin d → Set (Amb d) := fun i ↦ (UV i).2
  let cstar : Code d := fun a ↦
    if a.2.2 then decide (fBasisW d a.2.1 ⊆ Vtilde a.1)
    else decide (fBasisW d a.2.1 ⊆ Utilde a.1)
  have hsliceU : ∀ i x, x ∈ fSliceU d cstar i ↔ (x, cstar, s₀) ∈ Utilde i := by
    intro i x
    simp only [fSliceU, cstar, Bool.false_eq_true, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_fBasisW_subset d (hUo i) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hsliceV : ∀ i x, x ∈ fSliceV d cstar i ↔ (x, cstar, s₀) ∈ Vtilde i := by
    intro i x
    simp only [fSliceV, cstar, ↓reduceIte, decide_eq_true_eq]
    exact ⟨fun ⟨k, hsub, hmem⟩ ↦ hsub hmem, fun hx ↦ by
      obtain ⟨k, hmem, hsub⟩ := exists_fBasisW_subset d (hVo i) hx
      exact ⟨k, hsub, hmem⟩⟩
  have hcstar : cstar ∈ fCGood d := by
    intro i
    refine ⟨Set.disjoint_left.2 fun x hxU hxV ↦
      Set.disjoint_left.1 (hUV i) ((hsliceU i x).1 hxU) ((hsliceV i x).1 hxV), ?_, ?_⟩
    · refine Set.disjoint_left.2 fun x hxU hxB ↦ ?_
      obtain ⟨j, hjU, hj1⟩ := fSeed_hits_open_face d (i := i) (b := true) (p := (x, cstar))
        (by simpa only [↓reduceIte, fFaceB, mem_ofPred_eq] using hxB) (hUo i) ((hsliceU i x).1 hxU)
      let yj : FinRSW d := ⟨((fSeed d j).1, (fSeed d j).2, sIso j), Or.inr ⟨j, rfl⟩⟩
      exact Set.disjoint_left.1 (hUV i) hjU (hBV i yj hj1)
    · refine Set.disjoint_left.2 fun x hxV hxA ↦ ?_
      obtain ⟨j, hjV, hj0⟩ := fSeed_hits_open_face d (i := i) (b := false) (p := (x, cstar))
        (by simpa [fFaceA] using hxA) (hVo i) ((hsliceV i x).1 hxV)
      let yj : FinRSW d := ⟨((fSeed d j).1, (fSeed d j).2, sIso j), Or.inr ⟨j, rfl⟩⟩
      exact Set.disjoint_left.1 (hUV i) (hAU i yj hj0) hjV
  obtain ⟨xstar, hxstar⟩ := fExists_isLexMin d (isClosed_iInter (isClosed_fSliceL d cstar))
    (fNonempty_fiber d hcstar)
  let zstar : FinRSW d := ⟨(xstar, cstar, s₀), Or.inl ⟨rfl, hcstar, hxstar⟩⟩
  have hzL : zstar ∈ ⋂ i, L i := by
    refine mem_iInter.2 fun i ↦ ?_
    have hnot : zstar ∉ (L i)ᶜ := by
      rw [← hUVL i]
      rintro (hU | hV)
      · exact mem_iInter.1 hxstar.1 i (Or.inl ((hsliceU i xstar).2 hU))
      · exact mem_iInter.1 hxstar.1 i (Or.inr ((hsliceV i xstar).2 hV))
    exact not_not.1 hnot
  rw [hLempty] at hzL
  exact hzL

end FinCubeRSW

/-! ### Part 3: Countable disjoint sum `HighDimTDSum` -/

/-- The countable disjoint sum `Σ n : ℕ, FinRSW (n + 1)`. -/
private abbrev HighDimTDSum : Type := Σ n : ℕ, FinRSW (n + 1)

/-- `HighDimTDSum` is completely metrizable (countable disjoint sum of Polish spaces). -/
private theorem highDimTDSum_completelyMetrizable : IsCompletelyMetrizableSpace HighDimTDSum := by
  have _ : ∀ n : ℕ, PolishSpace (FinRSW (n + 1)) := fun n ↦ finRSW_polish (n + 1)
  infer_instance

/-- `HighDimTDSum` is separable. -/
private theorem highDimTDSum_separable : SeparableSpace HighDimTDSum := inferInstance

/-- `HighDimTDSum` is totally disconnected. -/
private theorem highDimTDSum_totallyDisconnected : TotallyDisconnectedSpace HighDimTDSum := by
  have _ : ∀ n : ℕ, TotallyDisconnectedSpace (FinRSW (n + 1)) := fun n ↦
    have _ : TotallySeparatedSpace (FinRSW (n + 1)) := finRSW_totallySeparated (n + 1)
    inferInstance
  rw [totallyDisconnectedSpace_iff]
  intro s _ hs x hx y hy
  have hfst : Continuous (Sigma.fst : HighDimTDSum → ℕ) :=
    continuous_sigma_iff.2 fun _ ↦ continuous_const
  have hxeq : x.1 = y.1 :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
      (hs.image _ hfst.continuousOn) (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)
  obtain ⟨n, x'⟩ := x
  obtain ⟨m, y'⟩ := y
  dsimp only at hxeq
  subst hxeq
  let mkN : FinRSW (n + 1) → HighDimTDSum := Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n
  have hsub : s ⊆ range mkN := fun z hz ↦ by
    have hz1 : z.1 = n :=
      TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _)
        (hs.image _ hfst.continuousOn) (mem_image_of_mem _ hz) (mem_image_of_mem _ hx)
    obtain ⟨k, z'⟩ := z
    dsimp only at hz1
    subst hz1
    exact ⟨z', rfl⟩
  have hpre : IsPreconnected (mkN ⁻¹' s) := by
    have himg : mkN '' (mkN ⁻¹' s) = s := by
      rw [image_preimage_eq_inter_range, inter_eq_left.2 hsub]
    have hopen : Topology.IsOpenEmbedding mkN := Topology.IsOpenEmbedding.sigmaMk
    exact hopen.isInducing.isPreconnected_image.1 (himg.symm ▸ hs)
  have hxy' : x' = y' :=
    TotallyDisconnectedSpace.isTotallyDisconnected_univ _ (subset_univ _) hpre hx hy
  subst hxy'
  rfl

/-- `HighDimTDSum` has a countable dispersion set (the empty set). -/
private theorem highDimTDSum_hasCountableDispersionSet :
    HasCountableDispersionSet HighDimTDSum := by
  have _ : TotallyDisconnectedSpace HighDimTDSum := highDimTDSum_totallyDisconnected
  exact totallyDisconnected_hasCountableDispersionSet

/-- `HighDimTDSum` is countable-dimensional. -/
private theorem highDimTDSum_countableDimensional : CountableDimensionalSpace HighDimTDSum := by
  choose A hAcov hAzd using fun n : ℕ ↦ (finRSW_countableDimensional (n + 1)).out
  let mkF : ∀ n : ℕ, FinRSW (n + 1) → HighDimTDSum :=
    fun n ↦ Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n
  let B : ℕ → Set HighDimTDSum := fun m ↦
    mkF (Nat.unpair m).1 '' A (Nat.unpair m).1 (Nat.unpair m).2
  refine ⟨B, eq_univ_of_forall fun ⟨n, x⟩ ↦ ?_, fun m ↦ ?_⟩
  · have hx : x ∈ ⋃ k, A n k := (hAcov n) ▸ mem_univ x
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    refine mem_iUnion.2 ⟨Nat.pair n k, ?_⟩
    dsimp only [B, mkF]
    rw [Nat.unpair_pair]
    exact ⟨x, hk, rfl⟩
  · have _ : ZeroDimensionalSpace (A (Nat.unpair m).1 (Nat.unpair m).2) :=
      hAzd (Nat.unpair m).1 (Nat.unpair m).2
    let k := (Nat.unpair m).1
    let j := (Nat.unpair m).2
    let eOpen : Topology.IsOpenEmbedding (mkF k) := Topology.IsOpenEmbedding.sigmaMk
    let toB : A k j → B m := fun x ↦ ⟨mkF k x.val, ⟨x.val, x.property, rfl⟩⟩
    have htoB_ind : Topology.IsInducing toB := by
      rw [← Topology.IsInducing.subtypeVal.of_comp_iff]
      exact eOpen.isInducing.comp Topology.IsInducing.subtypeVal
    have htoB_bij : Bijective toB := by
      refine ⟨fun x₁ x₂ h ↦ Subtype.ext (eOpen.injective (congrArg Subtype.val h)), ?_⟩
      rintro ⟨y, x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    let emb : A k j ≃ₜ B m :=
      (Equiv.ofBijective toB htoB_bij).toHomeomorphOfIsInducing htoB_ind
    exact (Homeomorph.zeroDimensionalSpace_iff emb).1 inferInstance

/-- `HighDimTDSum` is weakly infinite-dimensional. -/
private theorem highDimTDSum_weaklyInfiniteDimensional :
    WeaklyInfiniteDimensionalSpace HighDimTDSum := by
  have _ : IsCompletelyMetrizableSpace HighDimTDSum := highDimTDSum_completelyMetrizable
  let _ : MetricSpace HighDimTDSum := metrizableSpaceMetric HighDimTDSum
  have _ : CountableDimensionalSpace HighDimTDSum := highDimTDSum_countableDimensional
  exact countableDimensional_secondCountable_completelyNormal_weaklyInfiniteDimensional

/-- `HighDimTDSum` is not finite-dimensional. -/
private theorem highDimTDSum_not_finiteDimensional : ¬FiniteDimensionalSpace HighDimTDSum := by
  rintro ⟨n, hn⟩
  have hcl : Topology.IsClosedEmbedding
      (Sigma.mk (β := fun k : ℕ ↦ FinRSW (k + 1)) n) :=
    Topology.IsClosedEmbedding.sigmaMk
  exact finRSW_not_coveringDimLe n (coveringDimLe_of_isClosedEmbedding hcl hn)

/-- `HighDimTDSum` does not have covering dimension at most `1`. -/
private theorem highDimTDSum_not_dimAtMostOne : ¬DimAtMostOneSpace HighDimTDSum := fun _ ↦
  highDimTDSum_not_finiteDimensional dimAtMostOne_finiteDimensional

/-- Existence of a countable-dimensional, weakly infinite-dimensional, non-finite-dimensional
Polish space with a countable dispersion set. -/
theorem exists_space :
    ∃ (X : Type) (_ : TopologicalSpace X),
      IsCompletelyMetrizableSpace X ∧
      SeparableSpace X ∧
      HasCountableDispersionSet X ∧
      CountableDimensionalSpace X ∧
      WeaklyInfiniteDimensionalSpace X ∧
      ¬FiniteDimensionalSpace X ∧
      ¬DimAtMostOneSpace X :=
  ⟨HighDimTDSum, inferInstance, highDimTDSum_completelyMetrizable, highDimTDSum_separable,
    highDimTDSum_hasCountableDispersionSet, highDimTDSum_countableDimensional,
    highDimTDSum_weaklyInfiniteDimensional, highDimTDSum_not_finiteDimensional,
    highDimTDSum_not_dimAtMostOne⟩

end TopologyByExample.OpenProblems.Solutions.Deep1PolishHighDimTD

end
