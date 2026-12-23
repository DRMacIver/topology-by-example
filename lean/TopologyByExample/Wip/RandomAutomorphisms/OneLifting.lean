/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Wip.RandomAutomorphisms.Events
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.AutomorphismModels.Silver.Cube

/-!
# One lifting from countably many

Let `J j` be pairwise disjoint finite sets of natural numbers. For each sequence `b` of finite sets
in a transitive model `N`, let `Z b` be a random set of natural numbers. A lifting assigns to `j`
and to a finite set `β` a random subset of `J j`. It is good for `b` if, for almost all `j`, the
value at `j` and `b j` agrees with `Z b` on `J j` except on a small set.

If countably many liftings which form a sequence in `N` are such that each `b` has a good one, then
one of them is good for all `b`, with twice the error. Otherwise there is for each lifting a
sequence for which it is bad infinitely often. The sequence `b` which agrees with each of these at
infinitely many places has no good lifting.

The theorem has two hypotheses on `Z`: it depends locally on `b`, and the sequences for which the
liftings are bad can be chosen in `N`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.RandomAutomorphisms

open Forcing Forcing.TransitiveModel Forcing.FilterMiller MeasureTheory Filter

variable {N : Set ZFSet.{u}} {Ω : Type v}

/-- The set of the points at which two random sets differ on the finite set `s`. -/
def differ (s : Finset ℕ) (A B : ℕ → Set Ω) : Set Ω := {ω | ∃ k ∈ s, ¬ (ω ∈ A k ↔ ω ∈ B k)}

theorem differ_comm (s : Finset ℕ) (A B : ℕ → Set Ω) : differ s A B = differ s B A := by
  ext ω
  simp only [differ, Set.mem_ofPred_eq, iff_comm]

theorem differ_subset (s : Finset ℕ) (A B C : ℕ → Set Ω) :
    differ s A C ⊆ differ s A B ∪ differ s B C := by
  rintro ω ⟨k, hk, h⟩
  by_cases h1 : ω ∈ A k ↔ ω ∈ B k
  · exact .inr ⟨k, hk, fun h2 ↦ h (h1.trans h2)⟩
  · exact .inl ⟨k, hk, h1⟩

/-- A function on the natural numbers belongs to the model. -/
def RealFun {α : Type} [Coded α] (N : Set ZFSet.{u}) (f : ℕ → α) : Prop :=
  Real N {p : ℕ × α | p.2 = f p.1}

variable [MeasurableSpace Ω] {μ : Measure Ω}

theorem differ_le [IsFiniteMeasure μ] (s : Finset ℕ) (A B C : ℕ → Set Ω) :
    μ.real (differ s A C) ≤ μ.real (differ s A B) + μ.real (differ s B C) :=
  (measureReal_mono (differ_subset s A B C)).trans (measureReal_union_le _ _)

/-- Each sequence has a good lifting among countably many liftings which belong to the model. The
errors are at most `1 / q`. -/
def Covered (E : EventModel N μ) (J : ℕ → Finset ℕ) (Z : (ℕ → Finset ℕ) → ℕ → Set Ω) (q : ℕ) :
    Prop :=
  ∃ F : ℕ × ℕ × Finset ℕ × ℕ → Set Ω, E.Fam F ∧ ∀ b, RealFun N b → ∃ i, ∀ᶠ j in atTop,
    q * μ.real (differ (J j) (fun k ↦ F (i, j, b j, k)) (Z b)) ≤ 1

