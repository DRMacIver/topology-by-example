/-
Copyright (c) 2026 David R. MacIver, contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov, David R. MacIver, Lucas Wiman, Deklan Webster
-/
module

public import Mathlib.Topology.ClopenBox
public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.MetricSpace.Basic
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.TietzeExtension
import Mathlib.Topology.Ultrafilter
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer016
public import TopologyByExample.OpenProblems.Resolved.Helpers.GeneralLayer017
public import TopologyByExample.OpenProblems.Resolved.QagtPartQ3
public import TopologyByExample.Spaces.DiscreteReals
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.Sapirovskii.Basic
import TopologyByExample.Spaces.DoubleUltrafilter

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.QagtPartQ3Part02`

Consolidated from 21 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOp3664.lean
section _Consolidated_001

/-!
# TBE-OP-3664: Strict jump in the `Ind_m` dimension hierarchy on `T₀`-spaces

We prove `QagtPartQ3.ChatyrkoT0SpaceStrictIndMHierarchy` (Chatyrko, QAGT 40(1), Question 2.5(a),
p. 3): there exist a `T₀`-space `X`, `m ≥ 2`, and `n : ℕ` with `Ind_m(X) ≤ n` yet
`¬ (Ind_{m+1}(X) ≤ n)`.

## Construction

Let `X` be the 7-point Alexandroff `T₀`-space of nonempty subsets of `Fin 3`, ordered by inclusion
(open sets are upward-closed). We show `Ind_2(X) ≤ 1` and `¬ Ind_3(X) ≤ 1`:

1. **`Ind_2(X) ≤ 1`:** Any open 2-cover `{U₀, U₁}` of `X` must place at least two of the three
   singleton points `{0}, {1}, {2}` into the same `U_a` by pigeonhole. Because `U_a` is upward
   closed, every nonempty subset except possibly the third singleton lies in `U_a`, leaving a
   subsingleton remainder (which has `Ind_2 ≤ 0`).
2. **`¬ Ind_3(X) ≤ 1`:** For the open 3-cover `U_i = {F | i ∈ F}` (`i : Fin 3`), any pairwise
   disjoint family of open sets refining `{U_i}` has at most one nonempty member (all nonempty
   open sets contain the top element `{0, 1, 2}`). Thus the remainder `T` contains `{a}`, `{b}`,
   and `{a, b}` for some distinct `a, b : Fin 3`. Covering `T` by the two open sets
   `X \ { {b} }` and `X \ { {a} }`, any pairwise disjoint open refinement covering `{a}` and `{b}`
   must place them in distinct open sets, both of which contain `{a, b} ∈ T`, contradiction.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3664

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-- The 7-point space of nonempty subsets of `Fin 3`. -/
abbrev Space : Type := {F : Finset (Fin 3) // F.Nonempty}

/-- Alexandroff upset topology on `Space`. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x y : Space, x.val ⊆ y.val → x ∈ U → y ∈ U
  isOpen_univ _ _ _ _ := trivial
  isOpen_inter _ _ hs ht x y hxy hx := ⟨hs x y hxy hx.1, ht x y hxy hx.2⟩
  isOpen_sUnion _ hS x y hxy := fun ⟨U, hUS, hxU⟩ ↦ ⟨U, hUS, hS U hUS x y hxy hxU⟩

instance : T0Space Space where
  t0 x y hxy := by
    apply Subtype.ext
    apply Finset.Subset.antisymm
    · have hU : IsOpen {z : Space | x.val ⊆ z.val} := fun _ _ hab ha ↦ ha.trans hab
      exact (hxy.mem_open_iff hU).mp (Finset.Subset.refl x.val)
    · have hU : IsOpen {z : Space | y.val ⊆ z.val} := fun _ _ hab ha ↦ ha.trans hab
      exact (hxy.mem_open_iff hU).mpr (Finset.Subset.refl y.val)

/-- The singleton point `{i}` in `Space`. -/
def pt (i : Fin 3) : Space := ⟨{i}, Finset.singleton_nonempty i⟩

/-- The pair point `{i, j}` in `Space`. -/
def pairPt (i j : Fin 3) : Space := ⟨{i, j}, ⟨i, by simp⟩⟩

/-- The top point `{0, 1, 2}` in `Space`. -/
def topPt : Space := ⟨Finset.univ, ⟨0, Finset.mem_univ 0⟩⟩

/-- Ranking predicate witnessing `Ind_2(Space) ≤ 1`. -/
def rankTwo : ℕ → Set Space → Prop
  | 0, S => S = ∅
  | 1, S => S.Subsingleton
  | 2, S => S = univ
  | _ + 3, _ => False

lemma indMLe_step_subsingleton {S : Set Space} (hS : S.Subsingleton)
    (r : ℕ) (U : Fin r → Set Space) (hU : ∀ i, IsOpen (U i)) (hcov : S ⊆ ⋃ i, U i) :
    ∃ (s : ℕ) (V : Fin s → Set Space),
      (∀ j, IsOpen (V j) ∧ ∃ i, S ∩ V j ⊆ U i) ∧
      Pairwise (fun j₁ j₂ ↦ Disjoint (S ∩ V j₁) (S ∩ V j₂)) ∧
      S \ ⋃ j, V j = ∅ := by
  by_cases hne : S.Nonempty
  · obtain ⟨x, hx⟩ := hne
    obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hx)
    refine ⟨1, fun _ ↦ U i, fun _ ↦ ⟨hU i, i, inter_subset_right⟩, ?_, ?_⟩
    · intro j₁ j₂ hne'
      exact absurd (Subsingleton.elim j₁ j₂) hne'
    · ext y
      simp only [mem_sdiff, mem_iUnion, mem_empty_iff_false, iff_false, not_and, not_not]
      intro hy
      have hyx : y = x := hS hy hx
      exact ⟨0, hyx ▸ hxi⟩
  · rw [not_nonempty_iff_eq_empty] at hne
    refine ⟨0, Fin.elim0, fun j ↦ j.elim0, fun j ↦ j.elim0, ?_⟩
    simp only [hne, iUnion_of_empty, _root_.sdiff_self, bot_eq_empty]

lemma exists_pair_in_same_open (U : Fin 2 → Set Space) (hU : ∀ i, IsOpen (U i))
    (hcov : univ ⊆ ⋃ i, U i) :
    ∃ a : Fin 2, (univ \ U a).Subsingleton := by
  have hmem : ∀ k : Fin 3, pt k ∈ U 0 ∨ pt k ∈ U 1 := by
    intro k
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ (pt k)))
    fin_cases i
    · exact Or.inl hi
    · exact Or.inr hi
  have haux : ∀ (a : Fin 2) (i j k : Fin 3), i ≠ k → j ≠ k → i ≠ j →
      pt i ∈ U a → pt j ∈ U a → (univ \ U a).Subsingleton := by
    intro a i j k hik hjk hij hi hj x hx y hy
    have hEq : ∀ z ∈ univ \ U a, z = pt k := by
      intro z hz
      apply Subtype.ext
      dsimp only [pt]
      apply Finset.Subset.antisymm
      · intro c hc
        rw [Finset.mem_singleton]
        by_contra hck
        have hcij : c = i ∨ c = j := by omega
        rcases hcij with rfl | rfl
        · exact hz.2 (hU a (pt c) z (Finset.singleton_subset_iff.mpr hc) hi)
        · exact hz.2 (hU a (pt c) z (Finset.singleton_subset_iff.mpr hc) hj)
      · obtain ⟨c, hc⟩ := z.property
        have hck : c = k := by
          by_contra hne
          have hcij : c = i ∨ c = j := by omega
          rcases hcij with rfl | rfl
          · exact hz.2 (hU a (pt c) z (Finset.singleton_subset_iff.mpr hc) hi)
          · exact hz.2 (hU a (pt c) z (Finset.singleton_subset_iff.mpr hc) hj)
        exact Finset.singleton_subset_iff.mpr (hck ▸ hc)
    rw [hEq x hx, hEq y hy]
  rcases hmem 0 with h0 | h0 <;> rcases hmem 1 with h1 | h1 <;> rcases hmem 2 with h2 | h2
  · exact ⟨0, haux 0 0 1 2 (by decide) (by decide) (by decide) h0 h1⟩
  · exact ⟨0, haux 0 0 1 2 (by decide) (by decide) (by decide) h0 h1⟩
  · exact ⟨0, haux 0 0 2 1 (by decide) (by decide) (by decide) h0 h2⟩
  · exact ⟨1, haux 1 1 2 0 (by decide) (by decide) (by decide) h1 h2⟩
  · exact ⟨0, haux 0 1 2 0 (by decide) (by decide) (by decide) h1 h2⟩
  · exact ⟨1, haux 1 0 2 1 (by decide) (by decide) (by decide) h0 h2⟩
  · exact ⟨1, haux 1 0 1 2 (by decide) (by decide) (by decide) h0 h1⟩
  · exact ⟨1, haux 1 0 1 2 (by decide) (by decide) (by decide) h0 h1⟩

/-- `Ind_2(Space) ≤ 1`. -/
lemma indMLe_two_one : IndMLe 2 1 Space := by
  refine ⟨rankTwo, rfl, fun _ h ↦ h, ?_⟩
  intro k S hR r U hr hU hcov
  match k with
  | 0 => exact indMLe_step_subsingleton hR r U hU hcov
  | 1 =>
    dsimp only [rankTwo] at hR
    subst hR
    match r with
    | 0 =>
      exfalso
      obtain ⟨i, _⟩ := mem_iUnion.mp (hcov (mem_univ topPt))
      exact i.elim0
    | 1 =>
      refine ⟨1, fun _ ↦ U 0, fun _ ↦ ⟨hU 0, 0, inter_subset_right⟩, ?_, ?_⟩
      · intro j₁ j₂ hne
        exact absurd (Subsingleton.elim j₁ j₂) hne
      · have hsub : univ \ ⋃ _ : Fin 1, U 0 = ∅ := by
          ext x
          simp only [mem_sdiff, mem_univ, true_and, mem_iUnion, mem_empty_iff_false, iff_false,
            not_not]
          obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov (mem_univ x))
          exact ⟨0, Subsingleton.elim i 0 ▸ hi⟩
        rw [hsub]
        exact subsingleton_empty
    | 2 =>
      obtain ⟨a, ha⟩ := exists_pair_in_same_open U hU hcov
      refine ⟨1, fun _ ↦ U a, fun _ ↦ ⟨hU a, a, inter_subset_right⟩, ?_, ?_⟩
      · intro j₁ j₂ hne
        exact absurd (Subsingleton.elim j₁ j₂) hne
      · simpa only [rankTwo, iUnion_const] using ha
    | r + 3 => omega
  | k + 2 => exact False.elim hR

lemma isOpen_compl_singleton_pt (i : Fin 3) : IsOpen {x : Space | x ≠ pt i} := by
  intro x y hxy hx hy
  apply hx
  apply Subtype.ext
  have hy' : y.val = {i} := congrArg Subtype.val hy
  rw [hy'] at hxy
  obtain ⟨c, hc⟩ := x.property
  have hci : c = i := Finset.mem_singleton.mp (hxy hc)
  exact Finset.Subset.antisymm hxy (Finset.singleton_subset_iff.mpr (hci ▸ hc))

/-- `¬ Ind_3(Space) ≤ 1`. -/
lemma not_indMLe_three_one : ¬ IndMLe 3 1 Space := by
  rintro ⟨R, hR2, hR0, hstep⟩
  let U : Fin 3 → Set Space := fun i ↦ {x : Space | i ∈ x.val}
  have hUo : ∀ i, IsOpen (U i) := fun _ _ _ hxy hx ↦ hxy hx
  have hUcov : univ ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, hi⟩ := x.property
    exact mem_iUnion.mpr ⟨i, hi⟩
  obtain ⟨s, V, hV, hVdisj, hRT⟩ := hstep 1 univ hR2 3 U le_rfl hUo hUcov
  set T : Set Space := univ \ ⋃ j, V j
  have hAtMostOne : ∀ j₁ j₂ : Fin s, (V j₁).Nonempty → (V j₂).Nonempty → j₁ = j₂ := by
    intro j₁ j₂ ⟨x₁, hx₁⟩ ⟨x₂, hx₂⟩
    by_contra hne
    have ht1 : topPt ∈ univ ∩ V j₁ :=
      ⟨trivial, (hV j₁).1 x₁ topPt (Finset.subset_univ x₁.val) hx₁⟩
    have ht2 : topPt ∈ univ ∩ V j₂ :=
      ⟨trivial, (hV j₂).1 x₂ topPt (Finset.subset_univ x₂.val) hx₂⟩
    exact Set.disjoint_left.mp (hVdisj hne) ht1 ht2
  have hTriple : ∃ a b : Fin 3, a ≠ b ∧ pt a ∈ T ∧ pt b ∈ T ∧ pairPt a b ∈ T := by
    by_cases hne : ∃ j₀ : Fin s, (V j₀).Nonempty
    · obtain ⟨j₀, hj₀⟩ := hne
      obtain ⟨i₀, hi₀⟩ := (hV j₀).2
      have hsub : ⋃ j, V j ⊆ U i₀ := by
        intro x hx
        obtain ⟨j, hj⟩ := mem_iUnion.mp hx
        have hjj : j = j₀ := hAtMostOne j j₀ ⟨x, hj⟩ hj₀
        exact hi₀ ⟨trivial, hjj ▸ hj⟩
      have hnotU : ∀ x : Space, i₀ ∉ x.val → x ∈ T :=
        fun x hx ↦ ⟨trivial, fun hmem ↦ hx (hsub hmem)⟩
      fin_cases i₀
      · exact ⟨1, 2, by decide, hnotU _ (by decide), hnotU _ (by decide), hnotU _ (by decide)⟩
      · exact ⟨0, 2, by decide, hnotU _ (by decide), hnotU _ (by decide), hnotU _ (by decide)⟩
      · exact ⟨0, 1, by decide, hnotU _ (by decide), hnotU _ (by decide), hnotU _ (by decide)⟩
    · push Not at hne
      have hTuniv : ∀ x : Space, x ∈ T := by
        intro x
        refine ⟨trivial, fun hx ↦ ?_⟩
        obtain ⟨j, hj⟩ := mem_iUnion.mp hx
        rw [hne j] at hj
        exact hj
      exact ⟨0, 1, by decide, hTuniv _, hTuniv _, hTuniv _⟩
  obtain ⟨a, b, hab, haT, hbT, habT⟩ := hTriple
  let W : Fin 2 → Set Space := ![{x : Space | x ≠ pt b}, {x : Space | x ≠ pt a}]
  have hWo : ∀ i, IsOpen (W i) := by
    intro i
    fin_cases i
    · exact isOpen_compl_singleton_pt b
    · exact isOpen_compl_singleton_pt a
  have hWcov : T ⊆ ⋃ i, W i := by
    intro x _
    by_cases hxb : x = pt b
    · refine mem_iUnion.mpr ⟨1, ?_⟩
      change x ≠ pt a
      intro hxa
      have hba : ({b} : Finset (Fin 3)) = {a} := congrArg Subtype.val (hxb.symm.trans hxa)
      exact hab (Finset.singleton_injective hba).symm
    · exact mem_iUnion.mpr ⟨0, hxb⟩
  obtain ⟨s', V', hV', hV'disj, hR0'⟩ := hstep 0 T hRT 2 W (by decide) hWo hWcov
  have hcovT : T ⊆ ⋃ j, V' j := sdiff_eq_empty.mp (hR0 _ hR0')
  obtain ⟨j₁, hj₁⟩ := mem_iUnion.mp (hcovT haT)
  obtain ⟨j₂, hj₂⟩ := mem_iUnion.mp (hcovT hbT)
  have hjne : j₁ ≠ j₂ := by
    intro heq
    subst heq
    obtain ⟨i, hi⟩ := (hV' j₁).2
    fin_cases i
    · exact hi ⟨hbT, hj₂⟩ rfl
    · exact hi ⟨haT, hj₁⟩ rfl
  have hp1 : pairPt a b ∈ T ∩ V' j₁ :=
    ⟨habT, (hV' j₁).1 (pt a) (pairPt a b) (by simp [pt, pairPt]) hj₁⟩
  have hp2 : pairPt a b ∈ T ∩ V' j₂ :=
    ⟨habT, (hV' j₂).1 (pt b) (pairPt a b) (by simp only [pt, pairPt, Finset.subset_insert]) hj₂⟩
  exact Set.disjoint_left.mp (hV'disj hjne) hp1 hp2

/-- **TBE-OP-3664** is true: the 7-point Alexandroff `T₀`-space of nonempty subsets of `Fin 3`
satisfies `Ind_2(X) ≤ 1` and `¬ Ind_3(X) ≤ 1`. -/
theorem proved : QagtPartQ3.ChatyrkoT0SpaceStrictIndMHierarchy :=
  ⟨Space, inferInstance, 2, 1, inferInstance, le_rfl, indMLe_two_one, not_indMLe_three_one⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3664

end
end _Consolidated_001

-- Source: TbeOp4552.lean
section _Consolidated_002

/-!
# TBE-OP-4552: Universal normal `T₁`-space of density at most `τ`

We prove `QagtPartQ3.BeshimovUniversalNormalSpaceBoundedDensity`
(Beshimov et al., QAGT 44(1), Problem 2.21, p. 9): for every infinite cardinal `τ`, there exists a
normal `T₁`-space `T` of density at most `τ` into which every normal `T₁`-space `X` of density at
most `τ` embeds topologically.

## Proof

Given `τ : Cardinal.{0}` with `ℵ₀ ≤ τ`, let `K := τ.out` (`#K = τ`, infinite) and
`J := K → Bool` (`#J = 2 ^ τ`). Take the Tychonoff cube `T := J → unitInterval`:

1. **`NormalSpace T ∧ T1Space T`:** `T` is compact Hausdorff by Tychonoff's theorem, hence normal
   and `T₁`.
2. **`topDensity T ≤ τ` (Hewitt–Marczewski–Pondiczery):** Functions `J → unitInterval` that depend
   only on finitely many coordinates `F : Finset K` and take rational values in `[0, 1]` form a
   dense subset `D ⊆ T` of cardinality at most `#(Finset K) * ℵ₀ = τ`.
3. **Universality:** Any normal `T₁`-space `X` is regular, so its regular open sets
   `RegOpen X = {R | interior (closure R) = R}` form a basis. If `X` has a dense subset `D` of
   cardinality `≤ τ`, then `R ↦ R ∩ D` injects `RegOpen X` into `Set D` (since
   `closure (D ∩ R) = closure R` for open `R`), yielding `#(RegOpen X) ≤ 2 ^ τ = #J`. Applying
   Urysohn's lemma to all pairs `(R₁, R₂)` of regular open sets with `closure R₁ ⊆ R₂` produces at
   most `#J * #J = #J` continuous maps `X → unitInterval` separating points and closed sets, which
   combine into a topological embedding `X → (J → unitInterval)`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4552

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set Filter Topology TopologicalSpace Cardinal

/-- Rational points in `[0, 1]`. -/
abbrev RatIcc : Type := {q : ℚ // (0 : ℚ) ≤ q ∧ q ≤ 1}

/-- Coercion of `RatIcc` into `unitInterval`. -/
def ratIccToUnit (q : RatIcc) : unitInterval :=
  ⟨(q.val : ℝ), by exact_mod_cast q.property.1, by exact_mod_cast q.property.2⟩

/-- Every nonempty open set in `unitInterval` contains a rational point `ratIccToUnit q`. -/
lemma exists_ratIcc_mem_of_isOpen {V : Set unitInterval} (hVo : IsOpen V) (hVne : V.Nonempty) :
    ∃ q : RatIcc, ratIccToUnit q ∈ V := by
  obtain ⟨t, htV⟩ := hVne
  obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.mp hVo t htV
  have hlt : max (0 : ℝ) ((t : ℝ) - ε) < min (1 : ℝ) ((t : ℝ) + ε) := by
    have ht0 : (0 : ℝ) ≤ t := t.property.1
    have ht1 : (t : ℝ) ≤ 1 := t.property.2
    rw [max_lt_iff, lt_min_iff, lt_min_iff]
    exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩⟩
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn hlt
  have hq0 : (0 : ℚ) ≤ q := by
    have : (0 : ℝ) ≤ (q : ℝ) := le_of_lt (lt_of_le_of_lt (le_max_left _ _) hq1)
    exact_mod_cast this
  have hq1' : q ≤ (1 : ℚ) := by
    have : (q : ℝ) ≤ 1 := le_of_lt (lt_of_lt_of_le hq2 (min_le_left _ _))
    exact_mod_cast this
  refine ⟨⟨q, hq0, hq1'⟩, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
  dsimp only [ratIccToUnit]
  have hlow : (t : ℝ) - ε < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq1
  have hhigh : (q : ℝ) < (t : ℝ) + ε := lt_of_lt_of_le hq2 (min_le_right _ _)
  exact ⟨by linarith, by linarith⟩

/-- Hewitt–Marczewski–Pondiczery: `(K → Bool) → unitInterval` has density at most `#K` for
infinite `K`. -/
lemma exists_dense_subset_cube {K : Type} [Infinite K] :
    ∃ D : Set ((K → Bool) → unitInterval), Dense D ∧ #D ≤ #K := by
  classical
  let Idx : Type := Σ F : Finset K, (F → Bool) → RatIcc
  let eval : Idx → (K → Bool) → unitInterval :=
    fun p φ ↦ ratIccToUnit (p.2 (fun k : p.1 ↦ φ k.val))
  refine ⟨range eval, ?_, ?_⟩
  · rw [dense_iff_inter_open]
    intro U hUo ⟨f₀, hf₀⟩
    have hnhds : U ∈ 𝓝 f₀ := hUo.mem_nhds hf₀
    rw [nhds_pi, Filter.mem_pi] at hnhds
    obtain ⟨S, hSfin, V, hV, hSV⟩ := hnhds
    let Sfin : Finset (K → Bool) := hSfin.toFinset
    have hsep : ∀ p : (K → Bool) × (K → Bool), p.1 ≠ p.2 → ∃ k : K, p.1 k ≠ p.2 k := by
      intro p hne
      by_contra h
      push Not at h
      exact hne (funext h)
    let F : Finset K := (Sfin ×ˢ Sfin).biUnion fun p ↦
      if h : p.1 ≠ p.2 then {Classical.choose (hsep p h)} else ∅
    let res : (K → Bool) → (F → Bool) := fun φ k ↦ φ k.val
    have hres_inj : ∀ j₁ ∈ Sfin, ∀ j₂ ∈ Sfin, res j₁ = res j₂ → j₁ = j₂ := by
      intro j₁ hj₁ j₂ hj₂ heq
      by_contra hne
      let k := Classical.choose (hsep (j₁, j₂) hne)
      have hk_diff : j₁ k ≠ j₂ k := Classical.choose_spec (hsep (j₁, j₂) hne)
      have hkF : k ∈ F := Finset.mem_biUnion.mpr
        ⟨(j₁, j₂), Finset.mem_product.mpr ⟨hj₁, hj₂⟩, by simp [hne, k]⟩
      exact hk_diff (congrFun heq ⟨k, hkF⟩)
    have hpickQ : ∀ j ∈ Sfin, ∃ q : RatIcc, ratIccToUnit q ∈ V j := by
      intro j _
      obtain ⟨W, hWV, hWo, hf₀W⟩ := mem_nhds_iff.mp (hV j)
      obtain ⟨q, hqW⟩ := exists_ratIcc_mem_of_isOpen hWo ⟨f₀ j, hf₀W⟩
      exact ⟨q, hWV hqW⟩
    choose qS hqS using hpickQ
    let g : (F → Bool) → RatIcc := fun σ ↦
      if h : ∃ j ∈ Sfin, res j = σ then
        qS (Classical.choose h) (Classical.choose_spec h).1
      else ⟨0, le_rfl, zero_le_one⟩
    refine ⟨eval ⟨F, g⟩, ?_, ⟨⟨F, g⟩, rfl⟩⟩
    apply hSV
    intro j hjS
    have hjFin : j ∈ Sfin := hSfin.mem_toFinset.mpr hjS
    change ratIccToUnit (g (res j)) ∈ V j
    dsimp only [g]
    split_ifs with hex
    · have hEq : Classical.choose hex = j :=
        hres_inj _ (Classical.choose_spec hex).1 j hjFin (Classical.choose_spec hex).2
      have hq_mem := hqS (Classical.choose hex) (Classical.choose_spec hex).1
      simpa only [hEq] using hq_mem
    · exact False.elim (hex ⟨j, hjFin, rfl⟩)
  · refine (Cardinal.mk_range_le (f := eval)).trans ?_
    rw [Cardinal.mk_sigma]
    have hcard_fiber : ∀ F : Finset K, #((F → Bool) → RatIcc) ≤ ℵ₀ := fun F ↦ by
      have : Countable ((F → Bool) → RatIcc) := inferInstance
      exact Cardinal.mk_le_aleph0
    calc
      Cardinal.sum (fun F : Finset K ↦ #((F → Bool) → RatIcc))
          ≤ Cardinal.sum (fun _ : Finset K ↦ (ℵ₀ : Cardinal.{0})) :=
        Cardinal.sum_le_sum _ _ hcard_fiber
      _ = #(Finset K) * ℵ₀ := by
        rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id, mul_comm]
      _ = #K * ℵ₀ := by rw [Cardinal.mk_finset_of_infinite]
      _ = #K := Cardinal.mul_eq_left (Cardinal.aleph0_le_mk K) (Cardinal.aleph0_le_mk K)
          (ne_of_gt Cardinal.aleph0_pos)

/-- `topDensity ((K → Bool) → unitInterval) ≤ #K` for any infinite `K`. -/
lemma topDensity_cube_le {K : Type} [Infinite K] :
    topDensity ((K → Bool) → unitInterval) ≤ #K := by
  obtain ⟨D, hDdense, hDcard⟩ := exists_dense_subset_cube (K := K)
  unfold topDensity
  have hmem : #D ∈ {κ : Cardinal.{0} | ∃ D' : Set ((K → Bool) → unitInterval),
      Dense D' ∧ #D' = κ} := ⟨D, hDdense, rfl⟩
  exact (csInf_le (OrderBot.bddBelow _) hmem).trans hDcard

