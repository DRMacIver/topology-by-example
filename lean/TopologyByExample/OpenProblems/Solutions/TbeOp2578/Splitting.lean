/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.UnitInterval
public import Mathlib.Topology.Constructions
public import TopologyByExample.Spaces.OmegaOne

/-!
# A splitting set in the cube indexed by `ω₁ ⊕ ω₁`

This file holds the combinatorial half of the proof that `[0, 1]^{ω₁}` does not have the complete
invariance property. The index set is `J = ω₁ ⊕ ω₁`: the coordinates `Sum.inl γ` are
*constrained* and the coordinates `Sum.inr γ` are *free*, and both have rank `γ` (`rk`).

* `exists_closed_rank`: for any assignment of countable sets `A j ⊆ J`, there is a countable
  ordinal `δ`, the supremum of a strictly increasing sequence below it, such that the set of
  coordinates of rank below `δ` is closed under `A`. This replaces the club-set argument of
  Koszmider's Lemma 3 and Theorem 12 (only one such ordinal is needed).
* `splitSet`: the closed set of `{0, 1}`-valued points `x` such that, for each `δ` that is the
  limit of a strictly increasing sequence, the value at the constrained coordinate `δ` is forced
  by the free coordinates along a fixed cofinal sequence `seq δ`: a `0` at position `n` forces
  the parity of `n`. This explicit set replaces the inverse-limit recursion of Koszmider's
  Theorem 13; it has the same role (a "splitting set").
* `approx δ m`: points of `splitSet` that agree with the constant `1` on more and more
  coordinates of rank below `δ`, and whose constrained coordinate `δ` is forced to be the parity
  of `m` (`tendsto_approx`, `approx_mem_splitSet`).

Reference: P. Koszmider, *On the complete invariance property in some uncountable products*,
Canad. Math. Bull. 35 (1992), 221–229 (read in full). The construction here is the agents' own
simplification of the paper's splitting set; it is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompleteInvariance

/-- The rank of a coordinate of `OmegaOne ⊕ OmegaOne`: its ordinal in either copy. -/
def rk : OmegaOne ⊕ OmegaOne → OmegaOne := Sum.elim id id

/-- `s` is a strictly increasing sequence below `δ` with supremum `δ`. -/
def IsCof (δ : OmegaOne) (s : ℕ → OmegaOne) : Prop :=
  StrictMono s ∧ (∀ n, s n < δ) ∧ ∀ γ < δ, ∃ n, γ < s n

/-- The coordinates of rank at most `γ` form a countable set. -/
theorem countable_rk_le (γ : OmegaOne) : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ}.Countable := by
  have h : {j : OmegaOne ⊕ OmegaOne | rk j ≤ γ} = Sum.inl '' Iic γ ∪ Sum.inr '' Iic γ := by
    ext (j | j) <;> simp [rk]
  rw [h]
  exact ((OmegaOne.countable_Iic γ).image _).union ((OmegaOne.countable_Iic γ).image _)

/-- **Closure ordinal.** For countable sets `A j`, some `δ`, the supremum of a strictly increasing
sequence below it, has the set of coordinates of rank below `δ` closed under `A`. -/
theorem exists_closed_rank (A : OmegaOne ⊕ OmegaOne → Set (OmegaOne ⊕ OmegaOne))
    (hA : ∀ j, (A j).Countable) :
    ∃ δ s, IsCof δ s ∧ ∀ j, rk j < δ → ∀ k ∈ A j, rk k < δ := by
  have hS : ∀ γ : OmegaOne, ∃ b, γ < b ∧ ∀ j, rk j ≤ γ → ∀ k ∈ A j, rk k < b := by
    intro γ
    have hc : (⋃ j ∈ {j | rk j ≤ γ}, rk '' A j).Countable :=
      (countable_rk_le γ).biUnion fun j _ ↦ (hA j).image _
    obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (hc.insert γ)
    refine ⟨Order.succ b, (hb (mem_insert _ _)).trans_lt (Order.lt_succ b), ?_⟩
    intro j hj k hk
    refine (hb (mem_insert_of_mem _ ?_)).trans_lt (Order.lt_succ b)
    exact mem_biUnion hj (mem_image_of_mem _ hk)
  choose g hg using hS
  let d : ℕ → OmegaOne := fun n ↦ g^[n] ⊥
  have hd : ∀ n, d (n + 1) = g (d n) := fun n ↦ Function.iterate_succ_apply' g n ⊥
  have hmono : StrictMono d := strictMono_nat_of_lt_succ fun n ↦ by rw [hd]; exact (hg _).1
  have hbdd : BddAbove (range d) := OmegaOne.bddAbove_of_countable (countable_range d)
  have hle : ∀ n, d n ≤ ⨆ n, d n := fun n ↦ le_ciSup hbdd n
  have hlt : ∀ n, d n < ⨆ n, d n := fun n ↦ (hmono (Nat.lt_succ_self n)).trans_le (hle _)
  refine ⟨⨆ n, d n, d, ⟨hmono, hlt, fun γ hγ ↦ (lt_ciSup_iff hbdd).1 hγ⟩, ?_⟩
  intro j hj k hk
  obtain ⟨n, hn⟩ := (lt_ciSup_iff hbdd).1 hj
  exact ((hg (d n)).2 j hn.le k hk).trans_le (by rw [← hd]; exact hle _)

/-- A fixed cofinal sequence for each `δ` that has one (an arbitrary sequence otherwise). -/
noncomputable def seq (δ : OmegaOne) : ℕ → OmegaOne :=
  open Classical in if h : ∃ s, IsCof δ s then h.choose else fun _ ↦ ⊥

