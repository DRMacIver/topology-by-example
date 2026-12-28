/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchConditions
public import TopologyByExample.Spaces.OrdinalPatchNeighbourhoods

/-!
# A diagonal from the row coordinates

Taking the squares of independent open sets in each coordinate gives
countably many open sets. Every distinct pair is excluded in some coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {F : Rows} (P : System)

theorem open_independent
    (h : ∀ a i, ∃ V ∈ 𝓝[P.patch a] a, Independent F i V) (a : OmegaOne) (i : ℕ) :
    ∃ U : Set P.Space, P.point a ∈ U ∧ IsOpen U ∧ Independent F i (P.point ⁻¹' U) := by
  obtain ⟨V, hv, hi⟩ := h a i
  have hn : P.point '' V ∈ 𝓝 (P.point a) := by
    rwa [P.nhds_eq, mem_map, preimage_image_eq _ P.point.injective]
  obtain ⟨U, hu, ho, ha⟩ := mem_nhds_iff.mp hn
  have hs := preimage_mono (f := P.point) hu
  rw [preimage_image_eq _ P.point.injective] at hs
  exact ⟨U, ha, ho, hi.mono hs⟩

theorem diagonal_of_rows
    (h : ∀ a i, ∃ V ∈ 𝓝[P.patch a] a, Independent F i V) : IsGδ (diagonal P.Space) := by
  let c (i : ℕ) := {U : Set P.Space | IsOpen U ∧ Independent F i (P.point ⁻¹' U)}
  let W (i) := ⋃ U ∈ c i, U ×ˢ U
  have excl (a b : OmegaOne) (hab : b < a) : ∃ i, ∀ U ∈ c i, P.point a ∈ U → P.point b ∉ U := by
    obtain ⟨i, hi⟩ := (F a).lists b hab
    refine ⟨i, fun U hu ha hb ↦ ?_⟩
    have he := hu.2 a ha (show P.point ((F a).val i) ∈ U by rwa [hi])
    exact hab.ne (hi.symm.trans he)
  refine isGδ_iff_eq_iInter_nat.mpr ⟨W, fun i ↦
    isOpen_iUnion fun U ↦ isOpen_iUnion fun hu ↦ hu.1.prod hu.1, ?_⟩
  ext ⟨x, y⟩
  obtain ⟨a, rfl⟩ := P.point.surjective x
  obtain ⟨b, rfl⟩ := P.point.surjective y
  change P.point a = P.point b ↔ _
  constructor
  · intro he
    refine mem_iInter.mpr fun i ↦ ?_
    obtain ⟨U, hu, ho, hi⟩ := open_independent P h a i
    exact mem_iUnion₂.mpr ⟨U, ⟨ho, hi⟩, hu, he ▸ hu⟩
  intro hp
  rcases lt_trichotomy a b with hab | rfl | hba
  · obtain ⟨i, hi⟩ := excl b a hab
    obtain ⟨U, hu, ha, hb⟩ := mem_iUnion₂.mp (mem_iInter.mp hp i)
    exact (hi U hu hb ha).elim
  · rfl
  obtain ⟨i, hi⟩ := excl a b hba
  obtain ⟨U, hu, ha, hb⟩ := mem_iUnion₂.mp (mem_iInter.mp hp i)
  exact (hi U hu ha hb).elim

end TopologyByExample.OrdinalPatches.Construction
