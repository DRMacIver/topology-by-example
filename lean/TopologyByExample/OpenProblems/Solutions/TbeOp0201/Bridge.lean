/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0201.CaseA
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.RecentProgress3Part2

/-!
# From trees of lists to the statements of the problems

The main argument works with trees of finite sequences represented as lists. The two catalogue
statements of Hrušák's problem instead describe a tree by a family `T n` of functions
`Fin n → ℕ`, one family for each length, and one of them does not require closure under initial
segments. This file translates between the two presentations: a family `T` determines the set of
lists `List.ofFn t` with `t ∈ T n`, and the nodes all of whose initial segments lie in that set
form a tree with the same successor sets and the same branches. We also record a convenient
criterion for a family to be MAD, and deduce from `𝔞 < 𝔡` the existence of a MAD family with
the `⁺`-Ramsey property, in both forms of the statement.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Cardinal TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0201

/-- The `+`-Ramsey property for trees of finite sequences. -/
def PlusRamsey (𝒜 : Set (Set ℕ)) : Prop :=
  ∀ T : Set (List ℕ), IsTree T → (∀ s ∈ T, ¬ InIdeal 𝒜 (succSet T s)) →
    ∃ f, IsBranch T f ∧ ¬ InIdeal 𝒜 (range f)

/-- An infinite family of infinite, pairwise almost disjoint sets which meets every infinite set
in an infinite set is MAD. -/
theorem isMADFamily_of {𝒜 : Set (Set ℕ)} (hinf : 𝒜.Infinite) (hmem : ∀ A ∈ 𝒜, A.Infinite)
    (had : PairwiseAD 𝒜) (hmax : ∀ X : Set ℕ, X.Infinite → ∃ A ∈ 𝒜, (X ∩ A).Infinite) :
    IsMADFamily 𝒜 := by
  refine ⟨hinf, ⟨hmem, fun A hA B hB hAB => had A hA B hB hAB⟩, fun 𝒜' h𝒜' hsub => ?_⟩
  refine (subset_antisymm hsub fun X hX => ?_).symm
  by_contra hX𝒜
  obtain ⟨A, hA, hXA⟩ := hmax X (h𝒜'.1 X hX)
  exact hXA (h𝒜'.2 X hX A (hsub hA) fun h => hX𝒜 (h ▸ hA))

/-- If `𝔞 < 𝔡`, then some MAD family has the `⁺`-Ramsey property. -/
theorem exists_mad_plusRamsey_of_lt
    (h : almostDisjointNumber < CardinalCharacteristics.dominatingNumber) :
    ∃ 𝒜, IsMADFamily 𝒜 ∧ PlusRamsey 𝒜 := by
  obtain ⟨𝒜, h𝒜, hcard⟩ := almostDisjointNumber_exists_witness
  exact ⟨𝒜, h𝒜, fun T hT hpos =>
    exists_positive_branch_of_card_lt h𝒜 (hcard ▸ h) hT hpos⟩

/-! ### Trees given by families of functions on `Fin n` -/

/-- Extend `t : Fin n → ℕ` by the value `k` at position `n`. -/
def snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) : Fin (n + 1) → ℕ :=
  fun i => if h : i.val < n then t ⟨i.val, h⟩ else k

theorem ofFn_snocFn {n : ℕ} (t : Fin n → ℕ) (k : ℕ) :
    List.ofFn (snocFn t k) = List.ofFn t ++ [k] := by
  rw [List.ofFn_succ_last]
  simp [snocFn]

/-- The set of lists `List.ofFn t` with `t ∈ T n`. -/
def treeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∃ n, ∃ t ∈ T n, List.ofFn t = l}

theorem ofFn_mem_treeOf {T : ∀ n : ℕ, Set (Fin n → ℕ)} {n : ℕ} {t : Fin n → ℕ} :
    List.ofFn t ∈ treeOf T ↔ t ∈ T n := by
  constructor
  · rintro ⟨m, s, hs, heq⟩
    have hmn : m = n := by simpa using congrArg List.length heq
    subst hmn
    rwa [List.ofFn_injective heq] at hs
  · exact fun ht => ⟨n, t, ht, rfl⟩