/-- The chosen sequence is cofinal whenever some cofinal sequence exists. -/
theorem seq_spec {δ : OmegaOne} (h : ∃ s, IsCof δ s) : IsCof δ (seq δ) := by
  unfold seq
  split_ifs
  exact h.choose_spec

/-- The parity of `n` as a point of `[0, 1]`: `0` for even `n`, `1` for odd `n`. -/
noncomputable def par (n : ℕ) : unitInterval :=
  open Classical in if Even n then 0 else 1

/-- The splitting set: `{0, 1}`-valued points in which, for every `δ` with a cofinal sequence, a
`0` at the free coordinate `seq δ n` forces the value `par n` at the constrained coordinate `δ`. -/
def splitSet : Set (OmegaOne ⊕ OmegaOne → unitInterval) :=
  {x | (∀ j, x j = 0 ∨ x j = 1) ∧
    ∀ δ, (∃ s, IsCof δ s) → ∀ n, x (Sum.inr (seq δ n)) = 1 ∨ x (Sum.inl δ) = par n}

/-- The splitting set is closed. -/
theorem isClosed_splitSet : IsClosed splitSet := by
  have h01 : ∀ (j : OmegaOne ⊕ OmegaOne) (c : unitInterval),
      IsClosed {x : OmegaOne ⊕ OmegaOne → unitInterval | x j = c} :=
    fun j c ↦ isClosed_eq (continuous_apply j) continuous_const
  rw [splitSet, ofPred_and]
  refine IsClosed.inter ?_ ?_
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun j ↦ (h01 j 0).union (h01 j 1)
  · simp only [ofPred_forall, ofPred_or]
    exact isClosed_iInter fun δ ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun n ↦
      (h01 _ 1).union (h01 _ _)

/-- The constant point `1` lies in the splitting set. -/
theorem one_mem_splitSet : (fun _ ↦ 1 : OmegaOne ⊕ OmegaOne → unitInterval) ∈ splitSet :=
  ⟨fun _ ↦ Or.inr rfl, fun _ _ _ ↦ Or.inl rfl⟩

/-- In a point of the splitting set, a `0` at the free coordinate `seq δ n` forces the
constrained coordinate `δ` to be `par n`. -/
theorem splitSet_forced {x : OmegaOne ⊕ OmegaOne → unitInterval} (hx : x ∈ splitSet)
    {δ : OmegaOne} (hδ : ∃ s, IsCof δ s) {n : ℕ} (h0 : x (Sum.inr (seq δ n)) = 0) :
    x (Sum.inl δ) = par n := by
  refine (hx.2 δ hδ n).resolve_left ?_
  rw [h0]
  exact fun h ↦ zero_ne_one (congrArg Subtype.val h)

/-- The approximating points: `0` at the free coordinate `seq δ m` and at the constrained
coordinates that this forces to be `0`, and `1` elsewhere. -/
noncomputable def approx (δ : OmegaOne) (m : ℕ) : OmegaOne ⊕ OmegaOne → unitInterval :=
  open Classical in
  Sum.elim (fun γ ↦ if (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m then 0 else 1)
    (fun η ↦ if η = seq δ m then 0 else 1)

/-- The approximating points lie in the splitting set. -/
theorem approx_mem_splitSet (δ : OmegaOne) (m : ℕ) : approx δ m ∈ splitSet := by
  classical
  refine ⟨fun j ↦ ?_, fun γ hγ n ↦ ?_⟩
  · rcases j with γ | η <;> simp only [approx, Sum.elim_inl, Sum.elim_inr] <;>
      split_ifs <;> simp
  · simp only [approx, Sum.elim_inl, Sum.elim_inr]
    by_cases he : seq γ n = seq δ m
    · right
      by_cases hn : Even n
      · have h1 : (∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m := ⟨hγ, n, hn, he⟩
        simp only [h1, par, hn, and_self, ite_true]
      · have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
          rintro ⟨-, n', hn', he'⟩
          have := (seq_spec hγ).1.injective (he'.trans he.symm)
          exact hn (this ▸ hn')
        simp only [this, par, hn, ite_false]
    · left
      simp only [he, ite_false]

/-- The approximating point `approx δ m` has `0` at the free coordinate `seq δ m`. -/
theorem approx_inr_seq (δ : OmegaOne) (m : ℕ) : approx δ m (Sum.inr (seq δ m)) = 0 := by
  simp [approx]

/-- On each coordinate of rank below `δ`, the approximating points are eventually `1`. -/
theorem eventually_approx_eq_one {δ : OmegaOne} (hδ : ∃ s, IsCof δ s)
    {j : OmegaOne ⊕ OmegaOne} (hj : rk j < δ) : ∀ᶠ m in atTop, approx δ m j = 1 := by
  classical
  obtain ⟨hmono, -, hcof⟩ := seq_spec hδ
  obtain ⟨N, hN⟩ := hcof (rk j) hj
  filter_upwards [eventually_ge_atTop N] with m hm
  have hlt : rk j < seq δ m := hN.trans_le (hmono.monotone hm)
  rcases j with γ | η
  · simp only [approx, Sum.elim_inl]
    have : ¬ ((∃ s, IsCof γ s) ∧ ∃ n, Even n ∧ seq γ n = seq δ m) := by
      rintro ⟨hγ, n, -, he⟩
      have : seq γ n < γ := (seq_spec hγ).2.1 n
      exact absurd (he ▸ this) (not_lt.2 hlt.le)
    simp only [this, ite_false]
  · simp only [approx, Sum.elim_inr]
    have hne : η ≠ seq δ m := hlt.ne
    simp only [hne, ite_false]

end TopologyByExample.CompleteInvariance
