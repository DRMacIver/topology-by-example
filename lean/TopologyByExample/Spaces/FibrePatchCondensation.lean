/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCode

/-!
# Uncountable sets of Cantor tuples

Discard the part covered by basic open sets meeting the given set
countably. Countable coordinate fibres then allow simultaneous
separation in finitely many coordinates.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FibrePatches

open Set Filter Topology TopologicalSpace

/-- The Cantor coordinate of a point. -/
abbrev Code := TwinPatches.Code

/-- Two codes, used to prescribe simultaneous limits. -/
abbrev Pair := Bool → Code

/-- Outside a countable exceptional set, each neighbourhood meets
the given set in uncountably many points. -/
theorem condensation_set {X : Type*} [TopologicalSpace X] [SecondCountableTopology X]
    (S : Set X) : ∃ E : Set X, E.Countable ∧
      ∀ x ∈ S, x ∉ E → ∀ U ∈ 𝓝 x, ¬(S ∩ U).Countable := by
  obtain ⟨B, hc, _, hb⟩ := exists_countable_basis X
  let T := {U ∈ B | (S ∩ U).Countable}
  have ht : T.Countable := hc.mono fun _ h ↦ h.1
  refine ⟨⋃ U ∈ T, S ∩ U, ht.biUnion fun U h ↦ h.2, ?_⟩
  intro x e hx U hu h
  obtain ⟨V, hv, hV, hh⟩ := hb.mem_nhds_iff.mp hu
  exact hx (mem_iUnion₂.mpr ⟨V, ⟨hv, h.mono (inter_subset_inter_right _ hh)⟩, e, hV⟩)

/-- No coordinate of a pair is fixed on an uncountable subfamily. -/
def Light (S : Set Pair) : Prop :=
  ∀ b a, {x ∈ S | x b = a}.Countable

theorem Light.mono {S T : Set Pair} (h : Light S) (he : T ⊆ S) : Light T :=
  by
    intro b a
    refine (h b a).mono ?_
    intro x hx
    exact ⟨he hx.1, hx.2⟩

theorem outside {X : Type*} {S E : Set X} (h : ¬S.Countable) (he : E.Countable) :
    ∃ x ∈ S, x ∉ E := by
  by_contra! hn
  exact h (he.mono hn)

theorem separated_condensation {S : Set Pair} (hu : ¬S.Countable) (hl : Light S) :
    ∃ x y : Pair, (∀ b, x b ≠ y b) ∧
      (∀ U ∈ 𝓝 x, ¬(S ∩ U).Countable) ∧ ∀ U ∈ 𝓝 y, ¬(S ∩ U).Countable := by
  obtain ⟨E, he, hh⟩ := condensation_set S
  obtain ⟨x, hx, hn⟩ := outside hu he
  have hc : (⋃ b : Bool, {y ∈ S | y b = x b}).Countable :=
    countable_iUnion fun b ↦ hl b _
  obtain ⟨y, hy, hp⟩ := outside hu (he.union hc)
  exact ⟨x, y, fun b e ↦ hp (Or.inr (mem_iUnion.mpr ⟨b, hy, e.symm⟩)),
    hh x hx hn, hh y hy fun e ↦ hp (Or.inl e)⟩

end TopologyByExample.FibrePatches