/-- Regular open subsets of a topological space `X`. -/
abbrev RegOpen (X : Type) [TopologicalSpace X] : Type :=
  {R : Set X // interior (closure R) = R}

lemma isOpen_regOpen {X : Type} [TopologicalSpace X] (R : RegOpen X) : IsOpen R.val := by
  rw [← R.property]
  exact isOpen_interior

/-- In any regular space, every open neighborhood of `x` contains a regular open neighborhood
whose closure lies inside it. -/
lemma exists_regOpen_closure_subset {X : Type} [TopologicalSpace X] [RegularSpace X]
    {x : X} {U : Set X} (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ R : RegOpen X, x ∈ R.val ∧ closure R.val ⊆ U := by
  obtain ⟨C, ⟨hCnhds, hCc⟩, hCU⟩ := (closed_nhds_basis x).mem_iff.mp (hUo.mem_nhds hxU)
  obtain ⟨V, hVC, hVo, hxV⟩ := mem_nhds_iff.mp hCnhds
  let Rset : Set X := interior (closure V)
  have hRreg : interior (closure Rset) = Rset := by
    apply Subset.antisymm
    · exact interior_mono (closure_minimal interior_subset isClosed_closure)
    · exact interior_maximal subset_closure isOpen_interior
  refine ⟨⟨Rset, hRreg⟩, ?_, ?_⟩
  · exact interior_maximal subset_closure hVo hxV
  · exact (closure_minimal (interior_subset.trans (closure_minimal hVC hCc)) hCc).trans hCU

/-- Any normal `T₁`-space `X` with `#(RegOpen X) ≤ #J` (for infinite `J`) embeds into
`J → unitInterval`. -/
lemma exists_isEmbedding_cube_of_mk_regOpen_le {X J : Type} [TopologicalSpace X]
    [NormalSpace X] [T1Space X] [Infinite J] (hcard : #(RegOpen X) ≤ #J) :
    ∃ e : X → (J → unitInterval), IsEmbedding e := by
  classical
  let GoodPair : Type := {p : RegOpen X × RegOpen X // closure p.1.val ⊆ p.2.val}
  have hGP_card : #GoodPair ≤ #J := by
    calc
      #GoodPair ≤ #(RegOpen X × RegOpen X) := Cardinal.mk_subtype_le _
      _ = #(RegOpen X) * #(RegOpen X) := by simp only [mk_prod, lift_eq_id, id_eq]
      _ ≤ #J * #J := mul_le_mul' hcard hcard
      _ = #J := Cardinal.mul_eq_self (Cardinal.aleph0_le_mk J)
  obtain ⟨ι⟩ := (Cardinal.le_def GoodPair J).mp hGP_card
  have hurysohn : ∀ p : GoodPair, ∃ φ : C(X, unitInterval),
      (∀ x ∈ closure p.val.1.val, φ x = 0) ∧ (∀ x ∈ (p.val.2.val)ᶜ, φ x = 1) := by
    intro p
    have hdisj : Disjoint (closure p.val.1.val) (p.val.2.val)ᶜ :=
      Set.disjoint_compl_right_iff_subset.mpr p.property
    obtain ⟨f, hf0, hf1, hfIcc⟩ := exists_continuous_zero_one_of_isClosed isClosed_closure
      (isOpen_regOpen p.val.2).isClosed_compl hdisj
    refine ⟨⟨fun x ↦ ⟨f x, hfIcc x⟩, f.continuous.subtype_mk hfIcc⟩, ?_, ?_⟩
    · intro x hx
      exact Subtype.ext (hf0 hx)
    · intro x hx
      exact Subtype.ext (hf1 hx)
  choose φ hφ0 hφ1 using hurysohn
  let e : X → (J → unitInterval) := fun x j ↦
    if h : ∃ p : GoodPair, ι p = j then φ (Classical.choose h) x else 0
  have he_apply : ∀ (x : X) (p : GoodPair), e x (ι p) = φ p x := by
    intro x p
    dsimp only [e]
    split_ifs with hex
    · have hEq : Classical.choose hex = p := ι.injective (Classical.choose_spec hex)
      rw [hEq]
    · exact False.elim (hex ⟨p, rfl⟩)
  have he_cont : Continuous e := by
    rw [continuous_pi_iff]
    intro j
    dsimp only [e]
    split_ifs with h
    · exact (φ (Classical.choose h)).continuous
    · exact continuous_const
  have hsep_pair : ∀ (x : X) (U : Set X), IsOpen U → x ∈ U →
      ∃ p : GoodPair, x ∈ p.val.1.val ∧ p.val.2.val ⊆ U := by
    intro x U hUo hxU
    obtain ⟨R₂, hxR₂, hR₂U⟩ := exists_regOpen_closure_subset hUo hxU
    obtain ⟨R₁, hxR₁, hR₁R₂⟩ := exists_regOpen_closure_subset (isOpen_regOpen R₂) hxR₂
    exact ⟨⟨(R₁, R₂), hR₁R₂⟩, hxR₁, subset_closure.trans hR₂U⟩
  have he_inj : Function.Injective e := by
    intro x y hxy
    by_contra hne
    obtain ⟨p, hx1, hp2⟩ := hsep_pair x {y}ᶜ isClosed_singleton.isOpen_compl hne
    have h0 : e x (ι p) = 0 := by rw [he_apply]; exact hφ0 p x (subset_closure hx1)
    have h1 : e y (ι p) = 1 := by
      rw [he_apply]
      exact hφ1 p y fun hy2 ↦ hp2 hy2 rfl
    have heq : (0 : unitInterval) = 1 := h0.symm.trans ((congrFun hxy (ι p)).trans h1)
    exact zero_ne_one heq
  have he_ind : IsInducing e := by
    rw [isInducing_iff]
    apply le_antisymm
    · exact continuous_iff_le_induced.mp he_cont
    · intro U hUo
      rw [@isOpen_iff_mem_nhds _ (TopologicalSpace.induced e inferInstance)]
      intro x hxU
      obtain ⟨p, hx1, hp2⟩ := hsep_pair x U hUo hxU
      let W : Set (J → unitInterval) := {g | g (ι p) ≠ 1}
      have hWo : IsOpen W := isClosed_singleton.isOpen_compl.preimage (continuous_apply (ι p))
      have hexW : e x ∈ W := by
        change e x (ι p) ≠ 1
        rw [he_apply, hφ0 p x (subset_closure hx1)]
        exact zero_ne_one
      have hsub : e ⁻¹' W ⊆ U := by
        intro z hzW
        by_contra hzU
        have hz2 : z ∈ (p.val.2.val)ᶜ := fun hz2 ↦ hzU (hp2 hz2)
        have hz1 : e z (ι p) = 1 := by rw [he_apply]; exact hφ1 p z hz2
        exact hzW hz1
      exact Filter.mem_of_superset
        (@IsOpen.mem_nhds _ (TopologicalSpace.induced e inferInstance) x (e ⁻¹' W) ⟨W, hWo, rfl⟩
          hexW)
        hsub
  exact ⟨e, ⟨he_ind, he_inj⟩⟩

/-- **TBE-OP-4552** is true: for every infinite cardinal `τ`, the Tychonoff cube `[0, 1]^(2^τ)`
is a universal normal `T₁`-space of density at most `τ`. -/
theorem proved : QagtPartQ3.BeshimovUniversalNormalSpaceBoundedDensity := by
  intro τ hτ
  let K : Type := τ.out
  have hKcard : #K = τ := Cardinal.mk_out τ
  have hKinf : Infinite K := Cardinal.infinite_iff.mpr (hKcard ▸ hτ)
  let J : Type := K → Bool
  have hJinf : Infinite J := by
    refine Cardinal.infinite_iff.mpr ?_
    calc
      ℵ₀ ≤ τ := hτ
      _ = #K := hKcard.symm
      _ ≤ (2 : Cardinal.{0}) ^ #K := le_of_lt (Cardinal.cantor #K)
      _ = #J := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
          lift_eq_id, id_eq, J]
  refine ⟨J → unitInterval, inferInstance, inferInstance, inferInstance, ?_, ?_⟩
  · exact hKcard ▸ topDensity_cube_le (K := K)
  · intro X _ hNorm hT1 hDens
    have hne : {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ}.Nonempty :=
      ⟨#(univ : Set X), univ, dense_univ, rfl⟩
    obtain ⟨D, hDdense, hDcard⟩ := csInf_mem hne
    have hDle : #D ≤ #K := hKcard.symm ▸ (hDcard.symm ▸ hDens)
    let Ψ : RegOpen X → Set D := fun R ↦ {d : D | d.val ∈ R.val}
    have hΨinj : Function.Injective Ψ := by
      intro R₁ R₂ hEq
      have hcl_eq : ∀ R : RegOpen X, closure (D ∩ R.val) = closure R.val := fun R ↦ by
        apply Subset.antisymm (closure_mono inter_subset_right)
        refine closure_minimal ?_ isClosed_closure
        intro x hxR
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨y, hyUR, hyD⟩ := hDdense.inter_open_nonempty (U ∩ R.val)
          (hUo.inter (isOpen_regOpen R)) ⟨x, hxU, hxR⟩
        exact ⟨y, hyUR.1, hyD, hyUR.2⟩
      have hinter : D ∩ R₁.val = D ∩ R₂.val := by
        ext x
        constructor
        · rintro ⟨hxD, hx1⟩
          have : (⟨x, hxD⟩ : D) ∈ Ψ R₂ := hEq ▸ hx1
          exact ⟨hxD, this⟩
        · rintro ⟨hxD, hx2⟩
          have : (⟨x, hxD⟩ : D) ∈ Ψ R₁ := hEq.symm ▸ hx2
          exact ⟨hxD, this⟩
      apply Subtype.ext
      rw [← R₁.property, ← R₂.property, ← hcl_eq R₁, ← hcl_eq R₂, hinter]
    have hRegCard : #(RegOpen X) ≤ #J := by
      calc
        #(RegOpen X) ≤ #(Set D) := Cardinal.mk_le_of_injective hΨinj
        _ = (2 : Cardinal.{0}) ^ #D := Cardinal.mk_set
        _ ≤ (2 : Cardinal.{0}) ^ #K := Cardinal.power_le_power_left (by norm_num) hDle
        _ = #J := by simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const,
            lift_eq_id, id_eq, J]
    exact exists_isEmbedding_cube_of_mk_regOpen_le hRegCard

end TopologyByExample.OpenProblems.Solutions.TbeOp4552

end
end _Consolidated_002

-- Source: TbeOp4554.lean
section _Consolidated_003

/-!
# TBE-OP-4554: Cartesian-closed subcategory of `Conv` with functorial specialization preorder

We prove `QagtPartQ3.YaoCartesianClosedConvSubcatFunctorialSpec` (Yao, QAGT 41(1), Question, p. 5):
there exists a full subcategory `𝒞` of convergence spaces containing all topological spaces, closed
under binary products and admitting continuous-evaluation exponential objects, on which every
continuous map preserves the specialization preorder `≤_lim`.

## Construction

Define `SpecClosed X lim` to hold when `(X, lim)` is a convergence space (`IsConvStruct X lim`)
whose specialization preorder is determined by principal filters:
`∀ x y : X, y ∈ lim (pure x) → convSpecLe lim x y`.

1. **Contains `Top`:** For any topological space `X`, `pure x ≤ 𝓝 y` implies `𝓝 x ≤ 𝓝 y`, so any
   filter `ℱ ≤ 𝓝 x` also satisfies `ℱ ≤ 𝓝 y`.
2. **Functorial specialization preorder:** If `x₁ ≤_lim x₂`, then `x₂ ∈ limX (pure x₁)`, so by
   continuity `f x₂ ∈ limY (pure (f x₁))`, which by `SpecClosed Y limY` yields `f x₁ ≤_lim f x₂`.
3. **Binary products:** Product convergence is defined coordinatewise and immediately preserves
   `SpecClosed`.
4. **Exponentials:** On `Exp = {f : X → Y // IsConvCont limX limY f}`, continuous convergence
   `f ∈ limExp Φ ↔ ∀ ℱ x, x ∈ limX ℱ → f x ∈ limY (map ev (Φ ×ˢ ℱ))` is a convergence structure
   that satisfies `SpecClosed` (using `pure f ×ˢ pure x = pure (f, x)` and `SpecClosed Y limY`),
   makes evaluation continuous (via `ℋ ≤ map fst ℋ ×ˢ map snd ℋ`), and admits continuous currying.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4554

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Filter Topology

/-- Convergence spaces whose specialization preorder is determined by principal filters. -/
def SpecClosed (X : Type) (lim : Filter X → Set X) : Prop :=
  IsConvStruct X lim ∧ ∀ x y : X, y ∈ lim (pure x) → convSpecLe lim x y

/-- Product convergence structure on `X × Y`. -/
def limProd {X Y : Type} (limX : Filter X → Set X) (limY : Filter Y → Set Y) :
    Filter (X × Y) → Set (X × Y) :=
  fun ℱ ↦ {p : X × Y | p.1 ∈ limX (Filter.map Prod.fst ℱ) ∧ p.2 ∈ limY (Filter.map Prod.snd ℱ)}

/-- Continuous convergence structure on the space of continuous maps `X → Y`. -/
def limExp {X Y : Type} (limX : Filter X → Set X) (limY : Filter Y → Set Y) :
    Filter {f : X → Y // IsConvCont limX limY f} →
      Set {f : X → Y // IsConvCont limX limY f} :=
  fun Φ ↦ {f | ∀ (ℱ : Filter X) (x : X), x ∈ limX ℱ →
    f.val x ∈ limY (Filter.map (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2)
      (Φ ×ˢ ℱ))}

lemma map_fst_prod_le {X Y : Type} (ℱ : Filter X) (𝒢 : Filter Y) :
    Filter.map Prod.fst (ℱ ×ˢ 𝒢) ≤ ℱ := by
  intro s hs
  exact Filter.mem_prod_iff.mpr ⟨s, hs, Set.univ, Filter.univ_mem, fun _ hp ↦ hp.1⟩

lemma map_snd_prod_le {X Y : Type} (ℱ : Filter X) (𝒢 : Filter Y) :
    Filter.map Prod.snd (ℱ ×ˢ 𝒢) ≤ 𝒢 := by
  intro t ht
  exact Filter.mem_prod_iff.mpr ⟨Set.univ, Filter.univ_mem, t, ht, fun _ hp ↦ hp.2⟩

lemma map_mk_le_pure_prod {X Y : Type} (x : X) (𝒢 : Filter Y) :
    Filter.map (fun y : Y ↦ (x, y)) 𝒢 ≤ pure x ×ˢ 𝒢 := by
  intro s hs
  rw [Filter.mem_map]
  obtain ⟨A, hA, B, hB, hAB⟩ := Filter.mem_prod_iff.mp hs
  exact Filter.mem_of_superset hB fun y hy ↦ hAB (show (x, y) ∈ A ×ˢ B from ⟨hA, hy⟩)

/-- Every topological space lies in `SpecClosed`. -/
lemma specClosed_top (X : Type) [TopologicalSpace X] :
    SpecClosed X (fun ℱ ↦ {x : X | ℱ ≤ 𝓝 x}) := by
  refine ⟨⟨fun x ↦ pure_le_nhds x, fun _ _ hle _ hx ↦ hle.trans hx⟩, ?_⟩
  intro x y hxy ℱ hℱ
  have hle : 𝓝 x ≤ 𝓝 y := by
    intro s hs
    obtain ⟨t, hts, hto, hyt⟩ := mem_nhds_iff.mp hs
    have hxt : x ∈ t := hxy (hto.mem_nhds hyt)
    exact Filter.mem_of_superset (hto.mem_nhds hxt) hts
  exact hℱ.trans hle

/-- Every continuous map between `SpecClosed` spaces preserves `convSpecLe`. -/
lemma convSpecLe_map {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) {f : X → Y}
    (hf : IsConvCont limX limY f) {x₁ x₂ : X} (hspec : convSpecLe limX x₁ x₂) :
    convSpecLe limY (f x₁) (f x₂) := by
  have hx₂ : x₂ ∈ limX (pure x₁) := hspec (pure x₁) (hX.1.1 x₁)
  have hfx₂ : f x₂ ∈ limY (pure (f x₁)) := by
    simpa only [Filter.map_pure] using hf (pure x₁) x₂ hx₂
  exact hY.2 (f x₁) (f x₂) hfx₂

/-- `SpecClosed` is closed under binary products. -/
lemma specClosed_prod {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) :
    SpecClosed (X × Y) (limProd limX limY) := by
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro p
    exact ⟨by simpa only [Filter.map_pure] using hX.1.1 p.1,
      by simpa only [Filter.map_pure] using hY.1.1 p.2⟩
  · intro ℱ 𝒢 hle p hp
    exact ⟨hX.1.2 _ _ (Filter.map_mono hle) hp.1, hY.1.2 _ _ (Filter.map_mono hle) hp.2⟩
  · intro p q hq ℱ hp
    have hq1 : q.1 ∈ limX (pure p.1) := by simpa only [Filter.map_pure] using hq.1
    have hq2 : q.2 ∈ limY (pure p.2) := by simpa only [Filter.map_pure] using hq.2
    exact ⟨hX.2 p.1 q.1 hq1 _ hp.1, hY.2 p.2 q.2 hq2 _ hp.2⟩

/-- Continuous convergence on `Exp` lies in `SpecClosed`. -/
lemma specClosed_limExp {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hX : SpecClosed X limX) (hY : SpecClosed Y limY) :
    SpecClosed {f : X → Y // IsConvCont limX limY f} (limExp limX limY) := by
  let ev : {f : X → Y // IsConvCont limX limY f} × X → Y := fun p ↦ p.1.val p.2
  refine ⟨⟨?_, ?_⟩, ?_⟩
  · intro f ℱ x hx
    have hle : Filter.map ev (pure f ×ˢ ℱ) ≤ Filter.map f.val ℱ := by
      intro s hs
      exact Filter.mem_prod_iff.mpr
        ⟨{f}, Filter.mem_pure.mpr rfl, f.val ⁻¹' s, hs, fun p hp ↦ by
          have hp1 : p.1 = f := hp.1
          change p.1.val p.2 ∈ s
          rw [hp1]
          exact hp.2⟩
    exact hY.1.2 _ _ hle (f.property ℱ x hx)
  · intro Φ₁ Φ₂ hle f hf ℱ x hx
    exact hY.1.2 _ _ (Filter.map_mono (Filter.prod_mono hle le_rfl)) (hf ℱ x hx)
  · intro f g hg Φ hf ℱ x hx
    have hgx : g.val x ∈ limY (pure (f.val x)) := by
      have h := hg (pure x) x (hX.1.1 x)
      rwa [Filter.prod_pure_pure, Filter.map_pure] at h
    exact hY.2 (f.val x) (g.val x) hgx _ (hf ℱ x hx)

/-- Evaluation `Exp × X → Y` is continuous with respect to `limExp`. -/
lemma isConvCont_eval {X Y : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    (hY : SpecClosed Y limY) :
    IsConvCont (limProd (limExp limX limY) limX) limY
      (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2) := by
  intro ℋ p hp
  have hle : ℋ ≤ Filter.map Prod.fst ℋ ×ˢ Filter.map Prod.snd ℋ :=
    Filter.le_prod.mpr ⟨le_rfl, le_rfl⟩
  exact hY.1.2 _ _ (Filter.map_mono hle) (hp.1 (Filter.map Prod.snd ℋ) p.2 hp.2)

/-- Currying a continuous map `Z × X → Y` yields a continuous map `Z → Exp`. -/
lemma exists_curry {X Y Z : Type} {limX : Filter X → Set X} {limY : Filter Y → Set Y}
    {limZ : Filter Z → Set Z} (hX : SpecClosed X limX) (hY : SpecClosed Y limY)
    (hZ : SpecClosed Z limZ) {g : Z × X → Y}
    (hg : IsConvCont (limProd limZ limX) limY g) :
    ∃ h : Z → {f : X → Y // IsConvCont limX limY f},
      IsConvCont limZ (limExp limX limY) h ∧ ∀ z x, (h z).val x = g (z, x) := by
  have hslice : ∀ z : Z, IsConvCont limX limY (fun x ↦ g (z, x)) := by
    intro z ℱ x hx
    have hprod : (z, x) ∈ limProd limZ limX (pure z ×ˢ ℱ) :=
      ⟨hZ.1.2 _ _ (map_fst_prod_le (pure z) ℱ) (hZ.1.1 z),
       hX.1.2 _ _ (map_snd_prod_le (pure z) ℱ) hx⟩
    have hg' := hg (pure z ×ˢ ℱ) (z, x) hprod
    have hle : Filter.map (fun x ↦ g (z, x)) ℱ ≤ Filter.map g (pure z ×ˢ ℱ) := by
      have heq : Filter.map (fun x ↦ g (z, x)) ℱ =
          Filter.map g (Filter.map (fun x ↦ (z, x)) ℱ) := by
        rw [Filter.map_map]
        rfl
      rw [heq]
      exact Filter.map_mono (map_mk_le_pure_prod z ℱ)
    exact hY.1.2 _ _ hle hg'
  let h : Z → {f : X → Y // IsConvCont limX limY f} := fun z ↦ ⟨fun x ↦ g (z, x), hslice z⟩
  refine ⟨h, ?_, fun _ _ ↦ rfl⟩
  intro 𝒢 z hz ℱ x hx
  have hprod : (z, x) ∈ limProd limZ limX (𝒢 ×ˢ ℱ) :=
    ⟨hZ.1.2 _ _ (map_fst_prod_le 𝒢 ℱ) hz, hX.1.2 _ _ (map_snd_prod_le 𝒢 ℱ) hx⟩
  have hg' := hg (𝒢 ×ˢ ℱ) (z, x) hprod
  have hmap : Filter.map (fun p : {f : X → Y // IsConvCont limX limY f} × X ↦ p.1.val p.2)
      (Filter.map h 𝒢 ×ˢ ℱ) = Filter.map g (𝒢 ×ˢ ℱ) := by
    conv_lhs => rw [← Filter.map_id (f := ℱ)]
    rw [Filter.prod_map_map_eq, Filter.map_map]
    rfl
  rw [hmap]
  exact hg'

/-- **TBE-OP-4554** is true: the full subcategory `SpecClosed` of convergence spaces whose
specialization preorder is determined by principal filters is Cartesian closed, contains `Top`,
and has functorial specialization preorder. -/
theorem proved : QagtPartQ3.YaoCartesianClosedConvSubcatFunctorialSpec := by
  refine ⟨SpecClosed, fun _ _ h ↦ h.1, specClosed_top, ?_, ?_, ?_⟩
  · intro _ _ _ _ hX hY _ hf _ _ hspec
    exact convSpecLe_map hX hY hf hspec
  · intro _ _ _ _ hX hY
    exact specClosed_prod hX hY
  · intro X limX Y limY hX hY
    refine ⟨limExp limX limY, specClosed_limExp hX hY, isConvCont_eval hY, ?_⟩
    intro Z limZ hZ g hg
    exact exists_curry hX hY hZ hg

end TopologyByExample.OpenProblems.Solutions.TbeOp4554

end
end _Consolidated_003

-- Source: TbeOp4791.lean
section _Consolidated_004

/-!
# TBE-OP-4791: Constancy of `θ`-irresolute maps into `θ`-`T₂` spaces does not force `θ`-compactness

We disprove `QagtPartQ3.GansterJafariConstantThetaIrresoluteImpliesThetaCompact` (Ganster–Jafari,
QAGT 39(2), Question 3.6, p. 4): there exists a space `X` such that every `θ`-irresolute map from
`X` into any `θ`-`T₂` space `Y` is constant, yet `X` is not `θ`-compact.

## Counterexample

Take `X = TopologyByExample.IrrationalSlope` (Bing's irrational slope space).
1. Every two nonempty open sets of `X` have intersecting closures
   (`IrrationalSlope.closure_inter_closure_nonempty`). Since every nonempty `θ`-open set contains
   the closure of a nonempty open set, any two nonempty open sets in `thetaTop X` intersect.
   Consequently, every continuous map `(X, thetaTop X) → (Y, thetaTop Y)` into a `θ`-`T₂` space
   `Y` must be constant.
2. For each `n : ℕ`, the set `C n = {(k, 0) | k ≥ n}` of integer axis points is `θ`-closed: for
   any `p ∉ C n`, neither projection `p.proj false` nor `p.proj true` equals any `k ≥ n` (by
   `IrrationalSlope.eq_of_proj_eq`), so a small basic neighborhood `nhd p ε` has closure disjoint
   from `C n`. Since `⋂ n, C n = ∅`, the `θ`-open cover `{(C n)ᶜ | n : ℕ}` has no finite subcover,
   so `X` is not `θ`-compact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4791

open TopologyByExample TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.IrrationalSlope
open Set

lemma isThetaOpen_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    IsThetaOpen U ↔ ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  constructor
  · intro hU x hxU
    have hnot : x ∉ thetaClosure Uᶜ := by
      rw [hU]
      exact fun hc ↦ hc hxU
    simp only [thetaClosure, mem_ofPred_eq, not_forall] at hnot
    obtain ⟨V, hVo, hxV, hemp⟩ := hnot
    refine ⟨V, hVo, hxV, fun z hz ↦ ?_⟩
    by_contra hzU
    exact hemp ⟨z, hzU, hz⟩
  · intro h
    ext x
    constructor
    · intro hx
      by_contra hxU
      have hxU' : x ∈ U := not_not.mp hxU
      obtain ⟨V, hVo, hxV, hclV⟩ := h x hxU'
      obtain ⟨z, hzUc, hzcl⟩ := hx V hVo hxV
      exact hzUc (hclV hzcl)
    · intro hxUc V _ hxV
      exact ⟨x, hxUc, subset_closure hxV⟩

lemma isThetaOpen_of_isOpen_thetaTop {X : Type} [TopologicalSpace X] {U : Set X}
    (hU : @IsOpen X (thetaTop X) U) : IsThetaOpen U := by
  induction hU with
  | basic U hU => exact hU
  | univ => exact isThetaOpen_iff.mpr fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩
  | inter _ _ _ _ ih1 ih2 =>
    rw [isThetaOpen_iff] at ih1 ih2 ⊢
    intro x ⟨hx1, hx2⟩
    obtain ⟨V₁, hV₁o, hxV₁, hcl₁⟩ := ih1 x hx1
    obtain ⟨V₂, hV₂o, hxV₂, hcl₂⟩ := ih2 x hx2
    exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩,
      closure_inter_subset.trans (inter_subset_inter hcl₁ hcl₂)⟩
  | sUnion S _ ih =>
    rw [isThetaOpen_iff]
    rintro x ⟨U, hU, hxU⟩
    have hUo : IsThetaOpen U := ih U hU
    obtain ⟨V, hVo, hxV, hclV⟩ := isThetaOpen_iff.mp hUo x hxU
    exact ⟨V, hVo, hxV, hclV.trans (subset_sUnion_of_mem hU)⟩

/-- Any two nonempty open sets in `thetaTop IrrationalSlope` intersect. -/
lemma inter_nonempty_of_isOpen_thetaTop {U V : Set IrrationalSlope}
    (hUo : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) U)
    (hVo : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) V)
    (hUne : U.Nonempty) (hVne : V.Nonempty) : (U ∩ V).Nonempty := by
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨y, hyV⟩ := hVne
  obtain ⟨U₀, hU₀o, hxU₀, hclU₀⟩ := isThetaOpen_iff.mp (isThetaOpen_of_isOpen_thetaTop hUo) x hxU
  obtain ⟨V₀, hV₀o, hyV₀, hclV₀⟩ := isThetaOpen_iff.mp (isThetaOpen_of_isOpen_thetaTop hVo) y hyV
  obtain ⟨z, hz1, hz2⟩ :=
    IrrationalSlope.closure_inter_closure_nonempty U₀ V₀ hU₀o hV₀o ⟨x, hxU₀⟩ ⟨y, hyV₀⟩
  exact ⟨z, hclU₀ hz1, hclV₀ hz2⟩

/-- Every `θ`-irresolute map from `IrrationalSlope` to a `θ`-`T₂` space is constant. -/
lemma const_of_thetaIrresolute (Y : Type) [TopologicalSpace Y] (f : IrrationalSlope → Y)
    (hT2 : @T2Space Y (thetaTop Y)) (hf : IsThetaIrresolute f) (x₁ x₂ : IrrationalSlope) :
    f x₁ = f x₂ := by
  by_contra hne
  obtain ⟨W₁, W₂, hW₁o, hW₂o, hx₁, hx₂, hdisj⟩ := @t2_separation Y (thetaTop Y) hT2 _ _ hne
  have h1o : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (f ⁻¹' W₁) :=
    @Continuous.isOpen_preimage IrrationalSlope Y (thetaTop IrrationalSlope) (thetaTop Y)
      f hf W₁ hW₁o
  have h2o : @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (f ⁻¹' W₂) :=
    @Continuous.isOpen_preimage IrrationalSlope Y (thetaTop IrrationalSlope) (thetaTop Y)
      f hf W₂ hW₂o
  obtain ⟨z, hz1, hz2⟩ := inter_nonempty_of_isOpen_thetaTop h1o h2o ⟨x₁, hx₁⟩ ⟨x₂, hx₂⟩
  exact Set.disjoint_left.mp hdisj hz1 hz2

/-- A real number avoiding `{k : ℕ | n ≤ k}` stays at positive distance from `{k : ℕ | n ≤ k}`. -/
lemma exists_pos_lt_abs_sub_nat {n : ℕ} {r : ℝ} (hr : ∀ k : ℕ, n ≤ k → (k : ℝ) ≠ r) :
    ∃ ε > 0, ∀ k : ℕ, n ≤ k → ε < |(k : ℝ) - r| := by
  by_cases hneg : r < 0
  · refine ⟨(-r) / 2, by linarith, fun k _ ↦ ?_⟩
    have hk0 : (0 : ℝ) ≤ k := Nat.cast_nonneg k
    rw [abs_of_pos (by linarith)]
    linarith
  · push Not at hneg
    let m : ℕ := Nat.floor r
    have hmle : (m : ℝ) ≤ r := Nat.floor_le hneg
    have hmlt : r < (m : ℝ) + 1 := Nat.lt_floor_add_one r
    let d₁ : ℝ := if n ≤ m then r - (m : ℝ) else 1
    have hd₁ : 0 < d₁ := by
      dsimp only [d₁]
      split_ifs with hnm
      · have hne : (m : ℝ) ≠ r := hr m hnm
        exact lt_of_le_of_ne (sub_nonneg.mpr hmle) (sub_ne_zero.mpr hne.symm).symm
      · exact one_pos
    let d₂ : ℝ := (m : ℝ) + 1 - r
    have hd₂ : 0 < d₂ := sub_pos.mpr hmlt
    refine ⟨min (min d₁ d₂) 1 / 2, by positivity, fun k hnk ↦ ?_⟩
    have hle1 : min (min d₁ d₂) 1 / 2 < d₁ := by
      have h1 : min (min d₁ d₂) 1 ≤ d₁ := (min_le_left _ _).trans (min_le_left _ _)
      linarith
    have hle2 : min (min d₁ d₂) 1 / 2 < d₂ := by
      have h2 : min (min d₁ d₂) 1 ≤ d₂ := (min_le_left _ _).trans (min_le_right _ _)
      linarith
    have hle3 : min (min d₁ d₂) 1 / 2 < 1 := by
      have h3 : min (min d₁ d₂) 1 ≤ 1 := min_le_right _ _
      linarith
    by_cases hkm : k ≤ m
    · rcases eq_or_lt_of_le hkm with rfl | hlt
      · rw [abs_sub_comm, abs_of_nonneg (sub_nonneg.mpr hmle)]
        simpa [d₁, hnk] using hle1
      · have hkm1 : (k : ℝ) + 1 ≤ (m : ℝ) := by
          have : k + 1 ≤ m := hlt
          exact_mod_cast this
        rw [abs_sub_comm, abs_of_nonneg (by linarith)]
        linarith
    · have hmk : (m : ℝ) + 1 ≤ (k : ℝ) := by
        have : m + 1 ≤ k := Nat.lt_of_not_ge hkm
        exact_mod_cast this
      rw [abs_of_pos (by linarith)]
      linarith

/-- If an axis point `q` lies in `closure (nhd p ε)`, then `q.x` is within `ε` of some projection
of `p`. -/
lemma abs_sub_proj_le_of_mem_closure_nhd {p q : IrrationalSlope} {ε : ℝ} (hε : 0 < ε)
    (hqy : q.y = 0) (hqcl : q ∈ closure (nhd p ε)) :
    ∃ i : Bool, |(q.x : ℝ) - p.proj i| ≤ ε := by
  by_contra h
  push Not at h
  let δ : ℝ := min (|(q.x : ℝ) - p.proj false| - ε) (|(q.x : ℝ) - p.proj true| - ε)
  have hδ : 0 < δ := lt_min (sub_pos.mpr (h false)) (sub_pos.mpr (h true))
  obtain ⟨r, hrq, hrp⟩ :=
    (mem_closure_iff_nhds_basis' (hasBasis_nhds q)).mp hqcl δ hδ
  rw [nhd_of_y_eq_zero hqy δ hδ] at hrq
  rcases hrp with rfl | ⟨_, i, hi⟩
  · have hproj : r.proj false = (r.x : ℝ) := proj_of_y_eq_zero hrq.1 false
    have hlt : |(q.x : ℝ) - r.proj false| < δ := by
      rw [hproj, abs_sub_comm]
      exact hrq.2
    have hle : δ ≤ |(q.x : ℝ) - r.proj false| - ε := min_le_left _ _
    linarith
  · have htri : |(q.x : ℝ) - p.proj i| < δ + ε := by
      calc |(q.x : ℝ) - p.proj i|
          ≤ |(q.x : ℝ) - (r.x : ℝ)| + |(r.x : ℝ) - p.proj i| := abs_sub_le _ _ _
        _ = |(r.x : ℝ) - (q.x : ℝ)| + |(r.x : ℝ) - p.proj i| := by rw [abs_sub_comm]
        _ < δ + ε := add_lt_add hrq.2 hi
    have hle : δ ≤ |(q.x : ℝ) - p.proj i| - ε := by
      cases i
      · exact min_le_left _ _
      · exact min_le_right _ _
    linarith

/-- The integer tail `C n = {(k, 0) | k ≥ n}` on the axis of `IrrationalSlope`. -/
def axisTail (n : ℕ) : Set IrrationalSlope :=
  {q | ∃ k : ℕ, n ≤ k ∧ q = IrrationalSlope.mk (k : ℚ) 0 le_rfl}

lemma isThetaClosed_axisTail (n : ℕ) : IsThetaClosed (axisTail n) := by
  have hopen : IsThetaOpen (axisTail n)ᶜ := by
    rw [isThetaOpen_iff]
    intro p hp
    have havoid : ∀ i : Bool, ∀ k : ℕ, n ≤ k → (k : ℝ) ≠ p.proj i := by
      intro i k hnk heq
      have hproj : (IrrationalSlope.mk (k : ℚ) 0 le_rfl).proj false = p.proj i := by
        rw [proj_of_y_eq_zero rfl false, x_mk]
        exact_mod_cast heq
      have hpq : IrrationalSlope.mk (k : ℚ) 0 le_rfl = p := eq_of_proj_eq hproj
      exact hp ⟨k, hnk, hpq.symm⟩
    obtain ⟨ε₀, hε₀, h0⟩ := exists_pos_lt_abs_sub_nat (havoid false)
    obtain ⟨ε₁, hε₁, h1⟩ := exists_pos_lt_abs_sub_nat (havoid true)
    let ε : ℝ := min ε₀ ε₁
    have hε : 0 < ε := lt_min hε₀ hε₁
    refine ⟨nhd p ε, isOpen_nhd p hε, mem_nhd_self p ε, fun q hqcl hqC ↦ ?_⟩
    obtain ⟨k, hnk, rfl⟩ := hqC
    obtain ⟨i, hi⟩ := abs_sub_proj_le_of_mem_closure_nhd hε rfl hqcl
    have hcast : ((IrrationalSlope.mk (k : ℚ) 0 le_rfl).x : ℝ) = (k : ℝ) := by
      simp only [x_mk, Rat.cast_natCast]
    rw [hcast] at hi
    cases i
    · exact not_lt_of_ge (hi.trans (min_le_left _ _)) (h0 k hnk)
    · exact not_lt_of_ge (hi.trans (min_le_right _ _)) (h1 k hnk)
  simpa only [IsThetaOpen, compl_compl] using hopen

/-- `IrrationalSlope` is not `θ`-compact. -/
lemma not_isThetaCompact : ¬ IsThetaCompact IrrationalSlope := by
  let U : ℕ → Set IrrationalSlope := fun n ↦ (axisTail n)ᶜ
  have hUo : ∀ n, @IsOpen IrrationalSlope (thetaTop IrrationalSlope) (U n) := fun n ↦ by
    apply TopologicalSpace.GenerateOpen.basic
    change IsThetaClosed (axisTail n)ᶜᶜ
    rw [compl_compl]
    exact isThetaClosed_axisTail n
  let _ : TopologicalSpace IrrationalSlope := thetaTop IrrationalSlope
  intro hcomp
  have hcov : (univ : Set IrrationalSlope) ⊆ ⋃ n, U n := by
    intro p _
    by_cases h : ∃ k : ℕ, p = IrrationalSlope.mk (k : ℚ) 0 le_rfl
    · obtain ⟨k, rfl⟩ := h
      refine mem_iUnion.mpr ⟨k + 1, ?_⟩
      rintro ⟨m, hmk, hmeq⟩
      have hx : (k : ℚ) = (m : ℚ) := congrArg IrrationalSlope.x hmeq
      have hkm : k = m := by exact_mod_cast hx
      omega
    · refine mem_iUnion.mpr ⟨0, ?_⟩
      rintro ⟨k, _, hk⟩
      exact h ⟨k, hk⟩
  obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover U hUo hcov
  let N : ℕ := t.sup id + 1
  let q : IrrationalSlope := IrrationalSlope.mk (N : ℚ) 0 le_rfl
  have hmem := ht (mem_univ q)
  simp only [mem_iUnion, exists_prop] at hmem
  obtain ⟨n, hnt, hqU⟩ := hmem
  have hnle : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  exact hqU ⟨N, hnle, rfl⟩

/-- **TBE-OP-4791** fails: every `θ`-irresolute map from `IrrationalSlope` into a `θ`-`T₂` space
is constant, yet `IrrationalSlope` is not `θ`-compact. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariConstantThetaIrresoluteImpliesThetaCompact := by
  intro h
  exact not_isThetaCompact (h IrrationalSlope const_of_thetaIrresolute)

end TopologyByExample.OpenProblems.Solutions.TbeOp4791

end
end _Consolidated_004

-- Source: TbeOp4792.lean
section _Consolidated_005

/-!
# TBE-OP-4792: Firm `θ`-continuity need not imply `θ`-compactness of `cl_θ(range f)`

We disprove `QagtPartQ3.GansterJafariFirmlyThetaContCharacterization`
(Ganster–Jafari, QAGT 39(2), Question 3.7, p. 4): there exist spaces `X` and `Y` such that
`(Y, τ_θ)` is regular and `T₁`, and a firmly `θ`-continuous map `f : X → Y` whose `θ`-closure
`thetaClosure (range f)` is not `θ`-compact.

## Counterexample

Let `Ω₁ := (Cardinal.aleph.{0} 1).ord.ToType` (the first uncountable ordinal in `Type 0`), and
let `Y := WithTop Ω₁` with its compact Hausdorff order topology `τ₀`. Partition `Ω₁` by
well-founded recursion into limit points (`parity α = none`), odd successors
(`parity α = some true`, forming `O`), and even successors (`parity α = some false`, forming `A`).

Endow `Y` with the simple expansion `τ := τ₀[U₀]` where `U₀ := {⊤} ∪ O`:
1. **`τ_θ = τ₀`:** Every `τ₀`-closed set is `θ`-closed by regularity of `τ₀`. Conversely, if `F`
   is `θ`-closed and `⊤ ∉ F`, then `F` misses `cl_τ(W)` for some `τ`-open `W ∋ ⊤`, which contains
   all limit points above some `α₀`; since every unbounded subset of `Ω₁` has a limit point `λ`
   (and every limit point outside `F` has a `τ₀`-open neighborhood disjoint from `F`), `F` must be
   bounded in `Ω₁`, hence `τ₀`-closed. Thus `thetaTop Y = τ₀` is compact Hausdorff (hence regular
   and `T₁`).
2. **Firm `θ`-continuity:** Let `X := ↥A` carry the discrete topology and `f : X → Y` be inclusion.
   Since `(Y, τ_θ)` is compact, every `θ`-open cover of `Y` has a finite subcover, whose preimages
   form a finite `θ`-open cover of discrete `X`; thus `f` is firmly `θ`-continuous.
3. **Failure of `θ`-compactness:** Every point of `A` is `τ₀`-isolated (hence `τ`-open) and
   disjoint from `U₀`, so `A ∩ cl_τ(U₀) = ∅` and `⊤ ∉ thetaClosure A`. Yet `A ⊆ thetaClosure A` is
   cofinal in `Ω₁`, so `thetaClosure A` is not `τ₀`-closed and hence not compact in the Hausdorff
   space `(Y, τ_θ)`.

This formalization was generated with Gemini 4 Neon in Antigravity and submitted by
Evgenii Pavlov. Codex prepared the submission.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4792

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set Filter Topology TopologicalSpace Cardinal

/-- The first uncountable ordinal `ω₁` as a well-ordered type in `Type 0`. -/
abbrev Omega1 : Type := (Cardinal.aleph.{0} 1).ord.ToType

lemma not_countable_omega1 : ¬ Countable Omega1 := by
  intro h
  have hle : #Omega1 ≤ ℵ₀ := Cardinal.mk_le_aleph0
  have heq : #Omega1 = Cardinal.aleph.{0} 1 := by
    rw [← Ordinal.card_type ((· < ·) : Omega1 → Omega1 → Prop), Ordinal.type_toType,
      Cardinal.card_ord]
  rw [heq] at hle
  have hlt : ℵ₀ < Cardinal.aleph.{0} 1 := by
    rw [← Cardinal.aleph_zero]
    exact Cardinal.aleph_lt_aleph.mpr zero_lt_one
  exact not_lt_of_ge hle hlt

lemma countable_Iio_omega1 (α : Omega1) : {β : Omega1 | β < α}.Countable := by
  rw [← Cardinal.le_aleph0_iff_set_countable, ← Cardinal.lt_aleph_one_iff]
  have hlt : Ordinal.typein ((· < ·) : Omega1 → Omega1 → Prop) α < (Cardinal.aleph.{0} 1).ord := by
    simpa only [Ordinal.type_toType] using
      Ordinal.typein_lt_type ((· < ·) : Omega1 → Omega1 → Prop) α
  have hcard : (Ordinal.typein ((· < ·) : Omega1 → Omega1 → Prop) α).card <
      Cardinal.aleph.{0} 1 := Cardinal.lt_ord.mp hlt
  rwa [Ordinal.card_typein] at hcard

instance : Nonempty Omega1 := by
  by_contra h
  rw [not_nonempty_iff] at h
  exact not_countable_omega1 inferInstance

instance : NoMaxOrder Omega1 where
  exists_gt α := by
    by_contra h
    push Not at h
    have huniv : (univ : Set Omega1) ⊆ insert α {β : Omega1 | β < α} := by
      intro β _
      rcases lt_or_eq_of_le (h β) with hlt | rfl
      · exact mem_insert_of_mem _ hlt
      · exact mem_insert _ _
    exact not_countable_omega1
      (countable_univ_iff.mp (((countable_Iio_omega1 α).insert α).mono huniv))

lemma exists_upper_bound_nat (s : ℕ → Omega1) : ∃ b : Omega1, ∀ n, s n < b := by
  have hcount : (⋃ n : ℕ, insert (s n) {β : Omega1 | β < s n}).Countable :=
    countable_iUnion fun n ↦ (countable_Iio_omega1 (s n)).insert (s n)
  have hne : (⋃ n : ℕ, insert (s n) {β : Omega1 | β < s n})ᶜ.Nonempty := by
    by_contra hemp
    rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hemp
    exact not_countable_omega1 (countable_univ_iff.mp (hemp ▸ hcount))
  obtain ⟨b, hb⟩ := hne
  refine ⟨b, fun n ↦ ?_⟩
  by_contra hle
  rw [not_lt] at hle
  apply hb
  refine mem_iUnion.mpr ⟨n, ?_⟩
  rcases lt_or_eq_of_le hle with hlt | rfl
  · exact mem_insert_of_mem _ hlt
  · exact mem_insert _ _

/-- Immediate predecessor relation in `Omega1`. -/
def IsPred (β α : Omega1) : Prop :=
  β < α ∧ ∀ γ : Omega1, β < γ → α ≤ γ

lemma isPred_unique {β₁ β₂ α : Omega1} (h₁ : IsPred β₁ α) (h₂ : IsPred β₂ α) : β₁ = β₂ := by
  rcases lt_trichotomy β₁ β₂ with hlt | rfl | hgt
  · exact absurd (h₁.2 β₂ hlt) (not_le_of_gt h₂.1)
  · rfl
  · exact absurd (h₂.2 β₁ hgt) (not_le_of_gt h₁.1)

/-- Immediate successor in `Omega1`. -/
noncomputable def succO (α : Omega1) : Omega1 :=
  WellFounded.min wellFounded_lt {γ : Omega1 | α < γ} (exists_gt α)

lemma isPred_succO (α : Omega1) : IsPred α (succO α) := by
  refine ⟨WellFounded.min_mem wellFounded_lt {γ : Omega1 | α < γ} (exists_gt α), fun γ hγ ↦ ?_⟩
  by_contra hlt
  rw [not_le] at hlt
  exact WellFounded.not_lt_min wellFounded_lt {γ : Omega1 | α < γ} hγ hlt

/-- Parity classification on `Omega1`: `none` for limits (and `0`), `some true` for odd successors,
`some false` for even successors. -/
noncomputable def parity : Omega1 → Option Bool :=
  WellFounded.fix wellFounded_lt fun α rec ↦ by
    classical
    exact if h : ∃ β : Omega1, IsPred β α then
      match rec (Classical.choose h) (Classical.choose_spec h).1 with
      | some true => some false
      | _ => some true
    else none

lemma parity_eq_none_iff (α : Omega1) : parity α = none ↔ ¬ ∃ β : Omega1, IsPred β α := by
  rw [parity, WellFounded.fix_eq]
  split_ifs with h
  · constructor
    · intro hEq
      change (match parity (Classical.choose h) with
        | some true => some false
        | _ => some true) = none at hEq
      cases hrec : parity (Classical.choose h) with
      | none => simp only [hrec, reduceCtorEq] at hEq
      | some b => cases b <;> simp [hrec] at hEq
    · intro hn
      exact False.elim (hn h)
  · exact ⟨fun _ ↦ h, fun _ ↦ rfl⟩

lemma parity_succO (α : Omega1) :
    parity (succO α) = match parity α with
      | some true => some false
      | _ => some true := by
  conv_lhs => rw [parity, WellFounded.fix_eq]
  split_ifs with hex
  · have hEq : Classical.choose hex = α :=
      isPred_unique (Classical.choose_spec hex) (isPred_succO α)
    change (match parity (Classical.choose hex) with
      | some true => some false
      | _ => some true) = _
    rw [hEq]
    rfl
  · exact False.elim (hex ⟨α, isPred_succO α⟩)

lemma exists_odd_in_succ2 (α : Omega1) :
    (α < succO α ∧ parity (succO α) = some true) ∨
    (α < succO (succO α) ∧ parity (succO (succO α)) = some true) := by
  have h1 : α < succO α := (isPred_succO α).1
  have h2 : α < succO (succO α) := h1.trans (isPred_succO (succO α)).1
  cases h : parity α with
  | none => exact Or.inl ⟨h1, by rw [parity_succO, h]⟩
  | some b =>
    cases b
    · exact Or.inl ⟨h1, by rw [parity_succO, h]⟩
    · exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩

lemma exists_even_in_succ2 (α : Omega1) :
    (α < succO α ∧ parity (succO α) = some false) ∨
    (α < succO (succO α) ∧ parity (succO (succO α)) = some false) := by
  have h1 : α < succO α := (isPred_succO α).1
  have h2 : α < succO (succO α) := h1.trans (isPred_succO (succO α)).1
  cases h : parity α with
  | none => exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩
  | some b =>
    cases b
    · exact Or.inr ⟨h2, by rw [parity_succO, parity_succO, h]⟩
    · exact Or.inl ⟨h1, by rw [parity_succO, h]⟩

lemma succO_lt_of_limit {β lam : Omega1} (hβlam : β < lam) (hlim : parity lam = none) :
    succO β < lam := by
  have hle : succO β ≤ lam := (isPred_succO β).2 lam hβlam
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · exfalso
    exact (parity_eq_none_iff lam).mp hlim ⟨β, heq ▸ isPred_succO β⟩

/-- The underlying type `Y := WithTop Omega1` representing `ω₁ + 1` in `Type 0`. -/
abbrev Y : Type := WithTop Omega1

/-- The standard order topology `τ₀` on `Y = ω₁ + 1`. -/
noncomputable abbrev tau0 : TopologicalSpace Y := Preorder.topology Y

lemma orderTopology_tau0 : @OrderTopology Y tau0 _ := by
  let _ : TopologicalSpace Y := tau0
  exact ⟨rfl⟩

/-- Every open neighborhood of `y : Y` in `tau0` contains an interval `(z, y]` when `∃ z < y`. -/
lemma exists_Ioc_subset_of_isOpen_tau0 {V : Set Y} (hV : @IsOpen Y tau0 V) {y : Y} (hy : y ∈ V)
    (hnotBot : ∃ z : Y, z < y) : ∃ z : Y, z < y ∧ Set.Ioc z y ⊆ V := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  exact exists_Ioc_subset_of_mem_nhds (hV.mem_nhds hy) hnotBot

/-- `(Y, tau0)` is compact (well-founded induction on `Set.Iic y`). -/
lemma compactSpace_tau0 : @CompactSpace Y tau0 := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hIic : ∀ y : Y, IsCompact (Set.Iic y) := by
    intro y
    refine @WellFoundedLT.induction Y _ _ (fun y ↦ IsCompact (Set.Iic y)) y fun y ih ↦ ?_
    rw [isCompact_iff_finite_subcover]
    intro ι U hUo hcov
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hcov (mem_Iic.mpr le_rfl))
    by_cases hnotBot : ∃ z : Y, z < y
    · obtain ⟨z, hzy, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 (hUo i₀) hi₀ hnotBot
      have hcovz : Set.Iic z ⊆ ⋃ i, U i := (Iic_subset_Iic.mpr (le_of_lt hzy)).trans hcov
      obtain ⟨t, ht⟩ := (isCompact_iff_finite_subcover.mp (ih z hzy)) U hUo hcovz
      classical
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      by_cases hxz : x ≤ z
      · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (ht hxz)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hxi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self i₀ t, hIoc ⟨lt_of_not_ge hxz, hx⟩⟩
    · push Not at hnotBot
      refine ⟨{i₀}, fun x hx ↦ ?_⟩
      have hxy : x = y := le_antisymm hx (hnotBot x)
      exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_singleton_self i₀, hxy ▸ hi₀⟩
  have huniv : (univ : Set Y) = Set.Iic ⊤ := by ext x; simp only [mem_univ, Iic_top]
  exact ⟨huniv ▸ hIic ⊤⟩

/-- Odd successors `O ⊆ Y`. -/
def setO : Set Y := {y : Y | ∃ α : Omega1, y = (α : Y) ∧ parity α = some true}

/-- Even successors `A ⊆ Y`. -/
def setA : Set Y := {y : Y | ∃ α : Omega1, y = (α : Y) ∧ parity α = some false}

/-- The added open set `U₀ = {⊤} ∪ O`. -/
def setU0 : Set Y := {⊤} ∪ setO

/-- Simple expansion `τ = τ₀[U₀]` of `tau0` by `setU0`. -/
noncomputable abbrev tauExp : TopologicalSpace Y where
  IsOpen W := ∃ V₁ V₂ : Set Y, @IsOpen Y tau0 V₁ ∧ @IsOpen Y tau0 V₂ ∧ W = V₁ ∪ (V₂ ∩ setU0)
  isOpen_univ := ⟨univ, ∅, @isOpen_univ Y tau0, @isOpen_empty Y tau0, by simp⟩
  isOpen_inter s t := by
    let _ : TopologicalSpace Y := tau0
    rintro ⟨V₁, V₂, hV₁, hV₂, rfl⟩ ⟨W₁, W₂, hW₁, hW₂, rfl⟩
    refine ⟨V₁ ∩ W₁, (V₁ ∩ W₂) ∪ (V₂ ∩ W₁) ∪ (V₂ ∩ W₂),
      hV₁.inter hW₁, ((hV₁.inter hW₂).union (hV₂.inter hW₁)).union (hV₂.inter hW₂), ?_⟩
    ext x
    simp only [mem_inter_iff, mem_union]
    tauto
  isOpen_sUnion S hS := by
    let _ : TopologicalSpace Y := tau0
    choose V₁ V₂ hV₁ hV₂ hEq using hS
    refine ⟨⋃ W, ⋃ hW : W ∈ S, V₁ W hW, ⋃ W, ⋃ hW : W ∈ S, V₂ W hW,
      isOpen_iUnion fun W ↦ isOpen_iUnion fun hW ↦ hV₁ W hW,
      isOpen_iUnion fun W ↦ isOpen_iUnion fun hW ↦ hV₂ W hW, ?_⟩
    ext x
    simp only [mem_sUnion, mem_union, mem_inter_iff, mem_iUnion]
    constructor
    · rintro ⟨W, hWS, hxW⟩
      rw [hEq W hWS] at hxW
      rcases hxW with h1 | ⟨h2, hu⟩
      · exact Or.inl ⟨W, hWS, h1⟩
      · exact Or.inr ⟨⟨W, hWS, h2⟩, hu⟩
    · rintro (⟨W, hWS, h1⟩ | ⟨⟨W, hWS, h2⟩, hu⟩)
      · exact ⟨W, hWS, hEq W hWS ▸ Or.inl h1⟩
      · exact ⟨W, hWS, hEq W hWS ▸ Or.inr ⟨h2, hu⟩⟩

lemma tauExp_le_tau0 : tauExp ≤ tau0 := fun V hV ↦
  ⟨V, ∅, hV, @isOpen_empty Y tau0, by simp only [empty_subset, inf_of_le_left, sup_of_le_left]⟩

lemma isOpen_tau0_singleton_of_succ {α : Omega1} (h : parity α ≠ none) :
    @IsOpen Y tau0 {(α : Y)} := by
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hex : ∃ β : Omega1, IsPred β α := by
    by_contra hn
    exact h ((parity_eq_none_iff α).mpr hn)
  obtain ⟨β, hβ⟩ := hex
  have heq : ({(α : Y)} : Set Y) = Set.Ioo (β : Y) (succO α : Y) := by
    ext y
    induction y using WithTop.recTopCoe with
    | top =>
      simp only [mem_singleton_iff, WithTop.top_ne_coe, mem_Ioo, not_top_lt, and_false]
    | coe γ =>
      simp only [mem_singleton_iff, WithTop.coe_inj, mem_Ioo, WithTop.coe_lt_coe]
      constructor
      · intro hEq
        rw [hEq]
        exact ⟨hβ.1, (isPred_succO α).1⟩
      · rintro ⟨h1, h2⟩
        have hle1 : α ≤ γ := hβ.2 γ h1
        have hle2 : γ ≤ α := by
          by_contra hgt
          rw [not_le] at hgt
          exact not_le_of_gt h2 ((isPred_succO α).2 γ hgt)
        exact le_antisymm hle2 hle1
  rw [heq]
  exact isOpen_Ioo

/-- Every `tau0`-closed set is `θ`-closed in `(Y, tauExp)`. -/
lemma isThetaClosed_of_isClosed_tau0 {F : Set Y} (hF : @IsClosed Y tau0 F) :
    @IsThetaClosed Y tauExp F := by
  ext x
  constructor
  · intro hx
    by_contra hxF
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    obtain ⟨C, ⟨hCnhds, hCc⟩, hCFc⟩ :=
      (closed_nhds_basis x).mem_iff.mp (hF.isOpen_compl.mem_nhds hxF)
    obtain ⟨V, hVC, hVo, hxV⟩ := mem_nhds_iff.mp hCnhds
    have hVcl : @closure Y tau0 V ⊆ Fᶜ := (closure_minimal hVC hCc).trans hCFc
    have hVexp : @IsOpen Y tauExp V := tauExp_le_tau0 V hVo
    obtain ⟨y, hyF, hycl⟩ := hx V hVexp hxV
    have hcl_sub : @closure Y tauExp V ⊆ @closure Y tau0 V :=
      @closure_minimal Y tauExp V (@closure Y tau0 V) subset_closure
        ((@isOpen_compl_iff Y _ tauExp).mp
          (tauExp_le_tau0 _ (@isClosed_closure Y tau0 V).isOpen_compl))
    exact hVcl (hcl_sub hycl) hyF
  · intro hx U _ hxU
    exact ⟨x, hx, (@subset_closure Y tauExp U) hxU⟩

/-- Points `< ⊤` outside a `θ`-closed set `F` cannot lie in `closure_{tau0} F`. -/
lemma not_mem_closure_tau0_coe_of_isThetaClosed {F : Set Y} (hF : @IsThetaClosed Y tauExp F)
    {α : Omega1} (hαF : (α : Y) ∉ F) : (α : Y) ∉ @closure Y tau0 F := by
  by_cases hpar : parity α = none
  · have hnotTheta : (α : Y) ∉ @thetaClosure Y tauExp F := by rwa [hF]
    simp only [thetaClosure, mem_ofPred_eq, not_forall, not_nonempty_iff_eq_empty] at hnotTheta
    obtain ⟨W, hWo, hαW, hdisj⟩ := hnotTheta
    obtain ⟨V₁, V₂, hV₁, _, rfl⟩ := hWo
    have hnotU0 : (α : Y) ∉ setU0 := by
      rintro (htop | ⟨β, hEq, hβ⟩)
      · exact WithTop.coe_ne_top htop
      · have hαβ : α = β := WithTop.coe_inj.mp hEq
        rw [hαβ, hβ] at hpar
        cases hpar
    have hαV₁ : (α : Y) ∈ V₁ := by
      rcases hαW with h1 | ⟨_, hu⟩
      · exact h1
      · exact False.elim (hnotU0 hu)
    intro hcl
    obtain ⟨y, hyV₁, hyF⟩ := (@mem_closure_iff Y tau0 (α : Y) F).mp hcl V₁ hV₁ hαV₁
    have hyW : y ∈ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) :=
      (@subset_closure Y tauExp _) (Or.inl hyV₁)
    have hmem : y ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := ⟨hyF, hyW⟩
    rw [hdisj] at hmem
    exact hmem
  · intro hcl
    obtain ⟨y, hy, hyF⟩ := (@mem_closure_iff Y tau0 (α : Y) F).mp hcl {(α : Y)}
      (isOpen_tau0_singleton_of_succ hpar) rfl
    have heq : y = (α : Y) := hy
    exact hαF (heq ▸ hyF)

/-- Every `θ`-closed set in `(Y, tauExp)` is `tau0`-closed. -/
lemma isClosed_tau0_of_isThetaClosed {F : Set Y} (hF : @IsThetaClosed Y tauExp F) :
    @IsClosed Y tau0 F := by
  rw [← @closure_subset_iff_isClosed Y tau0]
  intro x hxcl
  induction x using WithTop.recTopCoe with
  | coe α =>
    by_contra hαF
    exact not_mem_closure_tau0_coe_of_isThetaClosed hF hαF hxcl
  | top =>
    by_contra htopF
    have hnotTheta : (⊤ : Y) ∉ @thetaClosure Y tauExp F := by rwa [hF]
    simp only [thetaClosure, mem_ofPred_eq, not_forall, not_nonempty_iff_eq_empty] at hnotTheta
    obtain ⟨W, hWo, htopW, hdisj⟩ := hnotTheta
    obtain ⟨V₁, V₂, hV₁, hV₂, rfl⟩ := hWo
    rcases htopW with htopV₁ | ⟨htopV₂, _⟩
    · obtain ⟨y, hyV₁, hyF⟩ := (@mem_closure_iff Y tau0 ⊤ F).mp hxcl V₁ hV₁ htopV₁
      have hmem : y ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) :=
        ⟨hyF, (@subset_closure Y tauExp _) (Or.inl hyV₁)⟩
      rw [hdisj] at hmem
      exact hmem
    · obtain ⟨α₀_init⟩ := (inferInstance : Nonempty Omega1)
      obtain ⟨z₀, hz₀lt, hIocV₂⟩ := exists_Ioc_subset_of_isOpen_tau0 hV₂ htopV₂
        ⟨(α₀_init : Y), WithTop.coe_lt_top α₀_init⟩
      induction z₀ using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl ⊤ hz₀lt)
      | coe α₀ =>
        have hcofinal : ∀ γ : Omega1, ∃ β : Omega1, γ < β ∧ (β : Y) ∈ F := by
          intro γ
          let _ : TopologicalSpace Y := tau0
          have _ : OrderTopology Y := orderTopology_tau0
          have hIo : IsOpen (Set.Ioi (γ : Y)) := isOpen_Ioi
          obtain ⟨y, hyIoi, hyF⟩ := mem_closure_iff.mp hxcl (Set.Ioi (γ : Y)) hIo
            (WithTop.coe_lt_top γ)
          induction y using WithTop.recTopCoe with
          | top => exact False.elim (htopF hyF)
          | coe β => exact ⟨β, WithTop.coe_lt_coe.mp hyIoi, hyF⟩
        choose next hnext_gt hnext_mem using hcofinal
        let s : ℕ → Omega1 := Nat.rec (next α₀) (fun _ cur ↦ next cur)
        have hs_mem : ∀ n, WithTop.some (s n) ∈ F := by
          intro n
          cases n with
          | zero => exact hnext_mem α₀
          | succ k => exact hnext_mem (s k)
        have hs_lt_succ : ∀ n, s n < s (n + 1) := fun n ↦ hnext_gt (s n)
        have hα₀_lt : α₀ < s 0 := hnext_gt α₀
        have hub : {γ : Omega1 | ∀ n, s n < γ}.Nonempty := exists_upper_bound_nat s
        let lam : Omega1 := WellFounded.min wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} hub
        have hlam_gt : ∀ n, s n < lam :=
          WellFounded.min_mem wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} hub
        have hlam_min : ∀ β : Omega1, β < lam → ∃ n, β ≤ s n := by
          intro β hβ
          by_contra h
          push Not at h
          exact WellFounded.not_lt_min wellFounded_lt {γ : Omega1 | ∀ n, s n < γ} h hβ
        have hlam_lim : parity lam = none := by
          rw [parity_eq_none_iff]
          rintro ⟨β, hβ⟩
          obtain ⟨n, hn⟩ := hlam_min β hβ.1
          have h1 : β < s (n + 1) := lt_of_le_of_lt hn (hs_lt_succ n)
          exact not_le_of_gt (hlam_gt (n + 1)) (hβ.2 (s (n + 1)) h1)
        have hlam_clF : (lam : Y) ∈ @closure Y tau0 F := by
          rw [@mem_closure_iff Y tau0]
          intro V hVo hlamV
          obtain ⟨z, hzlt, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 hVo hlamV
            ⟨WithTop.some (s 0), WithTop.coe_lt_coe.mpr (hlam_gt 0)⟩
          induction z using WithTop.recTopCoe with
          | top => exact False.elim (not_lt_of_ge le_top hzlt)
          | coe β =>
            obtain ⟨n, hn⟩ := hlam_min β (WithTop.coe_lt_coe.mp hzlt)
            refine ⟨WithTop.some (s (n + 1)), hIoc ⟨?_, ?_⟩, hs_mem (n + 1)⟩
            · exact WithTop.coe_lt_coe.mpr (lt_of_le_of_lt hn (hs_lt_succ n))
            · exact WithTop.coe_le_coe.mpr (le_of_lt (hlam_gt (n + 1)))
        have hlamF : (lam : Y) ∈ F := by
          by_contra hnot
          exact not_mem_closure_tau0_coe_of_isThetaClosed hF hnot hlam_clF
        have hlam_clW : (lam : Y) ∈ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := by
          rw [@mem_closure_iff Y tauExp]
          intro G hGo hlamG
          obtain ⟨G₁, G₂, hG₁, _, rfl⟩ := hGo
          have hnotU0 : (lam : Y) ∉ setU0 := by
            rintro (htop | ⟨β, hEq, hβ⟩)
            · exact WithTop.coe_ne_top htop
            · have heq : lam = β := WithTop.coe_inj.mp hEq
              rw [heq, hβ] at hlam_lim
              cases hlam_lim
          have hlamG₁ : (lam : Y) ∈ G₁ := by
            rcases hlamG with h1 | ⟨_, hu⟩
            · exact h1
            · exact False.elim (hnotU0 hu)
          obtain ⟨z, hzlt, hIocG₁⟩ := exists_Ioc_subset_of_isOpen_tau0 hG₁ hlamG₁
            ⟨WithTop.some (s 0), WithTop.coe_lt_coe.mpr (hlam_gt 0)⟩
          induction z using WithTop.recTopCoe with
          | top => exact False.elim (not_lt_of_ge le_top hzlt)
          | coe β =>
            let m : Omega1 := max α₀ β
            have hmlt : m < lam := max_lt (hα₀_lt.trans (hlam_gt 0)) (WithTop.coe_lt_coe.mp hzlt)
            obtain ⟨δ, hmδ, hδlam, hδodd⟩ :
                ∃ δ : Omega1, m < δ ∧ δ < lam ∧ parity δ = some true := by
              rcases exists_odd_in_succ2 m with ⟨h1, hodd⟩ | ⟨h2, hodd⟩
              · exact ⟨succO m, h1, succO_lt_of_limit hmlt hlam_lim, hodd⟩
              · exact ⟨succO (succO m), h2,
                  succO_lt_of_limit (succO_lt_of_limit hmlt hlam_lim) hlam_lim, hodd⟩
            have hδG₁ : (δ : Y) ∈ G₁ := hIocG₁
              ⟨WithTop.coe_lt_coe.mpr (lt_of_le_of_lt (le_max_right α₀ β) hmδ),
               WithTop.coe_le_coe.mpr (le_of_lt hδlam)⟩
            have hδV₂ : (δ : Y) ∈ V₂ := hIocV₂
              ⟨WithTop.coe_lt_coe.mpr (lt_of_le_of_lt (le_max_left α₀ β) hmδ), le_top⟩
            have hδU0 : (δ : Y) ∈ setU0 := Or.inr ⟨δ, rfl, hδodd⟩
            exact ⟨(δ : Y), Or.inl hδG₁, Or.inr ⟨hδV₂, hδU0⟩⟩
        have hmem : (lam : Y) ∈ F ∩ @closure Y tauExp (V₁ ∪ (V₂ ∩ setU0)) := ⟨hlamF, hlam_clW⟩
        rw [hdisj] at hmem
        exact hmem

/-- `IsThetaOpen U` in `(Y, tauExp)` coincides with `IsOpen` in `tau0`. -/
lemma isThetaOpen_iff_isOpen_tau0 (U : Set Y) :
    @IsThetaOpen Y tauExp U ↔ @IsOpen Y tau0 U := by
  constructor
  · intro hU
    exact (@isClosed_compl_iff Y tau0 U).mp (isClosed_tau0_of_isThetaClosed hU)
  · intro hU
    exact isThetaClosed_of_isClosed_tau0 ((@isClosed_compl_iff Y tau0 U).mpr hU)

/-- The `θ`-topology of `(Y, tauExp)` is equal to `tau0`. -/
lemma thetaTop_eq_tau0 : @thetaTop Y tauExp = tau0 := by
  apply le_antisymm
  · intro U hU
    exact TopologicalSpace.isOpen_generateFrom_of_mem ((isThetaOpen_iff_isOpen_tau0 U).mpr hU)
  · rw [thetaTop, le_generateFrom_iff_subset_isOpen]
    intro U hU
    exact (isThetaOpen_iff_isOpen_tau0 U).mp hU

/-- The discrete subspace `X := ↥setA`. -/
abbrev X : Type := ↥setA

/-- The inclusion `f : X → Y`. -/
def incl : X → Y := Subtype.val

/-- Every subset of discrete `X` is `θ`-open. -/
lemma isThetaOpen_discrete (U : Set X) : @IsThetaOpen X ⊥ U := by
  let _ : TopologicalSpace X := ⊥
  have _ : DiscreteTopology X := ⟨rfl⟩
  ext x
  constructor
  · intro hx
    by_contra hxUc
    obtain ⟨y, hyUc, hycl⟩ := hx {x} (isOpen_discrete {x}) rfl
    have hcl : closure ({x} : Set X) = {x} := (isClosed_discrete {x}).closure_eq
    rw [hcl] at hycl
    have heq : y = x := hycl
    exact hxUc (heq ▸ hyUc)
  · intro hx V _ hxV
    exact ⟨x, hx, subset_closure hxV⟩

/-- `incl : (X, ⊥) → (Y, tauExp)` is firmly `θ`-continuous. -/
lemma isFirmlyThetaCont_incl : @IsFirmlyThetaCont X Y ⊥ tauExp incl := by
  intro 𝒰 h𝒰 hcov
  let _ : TopologicalSpace Y := tau0
  have _ : CompactSpace Y := compactSpace_tau0
  have h𝒰0 : ∀ V ∈ 𝒰, IsOpen V := fun V hV ↦
    (isThetaOpen_iff_isOpen_tau0 V).mp (h𝒰 V hV)
  obtain ⟨𝒢, h𝒢sub, h𝒢fin, h𝒢cov⟩ :=
    isCompact_univ.elim_finite_subcover_image h𝒰0 (by rw [← sUnion_eq_biUnion, hcov])
  classical
  let 𝒢fin : Finset (Set Y) := h𝒢fin.toFinset
  refine ⟨𝒢fin.image (fun V ↦ incl ⁻¹' V), ?_, ?_⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := Finset.mem_image.mp hU
    refine ⟨isThetaOpen_discrete _, V, h𝒢sub (h𝒢fin.mem_toFinset.mp hV), image_preimage_subset _ _⟩
  · ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    obtain ⟨V, hVG, hxV⟩ := mem_iUnion₂.mp (h𝒢cov (mem_univ (incl x)))
    exact ⟨incl ⁻¹' V, Finset.mem_image.mpr ⟨V, h𝒢fin.mem_toFinset.mpr hVG, rfl⟩, hxV⟩

/-- `thetaClosure (range incl)` is not `θ`-compact in `(Y, tauExp)`. -/
lemma not_isCompact_thetaClosure_range :
    ¬ @IsCompact Y (@thetaTop Y tauExp) (@thetaClosure Y tauExp (range incl)) := by
  rw [thetaTop_eq_tau0]
  intro hcomp
  let _ : TopologicalSpace Y := tau0
  have _ : OrderTopology Y := orderTopology_tau0
  have hcl : IsClosed (@thetaClosure Y tauExp (range incl)) := hcomp.isClosed
  have hrange : range incl = setA := Subtype.range_val
  have htop_not : (⊤ : Y) ∉ @thetaClosure Y tauExp (range incl) := by
    rw [hrange]
    intro htop
    have hU0_open : @IsOpen Y tauExp setU0 :=
      ⟨∅, univ, @isOpen_empty Y tau0, @isOpen_univ Y tau0, by simp⟩
    obtain ⟨y, hyA, hycl⟩ := htop setU0 hU0_open (Or.inl rfl)
    obtain ⟨α, rfl, hαeven⟩ := hyA
    have hαo : @IsOpen Y tauExp {(α : Y)} :=
      tauExp_le_tau0 _ (isOpen_tau0_singleton_of_succ (by simp [hαeven]))
    obtain ⟨z, hz, hzU0⟩ := (@mem_closure_iff Y tauExp (α : Y) setU0).mp hycl {(α : Y)} hαo rfl
    have hzeq : z = (α : Y) := hz
    rw [hzeq] at hzU0
    rcases hzU0 with htop' | ⟨β, hEq, hβodd⟩
    · exact WithTop.coe_ne_top htop'
    · have hαβ : α = β := WithTop.coe_inj.mp hEq
      rw [hαβ, hβodd] at hαeven
      cases hαeven
  obtain ⟨α₀_init⟩ := (inferInstance : Nonempty Omega1)
  obtain ⟨z, hzlt, hIoc⟩ := exists_Ioc_subset_of_isOpen_tau0 hcl.isOpen_compl htop_not
    ⟨(α₀_init : Y), WithTop.coe_lt_top α₀_init⟩
  induction z using WithTop.recTopCoe with
  | top => exact False.elim (lt_irrefl ⊤ hzlt)
  | coe α₀ =>
    obtain ⟨δ, hα₀δ, hδeven⟩ : ∃ δ : Omega1, α₀ < δ ∧ parity δ = some false := by
      rcases exists_even_in_succ2 α₀ with ⟨h1, hev⟩ | ⟨h2, hev⟩
      · exact ⟨succO α₀, h1, hev⟩
      · exact ⟨succO (succO α₀), h2, hev⟩
    have hδmem : (δ : Y) ∈ @thetaClosure Y tauExp (range incl) := by
      rw [hrange]
      intro U _ hδU
      exact ⟨(δ : Y), ⟨δ, rfl, hδeven⟩, (@subset_closure Y tauExp U) hδU⟩
    exact hIoc ⟨WithTop.coe_lt_coe.mpr hα₀δ, le_top⟩ hδmem

/-- **TBE-OP-4792** is false: on `Y = ω₁ + 1` with simple expansion `τ₀[U₀]`, `τ_θ = τ₀` is
regular and `T₁`, and inclusion from discrete `A` is firmly `θ`-continuous yet
`thetaClosure (range f)` is not `θ`-compact. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariFirmlyThetaContCharacterization := by
  intro h
  have hreg : @RegularSpace Y (@thetaTop Y tauExp) := by
    rw [thetaTop_eq_tau0]
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    infer_instance
  have ht1 : @T1Space Y (@thetaTop Y tauExp) := by
    rw [thetaTop_eq_tau0]
    let _ : TopologicalSpace Y := tau0
    have _ : OrderTopology Y := orderTopology_tau0
    infer_instance
  have hiff := @h X Y ⊥ tauExp incl hreg ht1
  exact not_isCompact_thetaClosure_range (hiff.mp isFirmlyThetaCont_incl).2

end TopologyByExample.OpenProblems.Solutions.TbeOp4792

end
end _Consolidated_005

-- Source: TbeOp4793.lean
section _Consolidated_006

/-!
# TBE-OP-4793: Multifunction maximality characterization of `θ`-compactness

We prove `QagtPartQ3.GansterJafariThetaCompactViaUpperThetaContMultifunction` (Ganster–Jafari,
QAGT 39(2), Question 6.4, p. 7): a nonempty space `X` is `θ`-compact if and only if every upper
`θ`-continuous multifunction `F : X → Set Y` with nonempty values into a `T₁` space `Y` attains
a maximal value under inclusion.

## Proof

We first show that `IsThetaOpen` already forms a topology, so open sets of `thetaTop X` coincide
with `θ`-open sets.

* (`→`) Suppose `(X, thetaTop X)` is compact. Given a `T₁` space `Y` and an upper `θ`-continuous
  multifunction `F : X → Set Y` with nonempty values, for every `A ⊆ Y` the set `{x | A ⊆ F x}`
  is `θ`-closed because its complement is `⋃ y ∈ A, {x | F x ⊆ {y}ᶜ}` and each `{y}ᶜ` is open in
  `Y`. Any chain in `range F` therefore yields a family of `θ`-closed sets with the finite
  intersection property; by `θ`-compactness their intersection is nonempty, giving an upper bound
  in `range F`. Zorn's lemma yields a maximal value `F x₀`.
* (`←`) Suppose `(X, thetaTop X)` is not compact. Let `κ` be the minimal cardinality of a
  `θ`-open cover of `X` with no finite subcover. Indexing such a cover by `T = κ.ord.ToType`
  (an initial well-order of cardinality `κ` with no greatest element) and taking cumulative unions
  `W α = ⋃ β < α, U β` produces an increasing chain of proper `θ`-open subsets covering `X`.
  Equipping `Y = Option T` with the cofinite `T₁` topology and setting
  `F x = {none} ∪ {some α | x ∉ W α}` gives an upper `θ`-continuous multifunction with nonempty
  values and no maximal value, contradicting the hypothesis.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4793

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

lemma isThetaOpen_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    IsThetaOpen U ↔ ∀ x ∈ U, ∃ V : Set X, IsOpen V ∧ x ∈ V ∧ closure V ⊆ U := by
  constructor
  · intro hU x hxU
    have hnot : x ∉ thetaClosure Uᶜ := by
      rw [hU]
      exact fun hc ↦ hc hxU
    simp only [thetaClosure, mem_ofPred_eq, not_forall] at hnot
    obtain ⟨V, hVo, hxV, hemp⟩ := hnot
    refine ⟨V, hVo, hxV, fun z hz ↦ ?_⟩
    by_contra hzU
    exact hemp ⟨z, hzU, hz⟩
  · intro h
    ext x
    constructor
    · intro hx
      by_contra hxU
      have hxU' : x ∈ U := not_not.mp hxU
      obtain ⟨V, hVo, hxV, hclV⟩ := h x hxU'
      obtain ⟨z, hzUc, hzcl⟩ := hx V hVo hxV
      exact hzUc (hclV hzcl)
    · intro hxUc V _ hxV
      exact ⟨x, hxUc, subset_closure hxV⟩

lemma isThetaOpen_empty {X : Type} [TopologicalSpace X] : IsThetaOpen (∅ : Set X) :=
  isThetaOpen_iff.mpr fun _ h ↦ False.elim h

lemma isThetaOpen_univ {X : Type} [TopologicalSpace X] : IsThetaOpen (univ : Set X) :=
  isThetaOpen_iff.mpr fun _ _ ↦ ⟨univ, isOpen_univ, trivial, subset_univ _⟩

lemma isThetaOpen_inter {X : Type} [TopologicalSpace X] {U₁ U₂ : Set X}
    (h₁ : IsThetaOpen U₁) (h₂ : IsThetaOpen U₂) : IsThetaOpen (U₁ ∩ U₂) := by
  rw [isThetaOpen_iff] at h₁ h₂ ⊢
  intro x ⟨hx₁, hx₂⟩
  obtain ⟨V₁, hV₁o, hxV₁, hcl₁⟩ := h₁ x hx₁
  obtain ⟨V₂, hV₂o, hxV₂, hcl₂⟩ := h₂ x hx₂
  refine ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hxV₁, hxV₂⟩, ?_⟩
  exact closure_inter_subset.trans (inter_subset_inter hcl₁ hcl₂)

lemma isThetaOpen_sUnion {X : Type} [TopologicalSpace X] {𝒮 : Set (Set X)}
    (h𝒮 : ∀ U ∈ 𝒮, IsThetaOpen U) : IsThetaOpen (⋃₀ 𝒮) := by
  rw [isThetaOpen_iff]
  rintro x ⟨U, hU𝒮, hxU⟩
  obtain ⟨V, hVo, hxV, hclV⟩ := isThetaOpen_iff.mp (h𝒮 U hU𝒮) x hxU
  exact ⟨V, hVo, hxV, hclV.trans (subset_sUnion_of_mem hU𝒮)⟩

lemma isThetaOpen_iUnion {X : Type} [TopologicalSpace X] {ι : Type*} {U : ι → Set X}
    (hU : ∀ i, IsThetaOpen (U i)) : IsThetaOpen (⋃ i, U i) := by
  rw [← sUnion_range]
  exact isThetaOpen_sUnion (by rintro _ ⟨i, rfl⟩; exact hU i)

lemma isOpen_thetaTop_iff {X : Type} [TopologicalSpace X] {U : Set X} :
    @IsOpen X (thetaTop X) U ↔ IsThetaOpen U := by
  constructor
  · intro h
    induction h with
    | basic U hU => exact hU
    | univ => exact isThetaOpen_univ
    | inter _ _ _ _ ih1 ih2 => exact isThetaOpen_inter ih1 ih2
    | sUnion _ _ ih => exact isThetaOpen_sUnion ih
  · intro hU
    exact TopologicalSpace.GenerateOpen.basic U hU

lemma isThetaOpen_biInter_finset {X : Type} [TopologicalSpace X] {α : Type*}
    (s : Finset α) {U : α → Set X} (hU : ∀ a ∈ s, IsThetaOpen (U a)) :
    IsThetaOpen (⋂ a ∈ s, U a) := by
  classical
  refine Finset.induction_on s ?_ ?_ hU
  · intro _
    simpa only [Finset.notMem_empty, iInter_of_empty, iInter_univ] using isThetaOpen_univ
  · intro a s _ ih hUa
    rw [Finset.set_biInter_insert]
    exact isThetaOpen_inter (hUa a (Finset.mem_insert_self a s))
      (ih fun b hb ↦ hUa b (Finset.mem_insert_of_mem hb))

/-- The cofinite topology on a type `Y`. -/
@[instance_reducible]
def cofiniteTop (Y : Type) : TopologicalSpace Y where
  IsOpen V := V = ∅ ∨ Vᶜ.Finite
  isOpen_univ := Or.inr (by simp only [compl_univ, finite_empty])
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUf
    · exact Or.inl (empty_inter _)
    · rcases hV with rfl | hVf
      · exact Or.inl (inter_empty _)
      · right
        rw [compl_inter]
        exact hUf.union hVf
  isOpen_sUnion 𝒮 h𝒮 := by
    by_cases hne : ∃ U ∈ 𝒮, U ≠ ∅
    · obtain ⟨U, hU𝒮, hUne⟩ := hne
      rcases h𝒮 U hU𝒮 with h | hUf
      · exact False.elim (hUne h)
      · right
        exact hUf.subset (compl_subset_compl.mpr (subset_sUnion_of_mem hU𝒮))
    · left
      push Not at hne
      ext y
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hU𝒮
      rw [hne U hU𝒮]
      exact id

lemma t1Space_cofiniteTop (Y : Type) : @T1Space Y (cofiniteTop Y) := by
  let _ : TopologicalSpace Y := cofiniteTop Y
  refine ⟨fun y ↦ ?_⟩
  rw [← isOpen_compl_iff]
  right
  rw [compl_compl]
  exact finite_singleton y

/-- Forward direction: `θ`-compactness implies every upper `θ`-continuous multifunction into a
`T₁` space attains a maximal value. -/
lemma forward {X : Type} [tX : TopologicalSpace X] (hne : Nonempty X) (hcomp : IsThetaCompact X) :
    ∀ (Y : Type) [TopologicalSpace Y] (F : X → Set Y),
      T1Space Y → (∀ x, (F x).Nonempty) → IsUpperThetaContMulti F →
      ∃ x₀ : X, ∀ x : X, F x₀ ⊆ F x → F x = F x₀ := by
  intro Y _ F hT1 _ hFuc
  have hchain : ∀ c ⊆ range F, IsChain (· ⊆ ·) c → ∃ ub ∈ range F, ∀ A ∈ c, A ⊆ ub := by
    intro c hc hch
    by_cases hce : c = ∅
    · obtain ⟨x₀⟩ := hne
      refine ⟨F x₀, ⟨x₀, rfl⟩, fun A hA ↦ ?_⟩
      rw [hce] at hA
      exact False.elim hA
    · let K : c → Set X := fun A ↦ {x : X | A.val ⊆ F x}
      have hKopenCompl : ∀ A : c, @IsOpen X (thetaTop X) (K A)ᶜ := by
        intro A
        have hEq : (K A)ᶜ = ⋃ y ∈ A.val, {x : X | F x ⊆ ({y} : Set Y)ᶜ} := by
          ext x
          simp only [K, mem_compl_iff, mem_ofPred_eq, subset_def, not_forall, mem_iUnion,
            exists_prop]
          constructor
          · rintro ⟨y, hyA, hyFx⟩
            exact ⟨y, hyA, fun z hz hzy ↦ hyFx (hzy ▸ hz)⟩
          · rintro ⟨y, hyA, hsub⟩
            exact ⟨y, hyA, fun hyFx ↦ hsub y hyFx rfl⟩
        rw [hEq]
        refine @isOpen_biUnion X Y (thetaTop X) _ _ fun y _ ↦
          (@isOpen_thetaTop_iff X tX _).mpr ?_
        exact hFuc ({y} : Set Y)ᶜ isClosed_singleton.isOpen_compl
      have hneInter : (⋂ A : c, K A).Nonempty := by
        by_contra hemp
        have hcov : (univ : Set X) ⊆ ⋃ A : c, (K A)ᶜ := by
          intro x _
          by_contra hx
          rw [mem_iUnion] at hx
          push Not at hx
          exact hemp ⟨x, mem_iInter.mpr fun A ↦ not_not.mp (hx A)⟩
        have hcompU : @IsCompact X (thetaTop X) univ := @isCompact_univ X (thetaTop X) hcomp
        obtain ⟨t, ht⟩ := by
          let _ : TopologicalSpace X := thetaTop X
          exact hcompU.elim_finite_subcover (fun A : c ↦ (K A)ᶜ) hKopenCompl hcov
        have hfin : ∃ x : X, ∀ A ∈ t, x ∈ K A := by
          classical
          refine Finset.induction_on t ?_ ?_
          · obtain ⟨x₀⟩ := hne
            exact ⟨x₀, fun _ h ↦ False.elim (Finset.notMem_empty _ h)⟩
          · intro A s _ _
            have hmax : ∃ M ∈ insert A s, ∀ B ∈ insert A s, B.val ⊆ M.val := by
              suffices h : ∀ u : Finset c, u.Nonempty → ∃ M ∈ u, ∀ B ∈ u, B.val ⊆ M.val from
                h (insert A s) (Finset.insert_nonempty A s)
              intro u
              refine Finset.induction_on u ?_ ?_
              · rintro ⟨_, h⟩
                exact False.elim (Finset.notMem_empty _ h)
              · intro B v _ ih _
                by_cases hve : v.Nonempty
                · obtain ⟨M, hMv, hMmax⟩ := ih hve
                  rcases hch.total B.property M.property with hBM | hMB
                  · refine ⟨M, Finset.mem_insert_of_mem hMv, fun C hC ↦ ?_⟩
                    rcases Finset.mem_insert.mp hC with rfl | hCv
                    · exact hBM
                    · exact hMmax C hCv
                  · refine ⟨B, Finset.mem_insert_self B v, fun C hC ↦ ?_⟩
                    rcases Finset.mem_insert.mp hC with rfl | hCv
                    · exact Subset.rfl
                    · exact (hMmax C hCv).trans hMB
                · rw [Finset.not_nonempty_iff_eq_empty] at hve
                  subst hve
                  exact ⟨B, Finset.mem_singleton_self B, fun C hC ↦
                    (Finset.mem_singleton.mp hC) ▸ Subset.rfl⟩
            obtain ⟨M, _, hMmax⟩ := hmax
            obtain ⟨x, hx⟩ := hc M.property
            refine ⟨x, fun B hB ↦ ?_⟩
            change B.val ⊆ F x
            rw [hx]
            exact hMmax B hB
        obtain ⟨x, hx⟩ := hfin
        have hmem := ht (mem_univ x)
        simp only [mem_iUnion, exists_prop] at hmem
        obtain ⟨A, hAt, hxA⟩ := hmem
        exact hxA (hx A hAt)
      obtain ⟨z, hz⟩ := hneInter
      exact ⟨F z, ⟨z, rfl⟩, fun A hA ↦ mem_iInter.mp hz ⟨A, hA⟩⟩
  obtain ⟨M, ⟨x₀, rfl⟩, hmax⟩ := zorn_subset (range F) hchain
  exact ⟨x₀, fun x hsub ↦ (hmax ⟨x, rfl⟩ hsub).antisymm hsub⟩

/-- Initial segment cardinality in `κ.ord.ToType` is strictly less than `κ`. -/
lemma mk_Iio_toType_lt {κ : Cardinal.{0}} (α : κ.ord.ToType) :
    Cardinal.mk {β : κ.ord.ToType | β < α} < κ := by
  have hlt : Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α < κ.ord := by
    have h1 := Ordinal.typein_lt_type (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α
    rwa [Ordinal.type_toType κ.ord] at h1
  have hcard : Cardinal.mk {β : κ.ord.ToType | β < α} =
      (Ordinal.typein (· < · : κ.ord.ToType → κ.ord.ToType → Prop) α).card := by
    rw [Ordinal.card_typein]
    rfl
  rw [hcard]
  exact Cardinal.lt_ord.mp hlt

/-- Backward direction: if `X` is not `θ`-compact, there is an upper `θ`-continuous multifunction
with nonempty values into a `T₁` space attaining no maximal value. -/
lemma backward {X : Type} [tX : TopologicalSpace X]
    (hnotcomp : ¬ IsThetaCompact X) :
    ¬ (∀ (Y : Type) [TopologicalSpace Y] (F : X → Set Y),
      T1Space Y → (∀ x, (F x).Nonempty) → IsUpperThetaContMulti F →
      ∃ x₀ : X, ∀ x : X, F x₀ ⊆ F x → F x = F x₀) := by
  intro hall
  let S : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ (I : Type) (U : I → Set X),
      Cardinal.mk I = κ ∧ (∀ i, IsThetaOpen (U i)) ∧ (⋃ i, U i) = univ ∧
      ∀ t : Finset I, (⋃ i ∈ t, U i) ≠ univ}
  have hSne : S.Nonempty := by
    have hnotf : ¬ ∀ {ι : Type} (U : ι → Set X),
        (∀ i, @IsOpen X (thetaTop X) (U i)) → (univ : Set X) ⊆ ⋃ i, U i →
        ∃ t : Finset ι, (univ : Set X) ⊆ ⋃ i ∈ t, U i := by
      let _ : TopologicalSpace X := thetaTop X
      have hnotc : ¬ IsCompact (univ : Set X) := fun hc ↦ hnotcomp ⟨hc⟩
      exact isCompact_iff_finite_subcover.not.mp hnotc
    push Not at hnotf
    obtain ⟨I, U, hUo, hcov, hnofin⟩ := hnotf
    refine ⟨Cardinal.mk I, I, U, rfl, fun i ↦ (@isOpen_thetaTop_iff X tX _).mp (hUo i),
      univ_subset_iff.mp hcov, fun t ht ↦ hnofin t (by rw [ht])⟩
  let κ₀ : Cardinal.{0} := WellFounded.min wellFounded_lt S hSne
  have hκ₀_mem : κ₀ ∈ S := WellFounded.min_mem wellFounded_lt S hSne
  obtain ⟨I, U, hIcard, hUo, hUcov, hUnofin⟩ := hκ₀_mem
  have hκ₀_inf : Cardinal.aleph0 ≤ κ₀ := by
    by_contra hlt
    rw [not_le] at hlt
    have hfinI : Finite I := Cardinal.lt_aleph0_iff_finite.mp (hIcard.symm ▸ hlt)
    have : Fintype I := Fintype.ofFinite I
    apply hUnofin Finset.univ
    simpa only [Finset.mem_univ, iUnion_true] using hUcov
  let T : Type := κ₀.ord.ToType
  have hTcard : Cardinal.mk T = κ₀ := by
    change Cardinal.mk κ₀.ord.ToType = κ₀
    rw [Cardinal.mk_toType, Cardinal.card_ord]
  have heq : Nonempty (T ≃ I) := Cardinal.eq.mp (hTcard.trans hIcard.symm)
  obtain ⟨e⟩ := heq
  let W : T → Set X := fun α ↦ ⋃ β : {β : T // β < α}, U (e β.val)
  have hWo : ∀ α, IsThetaOpen (W α) := fun α ↦ isThetaOpen_iUnion fun β ↦ hUo (e β.val)
  have hWmono : ∀ α β : T, α ≤ β → W α ⊆ W β := fun α β hab x hx ↦ by
    simp only [W, mem_iUnion] at hx ⊢
    obtain ⟨⟨γ, hγα⟩, hxγ⟩ := hx
    exact ⟨⟨γ, lt_of_lt_of_le hγα hab⟩, hxγ⟩
  have hWproper : ∀ α : T, W α ≠ univ := by
    intro α hWuniv
    let J : Type := {β : T // β < α}
    have hJlt : Cardinal.mk J < κ₀ := mk_Iio_toType_lt α
    have hnotS : Cardinal.mk J ∉ S := fun hJmem ↦ WellFounded.not_lt_min wellFounded_lt S hJmem hJlt
    have hfin : ∃ t : Finset J, (⋃ j ∈ t, U (e j.val)) = univ := by
      by_contra hno
      push Not at hno
      exact hnotS ⟨J, fun j ↦ U (e j.val), rfl, fun j ↦ hUo (e j.val), hWuniv, hno⟩
    obtain ⟨t, ht⟩ := hfin
    classical
    apply hUnofin (t.image fun j ↦ e j.val)
    rw [← ht]
    ext x
    simp only [Finset.mem_image, iUnion_exists, biUnion_and', iUnion_iUnion_eq_right, mem_iUnion,
        exists_prop]
  have hTnomax : ∀ β : T, ∃ α : T, β < α := by
    intro β
    by_contra hno
    push Not at hno
    have hsub : (univ : Set T) ⊆ insert β {γ : T | γ < β} := by
      intro γ _
      rcases lt_or_eq_of_le (hno γ) with hlt | rfl
      · exact Or.inr hlt
      · exact Or.inl rfl
    have hlt1 : Cardinal.mk {γ : T | γ < β} < κ₀ := mk_Iio_toType_lt β
    have hle : κ₀ ≤ Cardinal.mk {γ : T | γ < β} + 1 := by
      calc κ₀ = Cardinal.mk T := hTcard.symm
        _ = Cardinal.mk (univ : Set T) := (Cardinal.mk_univ).symm
        _ ≤ Cardinal.mk (insert β {γ : T | γ < β} : Set T) := Cardinal.mk_le_mk_of_subset hsub
        _ ≤ Cardinal.mk {γ : T | γ < β} + 1 := by
          rw [← union_singleton]
          exact (Cardinal.mk_union_le _ _).trans (by simp)
    have hlt2 : Cardinal.mk {γ : T | γ < β} + 1 < κ₀ :=
      Cardinal.add_lt_of_lt hκ₀_inf hlt1 (lt_of_lt_of_le Cardinal.one_lt_aleph0 hκ₀_inf)
    exact not_lt_of_ge hle hlt2
  have hWcov : (⋃ α : T, W α) = univ := by
    ext x
    simp only [mem_iUnion, mem_univ, iff_true]
    have hx : x ∈ ⋃ i, U i := by rw [hUcov]; trivial
    obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
    obtain ⟨α, hlt⟩ := hTnomax (e.symm i)
    refine ⟨α, ?_⟩
    simp only [W, mem_iUnion]
    exact ⟨⟨e.symm i, hlt⟩, by simpa only [Equiv.apply_symm_apply] using hxi⟩
  let Y : Type := Option T
  let tY : TopologicalSpace Y := cofiniteTop Y
  let F : X → Set Y := fun x ↦ {none} ∪ {y : Y | ∃ α : T, y = some α ∧ x ∉ W α}
  have hFne : ∀ x, (F x).Nonempty := fun x ↦ ⟨none, Or.inl rfl⟩
  have hFuc : @IsUpperThetaContMulti X Y tX tY F := by
    intro V hVo
    by_cases hnone : none ∈ V
    · rcases hVo with rfl | hVfin
      · exact False.elim hnone
      · let A : Set T := {α : T | some α ∈ Vᶜ}
        have hAfin : A.Finite := hVfin.preimage (Option.some_injective T).injOn
        have hEq : {x : X | F x ⊆ V} = ⋂ α ∈ hAfin.toFinset, W α := by
          ext x
          simp only [mem_ofPred_eq, mem_iInter, Set.Finite.mem_toFinset]
          constructor
          · intro hsub α hαA
            by_contra hxW
            exact hαA (hsub (Or.inr ⟨α, rfl, hxW⟩))
          · intro hallW y hyF
            rcases hyF with rfl | ⟨α, rfl, hxW⟩
            · exact hnone
            · by_contra hnotV
              exact hxW (hallW α hnotV)
        rw [hEq]
        exact isThetaOpen_biInter_finset hAfin.toFinset fun α _ ↦ hWo α
    · have hEq : {x : X | F x ⊆ V} = ∅ := by
        ext x
        simp only [mem_ofPred_eq, mem_empty_iff_false, iff_false]
        intro hsub
        exact hnone (hsub (Or.inl rfl))
      rw [hEq]
      exact isThetaOpen_empty
  obtain ⟨x₀, hx₀max⟩ := @hall Y tY F (t1Space_cofiniteTop Y) hFne hFuc
  have hx₀cov : x₀ ∈ ⋃ α : T, W α := by rw [hWcov]; trivial
  obtain ⟨α₀, hx₀W⟩ := mem_iUnion.mp hx₀cov
  have hneU : (W α₀)ᶜ.Nonempty := by
    rw [Set.nonempty_compl]
    exact hWproper α₀
  obtain ⟨x₁, hx₁W⟩ := hneU
  have hsub : F x₀ ⊆ F x₁ := by
    intro y hy
    rcases hy with rfl | ⟨β, rfl, hx₀β⟩
    · exact Or.inl rfl
    · refine Or.inr ⟨β, rfl, fun hx₁β ↦ ?_⟩
      rcases le_total α₀ β with hle | hle
      · exact hx₀β (hWmono α₀ β hle hx₀W)
      · exact hx₁W (hWmono β α₀ hle hx₁β)
  have heqF : F x₁ = F x₀ := hx₀max x₁ hsub
  have hmem1 : (some α₀ : Y) ∈ F x₁ := Or.inr ⟨α₀, rfl, hx₁W⟩
  rw [heqF] at hmem1
  rcases hmem1 with h | ⟨β, hβ, hx₀β⟩
  · exact Option.some_ne_none α₀ h
  · cases Option.some.inj hβ
    exact hx₀β hx₀W

/-- **TBE-OP-4793** holds: a nonempty space is `θ`-compact iff every upper `θ`-continuous
multifunction with nonempty values into a `T₁` space attains a maximal value. -/
theorem proved : QagtPartQ3.GansterJafariThetaCompactViaUpperThetaContMultifunction := by
  intro X _ hne
  exact ⟨forward hne, fun h ↦ by by_contra hnc; exact backward hnc h⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4793

end
end _Consolidated_006

-- Source: TbeOp4794.lean
section _Consolidated_007

/-!
# TBE-OP-4794: A `T₀` `θ`-topology is necessarily `T₁`

We disprove `QagtPartQ3.GansterJafariThetaTopologyT0NotT1` (Ganster–Jafari, QAGT 39(2),
Question 2.2, p. 2): there is no topological space `(X, τ)` whose `θ`-topology `(X, τ_θ)` is `T₀`
yet fails to be `T₁`.

## Proof

For any topological space `(X, τ)` and points `x, y : X`, the relation `x ∈ thetaClosure {y}` is
symmetric: if `x ∉ closure V` for an open neighborhood `V` of `y`, then `U = (closure V)ᶜ` is an
open neighborhood of `x` disjoint from `V`, whence `y ∉ closure U`. By monotonicity of
`thetaClosure`, any two points with `x ∈ thetaClosure {y}` belong to the exact same `θ`-open sets,
and therefore (by induction on `TopologicalSpace.GenerateOpen`) to the exact same open sets of
`thetaTop X`. If `(X, thetaTop X)` is `T₀`, this forces `x = y`. Hence `thetaClosure {y} = {y}`
for every `y : X`, so `{y}ᶜ` is `θ`-open and `(X, thetaTop X)` is `T₁`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4794

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open Set

/-- Membership in `thetaClosure {y}` is symmetric. -/
lemma mem_thetaClosure_singleton_symm {X : Type} [TopologicalSpace X] {x y : X}
    (hxy : x ∈ thetaClosure ({y} : Set X)) : y ∈ thetaClosure ({x} : Set X) := by
  intro V hVo hyV
  by_contra h
  have hxcl : x ∉ closure V := fun hx ↦ h ⟨x, rfl, hx⟩
  have hUo : IsOpen (closure V)ᶜ := isClosed_closure.isOpen_compl
  obtain ⟨z, hz1, hz2⟩ := hxy (closure V)ᶜ hUo hxcl
  rw [mem_singleton_iff] at hz1
  subst hz1
  obtain ⟨w, hwV, hwU⟩ := mem_closure_iff.mp hz2 V hVo hyV
  exact hwU (subset_closure hwV)

/-- If `x ∈ thetaClosure {y}`, then `x` and `y` belong to the same `θ`-open sets. -/
lemma mem_iff_of_mem_thetaClosure_singleton {X : Type} [TopologicalSpace X] {x y : X}
    (hxy : x ∈ thetaClosure ({y} : Set X)) {W : Set X}
    (hWo : @IsOpen X (thetaTop X) W) : x ∈ W ↔ y ∈ W := by
  have hyx : y ∈ thetaClosure ({x} : Set X) := mem_thetaClosure_singleton_symm hxy
  induction hWo with
  | basic U hU =>
    constructor
    · intro hxU
      by_contra hyU
      have hsub : thetaClosure ({y} : Set X) ⊆ thetaClosure Uᶜ := by
        intro z hz V hVo hzV
        obtain ⟨w, hw1, hw2⟩ := hz V hVo hzV
        rw [mem_singleton_iff] at hw1
        exact ⟨w, hw1 ▸ hyU, hw2⟩
      have hxUc : x ∈ Uᶜ := hU ▸ hsub hxy
      exact hxUc hxU
    · intro hyU
      by_contra hxU
      have hsub : thetaClosure ({x} : Set X) ⊆ thetaClosure Uᶜ := by
        intro z hz V hVo hzV
        obtain ⟨w, hw1, hw2⟩ := hz V hVo hzV
        rw [mem_singleton_iff] at hw1
        exact ⟨w, hw1 ▸ hxU, hw2⟩
      have hyUc : y ∈ Uᶜ := hU ▸ hsub hyx
      exact hyUc hyU
  | univ => exact Iff.rfl
  | inter _ _ _ _ ih1 ih2 => exact ih1.and ih2
  | sUnion S _ ih =>
    simp only [mem_sUnion]
    exact exists_congr fun s ↦ and_congr_right fun hs ↦ ih s hs

/-- **TBE-OP-4794** fails: if `(X, τ_θ)` is `T₀`, then `(X, τ_θ)` is necessarily `T₁`. -/
theorem disproved : ¬ QagtPartQ3.GansterJafariThetaTopologyT0NotT1 := by
  rintro ⟨X, t, hT0, hnotT1⟩
  apply hnotT1
  have hopen : ∀ y : X, @IsOpen X (thetaTop X) ({y} : Set X)ᶜ := by
    intro y
    apply TopologicalSpace.GenerateOpen.basic
    change @thetaClosure X t ({y}ᶜᶜ : Set X) = ({y}ᶜᶜ : Set X)
    rw [compl_compl]
    ext x
    constructor
    · intro hxy
      have hsep : @Inseparable X (thetaTop X) x y :=
        (@inseparable_iff_forall_isOpen X (thetaTop X) x y).mpr fun W hWo ↦
          mem_iff_of_mem_thetaClosure_singleton hxy hWo
      exact @Inseparable.eq X (thetaTop X) hT0 x y hsep
    · rintro rfl U _ hxU
      exact ⟨x, rfl, @subset_closure X t U x hxU⟩
  let _ : TopologicalSpace X := thetaTop X
  exact ⟨fun y ↦ isOpen_compl_iff.mp (hopen y)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4794

end
end _Consolidated_007

-- Source: UltrafilterLift.lean
section _Consolidated_008

/-!
# A countable normal space outside all Hausdorff sequential spaces

Hrušák and Shibakov, *Convergent sequences in groups and ideals*, QAGT 41 (2023),
p. 41, Question 20(a,b) ask for a countable regular space, respectively a normal space,
that cannot embed in a sequential group. We treat the two stated conditions together.
The witness is the classical non-subsequential space recorded by T. Nogura,
*Ultrafilters in a product of spaces*, J. Math. Soc. Japan 34 (1982),
p. 213, Lemma 3-4, citing his 1979 paper. We give a direct proof.
Unlike Example 39 in Hrušák and Shibakov, this space is not Fréchet.

In βℕ take the naturals together with one free ultrafilter p. Suppose this space
embeds into a Hausdorff sequential space. In the closure of the image of the
naturals the image of p is nonisolated. By sequentiality it is the limit of a
sequence of other points of that closure. Each of these points is the limit of
the embedded naturals along some ultrafilter. These ultrafilters converge to p
in βℕ because every set belonging to p cuts out a neighborhood in the subspace.
But βℕ admits no nontrivial convergent sequences.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

public noncomputable section
open Filter Set Topology TopologicalSpace
namespace TopologyByExample.OpenProblems.Solutions.UltrafilterLift
open QagtPartQ3 DoubleUltrafilter

private abbrev X := ↥(insert point (range (pure : ℕ → Ultrafilter ℕ)))

private instance : Countable X := ((countable_range _).insert point).to_subtype

private def apex : X := ⟨point, mem_insert _ _⟩

private def natPt (n : ℕ) : X := ⟨pure n, mem_insert_of_mem _ (mem_range_self n)⟩

private theorem no_embedding {Y : Type} [TopologicalSpace Y] [T2Space Y] [SequentialSpace Y]
    (e : X → Y) (he : IsEmbedding e) : False := by
  let f := e ∘ natPt
  have hp : Tendsto f point (𝓝 (e apex)) :=
    (he.continuous.tendsto _).comp (tendsto_subtype_rng.mpr point.tendsto_pure_self :
      Tendsto natPt point (𝓝 apex))
  have hclosed : IsClosed (closure (range f) \ {e apex}) := by
    apply IsSeqClosed.isClosed
    intro y z hy hz
    refine ⟨isClosed_closure.isSeqClosed (fun n ↦ (hy n).1) hz, ?_⟩
    intro heq
    rw [mem_singleton_iff] at heq
    subst z
    have hlim (n : ℕ) : ∃ u : Ultrafilter ℕ, Tendsto f u (𝓝 (y n)) := by
      have hc : MapClusterPt (y n) ⊤ f := by
        rw [MapClusterPt, Filter.map_top]
        exact mem_closure_iff_clusterPt.mp (hy n).1
      obtain ⟨u, -, hu⟩ := mapClusterPt_iff_ultrafilter.mp hc
      exact ⟨u, hu⟩
    choose u hu using hlim
    have ht : Tendsto u atTop (𝓝 point) := by
      intro V hV
      obtain ⟨_, ⟨A, rfl⟩, hA, hAV⟩ := ultrafilterBasis_is_basis.mem_nhds_iff.mp hV
      have ho := (ultrafilter_isOpen_basic A).preimage
        (continuous_subtypeVal (p := fun t ↦ t ∈ insert point (range (pure : ℕ → Ultrafilter ℕ))))
      obtain ⟨W, hW, hw⟩ := he.isInducing.isOpen_iff.mp ho
      have hw' : e apex ∈ W := show apex ∈ e ⁻¹' W by rw [hw]; exact hA
      change ∀ᶠ n in atTop, u n ∈ V
      filter_upwards [hz.eventually (hW.mem_nhds hw')] with n hn
      apply hAV
      have hmem : f ⁻¹' W ∈ (u n : Filter ℕ) := hu n (hW.mem_nhds hn)
      apply mem_of_superset hmem
      intro k hk
      have hk' : natPt k ∈ e ⁻¹' W := hk
      rw [hw] at hk'
      exact hk'
    have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
    have : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
      SequentiallyDiscreteSpace.of_extremallyDisconnected
    obtain ⟨n, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ _ ht).exists
    have h := hu n
    rw [hn] at h
    exact (hy n).2 (tendsto_nhds_unique h hp)
  have hsub : range f ⊆ closure (range f) \ {e apex} := by
    rintro _ ⟨n, rfl⟩
    exact ⟨subset_closure (mem_range_self n), fun hn ↦
      point_notMem_range_pure ⟨n, congrArg Subtype.val (he.injective hn)⟩⟩
  exact (hclosed.mem_of_tendsto hp (Eventually.of_forall fun n ↦ hsub (mem_range_self n))).2 rfl

/-- TBE-OP-1167. The source is countable and regular. -/
public theorem op1167 : HrusakShibakovCountableRegularNotEmbedInSeqGroupZfc := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding e he

/-- TBE-OP-0892. This same countable space is normal. -/
public theorem op0892 : HrusakShibakovNormalNotEmbedInSeqGroupZfc := by
  refine ⟨X, inferInstance, inferInstance, inferInstance, ?_⟩
  rintro ⟨G, _, _, e, _, _, _, he⟩
  exact no_embedding e he

end TopologyByExample.OpenProblems.Solutions.UltrafilterLift

end
end _Consolidated_008

-- Source: AlexandroffDimension/Comb.lean
section _Consolidated_009

/-!
# Comb posets

`Comb a b ℓ` is the partial order with minimal points `p 0, …, p (a - 1)` and a chain
`q 0 < ⋯ < q (b - 1)`, where `p i < q j` exactly when `ℓ i ≤ j`, carrying the upper-set
(Alexandroff) topology. When `ℓ 0 = 0` and every `ℓ i < b`:

* `ind = b` (`ind_exact`): the order has height `b`;
* `dim = dim_q = a - 1` (`dim_exact`, `quasi_exact`): all `a` minimal points lie below `q (b - 1)`
  and the order has width `a`;
* `Ind ≤ L + 1` when every `ℓ i ≤ L` (`largeInd_le`): a nonempty closed set contains a minimal
  point `p i`, so the frontier of any open set containing it misses `q j` for `j ≥ ℓ i`.

These computations are the agents' own; they are not claimed as new and have not been checked
by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

/-- The comb poset: minimal points `p i` (`i < a`) and a chain `q j` (`j < b`), with
`p i ≤ q j` iff `ℓ i ≤ j`. -/
inductive Comb (a b : ℕ) (ℓ : ℕ → ℕ) : Type
  | p : Fin a → Comb a b ℓ
  | q : Fin b → Comb a b ℓ

namespace Comb

variable {a b : ℕ} {ℓ : ℕ → ℕ}

/-- The order relation of `Comb`. -/
def le : Comb a b ℓ → Comb a b ℓ → Prop
  | .p i, .p i' => i = i'
  | .p i, .q j => ℓ i ≤ j
  | .q _, .p _ => False
  | .q j, .q j' => j ≤ j'

instance : PartialOrder (Comb a b ℓ) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> intro h1 h2 <;>
      (first | exact h1.elim | exact h2.elim | exact le_trans h1 h2 | (subst h1; exact h2))
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;> intro h1 h2
    · subst h1; rfl
    · exact h2.elim
    · exact h1.elim
    · exact congrArg _ (le_antisymm h1 h2)

/-- Two teeth are comparable only when equal. -/
@[simp] theorem p_le_p {i i' : Fin a} : (p i : Comb a b ℓ) ≤ p i' ↔ i = i' := Iff.rfl
/-- `p i ≤ q j` iff `ℓ i ≤ j`. -/
@[simp] theorem p_le_q {i : Fin a} {j : Fin b} : (p i : Comb a b ℓ) ≤ q j ↔ ℓ i ≤ j := Iff.rfl
/-- No chain point lies below a tooth. -/
@[simp] theorem not_q_le_p {j : Fin b} {i : Fin a} : ¬ (q j : Comb a b ℓ) ≤ p i := id
/-- The chain is ordered as `Fin b`. -/
@[simp] theorem q_le_q {j j' : Fin b} : (q j : Comb a b ℓ) ≤ q j' ↔ j ≤ j' := Iff.rfl

instance : TopologicalSpace (Comb a b ℓ) := Topology.upperSet _
instance : Topology.IsUpperSet (Comb a b ℓ) := ⟨rfl⟩

/-- The embedding of `Comb a b ℓ` into `Fin a ⊕ Fin b`. -/
def toSum : Comb a b ℓ → Fin a ⊕ Fin b
  | .p i => .inl i
  | .q j => .inr j

instance : Finite (Comb a b ℓ) :=
  Finite.of_injective toSum fun x y h => by cases x <;> cases y <;> simp_all [toSum]

/-- The height rank: `p i ↦ 0`, `q j ↦ j + 1`. -/
def rank : Comb a b ℓ → ℕ
  | .p _ => 0
  | .q j => j + 1

/-- The rank is strictly monotone. -/
theorem rank_strictMono : StrictMono (rank : Comb a b ℓ → ℕ) := by
  intro x y hxy
  cases x <;> cases y <;> simp only [lt_iff_le_not_ge, p_le_p, p_le_q, q_le_q, not_q_le_p,
    rank, false_and] at hxy ⊢
  · exact absurd hxy.1.symm hxy.2
  · omega
  · rw [Fin.le_def, Fin.le_def] at hxy
    omega

/-- The rank is at most `b`. -/
theorem rank_le (x : Comb a b ℓ) : rank x ≤ b := by
  cases x with
  | p => simp only [rank, zero_le]
  | q j => simp only [rank]; omega

/-- `ind (Comb a b ℓ) ≤ b`. -/
theorem smallInd_le : SmallInductiveDimLe b (Comb a b ℓ) :=
  smallInd_le_of_rank b rank rank_strictMono rank_le

/-- `ind (Comb a b ℓ) = b`. -/
theorem ind_exact (ha : 0 < a) (hb : 0 < b) (h0 : ℓ 0 = 0) : ExactSmallInd b (Comb a b ℓ) := by
  refine ⟨⟨p ⟨0, ha⟩⟩, smallInd_le, Or.inr ?_⟩
  let c : Fin (b - 1 + 2) → Comb a b ℓ := fun i =>
    if h : (i : ℕ) = 0 then p ⟨0, ha⟩ else q ⟨i - 1, by have := i.isLt; omega⟩
  refine not_smallInd_of_chain (b - 1) c fun i j hij => ?_
  have hij' : (i : ℕ) < j := hij
  have hj : (j : ℕ) ≠ 0 := by omega
  dsimp only [c]
  simp only [hj, ↓reduceDIte, lt_iff_le_not_ge]
  by_cases hi : (i : ℕ) = 0
  · simp only [hi, ↓reduceDIte, p_le_q, h0, zero_le, not_q_le_p, not_false_eq_true, and_self]
  · simp only [hi, ↓reduceDIte, q_le_q, Fin.le_def]
    omega

/-- Covering dimension of a comb with `n + 1` teeth. -/
theorem dim_exact (n : ℕ) (hb : 0 < b) (h0 : ℓ 0 = 0) (hℓ : ∀ i ≤ n, ℓ i < b) :
    ExactCoveringDim n (Comb (n + 1) b ℓ) := by
  refine ⟨⟨p 0⟩, coveringDimLe_of_cover n p fun x => ?_, ?_⟩
  · cases x with
    | p i => exact ⟨i, le_rfl⟩
    | q j => exact ⟨0, by simp [h0]⟩
  · rcases Nat.eq_zero_or_pos n with hn | hn
    · exact Or.inl hn
    refine Or.inr fun hk => ?_
    have := card_le_of_coveringDimLe hk p (fun j y hy => ?_) (fun i j h => by cases h; rfl)
      (fun x => ?_) (q ⟨b - 1, by omega⟩) (fun j => ?_)
    · omega
    · cases y with
      | p i => simpa only [p.injEq, p_le_p] using hy
      | q j => exact absurd hy (not_q_le_p)
    · cases x with
      | p i => exact ⟨i, le_rfl⟩
      | q j => exact ⟨0, by simp [h0]⟩
    · have := hℓ j (by omega)
      simp only [p_le_q]
      omega

/-- Quasi covering dimension of a comb with `n + 1` teeth. -/
theorem quasi_exact (n : ℕ) (hb : 0 < b) (h0 : ℓ 0 = 0) (hℓ : ∀ i ≤ n, ℓ i < b) :
    QuasiCoveringDimLe n (Comb (n + 1) b ℓ) ∧
      (n = 0 ∨ ¬ QuasiCoveringDimLe (n - 1) (Comb (n + 1) b ℓ)) := by
  refine ⟨quasiCoveringDimLe_of_width n fun s hs => ?_, ?_⟩
  · let φ : Comb (n + 1) b ℓ → Fin (n + 1) := fun
      | .p i => i
      | .q _ => 0
    calc s.card ≤ (Finset.univ : Finset (Fin (n + 1))).card := by
          refine Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) ?_
          intro x hx y hy hxy
          by_contra hne
          cases x with
          | p i =>
            cases y with
            | p i' => exact hne (by simpa only [p.injEq, φ] using hxy)
            | q j =>
              have h' : i = 0 := hxy
              exact hs hx hy hne (by subst h'; simp [h0])
          | q j =>
            cases y with
            | p i' =>
              have h' : 0 = i' := hxy
              exact hs hy hx (Ne.symm hne) (by subst h'; simp [h0])
            | q j' =>
              rcases le_total j j' with h | h
              · exact hs hx hy hne (by simpa using h)
              · exact hs hy hx (Ne.symm hne) (by simpa using h)
      _ = n + 1 := by simp
  · rcases Nat.eq_zero_or_pos n with hn | hn
    · exact Or.inl hn
    refine Or.inr fun hk => ?_
    have htop : ∀ j : Fin (n + 1), (p j : Comb (n + 1) b ℓ) ≤ q ⟨b - 1, by omega⟩ := by
      intro j
      have := hℓ j (by omega)
      simp only [p_le_q]
      omega
    have := card_le_of_quasiCoveringDimLe hk p (fun i j h => by simpa using h)
      (fun y => ⟨0, q ⟨b - 1, by omega⟩, htop 0, ?_⟩) (q ⟨b - 1, by omega⟩) htop
    · omega
    · cases y with
      | p i => exact htop i
      | q j => simp only [q_le_q, Fin.le_def]; omega

/-- `Ind (Comb a b ℓ) ≤ L + 1` when `ℓ 0 = 0` and every `ℓ i ≤ L`. -/
theorem largeInd_le (L : ℕ) (ha : 0 < a) (h0 : ℓ 0 = 0) (hL : ∀ i < a, ℓ i ≤ L) :
    LargeInductiveDimLe (L + 1) (Comb a b ℓ) := by
  refine largeInd_succ_of fun F U hF hU hFU ⟨f, hf⟩ => ?_
  obtain ⟨i, hi⟩ : ∃ i, p i ∈ F := by
    cases f with
    | p i => exact ⟨i, hf⟩
    | q j => exact ⟨⟨0, ha⟩, isClosed_iff.1 hF (by simp [h0]) hf⟩
  refine largeInd_le_of_rank L (fun y : frontier U => rank (y : Comb a b ℓ))
    (fun x y hxy => rank_strictMono hxy) fun y => ?_
  obtain ⟨y, hy⟩ := y
  have hyU := ((mem_frontier_iff (isOpen_iff.1 hU)).1 hy).1
  cases y with
  | p => simp only [rank, zero_le]
  | q j =>
    simp only [rank]
    have := hL i i.isLt
    by_contra hcon
    exact hyU (isOpen_iff.1 hU (show (p i : Comb a b ℓ) ≤ q j by simp; omega) (hFU hi))

/-- Lower bound for `Ind (Comb a b ℓ)`: teeth `p (σ 0), …, p (σ (k + 1))` and chain points
`q (τ 1) ≤ ⋯ ≤ q (τ (k + 1))` forming an `IndConfig` give `Ind > k`. -/
theorem not_largeInd (k : ℕ) (σ : ℕ → Fin a) (τ : ℕ → Fin b)
    (hinj : ∀ i ≤ k + 1, ∀ j ≤ k + 1, σ i = σ j → i = j)
    (hle : ∀ i j, 1 ≤ j → j ≤ k + 1 → i ≤ j → ℓ (σ i) ≤ τ j)
    (hnle : ∀ i j, 1 ≤ j → j < i → i ≤ k + 1 → (τ j : ℕ) < ℓ (σ i))
    (hmono : ∀ j j', 1 ≤ j → j ≤ j' → j' ≤ k + 1 → (τ j : ℕ) ≤ τ j') :
    ¬ LargeInductiveDimLe k (Comb a b ℓ) := by
  refine not_largeInd_of_config k (fun i => p (σ i)) (fun j => q (τ j)) ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i _ y hy
    cases y with
    | p i' => simpa only [p.injEq, p_le_p] using hy
    | q j => exact absurd hy not_q_le_p
  · intro i hi j hj h
    exact hinj i hi j hj (by simpa only [p.injEq] using h)
  · intro i j h1 h2 h3
    simpa only [p_le_q] using hle i j h1 h2 h3
  · intro i j h1 h2 h3 h
    have := hnle i j h1 h2 h3
    simp only [p_le_q] at h
    omega
  · intro j j' h1 h2 h3
    exact q_le_q.2 (Fin.le_def.2 (hmono j j' h1 h2 h3))

end Comb

end TopologyByExample.OpenProblems.Solutions.AlexPoset

end
end _Consolidated_009

-- Source: AlexandroffDimension/UpperClosure.lean
section _Consolidated_010

/-!
# Large inductive dimension at a closed set in an upper-set space

In a partial order with the upper-set (Alexandroff) topology, every set `F` has a smallest open
neighbourhood, its upper closure `↑F`. So in the definition of `Ind_F(X) ≤ k + 1` the worst open
set is `U = ↑F`, and the only admissible `V` is then `↑F` itself: `Ind_F(X) ≤ k + 1` holds exactly
when the frontier of `↑F` has `Ind ≤ k` (`largeIndAtClosedLe_succ_iff`), and `Ind_F(X) ≤ 0`
exactly when that frontier is empty (`largeIndAtClosedLe_zero_iff`). Likewise
`Ind(X) ≤ k + 1` as soon as every such frontier has `Ind ≤ k` (`largeInd_succ_of_upperClosure`).

These observations are elementary and the proofs are the agents' own; they are not claimed as new
and have not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.AlexPoset

/-- If `Ind(X) ≤ m` with `m > 0`, then `Ind_F(X) ≤ m` for every closed `F`. -/
theorem largeIndAtClosedLe_of_largeInd {X : Type} [TopologicalSpace X] {m : ℕ} (hm : 0 < m)
    (h : LargeInductiveDimLe m X) {F : Set X} (hF : IsClosed F) : LargeIndAtClosedLe m X F := by
  obtain ⟨k, rfl⟩ : ∃ k, m = k + 1 := ⟨m - 1, by omega⟩
  intro U hU hFU
  obtain ⟨V, hV, hFV, hVU, hfr⟩ := h F U hF hU hFU
  exact ⟨V, hV, hFV, hVU, Or.inr ⟨k.succ_pos, by simpa only [add_tsub_cancel_right] using hfr⟩⟩

variable {α : Type} [PartialOrder α] [TopologicalSpace α] [Topology.IsUpperSet α]

/-- The upper closure of a set is open. -/
theorem isOpen_upperClosure (F : Set α) : IsOpen (upperClosure F : Set α) :=
  isOpen_iff.2 (upperClosure F).upper

/-- An open set containing `F` contains the upper closure of `F`. -/
theorem upperClosure_subset_of_isOpen {F U : Set α} (hU : IsOpen U) (hFU : F ⊆ U) :
    (upperClosure F : Set α) ⊆ U := by
  intro y hy
  obtain ⟨f, hf, hfy⟩ := mem_upperClosure.1 hy
  exact isOpen_iff.1 hU hfy (hFU hf)

/-- An open set between `F` and its upper closure is the upper closure. -/
theorem eq_upperClosure_of_isOpen {F V : Set α} (hV : IsOpen V) (hFV : F ⊆ V)
    (hVW : V ⊆ upperClosure F) : V = upperClosure F :=
  hVW.antisymm (upperClosure_subset_of_isOpen hV hFV)

/-- `Ind_F(X) ≤ k + 1` iff the frontier of the upper closure of `F` has `Ind ≤ k`. -/
theorem largeIndAtClosedLe_succ_iff {F : Set α} {k : ℕ} :
    LargeIndAtClosedLe (k + 1) α F ↔
      LargeInductiveDimLe k (frontier (upperClosure F : Set α)) := by
  constructor
  · intro h
    obtain ⟨V, hV, hFV, hVW, hk⟩ := h _ (isOpen_upperClosure F) subset_upperClosure
    obtain rfl := eq_upperClosure_of_isOpen hV hFV hVW
    rcases hk with ⟨h0, -⟩ | ⟨-, hk⟩
    · omega
    · simpa only [add_tsub_cancel_right] using hk
  · intro h U hU hFU
    exact ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU,
      Or.inr ⟨k.succ_pos, by simpa only [add_tsub_cancel_right] using h⟩⟩

/-- `Ind_F(X) ≤ 0` iff the frontier of the upper closure of `F` is empty. -/
theorem largeIndAtClosedLe_zero_iff {F : Set α} :
    LargeIndAtClosedLe 0 α F ↔ frontier (upperClosure F : Set α) = ∅ := by
  constructor
  · intro h
    obtain ⟨V, hV, hFV, hVW, hk⟩ := h _ (isOpen_upperClosure F) subset_upperClosure
    obtain rfl := eq_upperClosure_of_isOpen hV hFV hVW
    rcases hk with ⟨-, hk⟩ | ⟨h0, -⟩
    · exact hk
    · omega
  · intro h U hU hFU
    exact ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU,
      Or.inl ⟨rfl, h⟩⟩

/-- `Ind(X) ≤ k + 1` as soon as the frontier of the upper closure of every closed set has
`Ind ≤ k`. -/
theorem largeInd_succ_of_upperClosure {k : ℕ}
    (H : ∀ F : Set α, IsClosed F → LargeInductiveDimLe k (frontier (upperClosure F : Set α))) :
    LargeInductiveDimLe (k + 1) α := fun F _ hF hU hFU =>
  ⟨_, isOpen_upperClosure F, subset_upperClosure, upperClosure_subset_of_isOpen hU hFU, H F hF⟩

/-- A configuration `IndConfig k p q` all of whose points lie in a subset `S` gives
`Ind(S) > k`. -/
theorem not_largeInd_subtype_of_config (k : ℕ) (S : Set α) (p q : ℕ → α)
    (hp : ∀ i, p i ∈ S) (hq : ∀ j, q j ∈ S) (hc : IndConfig k p q) :
    ¬ LargeInductiveDimLe k S := by
  refine not_largeInd_of_config k (fun i => ⟨p i, hp i⟩) (fun j => ⟨q j, hq j⟩)
    ⟨?_, ?_, ?_, ?_, ?_⟩
  · intro i hi a ha
    exact Subtype.ext (hc.min i hi a.val ha)
  · intro i hi j hj h
    exact hc.inj i hi j hj (congrArg Subtype.val h)
  · intro i j h1 h2 h3
    exact hc.le i j h1 h2 h3
  · intro i j h1 h2 h3
    exact hc.not_le i j h1 h2 h3
  · intro j j' h1 h2 h3
    exact hc.mono j j' h1 h2 h3

end TopologyByExample.OpenProblems.Solutions.AlexPoset

end
end _Consolidated_010

-- Source: TbeOp4774.lean
section _Consolidated_011

/-!
# TBE-OP-4774: Alexandroff `T₀`-spaces with `dim = m < n = dim_q`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactCoveringAndQuasiDim` (Question 6.11 of the
source): for all positive integers `m < n` there is an Alexandroff `T₀`-space with covering
dimension `dim = m` and quasi covering dimension `dim_q = n`.

The space `Lvl3 m n` is the three-level partial order with `m + 1` minimal points `b i`, above
all of them `n + 1` pairwise incomparable points `a j`, and above everything a top `t`, with
the upper-set topology. Every open cover is refined by the upper closures of the `m + 1`
minimal points, all of which contain `t`, so `dim = m`. The open sets `Ici (a j)` form a finite
open family with dense union (every point lies below `t`), and any refinement with the same
union must contain each `Ici (a j)`, so `t` lies in `n + 1` of its members; and the width of
the order is `n + 1`. Hence `dim_q = n`.

The question is Question 6.11 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The definition of `dim_q` was also compared with the
authors' earlier paper on the quasi covering dimension of finite spaces (Hacettepe Journal of
Mathematics and Statistics).
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4774

/-- The three-level poset: minimal points `b i`, middle points `a j`, a top `t`. -/
inductive Lvl3 (m n : ℕ) : Type
  | b : Fin (m + 1) → Lvl3 m n
  | a : Fin (n + 1) → Lvl3 m n
  | t : Lvl3 m n

namespace Lvl3

variable {m n : ℕ}

/-- The order relation of `Lvl3`. -/
def le : Lvl3 m n → Lvl3 m n → Prop
  | .b i, .b i' => i = i'
  | .b _, .a _ => True
  | .b _, .t => True
  | .a j, .a j' => j = j'
  | .a _, .t => True
  | .t, .t => True
  | _, _ => False

instance : PartialOrder (Lvl3 m n) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; exact h2))
  le_antisymm x y := by
    cases x <;> cases y <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; rfl))

instance : TopologicalSpace (Lvl3 m n) := Topology.upperSet _
instance : Topology.IsUpperSet (Lvl3 m n) := ⟨rfl⟩

/-- The embedding of `Lvl3 m n` into `Fin (m + 1) ⊕ Fin (n + 1) ⊕ Unit`. -/
def toSum : Lvl3 m n → Fin (m + 1) ⊕ Fin (n + 1) ⊕ Unit
  | .b i => .inl i
  | .a j => .inr (.inl j)
  | .t => .inr (.inr ())

instance : Finite (Lvl3 m n) :=
  Finite.of_injective toSum fun x y h => by cases x <;> cases y <;> simp_all [toSum]

/-- Every point lies above a minimal point. -/
theorem b_zero_le (x : Lvl3 m n) : ∃ i, b i ≤ x := by
  cases x with
  | b i => exact ⟨i, le_rfl⟩
  | a j => exact ⟨0, trivial⟩
  | t => exact ⟨0, trivial⟩

/-- `t` is the top. -/
theorem le_t (x : Lvl3 m n) : x ≤ t := by
  cases x <;> trivial

end Lvl3

open Lvl3

/-- `dim (Lvl3 m n) = m`. -/
theorem dim_exact (m n : ℕ) : ExactCoveringDim m (Lvl3 m n) := by
  refine ⟨⟨t⟩, coveringDimLe_of_cover m b b_zero_le, ?_⟩
  rcases Nat.eq_zero_or_pos m with hm | hm
  · exact Or.inl hm
  refine Or.inr fun hk => ?_
  have := card_le_of_coveringDimLe hk b (fun j y hy => ?_) (fun i j h => by cases h; rfl)
    b_zero_le t fun j => le_t _
  · omega
  · cases y with
    | b i => exact congrArg b hy
    | a _ => exact hy.elim
    | t => exact hy.elim

/-- `dim_q (Lvl3 m n) = n` when `m ≤ n`. -/
theorem quasi_exact (m n : ℕ) (hmn : m ≤ n) :
    QuasiCoveringDimLe n (Lvl3 m n) ∧ (n = 0 ∨ ¬ QuasiCoveringDimLe (n - 1) (Lvl3 m n)) := by
  refine ⟨quasiCoveringDimLe_of_width n fun s hs => ?_, ?_⟩
  · let φ : Lvl3 m n → Fin (n + 1) := fun
      | .b i => ⟨i, by omega⟩
      | .a j => j
      | .t => 0
    calc s.card ≤ (Finset.univ : Finset (Fin (n + 1))).card := by
          refine Finset.card_le_card_of_injOn φ (fun _ _ => Finset.mem_univ _) ?_
          intro x hx y hy hxy
          by_contra hne
          have hcmp : ¬ (x ≤ y ∨ y ≤ x) := by
            rintro (h | h)
            · exact hs hx hy hne h
            · exact hs hy hx (Ne.symm hne) h
          apply hcmp
          cases x with
          | b i => cases y with
            | b i' =>
              have h' := congrArg Fin.val hxy
              exact absurd (congrArg b (Fin.ext (by simpa only [φ] using h'))) hne
            | _ => left; trivial
          | a j => cases y with
            | b _ => right; trivial
            | a j' => exact absurd (congrArg a hxy) hne
            | t => left; trivial
          | t => right; exact le_t _
      _ = n + 1 := by simp
  · rcases Nat.eq_zero_or_pos n with hn | hn
    · exact Or.inl hn
    refine Or.inr fun hk => ?_
    have := card_le_of_quasiCoveringDimLe hk a (fun i j h => h)
      (fun y => ⟨0, t, le_t _, le_t y⟩) t fun j => le_t _
    omega

/-- Every pair `dim = m < n = dim_q` of positive integers is realised by an Alexandroff
`T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactCoveringAndQuasiDim := fun m n _ hmn =>
  ⟨Lvl3 m n, inferInstance, isAlexandroffSpace, inferInstance, dim_exact m n,
    (quasi_exact m n hmn.le).1, (quasi_exact m n hmn.le).2.resolve_left (by omega)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4774

end
end _Consolidated_011

-- Source: TbeOp4777.lean
section _Consolidated_012

/-!
# TBE-OP-4777: relative covering dimensions `dim(Q, X) = m ≤ dim*(Q, X) = n ≤ r-dim(Q, X) = k`

We prove `QagtPartQ3.GeorgiouAlexandroffT0ExactRelativeCoveringDims` (Question 5.17 of the
source): for all positive integers `m ≤ n ≤ k` there are an Alexandroff `T₀`-space `X` and
`Q ⊆ X` with `dim(Q, X) = m`, `dim*(Q, X) = n` and `r-dim(Q, X) = k`.

The space `Rel m n k` is a partial order with the upper-set topology, with two components:

* points `a' 0, …, a' m` below a point `y`;
* minimal points `b 0, …, b n`, points `a 0, …, a k` with `b l ≤ a i` exactly when
  `l = min i n`, and a top `t` above all the `b l` and `a i`.

`Q` consists of the `a' i`, `y` and the `a i`. Refining by the upper closures of the minimal
points of `Q` gives `r-dim ≤ k` (the worst point is `t`) and `dim ≤ m` (on `Q` the worst point
is `y`); refining by the upper closures of the `a' i` and the `b l` gives `dim* ≤ n` (the worst
point is `t`). For the lower bounds: the family `Ici (a i)` together with the first component
covers `Q`, and any refinement covering `Q` contains `k + 1` sets through `t`; the open cover of
`X` by the `Ici (b l)` and the first component forces `n + 1` sets through `t`; the open cover
of `X` by the `Ici (a' i)` and the second component forces `m + 1` sets through `y`.

The question is Question 5.17 of the survey *Dimension theory and Alexandroff topological spaces* by
D. N. Georgiou, Y. Hattori, A. C. Megaritis and F. Sereti (Questions and Answers in General Topology
42 (2024)), where it is posed for arbitrary Alexandroff `T₀`-spaces, finite ones included; the
statement was compared with that paper. The definitions of `dim(Q, X)`, `dim*(Q, X)` and
`r-dim(Q, X)` were compared with Definitions 5.14, 5.15 and 5.1 there.
No published answer was found. The construction is the agents' own; it is not claimed as new (it may
well be known), and it has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.AlexPoset

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4777

/-- Counting the members of an appended family `Fin.append f g` containing a point, when no
point lies above both a member of `f` and a member of `g`. -/
theorem ncard_append_le {β : Type*} [LE β] {N₁ N₂ K : ℕ} (f : Fin N₁ → β) (g : Fin N₂ → β)
    (x : β) (π₁ : Fin N₁ → Fin K) (π₂ : Fin N₂ → Fin K) (h₁ : InjOn π₁ {i | f i ≤ x})
    (h₂ : InjOn π₂ {j | g j ≤ x}) (hfg : ∀ i j, f i ≤ x → g j ≤ x → False) :
    {j | Fin.append f g j ≤ x}.ncard ≤ K := by
  refine (ncard_le_ncard_of_injOn (Fin.addCases π₁ π₂) (fun _ _ => mem_univ _) ?_).trans
    (by simp only [ncard_univ, Nat.card_eq_fintype_card, Fintype.card_fin, Std.le_refl])
  intro j hj j' hj' heq
  induction j using Fin.addCases with
  | left i =>
    induction j' using Fin.addCases with
    | left i' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.addCases_left] at hj hj' heq
      rw [h₁ hj hj' heq]
    | right j' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.append_right] at hj hj'
      exact (hfg _ _ hj hj').elim
  | right i =>
    induction j' using Fin.addCases with
    | left i' =>
      simp only [mem_ofPred_eq, Fin.append_left, Fin.append_right] at hj hj'
      exact (hfg _ _ hj' hj).elim
    | right j' =>
      simp only [mem_ofPred_eq, Fin.append_right, Fin.addCases_right] at hj hj' heq
      rw [h₂ hj hj' heq]

/-- The two-component poset of this file. -/
inductive Rel (m n k : ℕ) : Type
  | a' : Fin (m + 1) → Rel m n k
  | y : Rel m n k
  | b : Fin (n + 1) → Rel m n k
  | a : Fin (k + 1) → Rel m n k
  | t : Rel m n k

namespace Rel

variable {m n k : ℕ}

/-- The order relation of `Rel`. -/
def le : Rel m n k → Rel m n k → Prop
  | .a' i, .a' i' => i = i'
  | .a' _, .y => True
  | .y, .y => True
  | .b l, .b l' => l = l'
  | .b l, .a i => (l : ℕ) = min (i : ℕ) n
  | .b _, .t => True
  | .a i, .a i' => i = i'
  | .a _, .t => True
  | .t, .t => True
  | _, _ => False

instance : PartialOrder (Rel m n k) where
  le := le
  le_refl x := by cases x <;> simp [le]
  le_trans x₁ x₂ x₃ := by
    cases x₁ <;> cases x₂ <;> cases x₃ <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; exact h2) | (subst h2; exact h1))
  le_antisymm x₁ x₂ := by
    cases x₁ <;> cases x₂ <;> simp only [le] <;> intro h1 h2 <;>
      (first | trivial | (subst h1; rfl))

instance : TopologicalSpace (Rel m n k) := Topology.upperSet _
instance : Topology.IsUpperSet (Rel m n k) := ⟨rfl⟩

/-- The points `a' i` form an antichain. -/
@[simp] theorem a'_le_a' {i i' : Fin (m + 1)} : (a' i : Rel m n k) ≤ a' i' ↔ i = i' := Iff.rfl
/-- `y` lies above every `a' i`. -/
@[simp] theorem a'_le_y {i : Fin (m + 1)} : (a' i : Rel m n k) ≤ y := trivial
/-- `b l ≤ a i` iff `l = min i n`. -/
@[simp] theorem b_le_a {l : Fin (n + 1)} {i : Fin (k + 1)} :
    (b l : Rel m n k) ≤ a i ↔ (l : ℕ) = min (i : ℕ) n := Iff.rfl
/-- The points `a i` form an antichain. -/
@[simp] theorem a_le_a {i i' : Fin (k + 1)} : (a i : Rel m n k) ≤ a i' ↔ i = i' := Iff.rfl
/-- `t` lies above every `a i`. -/
@[simp] theorem a_le_t {i : Fin (k + 1)} : (a i : Rel m n k) ≤ t := trivial
/-- `t` lies above every `b l`. -/
@[simp] theorem b_le_t {l : Fin (n + 1)} : (b l : Rel m n k) ≤ t := trivial

/-- No point lies above an `a' i` and an `a j`. -/
theorem not_a'_a {i : Fin (m + 1)} {j : Fin (k + 1)} {x : Rel m n k} (h₁ : a' i ≤ x)
    (h₂ : a j ≤ x) : False := by
  cases x <;> first | exact h₁ | exact h₂

/-- No point lies above an `a' i` and a `b l`. -/
theorem not_a'_b {i : Fin (m + 1)} {l : Fin (n + 1)} {x : Rel m n k} (h₁ : a' i ≤ x)
    (h₂ : b l ≤ x) : False := by
  cases x <;> first | exact h₁ | exact h₂

/-- The subset `Q`: the points `a' i`, `y` and `a i`. -/
def inQ : Rel m n k → Prop
  | .a' _ => True
  | .y => True
  | .a _ => True
  | _ => False

/-- The first component. -/
def inC₁ : Rel m n k → Prop
  | .a' _ => True
  | .y => True
  | _ => False

/-- The second component. -/
def inC₂ : Rel m n k → Prop
  | .a' _ => False
  | .y => False
  | _ => True

/-- The first component is open. -/
theorem isOpen_C₁ : IsOpen {x : Rel m n k | inC₁ x} :=
  isOpen_iff.2 fun x z hxz hx => by
    cases x <;> cases z <;> trivial

/-- The second component is open. -/
theorem isOpen_C₂ : IsOpen {x : Rel m n k | inC₂ x} :=
  isOpen_iff.2 fun x z hxz hx => by
    cases x <;> cases z <;> trivial

end Rel

open Rel

variable {m n k : ℕ}

/-- The subset `Q` of `Rel m n k`. -/
def Q : Set (Rel m n k) := {x | inQ x}

/-- The minimal points of `Q`: the `a' i` followed by the `a i`. -/
def c : Fin (m + 1 + (k + 1)) → Rel m n k := Fin.append (fun i => a' i) (fun i => a i)

/-- The `a' i` followed by the `b l`. -/
def c' : Fin (m + 1 + (n + 1)) → Rel m n k := Fin.append (fun i => a' i) (fun l => b l)

/-- The points `c j` lie in `Q`. -/
theorem c_mem_Q (j : Fin (m + 1 + (k + 1))) : (c j : Rel m n k) ∈ Q := by
  induction j using Fin.addCases <;> simp [c, Q, inQ]

/-- Every point of `Q` lies above some `c j`. -/
theorem Q_subset_c : (Q : Set (Rel m n k)) ⊆ ⋃ j, Ici (c j) := by
  intro z hz
  simp only [mem_iUnion, mem_Ici]
  cases z with
  | a' i => exact ⟨Fin.castAdd _ i, by simp [c]⟩
  | y => exact ⟨Fin.castAdd _ 0, by simp [c]⟩
  | b _ => exact hz.elim
  | a i => exact ⟨Fin.natAdd _ i, by simp only [c, Fin.append_right, Std.le_refl]⟩
  | t => exact hz.elim

/-- `r-dim(Q, X) ≤ k`. -/
theorem relRDimLe (hmk : m ≤ k) : RelRDimLe k (Q : Set (Rel m n k)) := by
  intro r U hU hQ
  have hmem : ∀ j, ∃ i, c j ∈ U i := fun j => by simpa only [mem_iUnion] using hQ (c_mem_Q j)
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz (hi j)⟩, Q_subset_c, fun x => ?_⟩
  exact ncard_append_le _ _ x (Fin.castLE (by omega)) (Fin.castLE le_rfl)
    ((Fin.castLE_injective _).injOn) ((Fin.castLE_injective _).injOn)
    fun _ _ h₁ h₂ => not_a'_a h₁ h₂

/-- `dim*(Q, X) ≤ n`. -/
theorem relDimStarLe (hmn : m ≤ n) : RelDimStarLe n (Q : Set (Rel m n k)) := by
  intro r U hU hcov
  have hmem : ∀ j, ∃ i, c' j ∈ U i := fun j => by
    have : c' j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa only [mem_iUnion] using this
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c' j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz (hi j)⟩, fun z hz => ?_, fun x => ?_⟩
  · simp only [mem_iUnion, mem_Ici]
    cases z with
    | a' i => exact ⟨Fin.castAdd _ i, by simp [c']⟩
    | y => exact ⟨Fin.castAdd _ 0, by simp [c']⟩
    | b _ => exact hz.elim
    | a i => exact ⟨Fin.natAdd _ ⟨min i n, by omega⟩, by rw [c', Fin.append_right]; rfl⟩
    | t => exact hz.elim
  · exact ncard_append_le _ _ x (Fin.castLE (by omega)) (Fin.castLE le_rfl)
      ((Fin.castLE_injective _).injOn) ((Fin.castLE_injective _).injOn)
      fun _ _ h₁ h₂ => not_a'_b h₁ h₂

/-- `dim(Q, X) ≤ m`. -/
theorem relDimLe : RelDimLe m (Q : Set (Rel m n k)) := by
  intro r U hU hcov
  have hmem : ∀ j, ∃ i, c j ∈ U i := fun j => by
    have : c j ∈ ⋃ i, U i := hcov ▸ mem_univ _
    simpa only [mem_iUnion] using this
  choose i hi using hmem
  refine ⟨_, fun j => Ici (c j), fun j => ⟨isOpen_iff.2 (IsUpperSet.Ici _), i j,
    fun z hz => isOpen_iff.1 (hU _) hz.2 (hi j)⟩, Q_subset_c, fun x hx => ?_⟩
  cases x with
  | a' i₀ =>
    refine ncard_append_le _ _ _ id (fun _ => 0) Function.injective_id.injOn (fun j hj => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    exact (show False from hj).elim
  | y =>
    refine ncard_append_le _ _ _ id (fun _ => 0) Function.injective_id.injOn (fun j hj => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    exact (show False from hj).elim
  | b _ => exact hx.elim
  | a i₀ =>
    refine ncard_append_le _ _ _ id (fun _ => 0) (fun j hj => ?_) (fun j hj j' hj' _ => ?_)
      fun _ _ h₁ h₂ => not_a'_a h₁ h₂
    · exact (show False from hj).elim
    · exact (show j = i₀ from hj).trans (show j' = i₀ from hj').symm
  | t => exact hx.elim

/-- `r-dim(Q, X) > k - 1`. -/
theorem not_relRDimLe (hk : 0 < k) : ¬ RelRDimLe (k - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (k + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < k + 1 then Ici (a ⟨i, hi⟩) else {x | inC₁ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < k + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₁
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (k + 2) U hUo fun z hz => by
    simp only [mem_iUnion]
    cases z with
    | a' _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | y => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | b _ => exact hz.elim
    | a i => exact ⟨⟨i, by omega⟩, by simp [U, Nat.lt_succ_iff.mp i.isLt]⟩
    | t => exact hz.elim
  have := card_le_ncard_of_refines (fun i : Fin (k + 1) => (a i : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa using hVQ (show (a j : Rel m n k) ∈ Q from trivial)) t fun _ => a_le_t
  · have := hord t
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · by_cases hi : (i : ℕ) < k + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, a_le_a] at hj hj'
      exact hj.symm.trans hj'
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- `dim*(Q, X) > n - 1`. -/
theorem not_relDimStarLe (hn : 0 < n) (hnk : n ≤ k) :
    ¬ RelDimStarLe (n - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (n + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < n + 1 then Ici (b ⟨i, hi⟩) else {x | inC₁ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < n + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₁
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun z => ?_
    simp only [mem_iUnion]
    cases z with
    | a' _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | y => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | b l => exact ⟨⟨l, by omega⟩, by simp [U, Nat.lt_succ_iff.mp l.isLt]⟩
    | a i => exact ⟨⟨min i n, by omega⟩, by simp [U]⟩
    | t => exact ⟨0, by simp [U]⟩
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (n + 2) U hUo hUcov
  have := card_le_ncard_of_refines (fun l : Fin (n + 1) => (a ⟨l, by omega⟩ : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa using hVQ (show (a ⟨j, by omega⟩ : Rel m n k) ∈ Q from trivial)) t
    fun _ => a_le_t
  · have := hord t
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi hj⟩
  · by_cases hi : (i : ℕ) < n + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, b_le_a] at hj hj'
      ext
      omega
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- `dim(Q, X) > m - 1`. -/
theorem not_relDimLe (hm : 0 < m) : ¬ RelDimLe (m - 1) (Q : Set (Rel m n k)) := by
  intro h
  let U : Fin (m + 2) → Set (Rel m n k) := fun i =>
    if hi : (i : ℕ) < m + 1 then Ici (a' ⟨i, hi⟩) else {x | inC₂ x}
  have hUo : ∀ i, IsOpen (U i) := fun i => by
    by_cases hi : (i : ℕ) < m + 1
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_iff.2 (IsUpperSet.Ici _)
    · simp only [U, hi, ↓reduceDIte]
      exact isOpen_C₂
  have hUcov : ⋃ i, U i = univ := by
    refine eq_univ_of_forall fun z => ?_
    simp only [mem_iUnion]
    cases z with
    | a' i => exact ⟨⟨i, by omega⟩, by simp [U, Nat.lt_succ_iff.mp i.isLt]⟩
    | y => exact ⟨0, by simp [U]⟩
    | b _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | a _ => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
    | t => exact ⟨Fin.last _, by simp only [U, Fin.val_last, lt_irrefl, ↓reduceDIte]; trivial⟩
  obtain ⟨M, V, hV, hVQ, hord⟩ := h (m + 2) U hUo hUcov
  have := card_le_ncard_of_refines (fun i : Fin (m + 1) => (a' i : Rel m n k)) V U
    (fun l => isOpen_iff.1 (hV l).1) (fun l => ?_) (fun i j j' hj hj' => ?_)
    (fun j => by simpa only [mem_iUnion] using hVQ (show (a' j : Rel m n k) ∈ Q from trivial)) y
    fun _ => a'_le_y
  · have := hord y (show (y : Rel m n k) ∈ Q from trivial)
    omega
  · obtain ⟨i, hi⟩ := (hV l).2
    exact ⟨i, fun j hj => hi ⟨trivial, hj⟩⟩
  · by_cases hi : (i : ℕ) < m + 1
    · simp only [U, hi, ↓reduceDIte, mem_Ici, a'_le_a'] at hj hj'
      exact hj.symm.trans hj'
    · simp only [U, hi, ↓reduceDIte, mem_ofPred_eq] at hj
      exact hj.elim

/-- Every triple `dim(Q, X) = m ≤ dim*(Q, X) = n ≤ r-dim(Q, X) = k` of positive integers is
realised by a subset of an Alexandroff `T₀`-space. -/
theorem proved : GeorgiouAlexandroffT0ExactRelativeCoveringDims := fun m n k hm hmn hnk =>
  ⟨Rel m n k, inferInstance, Q, isAlexandroffSpace, inferInstance, relDimLe, not_relDimLe hm,
    relDimStarLe hmn, not_relDimStarLe (by omega) hnk, relRDimLe (hmn.trans hnk),
    not_relRDimLe (by omega)⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp4777

end
end _Consolidated_012

-- Source: TbeOp3136.lean
section _Consolidated_013

/-!
# Separability of uniformly dense subspaces does not imply countable tightness

A uniformly dense subspace of a separable Cₚ(X) is separable: approximate each member
of a countable dense set by a sequence from the subspace. Take X to be the discrete
real line. Its pointwise function space is separable because ordinary continuous
real functions can interpolate arbitrary values at finitely many reals. Countable
tightness would imply that the uncountable discrete domain is Lindelöf.

This answers Problem 18 of V. V. Tkachuk's *Cₚ-theory in 2022*,
Questions and Answers in General Topology 41 (2023), p. 84.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3136

open Set Function Filter Topology TopologicalSpace QagtPartQ3

/-- Uniformly dense subspaces of a separable pointwise function space are separable. -/
theorem separable_of_uniformlyDense {X : Type} [TopologicalSpace X] [SeparableSpace (CpSpace X)]
    {D : Set (CpSpace X)} (hd : IsUniformlyDenseInCp D) : SeparableSpace D := by
  have : Nonempty (CpSpace X) := ⟨⟨fun _ => 0, continuous_const⟩⟩
  obtain ⟨a, ha⟩ := exists_dense_seq (CpSpace X)
  choose g hg hgε using fun n (m : ℕ) => hd (a n) (1 / (m + 1 : ℝ)) Nat.one_div_pos_of_nat
  let q (p : ℕ × ℕ) : D := ⟨g p.1 p.2, hg p.1 p.2⟩
  have hlim (n) : Tendsto (g n) atTop (𝓝 (a n)) := by
    apply tendsto_subtype_rng.mpr
    refine tendsto_pi_nhds.mpr fun x => Metric.tendsto_nhds.mpr fun ε hε => ?_
    filter_upwards [(tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).eventually_lt_const hε]
      with m hm
    exact (hgε n m x).trans hm
  have hqd : DenseRange q := by
    intro d
    rw [closure_subtype]
    refine ha.induction_on (p := fun t => t ∈ closure (Subtype.val '' range q)) d.val
      isClosed_closure ?_
    intro n
    apply mem_closure_of_tendsto (hlim n)
    exact Eventually.of_forall fun m => mem_image_of_mem _ (mem_range_self (f := q) (n, m))
  exact SeparableSpace.of_denseRange q hqd

private theorem real_power_separable : SeparableSpace (ℝ → ℝ) := by
  let j (f : C(ℝ, ℝ)) := (f : ℝ → ℝ)
  have hj : DenseRange j := by
    refine dense_iff_inter_open.mpr fun U hU ⟨f, hf⟩ => ?_
    obtain ⟨s, V, hV, hVU⟩ := isOpen_pi_iff.mp hU f hf
    have : Finite (s : Set ℝ) := s.finite_toSet.to_subtype
    let v : C((s : Set ℝ), ℝ) := ⟨fun x => f x.val, continuous_of_discreteTopology⟩
    obtain ⟨F, hF⟩ := v.exists_restrict_eq s.finite_toSet.isClosed
    refine ⟨j F, hVU (fun x hx => ?_), ⟨F, rfl⟩⟩
    have he := congrArg (fun c : C((s : Set ℝ), ℝ) => c ⟨x, hx⟩) hF
    exact (show j F x = f x from he) ▸ (hV x hx).2
  exact hj.separableSpace (continuous_pi fun x => continuous_eval_const x)

/-- For the discrete real domain every uniformly dense subspace is separable,
although its pointwise function space has uncountable tightness. -/
theorem disproved : ¬ TkachukAllUniformlyDenseSeparableImpliesCountableTightness := by
  let X := WithDiscreteTopology ℝ
  let e := WithTopology.equiv ℝ ⊥
  let j (f : ℝ → ℝ) : CpSpace X := ⟨fun x => f (e x), continuous_of_discreteTopology⟩
  have hj : Continuous j := (continuous_pi fun x => continuous_apply (e x)).subtype_mk _
  have hsur : Surjective j := fun f => ⟨f.val ∘ e.symm, Subtype.ext (by funext x; simp [j])⟩
  have := real_power_separable
  have : SeparableSpace (CpSpace X) := hsur.denseRange.separableSpace hj
  intro h
  exact DiscreteReals.not_lindelofSpace (lindelofSpace_of_countablyTight_cp
    (h X inferInstance (fun _ => separable_of_uniformlyDense)))

end TopologyByExample.OpenProblems.Solutions.TbeOp3136

end
end _Consolidated_013

-- Source: TbeOp5792.lean
section _Consolidated_014

/-!
# A nowhere dense slice and a transverse arc cannot lie in a group subspace

Take the union of the middle slice in coordinate zero and the arc on which every
other coordinate is one. Following the truncation argument of
TBE-OP-0467, assume both lie in a group subspace. Translate the arc by the group difference
between a retraction to the middle slice and its truncation in one distant coordinate.
The translation moves the zeroth coordinate by less than a quarter, uniformly on the cube.

Use the zeroth coordinate of a test self-map as a parameter along the arc. Its fixed-point
equation forces the translated point onto the middle slice. The other coordinates then force
the translated point to equal the retraction. Group cancellation would make the truncated point
equal a point of the arc, although their distant coordinates are zero and one.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Function Topology
open scoped unitInterval
open TopologyByExample.OpenProblems.QagtPartQ3

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5792

private abbrev Q := ℕ → I
private noncomputable def half : I := ⟨1 / 2, by constructor <;> norm_num⟩
private def sheet (i : ℕ) (c : I) : Set Q := {x | x i = c}

private theorem closed_sheet (i : ℕ) (c : I) : IsClosed (sheet i c) :=
  isClosed_eq (continuous_apply _) continuous_const

private theorem thin_sheet (i : ℕ) (c : I) : IsNowhereDense (sheet i c) := by
  rw [IsNowhereDense, (closed_sheet i c).closure_eq]
  change interior ((Function.eval i : Q → I) ⁻¹' {c}) = ∅
  rw [← (isOpenMap_eval i).preimage_interior_eq_interior_preimage (continuous_apply i),
    interior_singleton]
  rfl

private def pin (x : Q) (v : I) : Q := Function.update x 0 v
private theorem continuous_pin : Continuous (fun p : Q × I ↦ pin p.1 p.2) := continuous_update 0

private def edge (t : I) : Q := pin (fun _ ↦ 1) t
private noncomputable def cross : Set Q := sheet 0 half ∪ range edge

private theorem closed_edge : IsClosed (range edge) := (isCompact_range
  (continuous_pin.comp (continuous_const.prodMk continuous_id) : Continuous edge)).isClosed

private theorem thin_edge : IsNowhereDense (range edge) := by
  apply (thin_sheet 1 1).mono
  rintro _ ⟨t, rfl⟩
  norm_num [sheet, edge, pin]

private theorem no_group : ¬ IsGroupwiseEmbedded cross := by
  classical
  rintro ⟨Z, incl, grp, hgrp⟩
  let R (x : Q) : Z := ⟨pin x half, incl (.inl (by simp [sheet, pin]))⟩
  let E (p : Q × Q) : Z := ⟨pin (fun i ↦ min (p.2 i) (p.1 i)) half,
    incl (.inl (by simp only [sheet, pin, mem_ofPred_eq, update_self]))⟩
  let Y (x : Q) : Z := ⟨pin (fun _ ↦ 1) (x 0), incl (.inr ⟨x 0, rfl⟩)⟩
  have hR : Continuous R := (continuous_pin.comp
    (continuous_id.prodMk continuous_const)).subtype_mk _
  have hE : Continuous E := by
    have hm : Continuous (fun p : Q × Q ↦ fun i ↦ min (p.2 i) (p.1 i)) :=
      continuous_pi fun i ↦
        ((continuous_apply i).comp continuous_snd).min ((continuous_apply i).comp continuous_fst)
    exact (continuous_pin.comp (hm.prodMk continuous_const)).subtype_mk _
  have hY : Continuous Y := (continuous_pin.comp
    (continuous_const.prodMk (continuous_apply 0))).subtype_mk _
  let H (p : Q × Q) : Z := R p.2 * (E p)⁻¹ * Y p.2
  have hH : Continuous H := ((hR.comp continuous_snd).mul hE.inv).mul (hY.comp continuous_snd)
  let top : Q := fun _ ↦ 1
  have same (x : Q) : E (top, x) = R x := by
    apply Subtype.ext
    change pin (fun i ↦ min (x i) 1) half = pin x half
    congr 1
    funext i
    exact min_eq_left (x i).property.2
  let err (p : Q × Q) : ℝ := ((H p).val 0).val - (p.2 0).val
  have herr : Continuous err := (continuous_subtypeVal.comp ((continuous_apply 0).comp
    (continuous_subtypeVal.comp hH))).sub (continuous_subtypeVal.comp
    ((continuous_apply 0).comp continuous_snd))
  let O : Set (Q × Q) := err ⁻¹' Ioo (-(1 / 4)) (1 / 4)
  have hin : ({top} : Set Q) ×ˢ univ ⊆ O := by
    rintro ⟨s,x⟩ ⟨hs,-⟩
    change s = top at hs
    subst s
    change (((R x * (E (top, x))⁻¹ * Y x).val 0).val - (x 0).val) ∈ Ioo (-(1 / 4)) (1 / 4)
    rw [same, mul_inv_cancel, one_mul]
    norm_num [Y, pin]
  obtain ⟨U, V, hU, _, hu, hv, tube⟩ :=
    generalized_tube_lemma isCompact_singleton isCompact_univ (isOpen_Ioo.preimage herr) hin
  let mask (n i : ℕ) : I := if i = n + 2 then 0 else 1
  have lim : Tendsto mask atTop (𝓝 top) := by
    apply tendsto_pi_nhds.mpr
    intro i
    apply tendsto_const_nhds.congr'
    filter_upwards [eventually_ge_atTop i] with n hn
    simp only [show i ≠ n + 2 by omega, ↓reduceIte, top, mask]
  have hm : ∀ᶠ n in atTop, mask n ∈ U := lim (hU.mem_nhds (hu (mem_singleton _)))
  obtain ⟨n, hn⟩ := hm.exists
  let A (x : Q) := H (mask n, x)
  have hA : Continuous A := hH.comp (continuous_const.prodMk continuous_id)
  have small (x : Q) : err (mask n, x) ∈ Ioo (-(1 / 4)) (1 / 4) :=
    tube ⟨hn, hv (mem_univ x)⟩
  let feedback (x : Q) : I := ⟨1 / 2 - err (mask n, x), by
    obtain ⟨hl, hr⟩ := small x
    constructor <;> linarith⟩
  have hfb : Continuous feedback := (continuous_const.sub
    (herr.comp (continuous_const.prodMk continuous_id))).subtype_mk _
  let F (x : Q) := pin (A x).val (feedback x)
  have hF : Continuous F := continuous_pin.comp ((continuous_subtypeVal.comp hA).prodMk hfb)
  obtain ⟨x, hx⟩ := PolishSpaces.fixedPointProperty_hilbertCube.out F hF
  have hzero := congrArg (fun z : Q ↦ (z 0).val) hx
  change (pin (A x).val (feedback x) 0).val = (x 0).val at hzero
  simp only [pin, Function.update_self] at hzero
  change 1 / 2 - (((A x).val 0).val - (x 0).val) = (x 0).val at hzero
  have heq : R x * (E (mask n, x))⁻¹ * Y x = R x := by
    apply Subtype.ext
    funext i
    by_cases hi : i = 0
    · subst i
      apply Subtype.ext
      change ((A x).val 0).val = (pin x half 0).val
      simp only [pin, Function.update_self]
      change _ = 1 / 2
      linarith
    · have h := congrFun hx i
      change pin (A x).val (feedback x) i = x i at h
      change (A x).val i = pin x half i
      simpa only [pin, ne_eq, hi, not_false_eq_true, update_of_ne] using h
  have hc : (E (mask n, x))⁻¹ * Y x = 1 := by
    apply mul_left_cancel (a := R x)
    rwa [← mul_assoc, mul_one]
  have he : Y x = E (mask n, x) := by simpa using congrArg (fun z : Z ↦ E (mask n, x) * z) hc
  have bad := congrArg (fun z : Z ↦ (z.val (n + 2)).val) he
  simp [Y, E, pin, mask] at bad

/-- The middle slice together with the transverse edge refutes the nowhere dense assertion. -/
theorem disproved : ¬ ArhangelskiiVanMillHilbertCubeNowhereDenseClosedGroupwise := by
  intro h
  have hc : IsClosed cross := (closed_sheet 0 half).union closed_edge
  have thin : IsNowhereDense cross := (thin_sheet 0 half).union thin_edge
  exact no_group (h cross hc (by simpa only [IsNowhereDense, hc.closure_eq] using thin))

private theorem two_pieces :
    IsGroupwiseEmbedded (sheet 0 half) ∧ IsGroupwiseEmbedded (range edge) := by
  obtain ⟨f, hf, cover⟩ := HilbertCubeSlices.exists_embedding half (by norm_num [half])
  obtain ⟨Z, hin, group⟩ := HilbertCubeSlices.groupwiseEmbedded_pseudoInterior f hf
  refine ⟨⟨Z, cover.trans hin, group⟩, ?_⟩
  obtain ⟨g, hg, all⟩ := HilbertCubeSlices.exists_embedding 1 (by norm_num)
  let e : Q ≃ₜ Q := Homeomorph.piCongrLeft (Y := fun _ : ℕ ↦ I) (Equiv.swap 0 1)
  obtain ⟨W, hw, grp⟩ :=
    HilbertCubeSlices.groupwiseEmbedded_pseudoInterior (e ∘ g) (e.isEmbedding.comp hg)
  refine ⟨W, fun z hz ↦ hw ?_, grp⟩
  have hone : z 1 = 1 := by
    obtain ⟨u, rfl⟩ := hz
    norm_num [edge, pin]
  have hzero : (e.symm z) 0 = 1 := by
    simpa [e, Homeomorph.piCongrLeft_symm_apply] using hone
  obtain ⟨x, hx, he⟩ := all hzero
  exact ⟨x, hx, by simp only [comp_apply, he, Homeomorph.apply_symm_apply]⟩

/-- In the Hilbert cube, two compact groupwise embedded subspaces can have a union that
is not groupwise embedded (Arhangel’skii and van Mill, Question 4.4). -/
theorem finite_union_disproved : ¬ ArhangelskiiVanMillGroupwiseEmbeddedUnion := by
  intro h
  exact no_group (h ℕ _ _ inferInstance (closed_sheet 0 half).isCompact closed_edge.isCompact
    two_pieces.1 two_pieces.2)

end TopologyByExample.OpenProblems.Solutions.TbeOp5792

end
end _Consolidated_014

-- Source: DisjointLocalPiBase/Basic.lean
section _Consolidated_015

/-!
# Disjoint local `π`-bases

A point `x` of a space `X` has a *disjoint local `π`-base* (`HasDisjointLocalPiBase`) if some
local `π`-base at `x` (`TopologyByExample.Sapirovskii.IsLocalPiBase`: nonempty open sets, one
inside every neighbourhood of `x`) consists of pairwise disjoint sets.

* `not_isCellularCompact_compl_singleton`: if `X` is Hausdorff, `p` is not isolated and `p`
  has a disjoint local `π`-base, then `X \ {p}` is not cellular-compact. This is the half of
  Theorem 5.53(f) of V. V. Tkachuk, *`C_p`-theory in 2022*, Questions and Answers in General
  Topology 41 (2023) (statement read; it is credited there to Tkachuk and Wilson, Acta Math.
  Hungarica 159 (2019), which was not read) needed here. The proof is the agents' own.
* `hasDisjointLocalPiBase_of_piNetwork`: in a compact space, let `F i` (`i` in a countable
  well-ordered set `I`) be continuous real functions and let `zSet F i` be the set where
  `F j = 0` for `j ≤ i` and `F j = 1` for `i < j`. If every `zSet F i` is nonempty and every
  neighbourhood of `x` contains one of them, then `x` has a disjoint local `π`-base. This plays
  the role of Proposition 3.1 of H. Barriga-Acosta and A. Dow, *Discrete selectivity and disjoint
  local `π`-bases* (preprint dated July 22, 2025; read in full), which treats `ω`-indexed free
  sequences of closed `G_δ` sets. The route here is the agents' own: the sets `zSet F i` are the
  fibres of `y ↦ (F j y)_j` over the points `e i` of the metrizable cube `I → ℝ`, these points
  form a discrete set, and disjoint balls around them are pulled back
  (`hasDisjointLocalPiBase_of_isolated`).

Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology Metric

namespace TopologyByExample.DisjointLocalPiBase

variable {X : Type*} [TopologicalSpace X]

/-- A point `x` has a *disjoint local `π`-base*: a local `π`-base at `x` (a family of nonempty
open sets with a member inside every open neighbourhood of `x`) whose members are pairwise
disjoint. -/
def HasDisjointLocalPiBase (x : X) : Prop :=
  ∃ 𝒰 : Set (Set X), Sapirovskii.IsLocalPiBase x 𝒰 ∧ 𝒰.PairwiseDisjoint id

/-- In a Hausdorff space, no member of a disjoint local `π`-base at a non-isolated point `p`
contains `p`. -/
theorem not_mem_of_hasDisjointLocalPiBase [T2Space X] {p : X} (hp : ¬ IsOpen ({p} : Set X))
    {𝒰 : Set (Set X)} (hU : ∀ U ∈ 𝒰, IsOpen U ∧ U.Nonempty) (hdisj : 𝒰.PairwiseDisjoint id)
    (hbase : ∀ W, IsOpen W → p ∈ W → ∃ U ∈ 𝒰, U ⊆ W) {U : Set X} (hU𝒰 : U ∈ 𝒰) : p ∉ U := by
  intro hpU
  apply hp
  have hUp : U = {p} := by
    ext q
    refine ⟨fun hq ↦ ?_, fun hq ↦ (mem_singleton_iff.1 hq) ▸ hpU⟩
    by_contra hqp
    have hpq : p ∈ ({q}ᶜ : Set X) := fun h ↦ hqp (mem_singleton_iff.2 (h.symm))
    obtain ⟨V, hV𝒰, hVW⟩ := hbase (U ∩ {q}ᶜ) ((hU U hU𝒰).1.inter isOpen_compl_singleton)
      ⟨hpU, hpq⟩
    have hVU : V = U := by
      by_contra hne
      obtain ⟨z, hz⟩ := (hU V hV𝒰).2
      exact Set.disjoint_left.1 (hdisj hV𝒰 hU𝒰 hne) hz (hVW hz).1
    exact (hVW (hVU ▸ hq)).2 rfl
  exact hUp ▸ (hU U hU𝒰).1

/-- If `p` is a non-isolated point of a Hausdorff space with a disjoint local `π`-base, then
`X \ {p}` is not cellular-compact (one half of Tkachuk–Wilson's Theorem 5.53(f)). -/
theorem not_isCellularCompact_compl_singleton {X : Type} [TopologicalSpace X] [T2Space X]
    {p : X} (hp : ¬ IsOpen ({p} : Set X)) (h : HasDisjointLocalPiBase p) :
    ¬ OpenProblems.QagtPartQ3.IsCellularCompact ({p}ᶜ : Set X) := by
  obtain ⟨𝒰, ⟨hU, hbase⟩, hdisj⟩ := h
  have hnot := fun U (hU𝒰 : U ∈ 𝒰) ↦ not_mem_of_hasDisjointLocalPiBase hp hU hdisj hbase hU𝒰
  let 𝒱 : Set (Set ({p}ᶜ : Set X)) := (fun U ↦ Subtype.val ⁻¹' U) '' 𝒰
  have h𝒱 : ∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty := by
    rintro _ ⟨U, hU𝒰, rfl⟩
    refine ⟨(hU U hU𝒰).1.preimage continuous_subtypeVal, ?_⟩
    obtain ⟨z, hz⟩ := (hU U hU𝒰).2
    exact ⟨⟨z, fun h ↦ hnot U hU𝒰 ((mem_singleton_iff.1 h) ▸ hz)⟩, hz⟩
  have h𝒱d : 𝒱.PairwiseDisjoint id := by
    rintro _ ⟨U, hU𝒰, rfl⟩ _ ⟨V, hV𝒰, rfl⟩ hne
    have hUV : U ≠ V := by rintro rfl; exact hne rfl
    exact (hdisj hU𝒰 hV𝒰 hUV).preimage _
  intro hcc
  obtain ⟨K, hK, hKmeets⟩ := hcc 𝒱 h𝒱 h𝒱d
  have hK' : IsCompact (Subtype.val '' K) := hK.image continuous_subtypeVal
  obtain ⟨U, hU𝒰, hUsub⟩ := hbase _ hK'.isClosed.isOpen_compl
    (by rintro ⟨y, _, hy⟩; exact y.property hy)
  obtain ⟨y, hyK, hyU⟩ := hKmeets _ ⟨U, hU𝒰, rfl⟩
  exact hUsub hyU ⟨y, hyK, rfl⟩

/-- Around one fibre `Φ ⁻¹' {c}` of a continuous map to a metric space: a pairwise disjoint
family of nonempty open sets inside `Φ ⁻¹' ball c r` such that every `Φ ⁻¹' ball c δ` contains
a member. Either a small ball pulls back into the fibre, or the pull-backs of shrinking
annuli are used. -/
theorem exists_family_near_fibre {M : Type*} [MetricSpace M] {Φ : X → M} (hΦ : Continuous Φ)
    {c : M} {r : ℝ} (hr : 0 < r) (hne : (Φ ⁻¹' {c}).Nonempty) :
    ∃ 𝒱 : Set (Set X), (∀ V ∈ 𝒱, IsOpen V ∧ V.Nonempty ∧ V ⊆ Φ ⁻¹' ball c r) ∧
      𝒱.PairwiseDisjoint id ∧ ∀ δ > 0, ∃ V ∈ 𝒱, V ⊆ Φ ⁻¹' ball c δ := by
  obtain ⟨z, hz⟩ := hne
  have hzc : Φ z = c := hz
  by_cases hA : ∃ t, 0 < t ∧ t ≤ r ∧ Φ ⁻¹' ball c t ⊆ Φ ⁻¹' {c}
  · obtain ⟨t, ht, htr, hsub⟩ := hA
    refine ⟨{Φ ⁻¹' ball c t}, ?_, pairwiseDisjoint_singleton _ _, ?_⟩
    · rintro V rfl
      refine ⟨isOpen_ball.preimage hΦ, ⟨z, ?_⟩, preimage_mono (ball_subset_ball htr)⟩
      simp only [mem_preimage, hzc, mem_ball, dist_self, ht]
    · intro δ hδ
      refine ⟨_, rfl, fun y hy ↦ ?_⟩
      have : Φ y = c := hsub hy
      simp only [mem_preimage, this, mem_ball, dist_self, hδ]
  push Not at hA
  have hB : ∀ t, 0 < t → t ≤ r → ∃ y, 0 < dist (Φ y) c ∧ dist (Φ y) c < t := by
    intro t ht htr
    obtain ⟨y, hy, hyc⟩ := not_subset.1 (hA t ht htr)
    exact ⟨y, dist_pos.2 hyc, hy⟩
  have : Nonempty X := ⟨z⟩
  choose! pick hpick using hB
  let q : ℕ → X := fun m ↦ Nat.rec (pick (r / 2)) (fun _ y ↦ pick (dist (Φ y) c / 2)) m
  let s : ℕ → ℝ := fun m ↦ dist (Φ (q m)) c
  have hs : ∀ m, 0 < s m ∧ s m < r / 2 ^ (m + 1) := by
    intro m
    induction m with
    | zero =>
      have := hpick (r / 2) (half_pos hr) (half_le_self hr.le)
      simpa only [Nat.rec_zero, dist_pos, ne_eq, zero_add, pow_one, s, q] using this
    | succ m ih =>
      have hle : s m / 2 ≤ r := by
        have : r / 2 ^ (m + 1) ≤ r := div_le_self hr.le (one_le_pow₀ (by norm_num))
        linarith [ih.1]
      have := hpick (s m / 2) (half_pos ih.1) hle
      refine ⟨this.1, this.2.trans_le ?_⟩
      rw [pow_succ]
      have := ih.2
      rw [lt_div_iff₀ (by positivity)] at this
      rw [le_div_iff₀ (by positivity)]
      nlinarith
  have hstep : ∀ m, s (m + 1) < s m / 2 := by
    intro m
    have hle : s m / 2 ≤ r := by
      have : r / 2 ^ (m + 1) ≤ r := div_le_self hr.le (one_le_pow₀ (by norm_num))
      linarith [(hs m).1, (hs m).2]
    exact (hpick (s m / 2) (half_pos (hs m).1) hle).2
  have hanti : StrictAnti s := strictAnti_nat_of_succ_lt fun m ↦ by
    linarith [hstep m, (hs m).1]
  let A : ℕ → Set X := fun m ↦ Φ ⁻¹' (ball c (2 * s m) \ closedBall c (2 * s (m + 1)))
  refine ⟨range A, ?_, ?_, ?_⟩
  · rintro _ ⟨m, rfl⟩
    refine ⟨(isOpen_ball.sdiff isClosed_closedBall).preimage hΦ, ⟨q m, ?_⟩, ?_⟩
    · simp only [A, mem_preimage, mem_sdiff, mem_ball, mem_closedBall, not_le]
      exact ⟨by linarith [(hs m).1], by linarith [hstep m]⟩
    · intro y hy
      simp only [A, mem_preimage, mem_sdiff, mem_ball] at hy ⊢
      have h2 : 2 * s m ≤ r := by
        have h := (hs m).2
        have : r / 2 ^ (m + 1) ≤ r / 2 :=
          div_le_div_of_nonneg_left hr.le (by norm_num) (by
            calc (2 : ℝ) = 2 ^ 1 := by norm_num
              _ ≤ 2 ^ (m + 1) := pow_le_pow_right₀ (by norm_num) (by omega))
        linarith
      linarith [hy.1]
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
    have hmn : m ≠ n := by rintro rfl; exact hne rfl
    refine Set.disjoint_left.2 fun y hym hyn ↦ ?_
    replace hym : dist (Φ y) c < 2 * s m ∧ 2 * s (m + 1) < dist (Φ y) c := by
      simpa only [preimage_sdiff, id_eq, mem_sdiff, mem_preimage, mem_ball, mem_closedBall, not_le,
          A] using hym
    replace hyn : dist (Φ y) c < 2 * s n ∧ 2 * s (n + 1) < dist (Φ y) c := by
      simpa only [preimage_sdiff, id_eq, mem_sdiff, mem_preimage, mem_ball, mem_closedBall, not_le,
          A] using hyn
    rcases lt_or_gt_of_ne hmn with h | h
    · have : s n ≤ s (m + 1) := hanti.antitone (show m + 1 ≤ n by omega)
      linarith [hym.2, hyn.1]
    · have : s m ≤ s (n + 1) := hanti.antitone (show n + 1 ≤ m by omega)
      linarith [hym.1, hyn.2]
  · intro δ hδ
    obtain ⟨m, hm⟩ := exists_pow_lt_of_lt_one (div_pos hδ hr) (by norm_num : (1 / 2 : ℝ) < 1)
    refine ⟨A m, mem_range_self m, fun y hy ↦ ?_⟩
    simp only [A, mem_preimage, mem_sdiff, mem_ball] at hy ⊢
    have h1 := (hs m).2
    have h2 : 2 * (r / 2 ^ (m + 1)) = r * (1 / 2) ^ m := by
      rw [one_div_pow, pow_succ]; field_simp
    have h3 : r * (1 / 2) ^ m < δ := by
      rwa [lt_div_iff₀ hr, mul_comm] at hm
    linarith [hy.1]

/-- Pulling back disjoint balls: if `Φ : X → M` is continuous on a compact space, the points
`e i` are isolated from each other, every fibre `Φ ⁻¹' {e i}` is nonempty, and every
neighbourhood of `x` contains one of these fibres, then `x` has a disjoint local `π`-base. -/
theorem hasDisjointLocalPiBase_of_isolated [CompactSpace X] {M : Type*} [MetricSpace M]
    {I : Type*} {Φ : X → M} (hΦ : Continuous Φ) (e : I → M)
    (hiso : ∀ i, ∃ ε > 0, ∀ j, j ≠ i → ε ≤ dist (e j) (e i))
    (hne : ∀ i, (Φ ⁻¹' {e i}).Nonempty) {x : X}
    (hnet : ∀ W, IsOpen W → x ∈ W → ∃ i, Φ ⁻¹' {e i} ⊆ W) : HasDisjointLocalPiBase x := by
  choose ε hε hεd using hiso
  have hfam := fun i ↦ exists_family_near_fibre hΦ (half_pos (hε i)) (hne i)
  choose 𝒱 h𝒱 h𝒱d h𝒱c using hfam
  refine ⟨⋃ i, 𝒱 i, ⟨?_, ?_⟩, ?_⟩
  · intro U hU
    obtain ⟨i, hU⟩ := mem_iUnion.1 hU
    exact ⟨(h𝒱 i U hU).1, (h𝒱 i U hU).2.1⟩
  · intro W hW hxW
    obtain ⟨i, hi⟩ := hnet W hW hxW
    have hK : IsCompact (Φ '' Wᶜ) := hW.isClosed_compl.isCompact.image hΦ
    have hc : e i ∉ Φ '' Wᶜ := by
      rintro ⟨y, hy, hye⟩
      exact hy (hi hye)
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl (e i) hc
    obtain ⟨V, hV, hVsub⟩ := h𝒱c i δ hδ
    refine ⟨V, mem_iUnion.2 ⟨i, hV⟩, fun y hy ↦ ?_⟩
    by_contra hyW
    exact hball (hVsub hy) ⟨y, hyW, rfl⟩
  · intro U hU V hV hUV
    obtain ⟨i, hU⟩ := mem_iUnion.1 hU
    obtain ⟨j, hV⟩ := mem_iUnion.1 hV
    by_cases hij : i = j
    · subst hij
      exact h𝒱d i hU hV hUV
    · refine Set.disjoint_left.2 fun z hzU hzV ↦ ?_
      have h1 := (h𝒱 i U hU).2.2 hzU
      have h2 := (h𝒱 j V hV).2.2 hzV
      have h3 := hεd i j (Ne.symm hij)
      have h4 := hεd j i hij
      simp only [mem_preimage, mem_ball] at h1 h2
      have h5 := dist_triangle (e j) (Φ z) (e i)
      linarith [dist_comm (e i) (e j), dist_comm (e j) (Φ z)]

/-- The set where `F j = 0` for `j ≤ i` and `F j = 1` for `i < j`. -/
def zSet {I : Type*} [LinearOrder I] (F : I → X → ℝ) (i : I) : Set X :=
  {y | ∀ j, (j ≤ i → F j y = 0) ∧ (i < j → F j y = 1)}

/-- In a compact space, if the sets `zSet F i` (for a countable well-ordered index set and
continuous `F j`) are nonempty and form a local `π`-network at `x`, then `x` has a disjoint
local `π`-base. -/
theorem hasDisjointLocalPiBase_of_piNetwork [CompactSpace X] {I : Type*} [LinearOrder I]
    [WellFoundedLT I] [Countable I] (F : I → X → ℝ) (hF : ∀ i, Continuous (F i)) {x : X}
    (hne : ∀ i, (zSet F i).Nonempty) (hnet : ∀ W, IsOpen W → x ∈ W → ∃ i, zSet F i ⊆ W) :
    HasDisjointLocalPiBase x := by
  let _ : MetricSpace (I → ℝ) := TopologicalSpace.metrizableSpaceMetric (I → ℝ)
  let Φ : X → I → ℝ := fun y j ↦ F j y
  have hΦ : Continuous Φ := continuous_pi hF
  let e : I → I → ℝ := fun i j ↦ if j ≤ i then 0 else 1
  have hz : ∀ i, zSet F i = Φ ⁻¹' {e i} := by
    intro i
    ext y
    simp only [zSet, mem_ofPred_eq, mem_preimage, mem_singleton_iff, funext_iff, Φ, e]
    refine forall_congr' fun j ↦ ?_
    by_cases hj : j ≤ i
    · simp only [hj, forall_const, not_lt.2 hj, IsEmpty.forall_iff, and_true, ↓reduceIte]
    · simp only [hj, IsEmpty.forall_iff, not_le.1 hj, forall_const, true_and, ↓reduceIte]
  refine hasDisjointLocalPiBase_of_isolated hΦ e (fun i ↦ ?_) (fun i ↦ hz i ▸ hne i)
    (fun W hW hxW ↦ by simpa only [hz] using hnet W hW hxW)
  -- an open set around `e i` containing no other `e j`
  obtain ⟨N, hNo, hiN, hN⟩ : ∃ N : Set (I → ℝ), IsOpen N ∧ e i ∈ N ∧
      ∀ j, e j ∈ N → j = i := by
    have h0 : IsOpen {v : I → ℝ | v i < 1 / 2} := isOpen_lt (continuous_apply i)
      continuous_const
    by_cases hk : ∃ k, i < k
    · obtain ⟨k, hik, hkmin⟩ := WellFounded.has_min wellFounded_lt {k | i < k} hk
      refine ⟨{v | v i < 1 / 2} ∩ {v | 1 / 2 < v k},
        h0.inter (isOpen_lt continuous_const (continuous_apply k)), ?_, ?_⟩
      · simp [e, not_le.2 hik]; norm_num
      · intro j hj
        simp only [mem_inter_iff, mem_ofPred_eq, e] at hj
        rcases lt_trichotomy j i with h | h | h
        · rw [ite_eq_right (not_le.2 h)] at hj; norm_num at hj
        · exact h
        · have hkj : k ≤ j := not_lt.1 (hkmin j h)
          rw [ite_eq_left hkj] at hj; norm_num at hj
    · push Not at hk
      refine ⟨{v | v i < 1 / 2}, h0, by simp [e], fun j hj ↦ ?_⟩
      simp only [mem_ofPred_eq, e] at hj
      rcases lt_or_ge j i with h | h
      · rw [ite_eq_right (not_le.2 h)] at hj; norm_num at hj
      · exact le_antisymm (hk j) h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hNo (e i) hiN
  refine ⟨ε, hε, fun j hji ↦ ?_⟩
  by_contra hlt
  exact hji (hN j (hball (mem_ball.2 (not_le.1 hlt))))

end TopologyByExample.DisjointLocalPiBase

end
end _Consolidated_015

-- Source: TbeOp3799.lean
section _Consolidated_016

/-!
# TBE-OP-3799: `(A ⊕ C)^ℕ` is not countably dense homogeneous

Let `A` be Alexandroff's double arrow and `C = ℕ → Bool` the Cantor space. The countable power
`(A ⊕ C)^ℕ` is not countably dense homogeneous (`not_isCountablyDenseHomogeneous_nat`), so the
catalogue statement, which asks this for every index set `ι` with `ℵ₀ ≤ #ι < 𝔠`, is false
(`disproved`).

This is an instance of `TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous` with
`L = A`. Two facts about the double arrow are proved here.

* Every nonempty open set of `A` contains all points lying over some nondegenerate interval
  (`exists_proj_preimage_Ioo_subset`): a point `(x, 1)` has neighbourhoods `[(x, 1), b)`, and
  `b` lies over a number greater than `x`; a point `(x, 0)` symmetrically. So the sets of points
  over open intervals with rational end points, those of them that are infinite, form the
  required countable family.
* Every continuous map `f` from the Cantor space to `A` has countable range
  (`countable_range_of_continuous`). For a point `z` of `A` the set `Iic z` (if `z = (x, 0)`) or
  `Ici z` (if `z = (x, 1)`) is clopen, because `(x, 0)` and `(x, 1)` are adjacent. Its preimage
  under `f` is a clopen subset of the Cantor space, and together with the second coordinate of
  `z` it determines `z` when `z` is in the range of `f`. The Cantor space has only countably many
  clopen sets.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Question 4.22 (read) whether `(A ⊕ C)^τ` is
countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`. Only the case `τ = ℵ₀` is settled here; the
uncountable powers are not addressed. No published source recording this answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and was checked by AI agents and by Lean; it has not been checked by a human. The
proof of countable range here replaces the at most two-to-one map of the agents' written
argument by an injective one. It is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3799

open Set Cardinal TopologicalSpace
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.DoubleArrow

/-- Every nonempty open set of the double arrow contains every point lying over some
nondegenerate open interval of `[0, 1]`. -/
theorem exists_proj_preimage_Ioo_subset {U : Set DoubleArrow} (hU : IsOpen U) {z : DoubleArrow}
    (hz : z ∈ U) : ∃ α β : unitInterval, α < β ∧ proj ⁻¹' Ioo α β ⊆ U := by
  induction z using DoubleArrow.induction with
  | lower x hx =>
    obtain ⟨l, hl, hlU⟩ := exists_Ioc_subset_of_mem_nhds (hU.mem_nhds hz)
      ⟨upper 0 zero_lt_one, upper_lt_lower.2 hx⟩
    have hlx : proj l < x := by
      refine lt_of_not_ge fun hle ↦ hl.not_ge ?_
      induction l using DoubleArrow.induction with
      | lower y hy => exact lower_le_lower.2 hle
      | upper y hy => exact lower_le_upper.2 hle
    exact ⟨proj l, x, hlx, fun w hw ↦ hlU ⟨lt_of_proj_lt hw.1, (lt_of_proj_lt hw.2).le⟩⟩
  | upper x hx =>
    obtain ⟨u, hu, huU⟩ := exists_Ico_subset_of_mem_nhds (hU.mem_nhds hz)
      ⟨lower 1 zero_lt_one, upper_lt_lower.2 hx⟩
    have hxu : x < proj u := by
      refine lt_of_not_ge fun hle ↦ hu.not_ge ?_
      induction u using DoubleArrow.induction with
      | lower y hy => exact lower_le_upper.2 hle
      | upper y hy => exact upper_le_upper.2 hle
    exact ⟨x, proj u, hxu, fun w hw ↦
      huU ⟨(lt_of_proj_lt (p := upper x hx) hw.1).le, lt_of_proj_lt hw.2⟩⟩

/-- The set of points of the double arrow lying strictly over the real interval `(q, r)`. -/
def overIoo (p : ℚ × ℚ) : Set DoubleArrow := {w | (p.1 : ℝ) < proj w ∧ (proj w : ℝ) < p.2}

/-- Every nonempty open set of the double arrow contains an infinite set `overIoo p`. -/
theorem exists_overIoo_subset {U : Set DoubleArrow} (hU : IsOpen U) (hne : U.Nonempty) :
    ∃ p, (overIoo p).Infinite ∧ overIoo p ⊆ U := by
  obtain ⟨z, hz⟩ := hne
  obtain ⟨α, β, hαβ, hsub⟩ := exists_proj_preimage_Ioo_subset hU hz
  obtain ⟨q, hαq, hqβ⟩ := exists_rat_btwn (show (α : ℝ) < β from hαβ)
  obtain ⟨r, hqr, hrβ⟩ := exists_rat_btwn hqβ
  refine ⟨(q, r), ?_, fun w hw ↦ hsub ⟨?_, ?_⟩⟩
  · refine ((Ioo_infinite (show (q : ℝ) < r from hqr)).mono ?_).of_image (fun w ↦ (proj w : ℝ))
    intro s hs
    obtain ⟨w, hw⟩ := surjective_proj ⟨s, (unitInterval.nonneg α).trans (hαq.trans hs.1).le,
      (hs.2.trans hrβ).le.trans (unitInterval.le_one β)⟩
    refine ⟨w, ?_, by simp only [hw]⟩
    simpa only [overIoo, mem_ofPred_eq, hw, mem_Ioo] using hs
  · exact Subtype.coe_lt_coe.1 (hαq.trans hw.1)
  · exact Subtype.coe_lt_coe.1 (hw.2.trans hrβ)

/-- The second coordinate of a point of the double arrow: `false` on the lower arrow and `true`
on the upper arrow. -/
def tag (z : DoubleArrow) : Bool := (ofLex (z : unitInterval ×ₗ Bool)).2

/-- The set `Iic z` for a point `z` of the lower arrow, `Ici z` for a point of the upper arrow. -/
def side (z : DoubleArrow) : Set DoubleArrow := if tag z then Ici z else Iic z

/-- Each set `side z` is clopen. -/
theorem isClopen_side (z : DoubleArrow) : IsClopen (side z) := by
  induction z using DoubleArrow.induction with
  | lower x hx =>
    change IsClopen (Iic (lower x hx))
    refine ⟨isClosed_Iic, ?_⟩
    by_cases hx' : x < 1
    · rw [← (lower_covBy_upper (hx' := hx')).Iio_eq]
      exact isOpen_Iio
    · convert isOpen_univ
      refine eq_univ_of_forall fun p ↦ ?_
      induction p using DoubleArrow.induction with
      | lower y hy => exact lower_le_lower.2 (unitInterval.le_one y |>.trans (not_lt.1 hx'))
      | upper y hy => exact upper_le_lower.2 (hy.trans_le (not_lt.1 hx'))
  | upper x hx =>
    change IsClopen (Ici (upper x hx))
    refine ⟨isClosed_Ici, ?_⟩
    by_cases hx' : 0 < x
    · rw [← (lower_covBy_upper (hx := hx')).Ioi_eq]
      exact isOpen_Ioi
    · convert isOpen_univ
      refine eq_univ_of_forall fun p ↦ ?_
      induction p using DoubleArrow.induction with
      | lower y hy => exact upper_le_lower.2 ((not_lt.1 hx').trans_lt hy)
      | upper y hy => exact upper_le_upper.2 ((not_lt.1 hx').trans (unitInterval.nonneg y))

/-- Every continuous map from the Cantor space to the double arrow has countable range. -/
theorem countable_range_of_continuous (f : (ℕ → Bool) → DoubleArrow) (hf : Continuous f) :
    (range f).Countable := by
  have : Countable (Clopens (ℕ → Bool)) := Clopens.countable_iff_secondCountable.2 inferInstance
  have hcl : {s : Set (ℕ → Bool) | IsClopen s}.Countable := by
    refine (countable_range fun c : Clopens (ℕ → Bool) ↦ (c : Set (ℕ → Bool))).mono ?_
    intro s hs
    exact ⟨⟨s, hs⟩, rfl⟩
  refine MapsTo.countable_of_injOn (f := fun z ↦ (f ⁻¹' side z, tag z))
    (t := {s | IsClopen s} ×ˢ Set.univ) (fun z _ ↦ ⟨(isClopen_side z).preimage hf, trivial⟩) ?_
    (hcl.prod countable_univ)
  rintro _ ⟨x, rfl⟩ _ ⟨x', rfl⟩ hxx'
  simp only [Prod.mk.injEq] at hxx'
  obtain ⟨hs, ht⟩ := hxx'
  have h₁ : x ∈ f ⁻¹' side (f x') ↔ x ∈ f ⁻¹' side (f x) := by rw [hs]
  have h₂ : x' ∈ f ⁻¹' side (f x') ↔ x' ∈ f ⁻¹' side (f x) := by rw [hs]
  simp only [side, mem_preimage, ← ht] at h₁ h₂
  rcases hb : tag (f x) with _ | _ <;> simp only [hb, Bool.false_eq_true, ↓reduceIte, mem_Iic,
    mem_Ici, le_refl, true_iff, iff_true] at h₁ h₂
  · exact le_antisymm h₁ h₂
  · exact le_antisymm h₂ h₁

/-- The countable power `(A ⊕ C)^ℕ` of the sum of the double arrow and the Cantor space is not
countably dense homogeneous. -/
theorem not_isCountablyDenseHomogeneous_nat :
    ¬ IsCountablyDenseHomogeneous (ℕ → (DoubleArrow ⊕ (ℕ → Bool))) := by
  have : Nonempty DoubleArrow := ⟨upper 0 zero_lt_one⟩
  refine SumPowerCdh.not_isCountablyDenseHomogeneous (κ := {p : ℚ × ℚ // (overIoo p).Infinite})
    (fun p ↦ overIoo p.val) (fun p ↦ p.property) (fun U hU hne ↦ ?_)
    countable_range_of_continuous
  obtain ⟨p, hp, hpU⟩ := exists_overIoo_subset hU hne
  exact ⟨⟨p, hp⟩, hpU⟩

/-- **TBE-OP-3799 is false**: for `ι = ℕ`, which satisfies `ℵ₀ ≤ #ι < 𝔠`, the power
`(A ⊕ C)^ι` is not countably dense homogeneous. -/
theorem disproved : ¬ ChatyrkoKarassevDoubleArrowPlusCantorPowerCdh := fun h ↦
  not_isCountablyDenseHomogeneous_nat (h ℕ (by simp) (by simpa using aleph0_lt_continuum))

end TopologyByExample.OpenProblems.Solutions.TbeOp3799

end
end _Consolidated_016

-- Source: TbeOp3804.lean
section _Consolidated_017

/-!
# TBE-OP-3804: `(S ⊕ ℙ)^ℕ` is not countably dense homogeneous

Let `S` be the Sorgenfrey line and `ℙ = ℕ → ℕ` the Baire space (homeomorphic to the irrationals).
The countable power `(S ⊕ ℙ)^ℕ` is not countably dense homogeneous
(`not_isCountablyDenseHomogeneous_nat`), so the catalogue statement, which asks this for every
index set `ι` with `ℵ₀ ≤ #ι < 𝔠`, is false (`disproved`).

This is an instance of `TopologyByExample.SumPowerCdh.not_isCountablyDenseHomogeneous` with
`L = S`: the open intervals with rational end points are infinite and every nonempty open set of
`S` contains one, and a continuous image of the Cantor space in `S` is compact, hence countable.

V. A. Chatyrko and A. Karassev, *Countable dense homogeneity and Hattori spaces*, Questions and
Answers in General Topology 39 (2021), 73–87, ask in Question 4.17 (read) whether `(S ⊕ ℙ)^τ` is
countably dense homogeneous for `ℵ₀ ≤ τ < 𝔠`. Only the case `τ = ℵ₀` is settled here; the
uncountable powers are not addressed. No published source recording this answer was found. The
argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and was checked by AI agents and by Lean; it has not been checked by a human. It is not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3804

open Set Cardinal
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3
open scoped TopologyByExample.SorgenfreyLine

/-- The countable power `(S ⊕ ℙ)^ℕ` of the sum of the Sorgenfrey line and the Baire space is not
countably dense homogeneous. -/
theorem not_isCountablyDenseHomogeneous_nat :
    ¬ IsCountablyDenseHomogeneous (ℕ → (SorgenfreyLine ⊕ (ℕ → ℕ))) :=
  SumPowerCdh.not_isCountablyDenseHomogeneous (κ := {p : ℚ × ℚ // p.1 < p.2})
    (fun p ↦ Ioo (p.val.1 : ℝₗ) p.val.2) (fun p ↦ Ioo_infinite (by exact_mod_cast p.property))
    (fun U hU ⟨x, hx⟩ ↦ by
      obtain ⟨y, hxy, hU'⟩ := SorgenfreyLine.isOpen_iff.1 hU x hx
      obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
      obtain ⟨r, hqr, hry⟩ := exists_rat_btwn hqy
      exact ⟨⟨(q, r), by exact_mod_cast hqr⟩,
        fun z hz ↦ hU' ⟨hxq.le.trans hz.1.le, hz.2.trans hry⟩⟩)
    (fun g hg ↦ SorgenfreyLine.countable_of_isCompact (isCompact_range hg))

/-- **TBE-OP-3804 is false**: for `ι = ℕ`, which satisfies `ℵ₀ ≤ #ι < 𝔠`, the power
`(S ⊕ ℙ)^ι` is not countably dense homogeneous. -/
theorem disproved : ¬ ChatyrkoKarassevSorgenfreyPlusIrrationalsPowerCdh := fun h ↦
  not_isCountablyDenseHomogeneous_nat (h ℕ (by simp) (by simpa using aleph0_lt_continuum))

end TopologyByExample.OpenProblems.Solutions.TbeOp3804

end
end _Consolidated_017

-- Source: TbeOp0221/Scott.lean
section _Consolidated_018

/-!
# Order-theoretic sobriety for the catalogue's Scott topology

`ScottClosed` and `OrdIrred` are the order-theoretic forms of Scott-closed and irreducible
sets. A poset whose Scott-closed irreducible sets are all principal is sober in the catalogue's
sense; a Scott-closed irreducible set without a greatest element witnesses non-sobriety.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0221

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.QagtPartQ3

variable {α : Type} [PartialOrder α]

/-- A Scott-closed set: a lower set closed under existing directed suprema. -/
def ScottClosed (S : Set α) : Prop := IsLowerSet S ∧ DirSupClosed S

/-- Order-theoretic irreducibility with respect to Scott-closed sets. -/
def OrdIrred (S : Set α) : Prop :=
  S.Nonempty ∧ ∀ F₁ F₂ : Set α, ScottClosed F₁ → ScottClosed F₂ → S ⊆ F₁ ∪ F₂ → S ⊆ F₁ ∨ S ⊆ F₂

/-- Principal lower sets are Scott-closed. -/
theorem scottClosed_Iic (x : α) : ScottClosed (Iic x) := ⟨IsLowerSet.Iic x, fun _ hd _ _ _ ha ↦
  ha.2 fun _ h ↦ hd h⟩

/-- The closed sets of `scottTop` are the Scott-closed sets. -/
theorem isClosed_scottTop_iff {S : Set α} : IsClosed[scottTop α] S ↔ ScottClosed S := by
  rw [scottTop_eq]
  let : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  exact Topology.IsScott.isClosed_iff_isLowerSet_and_dirSupClosed

/-- Irreducibility in `scottTop` is irreducibility with respect to Scott-closed sets. -/
theorem isIrreducible_scottTop_iff {S : Set α} :
    @IsIrreducible α (scottTop α) S ↔ OrdIrred S := by
  let : TopologicalSpace α := scottTop α
  unfold IsIrreducible OrdIrred
  rw [isPreirreducible_iff_isClosed_union_isClosed]
  simp only [isClosed_scottTop_iff]

/-- The closure of a point in `scottTop` is its principal lower set. -/
theorem closure_singleton_scottTop (x : α) : closure[scottTop α] {x} = Iic x := by
  rw [scottTop_eq]
  let : TopologicalSpace α := Topology.scott α univ
  have : Topology.IsScott α univ := ⟨rfl⟩
  exact Topology.IsScott.closure_singleton

/-- If every Scott-closed irreducible set is principal, the Scott space is sober. -/
theorem isSoberSpace_of_forall (h : ∀ F : Set α, ScottClosed F → OrdIrred F → ∃ x, F = Iic x) :
    @IsSoberSpace α (scottTop α) := by
  intro F hF hirr
  rw [isClosed_scottTop_iff] at hF
  rw [isIrreducible_scottTop_iff] at hirr
  obtain ⟨x, rfl⟩ := h F hF hirr
  refine ⟨x, closure_singleton_scottTop x, fun y hy ↦ ?_⟩
  have hy : Iic y = Iic x := (closure_singleton_scottTop y).symm.trans hy
  have h1 : y ∈ Iic x := hy ▸ (mem_Iic.2 le_rfl : y ∈ Iic y)
  have h2 : x ∈ Iic y := hy.symm ▸ (mem_Iic.2 le_rfl : x ∈ Iic x)
  exact le_antisymm h1 h2

/-- A Scott-closed irreducible set without a greatest element shows non-sobriety. -/
theorem not_isSoberSpace_of {F : Set α} (hF : ScottClosed F) (hirr : OrdIrred F)
    (hng : ∀ x ∈ F, ∃ y ∈ F, ¬ y ≤ x) : ¬ @IsSoberSpace α (scottTop α) := by
  intro hs
  obtain ⟨x, hx, -⟩ := hs F (isClosed_scottTop_iff.mpr hF) (isIrreducible_scottTop_iff.mpr hirr)
  rw [closure_singleton_scottTop] at hx
  obtain ⟨y, hy, hyx⟩ := hng x (hx ▸ (mem_Iic.2 le_rfl : x ∈ Iic x))
  exact hyx (mem_Iic.1 (hx.symm ▸ hy : y ∈ Iic x))

end TopologyByExample.OpenProblems.Solutions.TbeOp0221

end
end _Consolidated_018

-- Source: TbeOp0831/Topology.lean
section _Consolidated_019

/-!
# From a binary matrix to a pointwise function space

Take the distinct rows, with the subspace topology of the cube. A discrete family of
functions can be tested by finite tuples of rows. The matrix property for these tuples
bounds the size of the family. A single dense block then reduces the separation of
functions in its closure to countably many evaluations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.DowkerAlephTwo

namespace TopologyByExample.OpenProblems.TierA.Op0831

private abbrev Row := Omega2 × ℕ × Omega1
private abbrev Cube := Omega2 → Bool
private abbrev Base := countableBasis ℝ

private theorem small_pseudocharacter {Y : Type} [TopologicalSpace Y]
    (h : ∀ y : Y, IsGδ ({y} : Set Y)) : topPseudocharacter Y ≤ ℵ₀ := by
  refine ciSup_le' fun y ↦ ?_
  obtain ⟨T, ho, hc, he⟩ := h y
  refine le_trans ?_ hc.le_aleph0
  exact csInf_le' ⟨T, ho, he.symm, rfl⟩

private theorem singleton_inter {Y : Type} [TopologicalSpace Y] [T1Space Y]
    (h : topPseudocharacter Y ≤ ℵ₀) (y : Y) : IsGδ ({y} : Set Y) := by
  let S : Set Cardinal := {κ | ∃ T : Set (Set Y),
    (∀ U ∈ T, IsOpen U) ∧ ⋂₀ T = {y} ∧ #T = κ}
  have hn : S.Nonempty := by
    refine ⟨_, {U | IsOpen U ∧ y ∈ U}, fun _ hU ↦ hU.1, ?_, rfl⟩
    ext z
    refine ⟨fun hz ↦ ?_, fun hz ↦ mem_sInter.mpr fun U hU ↦ ?_⟩
    · by_contra hzy
      exact mem_sInter.mp hz {z}ᶜ ⟨isOpen_compl_singleton,
        mem_compl_singleton_iff.mpr (Ne.symm hzy)⟩ rfl
    · rw [mem_singleton_iff.mp hz]
      exact hU.2
  have hb : sInf S ≤ ℵ₀ := (le_ciSup Cardinal.bddAbove_of_small y).trans h
  obtain ⟨T, ho, he, hc⟩ := csInf_mem hn
  exact ⟨T, ho, le_aleph0_iff_set_countable.mp (hc.trans_le hb), he.symm⟩

private theorem cyl {X : Set Cube} {p : X} {U : Set X} (ho : IsOpen U) (h : p ∈ U) :
    ∃ F : Finset Omega2, ∀ q : X, (∀ ξ ∈ F, q.val ξ = p.val ξ) → q ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, sub⟩ := isOpen_pi_iff.mp hV p.val h
  refine ⟨F, fun q hq ↦ sub (mem_pi.mpr fun ξ hξ ↦ ?_)⟩
  rw [hq ξ hξ]
  exact (hu ξ hξ).2

private theorem cp_cyl {X : Type} [TopologicalSpace X]
    {f : CpSpace X} {U : Set (CpSpace X)} (ho : IsOpen U) (h : f ∈ U) :
    ∃ F : Finset X, ∀ g : CpSpace X, (∀ x ∈ F, g.val x = f.val x) → g ∈ U := by
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  obtain ⟨F, u, hu, sub⟩ := isOpen_pi_iff.mp hV f.val h
  refine ⟨F, fun g hg ↦ sub (mem_pi.mpr fun x hx ↦ ?_)⟩
  rw [hg x hx]
  exact (hu x hx).2

private theorem dense_block (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ) (a : Omega2) :
    DenseRange (fun p : ℕ × Omega1 ↦ rangeFactorization x (a, p)) := by
  intro q
  refine mem_closure_iff.mpr fun U ho hq ↦ ?_
  obtain ⟨F, hF⟩ := cyl ho hq
  obtain ⟨n, i, hi⟩ := hd a F q.val
  exact ⟨_, hF (rangeFactorization x (a, n, i)) hi, ⟨(n, i), rfl⟩⟩

private theorem large_psi (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hz : ∀ S : Set Row, S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false) :
    ¬ topPseudocharacter (CpSpace (range x)) ≤ ℵ₀ := by
  classical
  intro h
  have : T1Space (CpSpace (range x)) := by unfold CpSpace; infer_instance
  let f : CpSpace (range x) := ⟨fun _ ↦ 0, continuous_const⟩
  obtain ⟨U, ho, hc, he⟩ := singleton_inter h f
  have hcyl (u : U) := cp_cyl (ho _ u.property)
    (mem_sInter.mp (he ▸ (mem_singleton f) : f ∈ ⋂₀ U) u.val u.property)
  choose F hF using hcyl
  have := hc.to_subtype
  choose rep hrep using (rangeFactorization_surjective (f := x))
  obtain ⟨ξ, hξ⟩ := hz _ ((countable_iUnion fun u : U ↦ (F u).countable_toSet).image rep)
  let bit : Bool → ℝ := fun b ↦ if b then 1 else 0
  let g : CpSpace (range x) :=
    ⟨fun q ↦ bit (q.val ξ), (continuous_of_discreteTopology (f := bit)).comp
      ((continuous_apply ξ).comp continuous_subtypeVal)⟩
  have hgf : g = f := by
    apply mem_singleton_iff.mp
    rw [he]
    refine mem_sInter.mpr fun u hu ↦ hF ⟨u, hu⟩ g fun q hq ↦ ?_
    have hzq := hξ _ (mem_image_of_mem rep (mem_iUnion.mpr ⟨⟨u, hu⟩, hq⟩))
    have eq : x (rep q) = q.val := congrArg Subtype.val (hrep q)
    change bit (q.val ξ) = 0
    rw [← eq, hzq]
    rfl
  obtain ⟨n, i, hi⟩ := hd (Classical.arbitrary Omega2) {ξ} (fun _ ↦ true)
  have heq := congrArg (fun k : CpSpace (range x) ↦ k.val
    (rangeFactorization x (Classical.arbitrary Omega2, n, i))) hgf
  change bit (x (Classical.arbitrary Omega2, n, i) ξ) = 0 at heq
  rw [hi ξ (Finset.mem_singleton_self _)] at heq
  exact one_ne_zero heq

/-! ## Bounding discrete families -/

private abbrev Pattern := Σ d : ℕ, Fin d → ↥Base

private theorem test_pattern {X : Type} [TopologicalSpace X] {D : Set (CpSpace X)}
    (hD : IsDiscrete D) (f : D) :
    ∃ (s : Pattern) (z : Fin s.1 → X),
      (∀ j, f.val.val (z j) ∈ (s.2 j).val) ∧
      ∀ g : D, (∀ j, g.val.val (z j) ∈ (s.2 j).val) → g = f := by
  classical
  obtain ⟨U, ho, he⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hD f.val f.property
  obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.mp ho
  have hv : f.val.val ∈ V := (he.symm.subset (mem_singleton f.val)).1
  obtain ⟨F, u, hu, hsub⟩ := isOpen_pi_iff.mp hV f.val.val hv
  have hh (q : ↥F) := (isBasis_countableBasis ℝ).exists_subset_of_mem_open
    (hu q.val q.property).2 (hu q.val q.property).1
  choose v hb hmem hsmall using hh
  let e := F.equivFin
  refine ⟨⟨F.card, fun j ↦ ⟨v (e.symm j), hb _⟩⟩,
    fun j ↦ (e.symm j).val, fun j ↦ hmem _, fun g hg ↦ Subtype.ext ?_⟩
  apply mem_singleton_iff.mp
  rw [← he]
  refine ⟨hsub (mem_pi.mpr fun q hq ↦ ?_), g.property⟩
  apply hsmall ⟨q, hq⟩
  simpa only [Equiv.symm_apply_apply] using
    (show g.val.val (e.symm (e ⟨q, hq⟩)).val ∈ v (e.symm (e ⟨q, hq⟩)) from hg _)

private theorem small_discrete (x : Row → Cube)
    (hs : ∀ (d : ℕ) (z : Omega2 → Fin d → Row) (F : Omega2 → Finset Omega2),
      ∃ u t, u ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z u j) ξ = x (z t j) ξ)
    {D : Set (CpSpace (range x))} (hD : IsDiscrete D) : #D ≤ ℵ₁ := by
  classical
  by_contra! hc
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (mk_omega2.le.trans (Order.succ_le_iff.mpr hc))
  choose s z hz htest using fun a ↦ test_pattern hD (e a)
  have : Countable ↥Base := (countable_countableBasis ℝ).to_subtype
  have hcov : IsCofinal (⋃ b : Pattern, {a | s a = b}) :=
    fun a ↦ ⟨a, mem_iUnion.mpr ⟨s a, rfl⟩, le_rfl⟩
  obtain ⟨b, hb⟩ := isCofinal_of_isCofinal_iUnion hcov
    (mk_le_aleph0.trans_lt aleph0_lt_cof_omega2)
  obtain ⟨k⟩ := (Cardinal.le_def _ _).mp
    ((mk_omega2.trans cof_omega2.symm).le.trans (Order.cof_le hb))
  let g : Omega2 ↪ D := (k.trans (Function.Embedding.subtype _)).trans e
  have prepare (a : Omega2) :
      ∃ w : Fin b.1 → range x, (∀ j, (g a).val.val (w j) ∈ (b.2 j).val) ∧
        ∀ t : D, (∀ j, t.val.val (w j) ∈ (b.2 j).val) → t = g a := by
    have eq : s (k a).val = b := (k a).property
    rw [← eq]
    exact ⟨z _, hz _, htest _⟩
  choose w hw hsep using prepare
  choose rep hrep using (rangeFactorization_surjective (f := x))
  have cover (a : Omega2) (j : Fin b.1) :=
    cyl (((isBasis_countableBasis ℝ).isOpen (b.2 j).property).preimage
      (g a).val.property) (show w a j ∈ (g a).val.val ⁻¹' (b.2 j).val from hw a j)
  choose F hF using cover
  obtain ⟨u, t, hne, hagree⟩ :=
    hs b.1 (fun a j ↦ rep (w a j)) (fun a ↦ Finset.univ.biUnion (F a))
  apply hne
  apply g.injective
  symm
  apply hsep u
  intro j
  apply hF t j
  intro ξ hξ
  have eq := hagree j ξ (Finset.mem_biUnion.mpr ⟨j, Finset.mem_univ _, hξ⟩)
  have aux (q : range x) : x (rep q) = q.val := congrArg Subtype.val (hrep q)
  rwa [aux, aux] at eq

/-! ## Bounded coordinate dependence -/

private theorem separated_cylinders {X : Set Cube} (f : CpSpace X)
    (p q : X) (h : f.val p ≠ f.val q) :
    ∃ (u v : ↥Base) (F : Finset Omega2), Disjoint u.val v.val ∧
      (∀ r : X, (∀ ξ ∈ F, r.val ξ = p.val ξ) → f.val r ∈ u.val) ∧
      (∀ r : X, (∀ ξ ∈ F, r.val ξ = q.val ξ) → f.val r ∈ v.val) := by
  obtain ⟨U, V, hU, hV, hp, hq, huv⟩ := t2_separation h
  obtain ⟨u, hu, hpu, huU⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hp hU
  obtain ⟨v, hv, hqv, hvV⟩ := (isBasis_countableBasis ℝ).exists_subset_of_mem_open hq hV
  obtain ⟨F, hF⟩ := cyl (((isBasis_countableBasis ℝ).isOpen hu).preimage f.property)
    (show p ∈ f.val ⁻¹' u from hpu)
  obtain ⟨G, hG⟩ := cyl (((isBasis_countableBasis ℝ).isOpen hv).preimage f.property)
    (show q ∈ f.val ⁻¹' v from hqv)
  exact ⟨⟨u, hu⟩, ⟨v, hv⟩, F ∪ G, huv.mono huU hvV,
    fun r hr ↦ hF r fun ξ hξ ↦ hr ξ (Finset.mem_union_left _ hξ),
    fun r hr ↦ hG r fun ξ hξ ↦ hr ξ (Finset.mem_union_right _ hξ)⟩

/-- A real function on a dense row space depends only on a bounded set of columns.
If there were incompatible prescriptions agreeing below every cutoff, pressing down
would fix the part of their supports below the cutoff. Two opposite prescriptions
from different stages could then be realized on one row. -/
private theorem bounded_dependence (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (f : CpSpace (range x)) :
    ∃ a : Omega2, ∀ p q : range x, (∀ ξ < a, p.val ξ = q.val ξ) → f.val p = f.val q := by
  classical
  by_contra! h
  choose p q he hne using h
  choose u v F hdis hleft hright using fun a ↦ separated_cylinders f (p a) (q a) (hne a)
  obtain ⟨R, hR⟩ := stationary_root aleph0_lt_cof_omega2 IsStationary.univ F
  have : Countable ↥Base := (countable_countableBasis ℝ).to_subtype
  obtain ⟨w, hw⟩ := stationary_fiber aleph0_lt_cof_omega2 hR
    (fun a ↦ (u a, v a, fun i : ↥R ↦ (p a).val i.val)) (mk_le_aleph0.trans_lt aleph0_lt_cof_omega2)
  obtain ⟨a, ha, _⟩ := stationary_above hw (Classical.arbitrary Omega2)
  obtain ⟨c, hc⟩ := exists_gt_of_countable (F a).countable_toSet
  obtain ⟨b, hb, hcb⟩ := stationary_above hw c
  have hcommon := ha.2.trans hb.2.symm
  have hv : v a = v b := congrArg (fun z ↦ z.2.1) hcommon
  have hbits : ∀ ξ ∈ F a, ξ ∈ F b → (p a).val ξ = (q b).val ξ := by
    intro ξ hξ hξ'
    have hlt := (hc ξ hξ).trans hcb
    have hmem : ξ ∈ R := by
      rw [← hb.1.2]
      exact Finset.mem_filter.mpr ⟨hξ', hlt⟩
    have hh := congrArg (fun z ↦ z.2.2 ⟨ξ, hmem⟩) hcommon
    exact hh.trans (he b ξ hlt)
  let y : Cube := fun ξ ↦ if ξ ∈ F a then (p a).val ξ else (q b).val ξ
  obtain ⟨n, i, hi⟩ := hd a (F a ∪ F b) y
  let r := rangeFactorization x (a, n, i)
  refine Set.disjoint_left.mp (hdis a) (show f.val r ∈ (u a).val from ?_) ?_
  · apply hleft
    intro ξ hξ
    exact (hi ξ (Finset.mem_union_left _ hξ)).trans (ite_eq_left hξ)
  · rw [hv]
    apply hright
    intro ξ hξ
    refine (hi ξ (Finset.mem_union_right _ hξ)).trans ?_
    change (if ξ ∈ F a then (p a).val ξ else (q b).val ξ) = _
    split
    · exact hbits ξ ‹_› hξ
    · rfl

private theorem small_closure (x : Row → Cube)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Cube),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hp : ∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
      x (a, n, i) ξ = x (a, n, j) ξ)
    {D : Set (CpSpace (range x))} (hD : #D ≤ ℵ₁) :
    topPseudocharacter ↥(closure D) ≤ ℵ₀ := by
  choose A hA using fun f : D ↦ bounded_dependence x hd f.val
  obtain ⟨a, ha⟩ := exists_bound_of_lt_cof (s := range A)
    (mk_range_le.trans_lt (hD.trans_lt aleph_one_lt_cof_omega2))
  let row (n : ℕ) (i : Omega1) := rangeFactorization x (a, n, i)
  let ev (p : range x) (f : CpSpace (range x)) := f.val p
  have hev (p) : Continuous (ev p) := (continuous_apply p).comp continuous_subtypeVal
  let i₀ := Classical.arbitrary Omega1
  have heq (f : ↥(closure D)) (n i) : ev (row n i) f.val = ev (row n i₀) f.val := by
    refine closure_minimal (s := D) ?_ (isClosed_eq (hev (row n i)) (hev (row n i₀))) f.property
    intro g hg
    exact hA ⟨g, hg⟩ _ _ fun ξ hξ ↦ hp a n i i₀ ξ
      (hξ.trans (ha (A ⟨g, hg⟩) (mem_range_self _)))
  let test (f : ↥(closure D)) (n : ℕ) := ev (row n i₀) f.val
  have htest : Continuous test := continuous_pi fun n ↦ (hev _).comp continuous_subtypeVal
  have hinj : Function.Injective test := by
    intro f g h
    refine Subtype.ext (Subtype.ext ((dense_block x hd a).equalizer
      f.val.property g.val.property (funext fun p ↦ ?_)))
    exact (heq f p.1 p.2).trans ((congrFun h p.1).trans (heq g p.1 p.2).symm)
  refine small_pseudocharacter fun f ↦ ?_
  have hpre : test ⁻¹' {test f} = {f} := by
    ext g
    exact hinj.eq_iff
  rw [← hpre]
  exact (IsGδ.singleton _).preimage htest

/-- A matrix with dense blocks, simple initial segments, zero columns on countable
sets of rows and a finite-pattern reflection property refutes the implication. -/
theorem not_discretely_countable_pseudocharacter_of_matrix (x : Omega2 × ℕ × Omega1 → Omega2 → Bool)
    (hd : ∀ (a : Omega2) (F : Finset Omega2) (v : Omega2 → Bool),
      ∃ (n : ℕ) (i : Omega1), ∀ ξ ∈ F, x (a, n, i) ξ = v ξ)
    (hp : ∀ (a : Omega2) (n : ℕ) (i j : Omega1) (ξ : Omega2), ξ < a →
      x (a, n, i) ξ = x (a, n, j) ξ)
    (hz : ∀ S : Set (Omega2 × ℕ × Omega1), S.Countable → ∃ ξ, ∀ r ∈ S, x r ξ = false)
    (hs : ∀ (d : ℕ) (z : Omega2 → Fin d → Omega2 × ℕ × Omega1) (F : Omega2 → Finset Omega2),
      ∃ u t, u ≠ t ∧ ∀ j, ∀ ξ ∈ F t, x (z u j) ξ = x (z t j) ξ) :
    ¬ QagtPartQ3.TkachukCpDiscretelyCountablePseudocharImpliesCountablePseudochar := by
  intro hall
  exact large_psi x hd hz (hall (range x) inferInstance fun _ hD ↦
    small_closure x hd hp (small_discrete x hs hD))

end TopologyByExample.OpenProblems.TierA.Op0831

end
end _Consolidated_019

-- Source: TbeOp0833.lean
section _Consolidated_020

/-!
# TBE-OP-0833: non-metrizable locally convex spaces have the discrete shrinking property

We prove `QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscreteShrinking`: every non-metrizable
Hausdorff locally convex real topological vector space has the discrete shrinking property, that
is, every sequence of nonempty open sets has nonempty open subsets forming a discrete family.

This is Problem 38 of V. V. Tkachuk's survey in Questions Answers Gen. Topology 41 (2023), and
the result is due to him (Acta Math. Hungar. 170 (2023), 709–720). The full text of that paper
was not read; its publisher abstract (read) states the result. The proof formalized here is our
own reconstruction, not taken from the paper (see
`TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0833

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Solutions.LocallyConvexShrinking

/-- **TBE-OP-0833** holds: every non-metrizable Hausdorff locally convex real topological vector
space has the discrete shrinking property. -/
theorem proved : QagtPartQ3.TkachukNonmetrizableLocallyConvexDiscreteShrinking := by
  intro V _ _ _ h hnm U hU
  obtain ⟨V', z, hV', hdisc⟩ := exists_discreteFamily_shrinking h hnm U hU
  exact ⟨V', fun n => ⟨(hV' n).1, ⟨z n, (hV' n).2.1⟩, (hV' n).2.2⟩, hdisc⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp0833

end
end _Consolidated_020

-- Source: TbeOp3181.lean
section _Consolidated_021

/-!
# TBE-OP-3181: no Fréchet–Urysohn `C_p(X)` with second-countable `X` is discretely `g`-selective

We disprove `QagtPartQ3.TkachukSecondCountableFrechetCpDiscretelyGSelective`, V. V. Tkachuk's
question (*`C_p`-theory in 2022*, Questions and Answers in General Topology 41 (2023),
Problem 48; the survey, read after this file was first written, agrees with the formalized
reading) whether some second-countable Tychonoff space `X` has `C_p(X)`
Fréchet–Urysohn and discretely `g`-selective. This is the special case of TBE-OP-1086: the main
theorem of the imported module shows that no nonempty `X` with Fréchet–Urysohn `C_p(X)` has
`C_p(X)` discretely `g`-selective, with no assumption on the weight of `X`. See that module for
the sources and for which parts of the argument are the agents' own; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3181

open TopologyByExample.OpenProblems

/-- **TBE-OP-3181** (negative answer): there is no nonempty second-countable Tychonoff space `X`
such that `C_p(X)` is Fréchet–Urysohn and discretely `g`-selective. -/
theorem disproved : ¬ QagtPartQ3.TkachukSecondCountableFrechetCpDiscretelyGSelective := by
  rintro ⟨X, _, hne, -, -, hFU, hsel⟩
  exact @TbeOp1086.not_isDiscretelyGSelective X _ hne hFU hsel

end TopologyByExample.OpenProblems.Solutions.TbeOp3181

end
end _Consolidated_021
