/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

/-!
# P-spaces with the countable chain condition are locally connected (TBE-OP-9488)

Fix a point `x` in an open set `U`, and call `C` *admissible* if `x ∈ C ⊆ U` and both `C` and
`U \ C` are open. Take a maximal pairwise disjoint family `𝒜` of nonempty open sets, each disjoint
from some admissible set. By the countable chain condition `𝒜` is countable, so in a P-space the
intersection `C₀` of `U` with the chosen admissible sets is again admissible, and maximality of
`𝒜` makes `C₀` a smallest admissible set. A separation of `C₀` would cut out a smaller admissible
set, so `C₀` is a connected open neighbourhood of `x` inside `U`. Hence `TBE-OP-9488` has a
negative answer.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9488

variable {X : Type*} [TopologicalSpace X]

/-- The sets admissible for `x` inside `U`: open sets `C` with `x ∈ C ⊆ U` and `U \ C` open. -/
def Admissible (U : Set X) (x : X) (C : Set X) : Prop :=
  C ⊆ U ∧ IsOpen C ∧ IsOpen (U \ C) ∧ x ∈ C

/-- In a P-space with the countable chain condition, there is a smallest admissible set. -/
theorem exists_minimal_admissible [PSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable)
    {U : Set X} (hU : IsOpen U) {x : X} (hx : x ∈ U) :
    ∃ C₀, Admissible U x C₀ ∧ ∀ C, Admissible U x C → C ⊆ C₀ → C = C₀ := by
  let G : Set (Set X) := {A | IsOpen A ∧ A.Nonempty ∧ ∃ C, Admissible U x C ∧ Disjoint A C}
  let F : Set (Set (Set X)) := {𝒜 | 𝒜 ⊆ G ∧ 𝒜.PairwiseDisjoint id}
  obtain ⟨𝒜, h𝒜⟩ := zorn_subset F fun c hcF hc => by
    refine ⟨⋃₀ c, ⟨sUnion_subset fun 𝒜 h => (hcF h).1, ?_⟩, fun 𝒜 h => subset_sUnion_of_mem h⟩
    exact (pairwiseDisjoint_sUnion hc.directedOn).2 fun 𝒜 h => (hcF h).2
  have hcount : 𝒜.Countable := hccc 𝒜 (fun A hA => ⟨(h𝒜.1.1 hA).1, (h𝒜.1.1 hA).2.1⟩) h𝒜.1.2
  choose! D hD hDdisj using fun A (hA : A ∈ 𝒜) => (h𝒜.1.1 hA).2.2
  let C₀ := U ∩ ⋂ A ∈ 𝒜, D A
  have hC₀U : C₀ ⊆ U := inter_subset_left
  have hC₀ : Admissible U x C₀ := by
    refine ⟨hC₀U, PSpace.isOpen_of_isGδ _ (hU.isGδ.inter
      (IsGδ.biInter_of_isOpen hcount fun A hA => (hD A hA).2.1)), ?_,
      ⟨hx, mem_iInter₂.2 fun A hA => (hD A hA).2.2.2⟩⟩
    have : U \ C₀ = ⋃ A ∈ 𝒜, U \ D A := by
      ext y
      constructor
      · rintro ⟨hy, hyC⟩
        have : ¬ ∀ A ∈ 𝒜, y ∈ D A := fun h => hyC ⟨hy, mem_iInter₂.2 h⟩
        push Not at this
        obtain ⟨A, hA, hyA⟩ := this
        exact mem_biUnion hA ⟨hy, hyA⟩
      · intro h
        obtain ⟨A, hA, hy, hyA⟩ := mem_iUnion₂.1 h
        exact ⟨hy, fun h' => hyA (mem_iInter₂.1 h'.2 A hA)⟩
    rw [this]
    exact isOpen_biUnion fun A hA => (hD A hA).2.2.1
  refine ⟨C₀, hC₀, fun C hC hCC₀ => ?_⟩
  by_contra hne
  have hA' : (C₀ \ C).Nonempty := nonempty_of_ssubset (hCC₀.ssubset_of_ne hne)
  have hA'G : C₀ \ C ∈ G := by
    refine ⟨?_, hA', C, hC, disjoint_sdiff_left⟩
    have : C₀ \ C = C₀ ∩ (U \ C) := by
      ext y
      exact ⟨fun h => ⟨h.1, hC₀U h.1, h.2⟩, fun h => ⟨h.1, h.2.2⟩⟩
    rw [this]
    exact hC₀.2.1.inter hC.2.2.1
  have hnot : C₀ \ C ∉ 𝒜 := fun h => by
    obtain ⟨y, hy⟩ := hA'
    exact (hDdisj _ h).ne_of_mem hy ((mem_iInter₂.1 hy.1.2) _ h) rfl
  have hins : insert (C₀ \ C) 𝒜 ∈ F := by
    refine ⟨insert_subset hA'G h𝒜.1.1, h𝒜.1.2.insert fun A hA _ => ?_⟩
    refine (Disjoint.mono_left (sdiff_subset.trans inter_subset_right) ?_)
    exact (Disjoint.mono_left (biInter_subset_of_mem hA) (hDdisj A hA).symm)
  exact hnot (h𝒜.2 hins (subset_insert _ _) (mem_insert _ _))

