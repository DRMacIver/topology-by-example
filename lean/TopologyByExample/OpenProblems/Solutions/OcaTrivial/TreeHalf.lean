/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.TreeBasic
public import TopologyByExample.OpenProblems.Solutions.OcaTrivial.TreeLex

/-!
# Veličković's argument: from a `K0`-free cover to branches in `Jsigma`

Fix a lifted endomorphism `Φ`, a perfect tree-like family `𝒥`, a cover of `Tree.XJ Φ 𝒥` by
`K0`-free pieces with countable dense subsets `D n` (`Tree.CoverData`), and a branch sequence `ft`
that is not the branch coordinate of any point of any `D n`. We show that the branch
`At = 𝒥.branch ft` lies in `Jsigma Φ`, assuming the stabilization result of Step D(f) (countably
many Baire measurable functions jointly lifting `Φ` on `P(A)` give `A ∈ Jsigma Φ`) as a
hypothesis `hDf`; the final assembly supplies it.

* `Tree.mplus`, `Tree.mseq`: the recursion `m ↦ m⁺` producing a fast increasing sequence of
  bounds; past `m⁺` the dense points needed to approximate patterns below `m` have left `At`.
* `Tree.half_mem_Jsigma`: if `B ⊆ At` misses every interval `[a (2 j + 1), a (2 j + 2))` of a
  sequence with the `m⁺` property, then `B ∈ Jsigma Φ`. The witnesses are
  `X ↦ lex (Zset n) X ∩ Φ B`, where `Zset n` is a closed set whose sections contain `Φ X` and
  consist of almost-correct guesses (Claims 2(a) and 2(b)).
* `Tree.branch_mem_Jsigma_aux`: splitting `At` along the even and odd intervals of the sequence
  gives two halves, each handled by the previous item.

