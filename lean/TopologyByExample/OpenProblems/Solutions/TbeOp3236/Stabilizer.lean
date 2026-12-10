/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.Moscow.CompactSubgroup

/-!
# The right stabilizer of a compact set

For a nonempty compact set in a Hausdorff paratopological group, translations taking
the set into itself form a compact topological group.

The proofs in this file were written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked
by Claude agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

public section

open Set

namespace TopologyByExample.OpenProblems.Solutions.TbeOp3236

/-- The elements preserving a nonempty compact set on the right form a compact subgroup. -/
theorem exists_compact_stabilizer {G : Type*} [Group G] [TopologicalSpace G] [T2Space G]
    (K : Set G) (hK : IsCompact K) (hne : K.Nonempty) (hG : IsParatopologicalGroup G) :
    ∃ H : Subgroup G, IsCompact (H : Set G) ∧ IsTopologicalGroup H ∧
      ∀ g : G, g ∈ H ↔ ∀ k ∈ K, k * g ∈ K := by
  let : ContinuousMul G := ⟨hG⟩
  let P : Set G := {g | ∀ k ∈ K, k * g ∈ K}
  have hclosed : IsClosed P := by
    have he : P = ⋂ k ∈ K, (fun g : G => k * g) ⁻¹' K := by
      ext g
      simp [P]
    rw [he]
    exact isClosed_biInter (s := K) fun k _ => hK.isClosed.preimage (continuous_const_mul k)
  obtain ⟨a, ha⟩ := hne
  have hcomp : IsCompact P := by
    apply (hK.image (continuous_const_mul a⁻¹)).of_isClosed_subset hclosed
    exact fun g hg => ⟨a * g, hg a ha, inv_mul_cancel_left a g⟩
  have hmul (x : G) (hx : x ∈ P) (y : G) (hy : y ∈ P) : x * y ∈ P := by
    intro k hk
    simpa only [mul_assoc] using hy (k * x) (hx k hk)
  let H : Subgroup G :=
    { carrier := P
      one_mem' := fun k hk => by simpa using hk
      mul_mem' := fun hx hy => hmul _ hx _ hy
      inv_mem' := fun hx => Moscow.inv_mem_of_isCompact_subsemigroup hG hcomp hmul hx }
  have hi := Moscow.continuousOn_inv_of_isCompact_subsemigroup hG hcomp hmul
  refine ⟨H, hcomp, ?_, fun _ => Iff.rfl⟩
  exact
    { continuous_mul := (hG.comp (continuous_subtypeVal.prodMap
        continuous_subtypeVal)).subtype_mk _
      continuous_inv := (hi.comp_continuous continuous_subtypeVal
        (fun x : H => x.property)).subtype_mk _ }

end TopologyByExample.OpenProblems.Solutions.TbeOp3236