/-- A smallest admissible set is preconnected. -/
theorem isPreconnected_of_minimal {U : Set X} {x : X} {C₀ : Set X} (hC₀ : Admissible U x C₀)
    (hmin : ∀ C, Admissible U x C → C ⊆ C₀ → C = C₀) : IsPreconnected C₀ := by
  have key : ∀ u v : Set X, IsOpen u → IsOpen v → C₀ ⊆ u ∪ v → x ∈ u → (C₀ ∩ v).Nonempty →
      (C₀ ∩ (u ∩ v)).Nonempty := by
    intro u v hu hv hcov hxu hv'
    by_contra hempty
    rw [not_nonempty_iff_eq_empty] at hempty
    have hadm : Admissible U x (C₀ ∩ u) := by
      refine ⟨inter_subset_left.trans hC₀.1, hC₀.2.1.inter hu, ?_, hC₀.2.2.2, hxu⟩
      have : U \ (C₀ ∩ u) = (U \ C₀) ∪ (C₀ ∩ v) := by
        ext y
        constructor
        · rintro ⟨hyU, hy⟩
          by_cases hyC : y ∈ C₀
          · exact Or.inr ⟨hyC, ((hcov hyC).resolve_left fun h => hy ⟨hyC, h⟩)⟩
          · exact Or.inl ⟨hyU, hyC⟩
        · rintro (h | ⟨hyC, hyv⟩)
          · exact ⟨h.1, fun h' => h.2 h'.1⟩
          · refine ⟨hC₀.1 hyC, fun h' => ?_⟩
            have : y ∈ C₀ ∩ (u ∩ v) := ⟨hyC, h'.2, hyv⟩
            rw [hempty] at this
            exact this
      rw [this]
      exact hC₀.2.2.1.union (hC₀.2.1.inter hv)
    obtain ⟨y, hyC, hyv⟩ := hv'
    have hyu : y ∈ C₀ ∩ u := (hmin _ hadm inter_subset_left).symm ▸ hyC
    have : y ∈ C₀ ∩ (u ∩ v) := ⟨hyC, hyu.2, hyv⟩
    rw [hempty] at this
    exact this
  intro u v hu hv hcov hu' hv'
  rcases hcov hC₀.2.2.2 with hxu | hxv
  · exact key u v hu hv hcov hxu hv'
  · rw [union_comm] at hcov
    rw [inter_comm u v]
    exact key v u hv hu hcov hxv hu'

/-- A P-space with the countable chain condition is locally connected. -/
theorem locallyConnectedSpace [PSpace X]
    (hccc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) : LocallyConnectedSpace X := by
  refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.2 fun x W hW => ?_
  obtain ⟨U, hUW, hU, hxU⟩ := mem_nhds_iff.1 hW
  obtain ⟨C₀, hC₀, hmin⟩ := exists_minimal_admissible hccc hU hxU
  exact ⟨C₀, hC₀.1.trans hUW, hC₀.2.1, hC₀.2.2.2,
    ⟨⟨x, hC₀.2.2.2⟩, isPreconnected_of_minimal hC₀ hmin⟩⟩

/-- `TBE-OP-9488` has a negative answer: every P-space with the countable chain condition is
locally connected. -/
theorem not_curated100Frontier9488 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9488 := by
  rintro ⟨X, _, hccc, hP, hLC⟩
  exact hLC (locallyConnectedSpace hccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp9488