/-- If each lifting is bad for some sequence, then such sequences can be chosen in the model,
together with infinite sets of places. -/
def Selects (E : EventModel N μ) (J : ℕ → Finset ℕ) (Z : (ℕ → Finset ℕ) → ℕ → Set Ω) (q : ℕ) :
    Prop :=
  ∀ F : ℕ × ℕ × Finset ℕ × ℕ → Set Ω, E.Fam F →
    (∀ i, ∃ b, RealFun N b ∧ ∃ᶠ j in atTop,
      2 < q * μ.real (differ (J j) (fun k ↦ F (i, j, b j, k)) (Z b))) →
    ∃ (B : ℕ × ℕ → Finset ℕ) (T : Set (ℕ × ℕ)), Real N {p : (ℕ × ℕ) × Finset ℕ | p.2 = B p.1} ∧
      Real N T ∧ (∀ i, ∃ᶠ j in atTop, (i, j) ∈ T) ∧ ∀ i j, (i, j) ∈ T →
        2 < q * μ.real (differ (J j) (fun k ↦ F (i, j, B (i, j), k)) (Z fun j ↦ B (i, j)))

/-- The random set `Z b` depends locally on `b`, up to errors which tend to zero. -/
def IsLocal (N : Set ZFSet.{u}) (μ : Measure Ω) (J : ℕ → Finset ℕ)
    (Z : (ℕ → Finset ℕ) → ℕ → Set Ω) : Prop :=
  ∀ b b', RealFun N b → RealFun N b' → ∀ ε > 0, ∀ᶠ j in atTop, b j = b' j →
    μ.real (differ (J j) (Z b) (Z b')) ≤ ε

variable [TransitiveModel N]

/-- A set of pairs with infinite rows contains, in the model, a sequence of pairs with increasing
second members in which each row occurs infinitely often. -/
private theorem exists_places {T : Set (ℕ × ℕ)} (hT : Real N T)
    (h : ∀ i, ∃ᶠ j in atTop, (i, j) ∈ T) :
    ∃ f : ℕ → ℕ, RealFun N f ∧ StrictMono f ∧
      ∀ n, ((Coded.dec (n + 1) : ℕ × ℕ).1, f (n + 1)) ∈ T := by
  have hS : Real N {p : ℕ × ℕ × ℕ | p.2.1 < p.2.2 ∧
      ((Coded.dec (p.1 + 1) : ℕ × ℕ).1, p.2.2) ∈ T} := by
    refine STerm.real (.setOf ?_)
    have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × ℕ × ℕ) (ρ 0)) := .ofDef (.var 0)
    exact .and (Term.lt w.snd.fst w.snd.snd)
      (Term.mem (.prodMk (Term.fst (Term.dec w.fst.succ)) w.snd.snd) (.const hT))
  obtain ⟨f, hf, -, h1⟩ := TrivialInPowerRows.exists_chain hS (fun k a ↦ by
    obtain ⟨j, hj, hjT⟩ := ((h (Coded.dec (k + 1) : ℕ × ℕ).1).and_eventually
      (eventually_gt_atTop a)).exists
    exact ⟨j, hjT, hj⟩) 0
  exact ⟨f, hf, strictMono_nat_of_lt_succ fun n ↦ (h1 n).1, fun n ↦ (h1 n).2⟩

