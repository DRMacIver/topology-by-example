/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Group.Pointwise
public import Mathlib.Data.Finset.Card

/-!
# Two compactness bounds for topological groups

Conjugation is uniformly small at the identity for conjugators in a fixed compact
set. A sufficiently long list in another compact set necessarily has two terms with
a quotient in the prescribed neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Equiv Set

namespace TopologyByExample.LCEmbedding

open Topology
open scoped Pointwise

variable {H : Type*} [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

/-- A common identity neighbourhood for conjugation by a compact set. -/
theorem compact_conj {C V : Set H} (hC : IsCompact C) (hV : V ∈ 𝓝 (1 : H)) :
    ∃ D ∈ 𝓝 (1 : H), ∀ b ∈ C, ∀ x ∈ D, b * x * b⁻¹ ∈ V := by
  let f (p : H × H) := p.1 * p.2 * p.1⁻¹
  have hf : Continuous f := (continuous_fst.mul continuous_snd).mul continuous_fst.inv
  obtain ⟨U, hUV, hU, hu⟩ := mem_nhds_iff.mp hV
  have hp : C ×ˢ ({1} : Set H) ⊆ f ⁻¹' U := by
    rintro ⟨b, x⟩ ⟨-, rfl : x = 1⟩
    simpa [f] using hu
  obtain ⟨B, D, -, hD, hB, hd, hs⟩ :=
    generalized_tube_lemma hC isCompact_singleton (hU.preimage hf) hp
  exact ⟨D, hD.mem_nhds (hd rfl), fun b hb x hx ↦ hUV (@hs (b, x) ⟨hB hb, hx⟩)⟩

/-- In a fixed compact set there is a uniform bound on the cardinality of a list
with no two distinct indices giving a small quotient. -/
theorem compact_pigeonhole {C D : Set H} (hC : IsCompact C) (hD : D ∈ 𝓝 (1 : H)) :
    ∃ N : ℕ, ∀ {I : Type} (A : Finset I) (f : I → H), N < A.card →
      (∀ i ∈ A, f i ∈ C) → ∃ i ∈ A, ∃ j ∈ A, i ≠ j ∧ f i * (f j)⁻¹ ∈ D := by
  classical
  have h (x : H) : ∃ V : Set H, IsOpen V ∧ x ∈ V ∧
      ∀ a ∈ V, ∀ b ∈ V, a * b⁻¹ ∈ D := by
    have hc : Continuous (fun p : H × H ↦ p.1 * p.2⁻¹) :=
      continuous_fst.mul continuous_snd.inv
    have hx : D ∈ 𝓝 (x * x⁻¹) := by simpa
    obtain ⟨A, B, hA, ha, hB, hb, hh⟩ :=
      mem_nhds_prod_iff'.mp (hc.continuousAt (x := (x, x)) hx)
    exact ⟨A ∩ B, hA.inter hB, ⟨ha, hb⟩, fun a ha b hb ↦ @hh (a, b) ⟨ha.1, hb.2⟩⟩
  choose V ho hv hs using h
  obtain ⟨T, hT⟩ := hC.elim_finite_subcover V ho (fun x _ ↦ mem_iUnion.mpr ⟨x, hv x⟩)
  refine ⟨T.card, fun A f hn hf ↦ ?_⟩
  have hcol (i) (hi : i ∈ A) : ∃ t ∈ T, f i ∈ V t := by
    obtain ⟨t, ht, htt⟩ := mem_iUnion₂.mp (hT (hf i hi))
    exact ⟨t, ht, htt⟩
  choose! c hc hc' using hcol
  obtain ⟨i, hi, j, hj, hij, he⟩ := Finset.exists_ne_map_eq_of_card_lt_of_maps_to hn
    (f := c) (fun i hi ↦ hc i hi)
  exact ⟨i, hi, j, hj, hij, hs _ _ (hc' i hi) _ (he.symm ▸ hc' j hj)⟩

end TopologyByExample.LCEmbedding
