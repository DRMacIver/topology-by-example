/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCp.Bumps
public import TopologyByExample.Theorems.AlphaCp.Real
import all TopologyByExample.Theorems.AlphaInjection
import Mathlib.Tactic.NormNum

/-!
# A simultaneous Fσ hull of a wQN image

The proof uses the idea of a diagonal of bumps from Evgenii Pavlov's
argument for meagre real images. Work in an arbitrary Tychonoff
target, with an arbitrary countable collection of infinite subsets
to be missed infinitely often by each closed piece.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.SelectionPrinciples

open Alpha PointwiseFunctionSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T2Space Y]
  [CompletelyRegularSpace Y] {f : X → Y}

private theorem hull_of_sequence (h : wQN X) (hf : Continuous f)
    {S : ℕ → Set Y} (hs : ∀ n, (S n).Infinite) :
    ∃ K : ℕ → Set Y, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ range f ⊆ ⋃ j, K j ∧
      ∀ i j, (S i \ K j).Infinite := by
  choose b y hi hy h1 h0 using fun n ↦ bump_row (hs n)
  let s (n m : ℕ) : PointwiseFunctionSpace X ℝ :=
    ⟨(b n.unpair.1 (n + m)).comp ⟨f, hf⟩⟩
  have hu (n) : Tendsto (s n) atTop (𝓝 (origin X)) := by
    refine isEmbedding_toFun.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦
      (tendsto_const_nhds (x := (0 : ℝ))).congr' ?_)
    exact ((tendsto_atTop_mono (Nat.le_add_left · n) tendsto_id).eventually
      (h0 n.unpair.1 (f x))).mono fun _ he ↦ he.symm
  obtain ⟨g, hg⟩ := two_iff_diagonal.mp ((two_iff_wqn.mpr h).out _) s hu
  let u (n : ℕ) := b n.unpair.1 (n + g n)
  let K (j : ℕ) := ⋂ n ≥ j, {z | u n z ≤ 1 / 2}
  refine ⟨K, fun _ ↦ isClosed_iInter fun n ↦ isClosed_iInter fun _ ↦
    isClosed_le (u n).continuous continuous_const, ?_, ?_, ?_⟩
  · exact fun _ _ hj _ hx ↦ mem_iInter₂.mpr fun _ hn ↦ mem_iInter₂.mp hx _ (hj.trans hn)
  · rintro _ ⟨x, rfl⟩
    have ht : Tendsto (fun n ↦ u n (f x)) atTop (𝓝 0) :=
      tendsto_pi_nhds.mp (isEmbedding_toFun.tendsto_nhds_iff.mp hg) x
    obtain ⟨j, hj⟩ := eventually_atTop.1 (ht.eventually_le_const one_half_pos)
    exact mem_iUnion.mpr ⟨j, mem_iInter₂.mpr hj⟩
  intro i j he
  obtain ⟨M, hM⟩ := (he.preimage (hi i).injOn).bddAbove
  let n := Nat.pair i (j + M + 1)
  have hn : j + M + 1 ≤ n := Nat.right_le_pair _ _
  have hni : n.unpair.1 = i := by simp only [n, Nat.unpair_pair]
  have hmem : y i (n + g n) ∉ K j := by
    intro hx
    have hle : u n (y i (n + g n)) ≤ 1 / 2 := mem_iInter₂.mp hx n (by omega)
    unfold u at hle
    rw [hni, h1] at hle
    norm_num at hle
  have hle := hM (a := n + g n) (show y i (n + g n) ∈ S i \ K j from ⟨hy _ _, hmem⟩)
  omega

/-- Every continuous image in a Tychonoff space lies in an increasing
union of closed sets, each missing infinitely many points of each
member of a prescribed countable collection of infinite sets. -/
theorem wQN.sparse_hull (h : wQN X) (hf : Continuous f)
    {P : Set (Set Y)} (hc : P.Countable) (hs : ∀ S ∈ P, S.Infinite) :
    ∃ K : ℕ → Set Y, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ range f ⊆ ⋃ j, K j ∧
      ∀ S ∈ P, ∀ j, (S \ K j).Infinite := by
  rcases P.eq_empty_or_nonempty with rfl | hp
  · exact ⟨fun _ ↦ univ, fun _ ↦ isClosed_univ, monotone_const,
      fun _ _ ↦ mem_iUnion.mpr ⟨0, trivial⟩, fun _ hs ↦ hs.elim⟩
  obtain ⟨S, rfl⟩ := hc.exists_eq_range hp
  obtain ⟨K, hk, hm, he, hK⟩ := hull_of_sequence h hf (fun i ↦ hs _ (mem_range_self i))
  refine ⟨K, hk, hm, he, ?_⟩
  rintro _ ⟨i, rfl⟩
  exact hK i

end TopologyByExample.SelectionPrinciples
