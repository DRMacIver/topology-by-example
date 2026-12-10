/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# Locally finite covers extracted from a strong Choquet strategy

Each set in the cover comes with a legal finite history. Refining the responses to all
sufficiently small next moves gives the following cover and a parent map between the levels.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Metric Filter Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private abbrev Move (X : Type) := X × Set X
private abbrev Strategy (X : Type) := (n : ℕ) → (Fin (n + 1) → Move X) → Set X

private def answer {X : Type} (σ : Strategy X) (m : ℕ → Move X) (n : ℕ) :=
  σ n (fun i => m i.val)

private theorem answer_congr {X : Type} (σ : Strategy X) {a b : ℕ → Move X} {n : ℕ}
    (h : ∀ k ≤ n, a k = b k) : answer σ a n = answer σ b n :=
  congrArg (σ n) (funext fun i => h _ (Nat.le_of_lt_succ i.isLt))

private def Legal {X : Type} [TopologicalSpace X] (σ : Strategy X) (m : ℕ → Move X) (n : ℕ) :=
  (∀ k ≤ n, IsOpen (m k).2 ∧ (m k).1 ∈ (m k).2) ∧
    ∀ k < n, (m (k + 1)).2 ⊆ answer σ m k

private def radius (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

private theorem radius_pos (n : ℕ) : 0 < radius n := by dsimp [radius]; positivity

private structure Level {X : Type} [MetricSpace X] (σ : Strategy X) (n : ℕ) where
  m : X → ℕ → Move X
  piece : X → Set X
  op : ∀ i, IsOpen (piece i)
  cover : ∀ x, ∃ i, x ∈ piece i
  fin : LocallyFinite piece
  sub : ∀ i, piece i ⊆ answer σ (m i) n
  legal : ∀ i, Legal σ (m i) n
  size : ∀ i, (m i n).2 ⊆ ball (m i n).1 (radius n)

private def Valid {X : Type} [TopologicalSpace X] (σ : Strategy X) :=
  ∀ m n, Legal σ m n → IsOpen (answer σ m n) ∧
    (m n).1 ∈ answer σ m n ∧ answer σ m n ⊆ (m n).2

private theorem makeLevel {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ)
    (n : ℕ) (m : X → ℕ → Move X) (hm : ∀ i, Legal σ (m i) n)
    (hpt : ∀ i, (m i n).1 = i)
    (hsz : ∀ i, (m i n).2 ⊆ ball (m i n).1 (radius n)) :
    ∃ T : Level σ n, T.m = m := by
  have hr (i : X) := hσ (m i) n (hm i)
  have cov : ⋃ i, answer σ (m i) n = univ := iUnion_eq_univ_iff.mpr fun x =>
    ⟨x, by simpa only [hpt] using (hr x).2.1⟩
  obtain ⟨U, ho, hcov, hf, hsub⟩ := precise_refinement _ (fun i => (hr i).1) cov
  exact ⟨⟨m, U, ho, iUnion_eq_univ_iff.mp hcov, hf, hsub, hm, hsz⟩, rfl⟩

private def initial {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) : Level σ 0 := by
  let m (x : X) (_ : ℕ) : Move X := (x, ball x (radius 0))
  exact (makeLevel hσ 0 m (fun i => ⟨fun _ _ => ⟨isOpen_ball, mem_ball_self (radius_pos 0)⟩,
    fun _ h => (Nat.not_lt_zero _ h).elim⟩) (fun _ => rfl) (fun _ => Subset.rfl)).choose

private structure Step {X : Type} [MetricSpace X] {σ : Strategy X} {n : ℕ} (T : Level σ n) where
  child : Level σ (n + 1)
  parent : X → X
  sub : ∀ i, child.piece i ⊆ T.piece (parent i)
  compatible : ∀ i k, k ≤ n → child.m i k = T.m (parent i) k

private def step {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) {n : ℕ}
    (T : Level σ n) : Step T := by
  classical
  choose p hp using T.cover
  let U (i : X) := T.piece (p i) ∩ ball i (radius (n + 1))
  let m (i : X) := update (T.m (p i)) (n + 1) (i, U i)
  have pre (i : X) (k : ℕ) (hk : k ≤ n) : m i k = T.m (p i) k :=
    update_of_ne (by omega) ..
  have last (i : X) : m i (n + 1) = (i, U i) := update_self ..
  have legal (i : X) : Legal σ (m i) (n + 1) := by
    constructor
    · intro k hk
      rcases hk.eq_or_lt with rfl | hlt
      · rw [last]
        exact ⟨(T.op _).inter isOpen_ball, hp i, mem_ball_self (radius_pos _)⟩
      · rw [pre _ _ (by omega)]
        exact (T.legal _).1 k (by omega)
    · intro k hk
      rw [answer_congr σ (fun j hj => pre i j (by omega))]
      rcases (show k ≤ n by omega).eq_or_lt with rfl | hlt
      · rw [last]
        exact inter_subset_left.trans (T.sub _)
      · rw [pre _ _ (by omega)]
        exact (T.legal _).2 _ hlt
  have e := makeLevel hσ (n + 1) m legal (fun i => by rw [last])
    (fun i => by rw [last]; exact inter_subset_right)
  let C := e.choose
  have eqm : C.m = m := e.choose_spec
  refine ⟨C, p, fun i => ?_, fun i k hk => eqm ▸ pre i k hk⟩
  apply (C.sub i).trans
  apply (hσ _ _ (C.legal i)).2.2.trans
  rw [eqm, last]
  exact inter_subset_left

private def levels {X : Type} [MetricSpace X] {σ : Strategy X} (hσ : Valid σ) :
    (n : ℕ) → Level σ n
  | 0 => initial hσ
  | n + 1 => (step hσ (levels hσ n)).child

/-- A strong Choquet strategy gives locally finite refining covers. Along every coherent
branch, all sets in the covers approach one common point of the original space. -/
theorem exists_choquet_covers {X : Type} [MetricSpace X] (h : QagtPartQ2.IsStronglyChoquet X) :
    ∃ (U : ℕ → X → Set X) (p : ℕ → X → X),
      (∀ n i, IsOpen (U n i)) ∧ (∀ n x, ∃ i, x ∈ U n i) ∧
      (∀ n, LocallyFinite (U n)) ∧ (∀ n i, U (n + 1) i ⊆ U n (p n i)) ∧
      ∀ (a : ℕ → X), (∀ n, p n (a (n + 1)) = a n) →
        ∃ x, ∀ n y, y ∈ U n (a n) → dist y x ≤ 2 / ((n : ℝ) + 1) := by
  rcases h with ⟨σ, hσ⟩
  have hv : Valid σ := fun m n hl => (hσ (fun i => (m i).1) (fun i => (m i).2)).1 n hl.1 hl.2
  let T := levels hv
  let P (n : ℕ) := step hv (T n)
  refine ⟨fun n => (T n).piece, fun n => (P n).parent, fun n => (T n).op, fun n => (T n).cover,
    fun n => (T n).fin, fun n => (P n).sub, ?_⟩
  intro a ha
  let m (k : ℕ) := (T k).m (a k) k
  have he (k n : ℕ) (hkn : k ≤ n) : (T n).m (a n) k = m k := by
    induction n, hkn using Nat.le_induction with
    | base => rfl
    | succ n hn ih =>
      exact ((P n).compatible _ _ hn).trans
        ((congrArg (fun j => (T n).m j k) (ha n)).trans ih)
  have hAns (n : ℕ) : answer σ ((T n).m (a n)) n = answer σ m n :=
    answer_congr σ (fun k hk => he k n hk)
  have ok : ∀ n, IsOpen (m n).2 ∧ (m n).1 ∈ (m n).2 := fun n => ((T n).legal _).1 n le_rfl
  have nested (n : ℕ) : (m (n + 1)).2 ⊆ answer σ m n := by
    apply ((T (n + 1)).legal (a (n + 1))).2 n (by omega) |>.trans
    exact (answer_congr σ (fun k hk => he k (n + 1) (by omega))).subset
  obtain ⟨x, hx⟩ := (hσ (fun i => (m i).1) (fun i => (m i).2)).2 ok nested
  refine ⟨x, fun n y hy => ?_⟩
  have incl := ((hv _ _ ((T n).legal (a n))).2.2).trans ((T n).size (a n))
  have hy' := incl ((T n).sub _ hy)
  have hm : x ∈ answer σ m n := mem_iInter.mp hx n
  have hx' := incl (by rwa [hAns n])
  have hdist := dist_triangle_right y x ((T n).m (a n) n).1
  change dist y _ < 1 / _ at hy'
  change dist x _ < 1 / _ at hx'
  apply (hdist.trans (add_le_add hy'.le hx'.le)).trans_eq
  ring

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
