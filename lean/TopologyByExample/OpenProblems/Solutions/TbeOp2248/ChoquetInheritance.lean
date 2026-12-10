/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import Mathlib.Topology.GDelta.Basic

/-!
# Strong Choquet games on G-delta subspaces

Lift each open move to the ambient space and intersect it with the preceding response and the
current member of the G-delta presentation. A common point of the ambient responses then
belongs to the embedded space.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2248

private abbrev Moves (X : Type) := ℕ → X × Set X

private abbrev Replies (Y : Type) := (n : ℕ) → (Fin (n + 1) → Y × Set Y) → Set Y

private def rooms {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) (m : Moves X) : (n : ℕ) → Set Y
  | 0 => O (m 0).2 ∩ G 0
  | n + 1 => (O (m (n + 1)).2 ∩ G (n + 1)) ∩
      σ n (fun i => (e (m i.val).1, rooms e O G σ m i.val))
termination_by n => n
decreasing_by exact i.isLt

private def reply {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) (m : Moves X) (n : ℕ) : Set Y :=
  σ n (fun i => (e (m i.val).1, rooms e O G σ m i.val))

private theorem rooms_eq {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) {m m' : Moves X} (n : ℕ) (hm : ∀ k ≤ n, m k = m' k) :
    rooms e O G σ m n = rooms e O G σ m' n := by
  induction n using Nat.strong_induction_on with
  | ind n ih =>
    cases n with
    | zero => rw [rooms, rooms, hm 0 le_rfl]
    | succ n =>
      rw [rooms, rooms, hm _ le_rfl]
      congr 1
      apply congrArg (σ n)
      funext i
      have he := hm i.val (by omega)
      exact Prod.ext (congrArg (fun z : X × Set X => e z.1) he)
        (ih _ (by omega) (fun k hk => hm k (by omega)))

private theorem reply_eq {X Y : Type} (e : X → Y) (O : Set X → Set Y) (G : ℕ → Set Y)
    (σ : Replies Y) {m m' : Moves X} (n : ℕ) (hm : ∀ k ≤ n, m k = m' k) :
    reply e O G σ m n = reply e O G σ m' n := by
  apply congrArg (σ n)
  funext i
  have he := hm i.val (by omega)
  exact Prod.ext (congrArg (fun z : X × Set X => e z.1) he)
    (rooms_eq _ _ _ _ _ (fun k hk => hm k (by omega)))

/-- The strong Choquet property is inherited by an embedded G-delta subspace. -/
theorem stronglyChoquet_of_embedding {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsEmbedding f) (hr : IsGδ (range f))
    (hy : QagtPartQ2.IsStronglyChoquet Y) : QagtPartQ2.IsStronglyChoquet X := by
  classical
  obtain ⟨σ, hs⟩ := hy
  obtain ⟨G, hg, hG⟩ := hr.eq_iInter_nat
  let O (U : Set X) := if h : IsOpen U then (hf.isInducing.isOpen_iff.mp h).choose else ∅
  have op (U : Set X) (h : IsOpen U) : IsOpen (O U) ∧ f ⁻¹' O U = U := by
    simpa only [O, dite_eq_left h] using (hf.isInducing.isOpen_iff.mp h).choose_spec
  have fG (x : X) (n : ℕ) : f x ∈ G n := mem_iInter.mp (hG ▸ mem_range_self x) n
  let τ (n : ℕ) (u : Fin (n + 1) → X × Set X) :=
    f ⁻¹' reply f O G σ (fun k => u ⟨min k n, by omega⟩) n
  refine ⟨τ, fun x U => ?_⟩
  let m : Moves X := fun n => (x n, U n)
  let A := rooms f O G σ m
  let B := reply f O G σ m
  let V (n : ℕ) := τ n (fun i => (x i.val, U i.val))
  have tr (n : ℕ) : V n = f ⁻¹' B n := by
    apply congrArg (preimage f)
    apply reply_eq
    intro k hk
    simp only [min_eq_left hk, m]
  have link (n : ℕ) : A (n + 1) = (O (U (n + 1)) ∩ G (n + 1)) ∩ B n := by
    dsimp only [A, B, m, reply]
    rw [rooms]
  have nest (n : ℕ) : A (n + 1) ⊆ B n := link n ▸ inter_subset_right
  have subO (n : ℕ) : A n ⊆ O (U n) ∩ G n := by
    cases n with
    | zero => change rooms _ _ _ _ _ 0 ⊆ _; rw [rooms]
    | succ n => rw [link]; exact inter_subset_left
  have ok (n : ℕ) (hU : ∀ i ≤ n, IsOpen (U i) ∧ x i ∈ U i)
      (hn : ∀ i < n, U (i + 1) ⊆ V i) : IsOpen (A n) ∧ f (x n) ∈ A n := by
    induction n using Nat.strong_induction_on with
    | ind n ih =>
      have hm := op _ (hU n le_rfl).1
      have hp : f (x n) ∈ O (U n) := (Set.ext_iff.mp hm.2 _).mpr (hU n le_rfl).2
      cases n with
      | zero =>
        change IsOpen (rooms _ _ _ _ _ 0) ∧ _ ∈ rooms _ _ _ _ _ 0
        rw [rooms]
        exact ⟨hm.1.inter (hg 0), hp, fG _ _⟩
      | succ n =>
        have hk := (hs (fun k => f (x k)) A).1 n
          (fun i hi => ih i (by omega) (fun k hk => hU k (by omega))
            (fun k hk => hn k (by omega))) (fun i _ => nest i)
        rw [link]
        exact ⟨(hm.1.inter (hg _)).inter hk.1, ⟨hp, fG _ _⟩,
          (Set.ext_iff.mp (tr n) _).mp (hn n (by omega) (hU _ le_rfl).2)⟩
  constructor
  · intro n hU hn
    have hB := (hs (fun k => f (x k)) A).1 n
      (fun k hk => ok k (fun j hj => hU j (by omega)) (fun j hj => hn j (by omega)))
      (fun i _ => nest i)
    change IsOpen (V n) ∧ x n ∈ V n ∧ V n ⊆ U n
    rw [tr]
    refine ⟨hB.1.preimage hf.continuous, hB.2.1, ?_⟩
    rw [← (op _ (hU n le_rfl).1).2]
    exact preimage_mono (hB.2.2.trans ((subO n).trans inter_subset_left))
  · intro hU hn
    have hA (n : ℕ) := ok n (fun i _ => hU i) (fun i _ => hn i)
    obtain ⟨y, hy⟩ := (hs (fun k => f (x k)) A).2 hA nest
    have hyB (n : ℕ) : y ∈ B n := mem_iInter.mp hy n
    have hyr : y ∈ range f := by
      rw [hG]
      apply mem_iInter.mpr
      intro n
      have hh := (hs (fun k => f (x k)) A).1 n (fun i _ => hA i) (fun i _ => nest i)
      exact (subO n (hh.2.2 (hyB n))).2
    obtain ⟨z, rfl⟩ := hyr
    refine ⟨z, mem_iInter.mpr fun n => ?_⟩
    change z ∈ V n
    rw [tr]
    exact hyB n

end TopologyByExample.OpenProblems.Solutions.TbeOp2248
