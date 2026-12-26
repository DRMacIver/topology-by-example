/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HausdorffKMenger.Pruning
public import TopologyByExample.Theorems.HausdorffKMenger.Samples
import Mathlib.Tactic.TypeStar

/-!
# Stable open relations are empty

Choose a dense countable supply of points so that all tuples with
distinct indices can be extended whenever they lie in the stable
relation. On this countable supply take cofinal compact bounds for
the traces. A nonempty stable relation permits extensions escaping
each successive bound. But all points of the resulting sequence pass
one test and so have a common compact bound.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.CoverGames.Hausdorff.Tests

variable {P J X Z : Type*} [TopologicalSpace P] [TopologicalSpace X] [TopologicalSpace Z]

private theorem sample_tuple {p : J → P}
    (hp : ∀ S : Set J, S.Finite → ∀ V : Set P, IsOpen V → V.Nonempty → ∃ j ∉ S, p j ∈ V)
    {n : ℕ} (U : Fin n → Set P) (hu : ∀ i, IsOpen (U i) ∧ (U i).Nonempty) :
    ∃ e : Fin n → J, Function.Injective e ∧ ∀ i, p (e i) ∈ U i := by
  induction n with
  | zero => exact ⟨Fin.elim0, fun i ↦ Fin.elim0 i, fun i ↦ Fin.elim0 i⟩
  | succ n ih =>
    obtain ⟨e, he, hs⟩ := ih (fun i ↦ U i.castSucc) fun i ↦ hu _
    obtain ⟨j, hj, hm⟩ := hp _ (finite_range e) _ (hu (Fin.last n)).1 (hu _).2
    refine ⟨extendTuple e j, Fin.snoc_injective_of_injective he hj, ?_⟩
    intro i
    cases i using Fin.lastCases with
    | last =>
      rw [extendTuple, Fin.snoc_last]
      exact hm
    | cast i =>
      rw [extendTuple, Fin.snoc_castSucc]
      exact hs i

variable {x : P → X} (T : Tests x)

private theorem escape [T2Space X] (hx : Continuous x)
    {R : (n : ℕ) → Set (Fin n → P)} (ho : ∀ n, IsOpen (R n))
    {p : J → P}
    (hp : ∀ S : Set J, S.Finite → ∀ V : Set P, IsOpen V → V.Nonempty → ∃ j ∉ S, p j ∈ V)
    {n : ℕ} (e : Fin n → J) (hgood : ∀ m, p ∘ e ∈ T.refutes R n m)
    {K : Set X} (hk : IsCompact K) :
    ∃ j ∉ range e, p ∘ extendTuple e j ∈ R (n + 1) ∧ x (p j) ∉ K := by
  obtain ⟨m, hm⟩ := T.hit _ hk
  obtain ⟨k, v, hv, ht⟩ := hgood m
  have hn : ¬ ∀ i, x (v i) ∈ K := fun h ↦ hv (hm _ _ h)
  obtain ⟨i, hi⟩ := not_forall.mp hn
  let f (a : P) := extendTuple (p ∘ e) a
  have hf : Continuous f :=
    Continuous.finSnoc (A := fun _ ↦ P) continuous_const continuous_id
  obtain ⟨j, hj, hs, hout⟩ := hp _ (finite_range e) _
    (((ho _).preimage hf).inter (hk.isClosed.isOpen_compl.preimage hx)) ⟨v i, ht i, hi⟩
  refine ⟨j, hj, ?_, hout⟩
  rw [extendTuple, Fin.comp_snoc]
  exact hs

private theorem chain_bound {h : ℕ} {R : (n : ℕ) → Set (Fin n → P)} (hr : T.Stable h R)
    (p : J → P) (A : ℕ → Set P)
    (ha : ∀ i, ∃ n, ∃ e : Fin n → J, p ∘ e ∈ R n ∧ A i = range (p ∘ e))
    (hmono : Monotone A) : ∃ K : Set X, IsCompact K ∧ x '' (⋃ i, A i) ⊆ K := by
  classical
  refine T.bound h _ fun n v hv ↦ ?_
  choose i hi using fun j ↦ mem_iUnion.mp (hv j)
  obtain ⟨b, hb⟩ := (finite_range i).bddAbove
  obtain ⟨k, e, he, ha⟩ := ha b
  exact ⟨k, _, hr.sub _ he, range_subset_iff.mpr fun j ↦
    ha ▸ hmono (hb (mem_range_self j)) (hi j)⟩

