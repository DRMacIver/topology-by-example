/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.ExtremallyDisconnected
public import Mathlib.Topology.Bases
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Order.Filter.AtTopBot.CountablyGenerated

/-!
# Extremally disconnected spaces with a clopen basis have no convergent sequences

Let `X` be a `T₁` extremally disconnected space whose clopen sets form a basis. Then no sequence
of points different from `c` converges to `c` (`not_tendsto_of_forall_ne`). Choose clopen sets
`W n` containing `x n` and missing `c`, make them disjoint by removing earlier ones, and split the
indices that are actually used into two infinite classes; the two resulting unions are disjoint
open sets each with `c` in its closure, which is impossible because the closure of an open set is
open. Consequently every metrizable subspace of `X` is discrete
(`isDiscrete_of_metrizableSpace`): at a non-isolated point a metrizable subspace would contain a
nontrivial convergent sequence.

The argument is a standard one for extremally disconnected spaces, arranged here so that the
disjoint clopen sets are chosen without a recursion. It was proposed, for this problem, together
with the deduction that metrizable subspaces are discrete, by an AI model (OpenAI's Codex,
GPT-6.2 Astra) asked for help, and checked by the agents and by Lean; it is not claimed as new
and has not been checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2238

variable {X : Type*} [TopologicalSpace X] [T1Space X] [ExtremallyDisconnected X]

