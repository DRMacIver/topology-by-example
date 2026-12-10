/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.RecentProgress2

/-!
# Products of two strictly `o`-bounded groups

We prove that the product of two strictly `o`-bounded Hausdorff topological groups is strictly
`o`-bounded, answering Tkachenko's question in the affirmative.

The argument follows L. Zdomskyy, "o-Boundedness of free objects over a Tychonoff space",
Matematychni Studii 25 (2006), 10–28, Lemma 22 and Corollaries 23–24 (Corollary 24: the product
of finitely many strictly `o`-bounded topological groups is strictly `o`-bounded). First a winning
strategy `σ` is strengthened to a strategy `τ` which, against any legal play, wins at all but
finitely many moves: `τ` answers a history of length `n + 1` with the union of the answers of `σ`
to all histories formed from at most `n + 1` of the sets played so far (with repetitions and any
order allowed, which only enlarges a finite union). If `τ` missed a point at infinitely many
moves, the play restricted to those moves would be a legal play defeating `σ`. Second, every open
neighbourhood `W` of the identity of the product contains a box `U(W) ×ˢ V(W)`, and the product
strategy plays the products of the strengthened strategies on the two coordinate plays. The
reference and the adaptation of these steps to the game as formalized here were proposed by an
AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and checked by the
agents and by Lean; the coarser choice of index lists in `τ` is the agents' own. Not claimed as
new. Not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3295

variable {G : Type} [Group G] [TopologicalSpace G]

/-- The strategy `σ` wins the strict `o`-boundedness game on `G`. -/
def Wins (σ : List (Set G) → Finset G) : Prop :=
  ∀ U : ℕ → Set G, (∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) →
    ∀ g : G, ∃ n : ℕ, ∃ f ∈ σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
      ∃ u ∈ U n, g = f * u

open scoped Classical in
/-- The union of the answers of `σ` to every history built from at most `n + 1` entries of `L`
with indices at most `n`. -/
noncomputable def strengthenAt (σ : List (Set G) → Finset G) (L : List (Set G)) (n : ℕ) :
    Finset G :=
  Finset.univ.biUnion fun p : Σ j : Fin (n + 1), (Fin (j.val + 1) → Fin (n + 1)) =>
    σ (List.ofFn fun i => L.getD (p.2 i).val ∅)

/-- The strengthened strategy: `strengthenAt` at the last index of the history. -/
noncomputable def strengthen (σ : List (Set G) → Finset G) (L : List (Set G)) : Finset G :=
  strengthenAt σ L (L.length - 1)

omit [Group G] [TopologicalSpace G] in
/-- Reading an entry of a history of a play back from the list. -/
lemma getD_ofFn (U : ℕ → Set G) {n m : ℕ} (hm : m < n) :
    (List.ofFn fun i : Fin n => U i.val).getD m ∅ = U m := by
  simp [List.getD_eq_getElem?_getD, hm]

/-- Against a legal play, the strengthened strategy covers a given point at every sufficiently
late move. -/
theorem eventually_covers {σ : List (Set G) → Finset G} (hσ : Wins σ) (U : ℕ → Set G)
    (hU : ∀ n, IsOpen (U n) ∧ (1 : G) ∈ U n) (g : G) :
    ∃ N, ∀ n ≥ N, ∃ f ∈ strengthen σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
      ∃ u ∈ U n, g = f * u := by
  classical
  by_contra h
  push Not at h
  set S : Set ℕ := {n | ∀ f ∈ strengthen σ (List.ofFn (fun i : Fin (n + 1) => U i.val)),
    ∀ u ∈ U n, g ≠ f * u} with hS
  have hinf : S.Infinite := by
    refine Set.infinite_of_forall_exists_gt fun a => ?_
    obtain ⟨n, hn, hmiss⟩ := h (a + 1)
    exact ⟨n, hmiss, by omega⟩
  set e := Nat.nth (· ∈ S) with he
  have hmono : StrictMono e := Nat.nth_strictMono hinf
  have hmem : ∀ k, e k ∈ S := Nat.nth_mem_of_infinite hinf
  obtain ⟨k, f, hf, u, hu, hg⟩ := hσ (fun k => U (e k)) (fun k => hU (e k)) g
  have hmk : ∀ f ∈ strengthen σ (List.ofFn (fun i : Fin (e k + 1) => U i.val)),
      ∀ u ∈ U (e k), g ≠ f * u := hmem k
  refine hmk f ?_ u hu hg
  have hk : k < e k + 1 := Nat.lt_succ_of_le (hmono.id_le k)
  have hle : ∀ i : Fin (k + 1), e i.val < e k + 1 := fun i =>
    Nat.lt_succ_of_le (hmono.monotone (Nat.le_of_lt_succ i.isLt))
  unfold strengthen
  rw [List.length_ofFn, Nat.add_sub_cancel]
  unfold strengthenAt
  refine Finset.mem_biUnion.2 ⟨(⟨⟨k, hk⟩, fun i => ⟨e i.val, hle i⟩⟩ :
    Σ j : Fin (e k + 1), (Fin (j.val + 1) → Fin (e k + 1))), Finset.mem_univ _, ?_⟩
  convert hf using 3
  funext i
  exact getD_ofFn U (hle i)