private theorem no_chain [T2Space X] (hx : Continuous x)
    {h : ℕ} {R : (n : ℕ) → Set (Fin n → P)} (hr : T.Stable h R)
    (p : J → P)
    (hp : ∀ S : Set J, S.Finite → ∀ V : Set P, IsOpen V → V.Nonempty → ∃ j ∉ S, p j ∈ V)
    (hgood : ∀ n (e : Fin n → J), Function.Injective e → p ∘ e ∈ R n →
      ∀ m, p ∘ e ∈ T.refutes R n m)
    (L : ℕ → Set X) (hl : ∀ j, IsCompact (L j))
    (hc : ∀ K : Set X, IsCompact K → ∃ j, K ∩ range (x ∘ p) ⊆ L j) (n : ℕ) :
    R n = ∅ := by
  classical
  by_contra hne
  obtain ⟨z, hz⟩ := ne_empty_iff_nonempty.mp hne
  obtain ⟨U, hu, hs⟩ := isOpen_pi_iff'.mp (hr.open_rel n) z hz
  obtain ⟨e, he, hm⟩ := sample_tuple hp U fun i ↦ ⟨(hu i).1, _, (hu i).2⟩
  let good (B : Set P) := ∃ n, ∃ e : Fin n → J, Function.Injective e ∧
    p ∘ e ∈ R n ∧ B = range (p ∘ e)
  have start : good (range (p ∘ e)) := ⟨n, e, he, hs (fun i _ ↦ hm i), rfl⟩
  have step (i : ℕ) (B : Set P) (hb : good B) :
      ∃ D : Set P, good D ∧ B ⊆ D ∧ ¬ x '' D ⊆ L i := by
    obtain ⟨k, u, hi, hu, rfl⟩ := hb
    obtain ⟨j, hj, hv, hout⟩ := T.escape hx hr.open_rel hp u (hgood k u hi hu) (hl i)
    refine ⟨_, ⟨k + 1, _, Fin.snoc_injective_of_injective hi hj, hv, rfl⟩, ?_⟩
    rw [Fin.comp_snoc, Fin.range_snoc]
    exact ⟨subset_insert _ _, fun h ↦ hout (h (mem_image_of_mem x (mem_insert _ _)))⟩
  choose! next hnext hsub hmiss using step
  let A : ℕ → Set P := Nat.rec (range (p ∘ e)) next
  have hA (i : ℕ) : good (A i) := by
    induction i with
    | zero => exact start
    | succ i ih => exact hnext _ _ ih
  obtain ⟨K, hk, hb⟩ := T.chain_bound hr p A (fun i ↦ by
    obtain ⟨k, u, -, hv, ht⟩ := hA i
    exact ⟨k, u, hv, ht⟩) (monotone_nat_of_le_succ fun i ↦ hsub i _ (hA i))
  obtain ⟨j, hj⟩ := hc K hk
  apply hmiss j _ (hA j)
  change x '' A (j + 1) ⊆ L j
  obtain ⟨k, u, -, -, hu⟩ := hA (j + 1)
  refine fun y hy ↦ hj ⟨hb (image_mono (subset_iUnion A (j + 1)) hy), ?_⟩
  rw [hu] at hy
  obtain ⟨_, ⟨i, rfl⟩, rfl⟩ := hy
  exact mem_range_self (u i)

/-- Countable cofinal families on all countable traces preclude nonempty
stable relations on countably many copies of a compact parameter space. -/
theorem stable_empty [T2Space X] [T2Space Z] [CompactSpace Z] [Nonempty Z] [CountablePiWeight Z]
    {f : ℕ × Z → X} (T : Tests f) (hf : Continuous f)
    (hb : ∀ S : Set X, S.Countable → ∃ L : ℕ → Set X, (∀ j, IsCompact (L j)) ∧
      ∀ K : Set X, IsCompact K → ∃ j, K ∩ S ⊆ L j)
    (h : ℕ) (R : (n : ℕ) → Set (Fin n → ℕ × Z)) (hr : T.Stable h R) (n : ℕ) :
    R n = ∅ := by
  let G (n m) := (closure (R n))ᶜ ∪ T.refutes R n m
  have ho (n m) : IsOpen (G n m) :=
    isClosed_closure.isOpen_compl.union (T.isOpen_refutes hr.open_rel n m)
  have hd (n m) : Dense (G n m) := by
    intro v
    by_cases hv : v ∈ closure (R n)
    · exact closure_mono subset_union_right
        (closure_minimal (hr.extend n m) isClosed_closure hv)
    exact subset_closure (Or.inl hv)
  obtain ⟨p, hp, hg⟩ := generic_samples G ho hd
  obtain ⟨L, hl, hc⟩ := hb _ (countable_range (f ∘ p))
  exact T.no_chain hf hr p hp (fun n e hi hm m ↦
    (hg n e hi m).resolve_left fun h ↦ h (subset_closure hm)) L hl hc n

end TopologyByExample.CoverGames.Hausdorff.Tests
