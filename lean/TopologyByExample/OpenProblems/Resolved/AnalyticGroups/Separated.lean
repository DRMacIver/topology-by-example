/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.AnalyticGroups.Rows
public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Order.Zorn
import Mathlib.Data.Finset.Range

/-!
# Separated sets for sequential neighborhoods

For a set containing a tail of every sequence converging to the
identity, choose a maximal set of points with pairwise differences
outside that set. It contains no injective convergent sequence, and
maximality gives an approximation to every allowed point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.AnalyticGroups

variable {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]

open scoped Pointwise

/-- Every sequence converging to the identity is eventually in the set. -/
def Trap (V : Set G) : Prop := ∀ s : ℕ → G, Tendsto s atTop (𝓝 (1 : G)) →
  ∀ᶠ n in atTop, s n ∈ V

omit [IsTopologicalGroup G] in
theorem Trap.one {V : Set G} (h : Trap V) : 1 ∈ V :=
  (h _ tendsto_const_nhds).exists.choose_spec

/-- Maximal separation relative to an arbitrary domain. -/
theorem separated {V : Set G} (h : Trap V) (A : Set G) :
    ∃ M ⊆ A, NoSeq M ∧ ∀ x ∈ A, ∃ y ∈ M, x⁻¹ * y ∈ V ∨ y⁻¹ * x ∈ V := by
  let P (M : Set G) := M ⊆ A ∧ M.Pairwise fun x y ↦ x⁻¹ * y ∉ V
  obtain ⟨M, ⟨hs, hm⟩, hmax⟩ := zorn_subset {M | P M} fun c hc hchain ↦ by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun B hB ↦ (hc hB).1, ?_⟩, fun _ h ↦ subset_sUnion_of_mem h⟩
    rintro x ⟨B, hb, hx⟩ y ⟨C, hc', hy⟩ hne
    obtain ⟨D, hd, h₁, h₂⟩ := hchain.directedOn _ hb _ hc'
    exact (hc hd).2 (h₁ hx) (h₂ hy) hne
  refine ⟨M, hs, ?_, fun x hx ↦ ?_⟩
  · intro s z hi hmem ht
    have h' : Tendsto (fun n ↦ (s n)⁻¹ * s (n + 1)) atTop (𝓝 (1 : G)) := by
      simpa only [Function.comp_def, inv_mul_cancel] using
        ht.inv.mul (ht.comp (tendsto_add_atTop_nat 1))
    obtain ⟨n, hn⟩ := (h _ h').exists
    exact hm (hmem n) (hmem _) (hi.ne (Nat.ne_of_lt (Nat.lt_succ_self _))) hn
  by_contra hn
  have h' : P (insert x M) := by
    refine ⟨insert_subset hx hs, ?_⟩
    rintro a (rfl | ha) b (rfl | hb) hne
    · exact (hne rfl).elim
    · exact fun h ↦ hn ⟨b, hb, Or.inl h⟩
    · exact fun h ↦ hn ⟨a, ha, Or.inr h⟩
    exact hm ha hb hne
  exact hn ⟨x, hmax h' (subset_insert _ _) (mem_insert _ _), Or.inl (by simpa using h.one)⟩

open QagtPartQ3

/-- A countable family of sequential neighborhoods refining the neighborhoods
rules out a nowhere dense sequential neighborhood. -/
theorem trap_obstruction [Countable G] (hr : IsRemotelySequentialSpace G)
    (V : ℕ → Set G) (hv : ∀ i, Trap (V i)) (hb : ∀ U ∈ 𝓝 (1 : G), ∃ i, V i ⊆ U)
    {N : Set G} (ht : Trap N) (hn : IsNowhereDense N) : False := by
  obtain ⟨g, hg⟩ := exists_surjective_nat G
  let A (i : ℕ) := N ∪ ⋃ j ∈ Finset.range (i + 1), (Homeomorph.mulLeft (g j)) '' N
  have hA (i) : IsNowhereDense (A i) :=
    hn.union (IsNowhereDense.biUnion fun j _ ↦
      (Homeomorph.mulLeft _).isEmbedding.isInducing.isNowhereDense_image hn)
  choose M hM hno hcover using fun i ↦ separated (hv i) (A i)ᶜ
  have ha (i) : (1 : G) ∈ A i := Or.inl ht.one
  have hnc : ¬ IsClosed (⋃ i, M i) := by
    intro hc
    have hmem : (1 : G) ∈ closure (⋃ i, M i) := by
      refine mem_closure_iff_nhds.mpr fun U hu ↦ ?_
      obtain ⟨W, hw, -, hwi, hmul⟩ := exists_closed_nhds_one_inv_eq_mul_subset hu
      obtain ⟨i, hi⟩ := hb W hw
      have hnw : ¬ W ⊆ A i := fun h ↦
        isNowhereDense_iff_forall_notMem_nhds.mp (hA i) _ (ha i)
          (mem_of_superset hw (h.trans subset_closure))
      obtain ⟨x, hx, hxa⟩ := not_subset.mp hnw
      obtain ⟨y, hy, hxy⟩ := hcover i x hxa
      have h : x⁻¹ * y ∈ W := by
        rcases hxy with h | h
        · exact hi h
        simpa only [hwi, mul_inv_rev, inv_inv] using inv_mem_inv.mpr (hi h)
      exact ⟨y, by simpa using hmul (mul_mem_mul hx h), mem_iUnion.mpr ⟨i, hy⟩⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hc.closure_subset hmem)
    exact hM i hi (ha i)
  obtain ⟨s, x, hi, hs, hl⟩ := hr _ hnc
  choose r hr using fun n ↦ mem_iUnion.mp (hs n)
  obtain ⟨j, rfl⟩ := hg x
  have hc : Tendsto (fun n ↦ (g j)⁻¹ * s n) atTop (𝓝 (1 : G)) := by
    simpa using (tendsto_const_nhds (x := (g j)⁻¹)).mul hl
  obtain ⟨n, hk, hn⟩ := (((NoSeq.crosses hno hi hl hr).eventually
    (eventually_ge_atTop j)).and (ht _ hc)).exists
  exact hM _ (hr n) (Or.inr (mem_biUnion (Finset.mem_range.mpr (Nat.lt_succ_of_le hk))
    ⟨_, hn, mul_inv_cancel_left _ _⟩))

end TopologyByExample.OpenProblems.Resolved.AnalyticGroups