end TopologyByExample.OpenProblems.Solutions.TbeOp3295

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3295

open TopologyByExample.OpenProblems.RecentProgress2

variable {G H : Type} [Group G] [Group H] [TopologicalSpace G] [TopologicalSpace H]

open scoped Classical in
/-- A box of open identity neighbourhoods inside `W`, when `W` contains one, and the whole
space otherwise. -/
noncomputable def box (W : Set (G × H)) : Set G × Set H :=
  if h : ∃ u : Set G, ∃ v : Set H, IsOpen u ∧ IsOpen v ∧ (1 : G) ∈ u ∧ (1 : H) ∈ v ∧ u ×ˢ v ⊆ W
  then (h.choose, h.choose_spec.choose) else (univ, univ)

/-- The first side of `box W` is an open neighbourhood of the identity. -/
lemma box_fst (W : Set (G × H)) : IsOpen (box W).1 ∧ (1 : G) ∈ (box W).1 := by
  unfold box
  split_ifs with h
  · exact ⟨h.choose_spec.choose_spec.1, h.choose_spec.choose_spec.2.2.1⟩
  · exact ⟨isOpen_univ, mem_univ _⟩

/-- The second side of `box W` is an open neighbourhood of the identity. -/
lemma box_snd (W : Set (G × H)) : IsOpen (box W).2 ∧ (1 : H) ∈ (box W).2 := by
  unfold box
  split_ifs with h
  · exact ⟨h.choose_spec.choose_spec.2.1, h.choose_spec.choose_spec.2.2.2.1⟩
  · exact ⟨isOpen_univ, mem_univ _⟩

/-- For an open neighbourhood `W` of the identity, `box W` spans a box inside `W`. -/
lemma box_subset {W : Set (G × H)} (hW : IsOpen W) (h1 : (1 : G × H) ∈ W) :
    (box W).1 ×ˢ (box W).2 ⊆ W := by
  have h : ∃ u : Set G, ∃ v : Set H,
      IsOpen u ∧ IsOpen v ∧ (1 : G) ∈ u ∧ (1 : H) ∈ v ∧ u ×ˢ v ⊆ W :=
    isOpen_prod_iff.1 hW 1 1 h1
  unfold box
  split_ifs
  exact h.choose_spec.choose_spec.2.2.2.2

/-- The product of two strictly `o`-bounded Hausdorff topological groups is strictly
`o`-bounded. -/
theorem proved : TkachenkoProductTwoStrictlyOBoundedGroupsStrictlyOBounded := by
  intro G H _ _ _ _ ⟨hGt, hG2, σ, hσ⟩ ⟨hHt, hH2, σ', hσ'⟩
  refine ⟨inferInstance, inferInstance, fun L =>
    strengthen σ (L.map fun W => (box W).1) ×ˢ strengthen σ' (L.map fun W => (box W).2), ?_⟩
  intro W hW x
  obtain ⟨N, hN⟩ := eventually_covers hσ (fun n => (box (W n)).1) (fun n => box_fst _) x.1
  obtain ⟨N', hN'⟩ := eventually_covers hσ' (fun n => (box (W n)).2) (fun n => box_snd _) x.2
  obtain ⟨f, hf, u, hu, hx⟩ := hN (max N N') (le_max_left _ _)
  obtain ⟨f', hf', v, hv, hx'⟩ := hN' (max N N') (le_max_right _ _)
  refine ⟨max N N', (f, f'), ?_, (u, v), box_subset (hW _).1 (hW _).2 ⟨hu, hv⟩, ?_⟩
  · simp only [List.map_ofFn]
    exact Finset.mk_mem_product hf hf'
  · exact Prod.ext hx hx'

end TopologyByExample.OpenProblems.Solutions.TbeOp3295