/-- In a `T₁` extremally disconnected space with a clopen basis, no sequence of points different
from `c` converges to `c`. -/
theorem not_tendsto_of_forall_ne (hB : IsTopologicalBasis {U : Set X | IsClopen U}) {c : X}
    {x : ℕ → X} (hx : ∀ n, x n ≠ c) : ¬ Tendsto x atTop (𝓝 c) := by
  intro ht
  classical
  -- clopen neighbourhoods of the `x n` missing `c`
  have hW : ∀ n, ∃ W : Set X, IsClopen W ∧ x n ∈ W ∧ c ∉ W := fun n => by
    obtain ⟨W, hW, hxW, hWc⟩ :=
      hB.exists_subset_of_mem_open (mem_compl_singleton_iff.2 (hx n)) isOpen_compl_singleton
    exact ⟨W, hW, hxW, fun h => hWc h rfl⟩
  choose W hWc hxW hcW using hW
  -- the disjointified sets
  set W' : ℕ → Set X := fun j => W j \ ⋃ i ∈ Finset.range j, W i with hW'
  have hW'o : ∀ j, IsOpen (W' j) := fun j =>
    (hWc j).isOpen.sdiff (isClosed_biUnion_finset fun i _ => (hWc i).isClosed)
  have hW'd : ∀ i j, i ≠ j → Disjoint (W' i) (W' j) := by
    have key : ∀ i j, i < j → Disjoint (W' i) (W' j) := fun i j hij =>
      disjoint_left.2 fun z hzi hzj =>
        hzj.2 (mem_biUnion (Finset.mem_range.2 hij) hzi.1)
    intro i j hij
    rcases lt_or_gt_of_ne hij with h | h
    · exact key i j h
    · exact (key j i h).symm
  -- the first index of a set containing `x n`
  set m : ℕ → ℕ := fun n => Nat.find (⟨n, hxW n⟩ : ∃ j, x n ∈ W j) with hm
  have hmW' : ∀ n, x n ∈ W' (m n) := fun n => by
    refine ⟨Nat.find_spec (⟨n, hxW n⟩ : ∃ j, x n ∈ W j), ?_⟩
    simp only [mem_iUnion, Finset.mem_range, not_exists]
    exact fun i hi => Nat.find_min _ hi
  have hmle : ∀ n, m n ≤ n := fun n => Nat.find_min' _ (hxW n)
  -- `m` is unbounded
  have hmub : ∀ j, ∃ n, j ≤ m n := by
    intro j
    have hnhds : (⋃ i ∈ Finset.range j, W i)ᶜ ∈ 𝓝 c := by
      refine (isClosed_biUnion_finset fun i _ => (hWc i).isClosed).isOpen_compl.mem_nhds ?_
      simp only [mem_compl_iff, mem_iUnion, not_exists]
      exact fun i _ => hcW i
    obtain ⟨n, hn⟩ := (ht.eventually (eventually_mem_set.2 hnhds)).exists
    refine ⟨n, ?_⟩
    by_contra hlt
    push Not at hlt
    exact hn (mem_biUnion (Finset.mem_range.2 hlt) (hmW' n).1)
  have hR : (range m).Infinite := by
    refine infinite_of_not_bddAbove fun ⟨b, hb⟩ => ?_
    obtain ⟨n, hn⟩ := hmub (b + 1)
    have := hb ⟨n, rfl⟩
    omega
  set e : ℕ → ℕ := fun k => (hR.natEmbedding _ k : ℕ) with he
  have heinj : Function.Injective e := Subtype.val_injective.comp (hR.natEmbedding _).injective
  have hψ : ∀ k, ∃ n, m n = e k := fun k => (hR.natEmbedding _ k).property
  choose ψ hψ using hψ
  -- `c` is in the closure of the union over any injectively indexed class
  have hcl : ∀ f : ℕ → ℕ, Function.Injective f → c ∈ closure (⋃ k, W' (e (f k))) := by
    intro f hf
    rw [mem_closure_iff_nhds]
    intro t ht'
    obtain ⟨N, hN⟩ := eventually_atTop.1 (ht ht')
    have hinj : Function.Injective (fun k => e (f k)) := heinj.comp hf
    have htend : Tendsto (fun k => e (f k)) atTop atTop := by
      rw [← Nat.cofinite_eq_atTop]
      exact hinj.tendsto_cofinite
    obtain ⟨k, hk⟩ := (htend.eventually (eventually_ge_atTop N)).exists
    have hNk : N ≤ ψ (f k) := hk.trans ((hψ (f k)).symm ▸ hmle (ψ (f k)))
    refine ⟨x (ψ (f k)), hN _ hNk, mem_iUnion.2 ⟨k, ?_⟩⟩
    rw [← hψ (f k)]
    exact hmW' _
  have hf2 : Function.Injective (fun k : ℕ => 2 * k) := fun a b h => by simp only at h; omega
  have hf2' : Function.Injective (fun k : ℕ => 2 * k + 1) := fun a b h => by simp only at h; omega
  set Oe := ⋃ k, W' (e (2 * k)) with hOe
  set Oo := ⋃ k, W' (e (2 * k + 1)) with hOo
  have hOeo : IsOpen Oe := isOpen_iUnion fun k => hW'o _
  have hOoo : IsOpen Oo := isOpen_iUnion fun k => hW'o _
  have hdisj : Disjoint Oo Oe := by
    refine disjoint_iUnion_left.2 fun k => disjoint_iUnion_right.2 fun k' => hW'd _ _ ?_
    intro h
    have := heinj h
    omega
  have hce : c ∈ closure Oe := hcl _ hf2
  have hco : c ∈ closure Oo := hcl _ hf2'
  have hopen : IsOpen (closure Oe) := ExtremallyDisconnected.open_closure _ hOeo
  obtain ⟨z, hz⟩ := mem_closure_iff.1 hco _ hopen hce
  exact (hdisj.closure_right hOoo).ne_of_mem hz.2 hz.1 rfl

/-- In a `T₁` extremally disconnected space with a clopen basis, every metrizable subspace is
discrete. -/
theorem isDiscrete_of_metrizableSpace (hB : IsTopologicalBasis {U : Set X | IsClopen U})
    (C : Set X) (hC : MetrizableSpace C) : IsDiscrete C := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_nhds_ne]
  by_contra hcon
  push Not at hcon
  obtain ⟨c, hc⟩ := hcon
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] c)
  rw [tendsto_nhdsWithin_iff] at hu
  obtain ⟨hu, hne⟩ := hu
  obtain ⟨N, hN⟩ := eventually_atTop.1 hne
  refine not_tendsto_of_forall_ne hB (c := (c : X)) (x := fun n => (u (n + N) : X))
    (fun n h => hN (n + N) (Nat.le_add_left N n) (Subtype.ext h)) ?_
  exact (continuous_subtypeVal.tendsto c).comp ((tendsto_add_atTop_iff_nat N).2 hu)

end TopologyByExample.OpenProblems.Solutions.TbeOp2238