The argument is that of I. Farah, *Biba's trick, with applications*, arXiv:2412.09716
(preprint), Lemma 3.4 (Veličković's argument), as used in B. De Bondt, I. Farah, A. Vignati,
*Trivial isomorphisms between reduced products*, arXiv:2307.06731 (preprint). We depart from it
in two places, with arguments of our own (not claimed as new): the guessing set `Zset n` is
taken closed (each of its conditions depends on a finite window), and the selector is the greedy
lexicographic one of `TreeLex` instead of a Jankov–von Neumann uniformization.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.OcaTrivial

open PN

namespace Tree

variable {Φ : Set ℕ → Set ℕ} {𝒥 : PerfectTL}

/-! ### Patterns below a bound -/

/-- The four set coordinates of a point. -/
def quad (x : XJ Φ 𝒥) : Set ℕ × Set ℕ × Set ℕ × Set ℕ := (pC x, pB x, pC' x, pB' x)

/-- The traces of four sets below `m`. -/
def trunc (m : ℕ) (q : Set ℕ × Set ℕ × Set ℕ × Set ℕ) : Set ℕ × Set ℕ × Set ℕ × Set ℕ :=
  (q.1 ∩ Iio m, q.2.1 ∩ Iio m, q.2.2.1 ∩ Iio m, q.2.2.2 ∩ Iio m)

/-- Equality of traces below `m`, coordinatewise. -/
lemma trunc_eq_iff {m : ℕ} {q q' : Set ℕ × Set ℕ × Set ℕ × Set ℕ} :
    trunc m q = trunc m q' ↔ q.1 ∩ Iio m = q'.1 ∩ Iio m ∧ q.2.1 ∩ Iio m = q'.2.1 ∩ Iio m ∧
      q.2.2.1 ∩ Iio m = q'.2.2.1 ∩ Iio m ∧ q.2.2.2 ∩ Iio m = q'.2.2.2 ∩ Iio m := by
  simp [trunc, Prod.ext_iff]

/-- The points with a given pattern below `m` form an open set. -/
lemma isOpen_trunc_eq (m : ℕ) (x : XJ Φ 𝒥) :
    IsOpen {y : XJ Φ 𝒥 | trunc m (quad y) = trunc m (quad x)} := by
  have h : {y : XJ Φ 𝒥 | trunc m (quad y) = trunc m (quad x)} =
      pC ⁻¹' cyl (Iio m) (pC x) ∩ pB ⁻¹' cyl (Iio m) (pB x) ∩ pC' ⁻¹' cyl (Iio m) (pC' x) ∩
        pB' ⁻¹' cyl (Iio m) (pB' x) := by
    ext y
    simp only [mem_ofPred_eq, trunc_eq_iff, quad, mem_inter_iff, mem_preimage, cyl, and_assoc]
  rw [h]
  have hc := fun S => (isClopen_cyl (finite_Iio m) S).isOpen
  exact (((hc _).preimage continuous_pC).inter ((hc _).preimage continuous_pB)).inter
    ((hc _).preimage continuous_pC') |>.inter ((hc _).preimage continuous_pB')

/-! ### The recursion `m ↦ m⁺` -/

/-- `l` is a valid choice of `m⁺`: for every `n ≤ m` and every point of `C n` on the branch `ft`,
some point of `D n` has the same pattern below `m` and its `B`-coordinate meets `At` below `l`. -/
def MPlus (cd : CoverData Φ 𝒥) (ft : ℕ → Bool) (m l : ℕ) : Prop :=
  m < l ∧ ∀ n ≤ m, ∀ x ∈ cd.C n, pF x = ft → ∃ d ∈ cd.D n,
    pB d ∩ 𝒥.branch ft ⊆ Iio l ∧ trunc m (quad d) = trunc m (quad x)

variable (cd : CoverData Φ 𝒥) {ft : ℕ → Bool}

/-- Valid choices of `m⁺` exist: there are finitely many patterns below `m`, each realised
pattern is realised in `D n` by density, and the `B`-coordinate of a point of `D n` meets `At` in
a finite set. -/
lemma exists_mplus (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (m : ℕ) : ∃ l, MPlus cd ft m l := by
  classical
  set T : Set (Set ℕ) := {S | S ⊆ Iio m}
  have hT : T.Finite := (finite_Iio m).finite_subsets
  set I : Set (ℕ × Set ℕ × Set ℕ × Set ℕ × Set ℕ) := Iic m ×ˢ T ×ˢ T ×ˢ T ×ˢ T
  have hI : I.Finite := (finite_Iic m).prod (hT.prod (hT.prod (hT.prod hT)))
  have hloc : ∀ i : ℕ × Set ℕ × Set ℕ × Set ℕ × Set ℕ, ∃ l, ∀ x ∈ cd.C i.1, pF x = ft →
      trunc m (quad x) = i.2 → ∃ d ∈ cd.D i.1,
        pB d ∩ 𝒥.branch ft ⊆ Iio l ∧ trunc m (quad d) = i.2 := by
    rintro ⟨n, π⟩
    by_cases hex : ∃ x ∈ cd.C n, pF x = ft ∧ trunc m (quad x) = π
    · obtain ⟨x, hx, -, hxπ⟩ := hex
      obtain ⟨d, hd, hdU⟩ := cd.D_dense n x hx _ (isOpen_trunc_eq m x) rfl
      have hfin : (pB d ∩ 𝒥.branch ft).Finite :=
        (branch_inter_finite 𝒥 (hft n d hd)).subset (inter_subset_inter_left _ (pB_subset d))
      obtain ⟨b, hb⟩ := hfin.bddAbove
      refine ⟨b + 1, fun _ _ _ _ => ⟨d, hd, fun k hk => ?_, ?_⟩⟩
      · exact mem_Iio.2 (Nat.lt_succ_of_le (hb hk))
      · rw [← hxπ]
        exact hdU
    · exact ⟨0, fun x hx hfx hxπ => absurd ⟨x, hx, hfx, hxπ⟩ hex⟩
  choose L hL using hloc
  obtain ⟨b, hb⟩ := (hI.image L).bddAbove
  refine ⟨b + m + 1, by omega, fun n hn x hx hfx => ?_⟩
  have hmem : (n, trunc m (quad x)) ∈ I := by
    refine ⟨mem_Iic.2 hn, ?_, ?_, ?_, ?_⟩ <;> exact inter_subset_right
  obtain ⟨d, hd, hdB, hdt⟩ := hL (n, trunc m (quad x)) x hx hfx rfl
  have hLb : L (n, trunc m (quad x)) ≤ b := hb (mem_image_of_mem L hmem)
  exact ⟨d, hd, hdB.trans fun k hk => mem_Iio.2 (by have := mem_Iio.1 hk; omega), hdt⟩

open Classical in
/-- A chosen value of `m⁺`. -/
def mplus (ft : ℕ → Bool) (m : ℕ) : ℕ :=
  if h : ∃ l, MPlus cd ft m l then Classical.choose h else m + 1

/-- The chosen `m⁺` is valid. -/
lemma mplus_spec (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (m : ℕ) : MPlus cd ft m (mplus cd ft m) := by
  classical
  have h := exists_mplus cd hft m
  rw [mplus, dite_eq_left h]
  exact Classical.choose_spec h

/-- The sequence `m 0 = 0`, `m (i + 1) = (m i)⁺`. -/
def mseq (ft : ℕ → Bool) : ℕ → ℕ
  | 0 => 0
  | i + 1 => mplus cd ft (mseq ft i)

/-- Consecutive terms of `mseq` have the `m⁺` property. -/
lemma mseq_spec (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) (i : ℕ) :
    MPlus cd ft (mseq cd ft i) (mseq cd ft (i + 1)) :=
  mplus_spec cd hft _

/-- `mseq` is strictly increasing. -/
lemma strictMono_mseq (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) : StrictMono (mseq cd ft) :=
  strictMono_nat_of_lt_succ fun i => (mseq_spec cd hft i).1

/-! ### The half-lemma -/

/-- A set of pairs that depends only on traces below `M` is open. -/
lemma isOpen_of_determined {S : Set (Set ℕ × Set ℕ)} (M : ℕ)
    (h : ∀ X Y X' Y' : Set ℕ, X ∩ Iio M = X' ∩ Iio M → Y ∩ Iio M = Y' ∩ Iio M → (X, Y) ∈ S →
      (X', Y') ∈ S) : IsOpen S := by
  rw [isOpen_iff_mem_nhds]
  rintro ⟨X, Y⟩ hp
  have ho : IsOpen (cyl (Iio M) X ×ˢ cyl (Iio M) Y) :=
    (isClopen_cyl (finite_Iio M) X).isOpen.prod (isClopen_cyl (finite_Iio M) Y).isOpen
  refine Filter.mem_of_superset (ho.mem_nhds ⟨rfl, rfl⟩) ?_
  rintro ⟨X', Y'⟩ ⟨hX', hY'⟩
  exact h X Y X' Y' hX'.symm hY'.symm hp

/-- A set of pairs that depends only on traces below `M` is closed. -/
lemma isClosed_of_determined {S : Set (Set ℕ × Set ℕ)} (M : ℕ)
    (h : ∀ X Y X' Y' : Set ℕ, X ∩ Iio M = X' ∩ Iio M → Y ∩ Iio M = Y' ∩ Iio M → (X, Y) ∈ S →
      (X', Y') ∈ S) : IsClosed S := by
  rw [← isOpen_compl_iff]
  exact isOpen_of_determined M fun X Y X' Y' hX hY hn hS => hn (h X' Y' X Y hX.symm hY.symm hS)

variable (ft) in
/-- The closed guessing set: pairs `(X, Y)` with `X ⊆ B` such that, at every stage `j ≥ n`, some
point of `D n` has the pattern of `(X, B, Y, Φ B)` below `a (2 j + 1)` and its `B`-coordinate
meets `At` below `a (2 j + 2)`. -/
def Zset (Φ : Set ℕ → Set ℕ) (cd : CoverData Φ 𝒥) (a : ℕ → ℕ) (B : Set ℕ) (n : ℕ) :
    Set (Set ℕ × Set ℕ) :=
  {p | p.1 ⊆ B ∧ ∀ j, n ≤ j → ∃ d ∈ cd.D n, pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
    trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)}

/-- The guessing set is closed. -/
lemma isClosed_Zset (a : ℕ → ℕ) (B : Set ℕ) (n : ℕ) : IsClosed (Zset ft Φ cd a B n) := by
  have h1 : IsClosed {p : Set ℕ × Set ℕ | p.1 ⊆ B} := by
    have : {p : Set ℕ × Set ℕ | p.1 ⊆ B} = ⋂ k ∈ Bᶜ, Prod.fst ⁻¹' {X | k ∉ X} := by
      ext p
      simp only [mem_ofPred_eq, mem_iInter, mem_compl_iff, mem_preimage]
      exact ⟨fun h k hk hkp => hk (h hkp), fun h k hkp => by_contra fun hk => h k hk hkp⟩
    rw [this]
    exact isClosed_biInter fun k _ => (isClopen_mem k).compl.isClosed.preimage continuous_fst
  have h2 : ∀ j, IsClosed {p : Set ℕ × Set ℕ | n ≤ j → ∃ d ∈ cd.D n,
      pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
      trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)} := by
    intro j
    refine isClosed_of_determined (a (2 * j + 1)) fun X Y X' Y' hX hY h hnj => ?_
    obtain ⟨d, hd, hdB, hdt⟩ := h hnj
    refine ⟨d, hd, hdB, ?_⟩
    rw [hdt]
    simp only [trunc, hX, hY]
  have : Zset ft Φ cd a B n = {p : Set ℕ × Set ℕ | p.1 ⊆ B} ∩ ⋂ j, {p : Set ℕ × Set ℕ |
      n ≤ j → ∃ d ∈ cd.D n, pB d ∩ 𝒥.branch ft ⊆ Iio (a (2 * j + 2)) ∧
      trunc (a (2 * j + 1)) (quad d) = trunc (a (2 * j + 1)) (p.1, B, p.2, Φ B)} := by
    ext p
    simp only [Zset, mem_inter_iff, mem_iInter, mem_ofPred_eq]
  rw [this]
  exact h1.inter (isClosed_iInter h2)

section Half

variable {a : ℕ → ℕ} (ha : StrictMono a) (haP : ∀ j, MPlus cd ft (a j) (a (j + 1)))
  {B : Set ℕ} (hB : B ⊆ 𝒥.branch ft)
  (hgap : ∀ j, ∀ p ∈ B, p < a (2 * j + 1) ∨ a (2 * j + 2) ≤ p)
include ha haP

/-- **Claim 2(a).** If the point `(X, B, ft, Φ X, Φ B)` lies in `C n`, then `(X, Φ X)` lies in the
guessing set. -/
lemma mem_Zset_of_mem {X : Set ℕ} (hX : X ⊆ B) {n : ℕ}
    (hx : mkPt Φ 𝒥 hB hX ∈ cd.C n) : (X, Φ X) ∈ Zset ft Φ cd a B n := by
  refine ⟨hX, fun j hj => ?_⟩
  have hn : n ≤ a (2 * j + 1) := hj.trans ((by omega : j ≤ 2 * j + 1).trans (ha.id_le _))
  obtain ⟨d, hd, hdB, hdt⟩ := (haP (2 * j + 1)).2 n hn _ hx rfl
  exact ⟨d, hd, hdB, hdt⟩

omit haP in
include hgap in
/-- **Claim 2(b).** If the point `(X, B, ft, Φ X, Φ B)` lies in `C n` and `(X, Y)` lies in the
guessing set, then `Φ B ∩ Y` and `Φ X ∩ Φ B` differ by a finite set. -/
lemma finite_symmDiff_of_mem (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) {X Y : Set ℕ} (hX : X ⊆ B)
    {n : ℕ} (hx : mkPt Φ 𝒥 hB hX ∈ cd.C n) (hXY : (X, Y) ∈ Zset ft Φ cd a B n) :
    (symmDiff (Φ B ∩ Y) (Φ X ∩ Φ B)).Finite := by
  have hbound : ∀ S : Finset ℕ, ↑S ⊆ symmDiff (Φ B ∩ Y) (Φ X ∩ Φ B) → S.card ≤ 2 * n := by
    intro S hS
    set M₀ := S.sup id + 1
    have hSM₀ : ∀ k ∈ S, k < M₀ := fun k hk => Nat.lt_succ_of_le (Finset.le_sup (f := id) hk)
    set j := n + M₀
    set M := a (2 * j + 1)
    have hM₀M : M₀ ≤ M := (by omega : M₀ ≤ 2 * j + 1).trans (ha.id_le _)
    obtain ⟨d, hd, hdB, hdt⟩ := hXY.2 j (by omega)
    obtain ⟨hC, hBd, hC', hB'⟩ := trunc_eq_iff.1 hdt
    simp only [quad] at hC hBd hC' hB'
    have hdC : d ∈ cd.C n := cd.D_sub n hd
    have hfree := cd.free n _ hx d hdC
    -- points of `B ∩ pB d` lie below `M`
    have hlow : ∀ k, k ∈ B → k ∈ pB d → k < M := by
      intro k hkB hkd
      have hk2 : k < a (2 * j + 2) := mem_Iio.1 (hdB ⟨hkd, hB hkB⟩)
      rcases hgap j k hkB with h | h
      · exact h
      · omega
    have heq : B ∩ pC d = X ∩ pB d := by
      ext k
      constructor
      · rintro ⟨hkB, hkC⟩
        have hkM := hlow k hkB (pC_subset_pB d hkC)
        exact ⟨(mem_iff_of_inter_eq hC (mem_Iio.2 hkM)).1 hkC, pC_subset_pB d hkC⟩
      · rintro ⟨hkX, hkd⟩
        have hkM := hlow k (hX hkX) hkd
        exact ⟨hX hkX, (mem_iff_of_inter_eq hC (mem_Iio.2 hkM)).2 hkX⟩
    by_contra hcard
    push Not at hcard
    refine hfree ⟨fun h => hft n d hd (h.symm.trans rfl), heq, S, hcard, fun k hk => ?_⟩
    have hkM : k ∈ Iio M := mem_Iio.2 ((hSM₀ k hk).trans_le hM₀M)
    have := hS hk
    change k ∈ symmDiff (Φ B ∩ pC' d) (Φ X ∩ pB' d)
    simp only [mem_symmDiff, mem_inter_iff] at this ⊢
    rw [mem_iff_of_inter_eq hC' hkM, mem_iff_of_inter_eq hB' hkM]
    exact this
  by_contra hinf
  obtain ⟨S, hS, hcard⟩ := Set.Infinite.exists_subset_card_eq hinf (2 * n + 1)
  have := hbound S hS
  omega

include hB hgap in
/-- **The half-lemma.** If `B ⊆ At` misses every interval `[a (2 j + 1), a (2 j + 2))` of a
strictly increasing sequence with the `m⁺` property, then `B ∈ Jsigma Φ` (given Step D(f)). -/
theorem half_mem_Jsigma (hΦ : LiftedHom Φ) (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft)
    (hDf : ∀ {A : Set ℕ} (Θ : ℕ → Set ℕ → Set ℕ),
      (∀ k, ∀ V : Set (Set ℕ), IsOpen V → BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V}) →
      (∀ B ⊆ A, ∃ k, Θ k B =* Φ B) → A ∈ Jsigma Φ) :
    B ∈ Jsigma Φ := by
  refine hDf (fun n X => lex (Zset ft Φ cd a B n) X ∩ Φ B) (fun n V hV => ?_) fun X hX => ?_
  · refine baireMeasurableSet_preimage_of_mem (g := fun x : Cyl B ∅ ∅ =>
      lex (Zset ft Φ cd a B n) x.val ∩ Φ B) (fun k => ?_) hV
    exact (baireMeasurableSet_mem_lex (isClosed_Zset cd a B n) continuous_subtypeVal k).inter
      (baireMeasurableSet_const _)
  · obtain ⟨n, hn⟩ := cd.cover (mkPt Φ 𝒥 hB hX)
    have hZ := mem_Zset_of_mem cd ha haP hB hX hn
    have hlex := lex_mem (isClosed_Zset cd a B n) hZ
    have hfin := finite_symmDiff_of_mem cd ha hB hgap hft hX hn hlex
    refine ⟨n, ?_⟩
    have h1 : lex (Zset ft Φ cd a B n) X ∩ Φ B =* Φ X ∩ Φ B := by
      rw [inter_comm]
      exact hfin
    have h2 : Φ X =* Φ X ∩ Φ B := by
      have := hΦ.inter X B
      rwa [inter_eq_left.2 hX] at this
    exact h1.trans h2.symm

end Half

/-! ### Both halves -/

/-- **The branch `At` lies in `Jsigma Φ`** (given Step D(f)), for every `ft` that is not the
branch coordinate of a point of any `D n`. -/
theorem branch_mem_Jsigma_aux (hΦ : LiftedHom Φ)
    (hDf : ∀ {A : Set ℕ} (Θ : ℕ → Set ℕ → Set ℕ),
      (∀ k, ∀ V : Set (Set ℕ), IsOpen V → BaireMeasurableSet {x : Cyl A ∅ ∅ | Θ k x.val ∈ V}) →
      (∀ B ⊆ A, ∃ k, Θ k B =* Φ B) → A ∈ Jsigma Φ)
    (hft : ∀ n, ∀ d ∈ cd.D n, pF d ≠ ft) : 𝒥.branch ft ∈ Jsigma Φ := by
  set m := mseq cd ft with hm_def
  have hm : StrictMono m := strictMono_mseq cd hft
  have hmP : ∀ j, MPlus cd ft (m j) (m (j + 1)) := mseq_spec cd hft
  set At := 𝒥.branch ft
  set B₀ := At ∩ ⋃ i, Ico (m (2 * i)) (m (2 * i + 1)) with hB₀_def
  have hB₀ : B₀ ∈ Jsigma Φ := by
    refine half_mem_Jsigma cd hm hmP inter_subset_left (fun j p hp => ?_) hΦ hft hDf
    obtain ⟨-, hp⟩ := hp
    obtain ⟨i, hi1, hi2⟩ := mem_iUnion.1 hp
    by_contra h
    push Not at h
    rcases le_or_gt i j with hij | hij
    · have := hm.monotone (show 2 * i + 1 ≤ 2 * j + 1 by omega)
      omega
    · have := hm.monotone (show 2 * j + 2 ≤ 2 * i by omega)
      omega
  have hB₁ : At \ B₀ ∈ Jsigma Φ := by
    refine half_mem_Jsigma (a := fun j => m (j + 1)) cd (fun i j hij => hm (by omega))
      (fun j => hmP (j + 1)) sdiff_subset (fun j p hp => ?_) hΦ hft hDf
    obtain ⟨hpA, hpB⟩ := hp
    by_contra h
    push Not at h
    refine hpB ⟨hpA, mem_iUnion.2 ⟨j + 1, ?_, ?_⟩⟩
    · rw [show 2 * (j + 1) = 2 * j + 1 + 1 by ring]
      exact h.1
    · rw [show 2 * (j + 1) + 1 = 2 * j + 2 + 1 by ring]
      exact h.2
  have := union_mem_Jsigma hΦ hB₀ hB₁
  rwa [union_sdiff_cancel inter_subset_left] at this

end Tree

end TopologyByExample.OpenProblems.Solutions.OcaTrivial
