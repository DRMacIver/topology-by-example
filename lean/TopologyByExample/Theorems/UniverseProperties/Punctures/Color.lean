/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoherentNormality.Separation
import Mathlib.Topology.Separation.Regular

/-!
# Countable partitions in the separation argument

If a closed discrete set has no pairwise disjoint open neighborhoods,
some member of every countable partition has the same property. Using
intervals between ordinals closed under a rank function, arrange that
each point of a part lies above the ranks of its predecessors.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

open OrdinalCombinatorics

variable {I X : Type} [TopologicalSpace X]

/-- Within a color the rank of every earlier point lies below every later point. -/
theorem rank_color (e : I ↪ OmegaOne) (r : I → OmegaOne) :
    ∃ q : I → ℕ, ∀ i j, e i < e j → q i = q j → r i < e j := by
  let h : OmegaOne → OmegaOne := Function.extend e r id
  have hn (b : OmegaOne) : {a | b < a ∧ ∀ x < a, h x < a}.Nonempty := exists_closed h b
  let t (b : OmegaOne) := wellFounded_lt.min _ (hn b)
  have ht (b : OmegaOne) : b < t b ∧ ∀ x < t b, h x < t b := wellFounded_lt.min_mem _ (hn b)
  have hv (a : OmegaOne) : ∃ ν : OmegaOne → ℕ, InjOn ν (Iic a) :=
    countable_iff_exists_injOn.mp (countable_Iic a)
  choose ν hv using hv
  refine ⟨fun i ↦ ν (t (e i)) (e i), fun i j hij hc ↦ ?_⟩
  have he : h (e i) = r i := e.injective.extend_apply r id i
  rw [← he]
  refine ((ht (e i)).2 _ (ht _).1).trans_le (not_lt.mp fun hj ↦ ?_)
  have heq : t (e j) = t (e i) := le_antisymm
    (not_lt.mp (wellFounded_lt.not_lt_min _ (show _ ∧ _ from ⟨hj, (ht (e i)).2⟩)))
    (not_lt.mp (wellFounded_lt.not_lt_min _
      (show _ ∧ _ from ⟨hij.trans (ht (e j)).1, (ht (e j)).2⟩)))
  simp only [heq] at hc
  exact hij.ne (hv _ (ht _).1.le hj.le hc)

/-- Pairwise separation within each color suffices in a normal space. -/
theorem overlap [NormalSpace X] {d : I → X} (hi : Function.Injective d)
    (hc : ∀ A, IsClosed (d '' A))
    (hno : ¬∃ O : I → Set X, (∀ i, IsOpen (O i) ∧ d i ∈ O i) ∧
      Pairwise (fun i j ↦ Disjoint (O i) (O j)))
    (c : I → ℕ) (U : I → Set X) (hu : ∀ i, U i ∈ 𝓝 (d i)) :
    ∃ i j, i ≠ j ∧ c i = c j ∧ (U i ∩ U j).Nonempty := by
  have hs (n : ℕ) := normal_separation (hc {i | c i = n}) (hc {i | c i = n}ᶜ)
    (disjoint_image_of_injective hi disjoint_compl_right)
  choose S T ho ht ha hb hd using hs
  let V (i : I) := (U i ∩ S (c i)) ∩ ⋂ n ∈ Iio (c i), T n
  have hv (i : I) : V i ∈ 𝓝 (d i) := inter_mem
    (inter_mem (hu i) ((ho _).mem_nhds (ha _ ⟨i, rfl, rfl⟩)))
    ((biInter_mem (finite_Iio _)).mpr fun n hn ↦ (ht _).mem_nhds
      (hb _ ⟨i, (show n < c i from hn).ne', rfl⟩))
  by_contra hn
  refine hno ⟨fun i ↦ interior (V i),
    fun i ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr (hv i)⟩, fun i j hij ↦ ?_⟩
  apply Disjoint.mono interior_subset interior_subset
  apply disjoint_left.mpr
  intro x hx hy
  rcases lt_trichotomy (c i) (c j) with h | h | h
  · exact disjoint_left.mp (hd _) hx.1.2 (mem_iInter₂.mp hy.2 _ h)
  · exact hn ⟨i, j, hij, h, x, hx.1.1, hy.1.1⟩
  · exact disjoint_left.mp (hd _) hy.1.2 (mem_iInter₂.mp hx.2 _ h)

end TopologyByExample.CoherentNormality.Punctures
