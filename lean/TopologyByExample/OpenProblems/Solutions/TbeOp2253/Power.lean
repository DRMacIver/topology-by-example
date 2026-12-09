/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2253.Johnstone

/-!
# The countable power of Johnstone's dcpo is `C_σ`-determined

`isCSigmaDetermined_jPow`: the countable power `ℕ → J` of Johnstone's dcpo `J` (coordinatewise
order) is `C_σ`-determined. This is the case `I = ℕ` of Theorem 4.7 of Chen and He
(*Cσ-unique dcpos: intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint,
read directly), which answers Problem 9 of Zhao's problem list in Questions and Answers in
General Topology 40(2) (2022).

We verify the two hypotheses of `isCSigmaDetermined_of_gen`:

* the point `x` is the supremum of the increasing sequence `trunc n x`, which agrees with `x`
  truncated at height `n` in the coordinates `i < n` and is the minimal point `(col (x i), 0)`
  in the others; each `trunc n x` has a finite principal ideal (Chen–He use the finite-coordinate
  truncations `x^H` instead, whose principal ideals are quasicontinuous);
* a bounded irreducible set has a supremum: its coordinate projections are bounded irreducible
  sets of `J`, which have suprema (Chen–He, Proposition 4.5 and the strong completeness of the
  factors).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2253

open TopologyByExample.OpenProblems.QagtPartQ3 TopologyByExample.OpenProblems.Solutions.TbeOp0221
open TopologyByExample.OpenProblems.Solutions.TbeOp4380
open TopologyByExample.OpenProblems.Solutions.TbeOp4380.JPt
open TopologyByExample.OpenProblems.Solutions.TbeOp2253.JPt

/-- The coordinate projection of a directed set is directed. -/
theorem directedOn_eval {d : Set (ℕ → JPt)} (hdir : DirectedOn (· ≤ ·) d) (i : ℕ) :
    DirectedOn (· ≤ ·) (Function.eval i '' d) :=
  directedOn_image_of_monotone (Function.monotone_eval i) hdir

/-- The countable power of Johnstone's dcpo is a dcpo. -/
theorem isDcpo_jPow : IsDcpo (ℕ → JPt) := by
  intro d hne hdir'
  have hdir : DirectedOn (· ≤ ·) d := hdir'
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' d) s := fun i ↦ by
    obtain ⟨s, hs1, hs2⟩ := JPt.isDcpo _ (hne.image _) fun x hx y hy ↦ directedOn_eval hdir i
      x hx y hy
    exact ⟨s, fun x hx ↦ hs1 x hx, fun u hu ↦ hs2 u hu⟩
  choose s hs using h
  have hlub : IsLUB d s := isLUB_pi.2 hs
  exact ⟨s, fun x hx ↦ hlub.1 hx, fun u hu ↦ hlub.2 hu⟩