/-- **One lifting.** If each sequence has a good lifting among countably many, then one lifting is
good for all sequences. -/
theorem exists_lifting [IsFiniteMeasure μ] {E : EventModel N μ} {J : ℕ → Finset ℕ}
    {Z : (ℕ → Finset ℕ) → ℕ → Set Ω} {q : ℕ} (hcov : Covered E J Z q) (hsel : Selects E J Z q)
    (hloc : IsLocal N μ J Z) :
    ∃ F : ℕ × Finset ℕ × ℕ → Set Ω, E.Fam F ∧ ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (j, b j, k)) (Z b)) ≤ 2 := by
  obtain ⟨F, hF, hcov⟩ := hcov
  by_cases hgood : ∃ i, ∀ b, RealFun N b → ∀ᶠ j in atTop,
      q * μ.real (differ (J j) (fun k ↦ F (i, j, b j, k)) (Z b)) ≤ 2
  · obtain ⟨i, hi⟩ := hgood
    refine ⟨fun a ↦ F (i, a), E.fam hF (α := ℕ × Finset ℕ × ℕ) ?_, hi⟩
    exact EventModel.Fam.evTerm (A := F) (.prodMk (.const i) (.ofDef (.var 0)))
  exfalso
  obtain ⟨B, T, hB, hT, hTi, hbad⟩ := hsel F hF fun i ↦ by
    by_contra hi
    refine hgood ⟨i, fun b hb ↦ ?_⟩
    by_contra hb'
    exact hi ⟨b, hb, (not_eventually.mp hb').mono fun j hj ↦ not_le.mp hj⟩
  obtain ⟨f, hf, hmono, hfT⟩ := exists_places hT hTi
  -- the sequence which agrees with each of the chosen sequences infinitely often
  have hS : Real N {p : ℕ × Finset ℕ | ∃ n : ℕ, p.1 = f n ∧
      p.2 = B ((Coded.dec n : ℕ × ℕ).1, p.1)} := by
    refine STerm.real (.setOf (ex_coded ?_))
    have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 1)) := .ofDef (.var 1)
    have w' : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de ℕ (ρ 0)) := .ofDef (.var 0)
    exact .and (Term.eq w.fst (Term.app hf w'))
      (Term.eq w.snd (Term.app hB (.prodMk (Term.fst (Term.dec w')) w.fst)))
  obtain ⟨b, hb, hbS⟩ := exists_real_choice hS
  have hbf (n : ℕ) : b (f n) = B ((Coded.dec n : ℕ × ℕ).1, f n) := by
    obtain ⟨m, hm, h⟩ := hbS (f n) ⟨B ((Coded.dec n : ℕ × ℕ).1, f n), n, rfl, rfl⟩
    obtain rfl := hmono.injective hm
    exact h
  obtain ⟨i, hi⟩ := hcov b hb
  have hBi : RealFun N fun j ↦ B (i, j) := by
    refine STerm.real (.setOf ?_)
    have w : Term N (fun ρ : ℕ → ZFSet.{u} ↦ de (ℕ × Finset ℕ) (ρ 0)) := .ofDef (.var 0)
    exact Term.eq w.snd (Term.app hB (.prodMk (.const i) w.fst))
  have hl := hloc b _ hb hBi (1 / (q + 1)) (by positivity)
  obtain ⟨M, hM⟩ := eventually_atTop.mp (hi.and hl)
  -- a place of the row `i` beyond `M`
  let n := Coded.enc ((i, M + 1) : ℕ × ℕ)
  have hn : M + 1 ≤ n := Nat.right_le_pair _ _
  obtain ⟨n', hn'⟩ : ∃ n', n = n' + 1 := ⟨n - 1, by omega⟩
  have hdec : (Coded.dec (n' + 1) : ℕ × ℕ).1 = i := by
    rw [← hn', Coded.dec_enc]
  have hj : M ≤ f (n' + 1) := by
    have := hmono.le_apply (x := n' + 1)
    omega
  have hT' := hfT n'
  have hb' := hbf (n' + 1)
  rw [hdec] at hT' hb'
  obtain ⟨h1, h2⟩ := hM _ hj
  have h3 := hbad i _ hT'
  have h4 := differ_le (μ := μ) (J (f (n' + 1))) (fun k ↦ F (i, f (n' + 1), b (f (n' + 1)), k))
    (Z b) (Z fun j ↦ B (i, j))
  replace h2 := h2 hb'
  rw [← hb'] at h3
  have h5 : (q : ℝ) * (1 / (q + 1)) ≤ 1 := by
    rw [mul_one_div, div_le_one (by positivity)]
    linarith
  have hq : (0 : ℝ) ≤ q := q.cast_nonneg
  have h6 := mul_le_mul_of_nonneg_left (h4.trans (add_le_add_right h2 _)) hq
  rw [mul_add] at h6
  linarith

end TopologyByExample.RandomAutomorphisms
