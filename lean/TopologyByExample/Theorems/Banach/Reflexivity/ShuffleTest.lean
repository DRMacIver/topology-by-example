/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Reflexivity.BarrierTree
public import TopologyByExample.Theorems.Banach.ChainSpace.Shuffle
import Mathlib.Data.List.Perm.Basic

/-!
# Closed sequence tests from the permutation property

Within a reflexively represented group choose a closed neighbourhood
N controlling a prescribed open neighbourhood U. The alternating
products at increasing indices cannot all lie in N while the grouped
products all avoid U. On finite prefixes these requirements, together
with commutation, give closed decreasing tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology
open TopologyByExample.ReflexiveRepresentability

namespace TopologyByExample.Banach.SequenceTest

variable {G : Type*} [Group G] {N U : Set G} {k : ℕ}

/-- The two letters of the test are a sequence and its pointwise inverse. -/
def signed (x : ℕ → G) (b : Bool) : ℕ → G := if b then x else x⁻¹

/-- The tests at depth n use only words with indices less than n. -/
def shuffleTest (N U : Set G) (k n : ℕ) : Set (ℕ → G) :=
  {x | (∀ a b i j, Commute (signed x a i) (signed x b j)) ∧
    ∀ ns : List ℕ, ns.length = 2 * k → ns.Pairwise (· < ·) → (∀ i ∈ ns, i < n) →
      wordProd (altWord x x⁻¹ k) ns ∈ N ∧ wordProd (blockWord x x⁻¹ k) ns ∉ U}

/-- Adding a coordinate strengthens the word requirements. -/
theorem antitone_shuffleTest : Antitone (shuffleTest N U k) := by
  intro n m h x hx
  exact ⟨hx.1, fun l hl hp hb ↦ hx.2 l hl hp fun i hi ↦ (hb i hi).trans_le h⟩

private theorem permute (k : ℕ) : (altWord true false k).Perm (blockWord true false k) := by
  induction k with
  | zero => exact List.Perm.nil
  | succ k ih =>
    simp only [altWord, blockWord, List.replicate_succ, List.cons_append] at *
    exact ((ih.cons false).trans List.perm_middle.symm).cons true

private theorem exists_bound (l : List ℕ) : ∃ n, ∀ i ∈ l, i < n :=
  ⟨l.toFinset.sup id + 1, fun _ hi ↦ Nat.lt_succ_of_le
    (Finset.le_sup (f := id) (List.mem_toFinset.mpr hi))⟩

variable [MetricSpace G] [IsTopologicalGroup G]

private theorem continuous_signed (b : Bool) (i : ℕ) :
    Continuous (fun x : ℕ → G ↦ signed x b i) := by
  cases b
  · exact (continuous_apply i).inv
  · exact continuous_apply i

private theorem continuous_word (w : List Bool) (ns : List ℕ) :
    Continuous (fun x : ℕ → G ↦ wordProd (w.map (signed x)) ns) := by
  induction w generalizing ns with
  | nil => simpa only [List.map_nil, wordProd_nil] using
      (continuous_const : Continuous (fun _ : ℕ → G ↦ (1 : G)))
  | cons b w ih =>
    cases ns with
    | nil =>
      simp only [wordProd, List.zipWith_nil_right, List.prod_nil]
      exact continuous_const
    | cons i ns =>
      simp only [List.map_cons, wordProd_cons_cons]
      exact (continuous_signed b i).mul (ih ns)

omit [Group G] [IsTopologicalGroup G] in
private theorem closed_forall {I : Sort*} {p : (ℕ → G) → I → Prop}
    (h : ∀ i, IsClosed {x | p x i}) : IsClosed {x | ∀ i, p x i} := by
  rw [ofPred_forall]
  exact isClosed_iInter h

/-- Each test with closed inner and open outer neighbourhood is closed. -/
theorem isClosed_shuffleTest (hN : IsClosed N) (hU : IsOpen U) (k n : ℕ) :
    IsClosed (shuffleTest N U k n) := by
  unfold shuffleTest
  rw [ofPred_and]
  refine IsClosed.inter (closed_forall fun a ↦ closed_forall fun b ↦
    closed_forall fun i ↦ closed_forall fun j ↦ ?_) ?_
  · exact isClosed_eq ((continuous_signed a i).mul (continuous_signed b j))
      ((continuous_signed b j).mul (continuous_signed a i))
  · refine closed_forall fun ns ↦ closed_forall fun _ ↦ closed_forall fun _ ↦
      closed_forall fun _ ↦ ?_
    have ha := continuous_word (G := G) (altWord true false k) ns
    have hb := continuous_word (G := G) (blockWord true false k) ns
    simp only [map_altWord, map_blockWord, signed, Bool.false_eq_true, ↓reduceIte] at ha hb
    exact (hN.preimage ha).inter (hU.isClosed_compl.preimage hb)

/-- A reflexive representation supplies an inner neighbourhood for which all
the closed sequence tests exclude infinite solutions. -/
theorem exists_shuffleTest {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
    (π : StrongLinearAction G V) (hV : IsReflexive V)
    (he : IsEmbedding fun g x ↦ π.act g x) (hU : IsOpen U) (hu : 1 ∈ U) :
    ∃ N ∈ 𝓝 (1 : G), ∀ k, Barrier (shuffleTest N U k) := by
  obtain ⟨M, hm, ht⟩ := π.exists_mem_nhds_permutation (κ := Bool) hV he (hU.mem_nhds hu)
  obtain ⟨N, hn, hN, hnm⟩ := exists_mem_nhds_isClosed_subset hm
  refine ⟨N, hn, fun k ↦ ⟨antitone_shuffleTest, isClosed_shuffleTest hN hU k, ?_⟩⟩
  intro x hx
  have ha (ns : List ℕ) (hl : ns.length = (altWord true false k).length)
      (hp : ns.Pairwise (· < ·)) : wordProd ((altWord true false k).map (signed x)) ns ∈ M := by
    obtain ⟨n, hn'⟩ := exists_bound ns
    rw [map_altWord]
    exact hnm ((hx n).2 ns (hl.trans (length_altWord ..)) hp hn').1
  obtain ⟨ns, hl, hp, hm'⟩ := ht (signed x) (hx 0).1 _ _ (permute k) ha
  obtain ⟨n, hn'⟩ := exists_bound ns
  rw [map_blockWord] at hm'
  exact ((hx n).2 ns (hl.trans (length_blockWord ..)) hp hn').2 hm'

end TopologyByExample.Banach.SequenceTest