/-- The lists all of whose initial segments lie in `treeOf T`. -/
def prunedTreeOf (T : ∀ n : ℕ, Set (Fin n → ℕ)) : Set (List ℕ) :=
  {l | ∀ m ≤ l.length, l.take m ∈ treeOf T}

theorem prunedTreeOf_isTree {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty) :
    IsTree (prunedTreeOf T) := by
  refine ⟨fun m _ => ?_, fun s k hs m hm => ?_⟩
  · obtain ⟨t, ht⟩ := h0
    rw [List.take_nil]
    simpa using ofFn_mem_treeOf.2 ht
  · have := hs m (by simp; omega)
    rwa [List.take_append_of_le_length hm] at this

/-- A family of functions on `Fin n` in which every node has a positive set of one-step
extensions has a branch with positive range, provided the family is `⁺`-Ramsey. -/
theorem PlusRamsey.exists_branch_fin {𝒜 : Set (Set ℕ)} (hR : PlusRamsey 𝒜)
    {T : ∀ n : ℕ, Set (Fin n → ℕ)} (h0 : (T 0).Nonempty)
    (hpos : ∀ n, ∀ t ∈ T n, ¬ InIdeal 𝒜 {k | snocFn t k ∈ T (n + 1)}) :
    ∃ f : ℕ → ℕ, (∀ n, (fun i : Fin n => f i.val) ∈ T n) ∧ ¬ InIdeal 𝒜 (range f) := by
  have hP := prunedTreeOf_isTree h0
  refine (hR _ hP fun s hs => ?_).imp fun f ⟨hf, hrange⟩ => ⟨fun n => ?_, hrange⟩
  · set t : Fin s.length → ℕ := fun i => s[i] with htdef
    have hts : List.ofFn t = s := List.ofFn_getElem
    have ht : t ∈ T s.length := by
      have := hs s.length le_rfl
      rwa [List.take_length, ← hts, ofFn_mem_treeOf] at this
    refine (hpos _ t ht).imp fun hI => hI.mono fun k hk => ?_
    intro m hm
    rcases Nat.lt_or_ge s.length m with h | h
    · rw [List.take_of_length_le (by simp; omega), ← hts, ← ofFn_snocFn]
      exact ofFn_mem_treeOf.2 hk
    · rw [List.take_append_of_le_length h]
      exact hs m h
  · have := hf n n (by simp)
    rw [List.take_of_length_le (by simp)] at this
    exact ofFn_mem_treeOf.1 this

/-! ### The statements of the problems -/

/-- The ideal in the statements agrees with `InIdeal`. -/
theorem isInAdIdeal_iff (𝒜 : Set (Set ℕ)) (X : Set ℕ) :
    RecentProgress3Part2.IsInAdIdeal 𝒜 X ↔ InIdeal 𝒜 X := Iff.rfl

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Open Problems in
Topology II*. -/
theorem hrusak0201_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    Opit2Ch01To17.HrusakZfcPlusRamseyMadFamily := by
  refine ⟨𝒜, hmad, ?_⟩
  intro _ T h0 _ hpos
  exact hR.exists_branch_fin h0 fun n t ht => hpos n t ht

/-- A `⁺`-Ramsey MAD family witnesses Hrušák's problem in the form of *Recent Progress in
General Topology III*. -/
theorem hrusak0548_of {𝒜 : Set (Set ℕ)} (hmad : IsMADFamily 𝒜) (hR : PlusRamsey 𝒜) :
    RecentProgress3Part2.HrusakPlusRamseyMadFamilyZfc := by
  refine ⟨𝒜, hmad, fun T h0 hpos => ?_⟩
  refine hR.exists_branch_fin h0 fun n t ht => (hpos n t ht).imp fun hI => hI.mono ?_
  rintro k ⟨s, hs, hcs, hlast⟩
  have : s = snocFn t k := by
    funext i
    rcases Fin.eq_castSucc_or_eq_last i with ⟨j, rfl⟩ | rfl
    · simp [snocFn, hcs]
    · simp [snocFn, hlast]
  change snocFn t k ∈ T (n + 1)
  rw [← this]
  exact hs

end TopologyByExample.OpenProblems.Solutions.TbeOp0201
