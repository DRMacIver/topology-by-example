/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalFunctionFresh
public import TopologyByExample.Spaces.OrdinalFunctionWeight

/-!
# A point-finite π-base

Give every basic open set its own infinite list of jump tests.
Keep the nonempty intersections. Each label is used only once,
so a function is in only finitely many resulting sets.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OrdinalFunction

open Cardinal Cardinals

variable (α : Ordinal.{0}) (G : Type) [TopologicalSpace G] [MetrizableSpace G] [Nontrivial G]

/-- Any dense set must exhibit a jump above a fixed threshold at each label. -/
theorem density_lower : aleph α ≤ density (Space α G) := by
  let := metrizableSpaceMetric G
  obtain ⟨ε, hε, y, z, ht⟩ := scale G
  obtain ⟨D, hd, hc⟩ := (density_le_iff (aleph0_le_density (Space α G))).mp le_rfl
  refine index_size.symm.trans_le (cover_bound (aleph0_le_density _) hc
    (fun f : D ↦ jump_finite hε f.val) fun i ↦ ?_)
  obtain ⟨f, hD, hf⟩ := hd.exists_mem_open (jump_open _ i) (jump_nonempty ht _)
  exact ⟨⟨f, hD⟩, hf⟩

variable [SeparableSpace G]

theorem density_eq : density (Space α G) = aleph α :=
  le_antisymm ((density_le_weight _).trans (weight_upper _ _)) (density_lower _ _)

/-- The closed ordinal function spaces admit point-finite π-bases. -/
theorem point_finite :
    ∃ P : Set (Set (Space α G)), IsPiBase P ∧ ∀ f, {U ∈ P | f ∈ U}.Finite := by
  let := metrizableSpaceMetric G
  obtain ⟨ε, hε, y, z, ht⟩ := scale G
  obtain ⟨B, hb, hc⟩ := (weight_le_iff (aleph0_le_aleph α)).mp (weight_upper α G)
  have hp : #(B × ℕ) ≤ #(Index α) := by
    rw [mk_prod, lift_id, lift_id, mk_nat, index_size]
    exact (mul_le_mul' hc (aleph0_le_aleph _)).trans_eq (mul_eq_self (aleph0_le_aleph _))
  obtain ⟨e⟩ := hp
  let V (p : B × ℕ) := p.1.val ∩ jump ε (e p)
  refine ⟨V '' {p | (V p).Nonempty}, ⟨?_, ?_⟩, ?_⟩
  · rintro _ ⟨p, hp, rfl⟩
    exact ⟨(hb.isOpen p.1.property).inter (jump_open _ _), hp⟩
  · rintro U ho ⟨f, hf⟩
    obtain ⟨b, hB, hm, hs⟩ := hb.exists_subset_of_mem_open hf ho
    let q (n : ℕ) := e (⟨b, hB⟩, n)
    have hq : Function.Injective q := fun _ _ h ↦ congrArg Prod.snd (e.injective h)
    obtain ⟨n, hn⟩ :=
      ((jump_often ht (hb.isOpen hB) ⟨f, hm⟩).preimage hq.injOn).exists_notMem
    refine ⟨V (⟨b, hB⟩, n), ⟨_, ?_, rfl⟩, inter_subset_left.trans hs⟩
    exact not_not.mp hn
  · intro f
    refine (((jump_finite hε f).preimage e.injective.injOn).image V).subset ?_
    rintro _ ⟨⟨p, _, rfl⟩, hf⟩
    exact ⟨p, hf.2, rfl⟩

end TopologyByExample.OrdinalFunction
