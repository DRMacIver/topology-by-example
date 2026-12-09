/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3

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
    simp [hne]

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
    ⟨habT, (hV' j₂).1 (pt b) (pairPt a b) (by simp [pt, pairPt]) hj₂⟩
  exact Set.disjoint_left.mp (hV'disj hjne) hp1 hp2

/-- **TBE-OP-3664** is true: the 7-point Alexandroff `T₀`-space of nonempty subsets of `Fin 3`
satisfies `Ind_2(X) ≤ 1` and `¬ Ind_3(X) ≤ 1`. -/
theorem proved : QagtPartQ3.ChatyrkoT0SpaceStrictIndMHierarchy :=
  ⟨Space, inferInstance, 2, 1, inferInstance, le_rfl, indMLe_two_one, not_indMLe_three_one⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp3664
