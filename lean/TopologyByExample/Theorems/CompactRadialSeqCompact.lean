/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Data.Nat.Nth
public import Mathlib.Topology.Sequences
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Compact radial spaces are sequentially compact

Let `X` be compact and radial, and let `u` be a sequence in `X`. By compactness `u` has a cluster
point `x`.

* If infinitely many terms `u n` specialise to `x` (every open set containing `x` contains them),
  these terms form a subsequence converging to `x`.
* Otherwise choose `N` beyond all such indices. The point `x` is in the closure of the countable set
  `A = {u n | n ≥ N}`, so by radiality some well-ordered `S ⊆ A` converges to `x`. The set `S` has
  no greatest element: if `s` were greatest, `s` would lie in every neighbourhood of `x`, that is,
  `s = u n` with `n ≥ N` would specialise to `x`. Since `S` is countable, its order has a cofinal
  sequence `e`, which converges to `x`. Writing `e k = u (n k)`, the indices `n k` tend to infinity
  (eventually `e k` exceeds each of the finitely many values `u m` with `m < M`), so a subsequence
  of `n` is strictly increasing, giving a subsequence of `u` converging to `x`.

No separation axiom is used.

The declarations are in the namespace `TopologyByExample.CompactRadialSeqCompact`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.CompactRadialSeqCompact

variable {X : Type*} [TopologicalSpace X]

/-- A compact radial space is sequentially compact. -/
theorem seqCompactSpace [CompactSpace X] [RadialSpace X] : SeqCompactSpace X := by
  refine ⟨fun u _ ↦ ?_⟩
  obtain ⟨x, -, hx⟩ := isCompact_univ (f := map u atTop) (le_principal_iff.2 univ_mem)
  refine ⟨x, mem_univ x, ?_⟩
  by_cases hinf : {n | u n ⤳ x}.Infinite
  · refine ⟨Nat.nth (fun n ↦ u n ⤳ x), Nat.nth_strictMono hinf, ?_⟩
    refine tendsto_nhds.2 fun U hU hxU ↦ Eventually.of_forall fun k ↦ ?_
    exact (Nat.nth_mem_of_infinite hinf k).mem_open hU hxU
  obtain ⟨M, hM⟩ := (not_infinite.1 hinf).bddAbove
  set N := M + 1
  have hN : ∀ n, N ≤ n → ¬u n ⤳ x := fun n hn h ↦ by
    have := hM h
    omega
  have hxA : x ∈ closure (u '' Ici N) := hx.mem_closure_of_mem _ (image_mem_map (Ici_mem_atTop N))
  obtain ⟨S, hne, lo, wf, hSA, hS⟩ := RadialSpace.out _ x hxA
  have hSc : Countable S := (((to_countable (Ici N)).image u).mono hSA).to_subtype
  have hnomax : NoMaxOrder S := by
    refine ⟨fun s ↦ ?_⟩
    by_contra! htop
    have htop' : IsTop s := fun t ↦ htop t
    obtain ⟨n, hn, hns⟩ := hSA s.property
    refine hN n hn (specializes_iff_forall_open.2 fun U hU hxU ↦ ?_)
    have h := hS (hU.mem_nhds hxU)
    rw [htop'.atTop_eq, mem_map, mem_principal] at h
    rw [hns]
    exact h (mem_Ici.2 le_rfl)
  obtain ⟨e, he⟩ := Filter.exists_seq_tendsto (atTop : Filter S)
  choose n hnN hnu using fun k ↦ hSA (e k).property
  have hn : Tendsto n atTop atTop := by
    refine tendsto_atTop.2 fun M ↦ ?_
    have hall : ∀ᶠ k in atTop, ∀ m ∈ Iio M, ∀ h : u m ∈ S, (⟨u m, h⟩ : S) < e k := by
      refine (eventually_all_finite (finite_Iio M)).2 fun m _ ↦ ?_
      by_cases h : u m ∈ S
      · obtain ⟨t, ht⟩ := exists_gt (⟨u m, h⟩ : S)
        filter_upwards [he.eventually_ge_atTop t] with k hk
        exact fun _ ↦ ht.trans_le hk
      · exact Eventually.of_forall fun _ h' ↦ absurd h' h
    filter_upwards [hall] with k hk
    by_contra hlt
    push Not at hlt
    have h := hk (n k) hlt (by rw [hnu k]; exact (e k).property)
    have heq : (⟨u (n k), by rw [hnu k]; exact (e k).property⟩ : S) = e k := Subtype.ext (hnu k)
    exact lt_irrefl _ (heq ▸ h)
  obtain ⟨φ, hφ, hnφ⟩ := strictMono_subseq_of_tendsto_atTop hn
  refine ⟨n ∘ φ, hnφ, ?_⟩
  have h : u ∘ (n ∘ φ) = Subtype.val ∘ e ∘ φ := funext fun k ↦ hnu (φ k)
  rw [h]
  exact hS.comp (he.comp hφ.tendsto_atTop)

end TopologyByExample.CompactRadialSeqCompact
