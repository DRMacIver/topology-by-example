/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionIsolated
public import TopologyByExample.Spaces.OrdinalFunctionSpikes

/-!
# Coding sequences by spikes

For a nondiscrete group, encode a sequence of ordinals by assigning
a nonzero value tending to zero to one point of each of countably
many disjoint rows of isolated successors.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Order

variable (α : Ordinal.{0})

/-- Disjoint rows of isolated points, each as large as the domain. -/
theorem rows : ∃ e : ℕ × Index α ↪ Domain α, ∀ p, IsOpen ({e p} : Set (Domain α)) := by
  have h : #(ℕ × Index α) ≤ #(Index α) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, index_size, aleph0_mul_eq (aleph0_le_aleph _)]
  obtain ⟨e⟩ := h
  exact ⟨⟨fun p ↦ ↑(succ (e p)), OnePoint.coe_injective.comp
    (succ_injective.comp e.injective)⟩, fun p ↦ (isolated (e p)).isOpen⟩

variable (G : Type) [TopologicalSpace G] [AddGroup G] [IsTopologicalAddGroup G]
    [MetrizableSpace G]

/-- In the nondiscrete case even the spike functions realise the whole
countable power. -/
theorem spike_bound (h : ¬ DiscreteTopology G) :
    aleph α ^ ℵ₀ ≤ #(Space α G) := by
  obtain ⟨e, he⟩ := rows α
  obtain ⟨v, hv, ht⟩ := null_sequence h
  have := (cutCode_embedding α).isEmbedding.t2Space
  let u (s : ℕ → Index α) (n : ℕ) := e (n, s n)
  have hu (s : ℕ → Index α) : Function.Injective (u s) :=
    fun _ _ hh ↦ congrArg Prod.fst (e.injective hh)
  let F (s : ℕ → Index α) : Space α G :=
    ⟨⟨_, continuous_spikes ht (hu s) (fun n ↦ he _)⟩⟩
  have hi : Function.Injective F := by
    intro s t hst
    funext n
    have hn : (F t).toFun (u s n) ≠ 0 := by
      rw [← hst]
      change Function.extend (u s) v (0 : Domain α → G) (u s n) ≠ 0
      rw [(hu s).extend_apply]
      exact hv n
    have hm : ∃ m, u t m = u s n := by
      by_contra hne
      exact hn (Function.extend_apply' _ _ _ hne)
    obtain ⟨m, hm⟩ := hm
    have eq : (m, t m) = (n, s n) := e.injective hm
    have em : m = n := congrArg Prod.fst eq
    subst m
    exact congrArg Prod.snd eq.symm
  simpa only [mk_arrow, lift_id, index_size, mk_nat] using mk_le_of_injective hi

end TopologyByExample.OrdinalFunction
