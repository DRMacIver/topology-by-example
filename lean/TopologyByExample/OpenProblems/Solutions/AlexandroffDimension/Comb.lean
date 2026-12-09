/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AlexandroffDimension.AlexPoset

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
  | p => simp [rank]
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
  · simp [hi, h0]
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
      | p i => simpa using hy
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
            | p i' => exact hne (by simpa [φ] using hxy)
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
  | p => simp [rank]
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
    | p i' => simpa using hy
    | q j => exact absurd hy not_q_le_p
  · intro i hi j hj h
    exact hinj i hi j hj (by simpa using h)
  · intro i j h1 h2 h3
    simpa using hle i j h1 h2 h3
  · intro i j h1 h2 h3 h
    have := hnle i j h1 h2 h3
    simp only [p_le_q] at h
    omega
  · intro j j' h1 h2 h3
    exact q_le_q.2 (Fin.le_def.2 (hmono j j' h1 h2 h3))

end Comb

end TopologyByExample.OpenProblems.Solutions.AlexPoset