/-- Inverse images of Scott-closed sets under coordinate projections are Scott-closed. -/
theorem scottClosed_preimage_eval {F : Set JPt} (hF : ScottClosed F) (i : ℕ) :
    ScottClosed (Function.eval i ⁻¹' F : Set (ℕ → JPt)) := by
  refine ⟨fun a b hba ha ↦ hF.1 (hba i) ha, fun d hd hne hdir a ha ↦ ?_⟩
  exact hF.2 (image_subset_iff.2 hd) (hne.image _) (directedOn_eval hdir i) (isLUB_pi.1 ha i)

/-- Bounded irreducible sets of the countable power have suprema. -/
theorem exists_isLUB_jPow {A : Set (ℕ → JPt)} (hA : OrdIrred A) {z : ℕ → JPt}
    (hz : A ⊆ Iic z) : ∃ a, IsLUB A a := by
  have h : ∀ i, ∃ s, IsLUB (Function.eval i '' A) s := by
    intro i
    refine JPt.exists_isLUB_of_ordIrred ⟨hA.1.image _, fun F₁ F₂ h₁ h₂ hsub ↦ ?_⟩
      (u := z i) ?_
    · have hsub' : A ⊆ Function.eval i ⁻¹' F₁ ∪ Function.eval i ⁻¹' F₂ := fun x hx ↦
        hsub (mem_image_of_mem _ hx)
      rcases hA.2 _ _ (scottClosed_preimage_eval h₁ i) (scottClosed_preimage_eval h₂ i)
        hsub' with h | h
      · exact Or.inl (image_subset_iff.2 h)
      · exact Or.inr (image_subset_iff.2 h)
    · rintro _ ⟨x, hx, rfl⟩
      exact hz hx i
  choose s hs using h
  exact ⟨s, isLUB_pi.2 hs⟩

/-- Truncation of a point of `J` at height `n`. -/
def tr (n : ℕ) : JPt → JPt
  | fin m k => fin m (min k n)
  | inf m => fin m n

/-- The generators: coordinates `i < n` truncated at height `n`, the others minimal. -/
def trunc (n : ℕ) (x : ℕ → JPt) : ℕ → JPt := fun i ↦
  if i < n then tr n (x i) else fin (x i).col 0

/-- `(col y, 0)` lies below `y`. -/
theorem fin_col_zero_le (y : JPt) : fin y.col 0 ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le k⟩
  | inf m => exact Or.inl rfl

/-- `(col y, 0)` lies below every truncation of `y`. -/
theorem fin_col_zero_le_tr (n : ℕ) (y : JPt) : fin y.col 0 ≤ tr n y := by
  cases y with
  | fin m k => exact ⟨rfl, Nat.zero_le _⟩
  | inf m => exact ⟨rfl, Nat.zero_le _⟩

/-- Truncations are below the point. -/
theorem tr_le (n : ℕ) (y : JPt) : tr n y ≤ y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_left k n⟩
  | inf m => exact Or.inl rfl

/-- Truncations increase with the height. -/
theorem tr_mono {n n' : ℕ} (h : n ≤ n') (y : JPt) : tr n y ≤ tr n' y := by
  cases y with
  | fin m k => exact ⟨rfl, min_le_min_left k h⟩
  | inf m => exact ⟨rfl, h⟩

/-- The generators increase with `n`. -/
theorem trunc_mono (x : ℕ → JPt) : Monotone fun n ↦ trunc n x := by
  intro n n' h i
  simp only [trunc]
  by_cases hi : i < n
  · simp only [hi, lt_of_lt_of_le hi h, ↓reduceIte]
    exact tr_mono h _
  · simp only [hi, ↓reduceIte]
    by_cases hi' : i < n'
    · simp only [hi', ↓reduceIte]; exact fin_col_zero_le_tr _ _
    · simp only [hi', ↓reduceIte]; exact le_refl _

/-- The generators lie below the point. -/
theorem trunc_le (n : ℕ) (x : ℕ → JPt) : trunc n x ≤ x := by
  intro i
  simp only [trunc]
  split_ifs
  · exact tr_le _ _
  · exact fin_col_zero_le _

/-- A point is the supremum of its generators. -/
theorem isLUB_trunc (x : ℕ → JPt) : IsLUB (range fun n ↦ trunc n x) x := by
  refine ⟨?_, fun u hu ↦ ?_⟩
  · rintro _ ⟨n, rfl⟩; exact trunc_le n x
  intro i
  have hu' : ∀ n, trunc n x i ≤ u i := fun n ↦ hu ⟨n, rfl⟩ i
  cases hxi : x i with
  | fin m k =>
    have := hu' (max k i + 1)
    have hlt : i < max k i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    rwa [min_eq_left (by omega)] at this
  | inf m =>
    refine le_of_eq (eq_inf_of_unbounded fun N ↦ ⟨max N i + 1, by omega, ?_⟩).symm
    have := hu' (max N i + 1)
    have hlt : i < max N i + 1 := by omega
    simp only [trunc, hlt, ↓reduceIte, hxi, tr] at this
    exact this

/-- The generators have finite principal ideals. -/
theorem finite_Iic_trunc (n : ℕ) (x : ℕ → JPt) : (Iic (trunc n x)).Finite := by
  let r : (ℕ → JPt) → (Fin n → JPt) := fun f i ↦ f i
  have hfin : (univ.pi fun i : Fin n ↦ Iic (trunc n x i)).Finite := by
    refine Set.Finite.pi fun i ↦ ?_
    simp only [trunc, i.isLt, ↓reduceIte]
    cases x i with
    | fin m k => exact finite_Iic_fin _ _
    | inf m => exact finite_Iic_fin _ _
  refine Set.Finite.of_finite_image (f := r) (hfin.subset ?_) ?_
  · rintro _ ⟨f, hf, rfl⟩ i -
    exact hf i
  · intro f hf g hg hfg
    funext i
    by_cases hi : i < n
    · exact congrFun hfg ⟨i, hi⟩
    · have h1 := hf i
      have h2 := hg i
      simp only [trunc, hi, ↓reduceIte] at h1 h2
      rw [eq_of_le_fin_zero h1, eq_of_le_fin_zero h2]

/-- **Chen–He, Theorem 4.7 for `I = ℕ`.** The countable power of Johnstone's dcpo is
`C_σ`-determined. -/
theorem isCSigmaDetermined_jPow : IsCSigmaDetermined (ℕ → JPt) := by
  refine isCSigmaDetermined_of_gen isDcpo_jPow (fun x ↦ ?_) fun A _ hA z hz ↦
    exists_isLUB_jPow hA hz
  refine ⟨range fun n ↦ trunc n x, range_nonempty _, ?_, isLUB_trunc x, ?_⟩
  · exact directedOn_range.2 (trunc_mono x).directed_le
  · rintro _ ⟨n, rfl⟩; exact finite_Iic_trunc n x

end TopologyByExample.OpenProblems.Solutions.TbeOp2253
