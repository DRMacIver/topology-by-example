/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidSplit.Basic
import Mathlib.Data.ZMod.Basic
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import Mathlib.Topology.MetricSpace.Polish
import TopologyByExample.Spaces.RigidSplit.Measure
import all TopologyByExample.Spaces.RigidSplit.Measure

/-!
# Continuous injections are translations on some open set

Let `u` be a continuous injection of a nonempty clopen set into the group of sequences with the
points of a rigid subgroup doubled. Outside a countable set `u` induces a function `g` on the
sequences, and by the rigidity of the subgroup there is a countable set that contains `t`, `g t` or
`t + g t` for every such sequence `t`. The function `g` takes each value on a countable set only. So
by the Baire category theorem there are a cylinder and a sequence `a` such that `u` adds `a` to the
projection of every point over the cylinder.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.RigidSplit

open RigidGroup

/-- A continuous injection of a nonempty clopen set adds a constant sequence to the projections of
the points over some cylinder. -/
public theorem exists_translation {C : Set Split} {u : Split → Split} (hC : IsClopen C)
    (hne : C.Nonempty) (hu : ContinuousOn u C) (hi : InjOn u C) :
    ∃ (a c : Seq) (k : ℕ), cylinder c k ⊆ C ∧ ∀ q ∈ cylinder c k, proj (u q) = proj q + a := by
  obtain ⟨p, hp⟩ := hne
  obtain ⟨c₀, k₀, hc₀⟩ := exists_cylinder (hC.isOpen.mem_nhds hp)
  let C₀ : Set Split := cylinder c₀ k₀
  have hC₀ : IsClopen C₀ := isClopen_cylinder c₀ k₀
  have hu₀ : ContinuousOn u C₀ := hu.mono hc₀
  have hi₀ : InjOn u C₀ := hi.mono hc₀
  let N := bad C₀ u
  let T := good C₀ u
  let g := induced C₀ u
  have hN : N.Countable := countable_bad hC₀ hu₀
  have hg : ContinuousOn g T := (continuousOn_induced hC₀ hu₀).mono fun t ht ↦ ht.1
  have mem_T {t : Seq} (h1 : ∀ i < k₀, t i = c₀ i) (h2 : t ∉ N) : t ∈ T := ⟨h2, h1⟩
  obtain ⟨A, hA, hAc⟩ := exists_cover hN (continuousOn_induced hC₀ hu₀)
    fun t hG ht ↦ induced_mem hi₀ hG ht
  have : PolishSpace T := (isGδ_good hC₀ hu₀).polishSpace
  obtain ⟨t₁, -, ht₁N, ht₁⟩ := exists_mem_cylinder c₀ k₀ hN
  have : Nonempty T := ⟨⟨t₁, mem_T ht₁ ht₁N⟩⟩
  have hgT : Continuous fun t : T ↦ g t := continuousOn_iff_continuous_domRestrict.1 hg
  let Z (a : A) : Set T := {t | (t : Seq) = a ∨ g t = a ∨ (t : Seq) + g t = a}
  have hZ (a : A) : IsClosed (Z a) :=
    (isClosed_eq continuous_subtypeVal continuous_const).union
      ((isClosed_eq hgT continuous_const).union
        (isClosed_eq (continuous_subtypeVal.add hgT) continuous_const))
  have hZu : ⋃ a, Z a = univ := eq_univ_of_forall fun t ↦ by
    rcases hAc t t.property.1 with h | h | h
    · exact mem_iUnion.2 ⟨⟨_, h⟩, .inl rfl⟩
    · exact mem_iUnion.2 ⟨⟨_, h⟩, .inr (.inl rfl)⟩
    · exact mem_iUnion.2 ⟨⟨_, h⟩, .inr (.inr rfl)⟩
  have := hA.to_subtype
  obtain ⟨a, t₀, ht₀⟩ := nonempty_interior_of_iUnion_of_closed hZ hZu
  obtain ⟨W, hW, hWt⟩ := isOpen_induced_iff.1 (isOpen_interior (s := Z a))
  have ht₀W : (t₀ : Seq) ∈ W := by
    change t₀ ∈ Subtype.val ⁻¹' W
    rwa [hWt]
  have hWZ (t : Seq) (ht : t ∈ T) (htW : t ∈ W) : t = a ∨ g t = a ∨ t + g t = a :=
    interior_subset (s := Z a) (hWt ▸ (show (⟨t, ht⟩ : T) ∈ Subtype.val ⁻¹' W from htW))
  obtain ⟨k, hk₀, hk⟩ : ∃ k, k₀ ≤ k ∧ ∀ t : Seq, (∀ i < k, t i = (t₀ : Seq) i) → t ∈ W := by
    obtain ⟨I, v, hv, hI⟩ := isOpen_pi_iff.1 hW _ ht₀W
    refine ⟨max k₀ (I.sup id + 1), le_max_left _ _, fun t ht ↦ hI fun i hi ↦ ?_⟩
    rw [ht i ((Nat.lt_succ_of_le (Finset.le_sup (f := id) hi)).trans_le (le_max_right _ _))]
    exact (hv i hi).2
  have hsub : cylinder (t₀ : Seq) k ⊆ C₀ := fun q hq i hi ↦
    (hq i (hi.trans_le hk₀)).trans (t₀.property.2 i hi)
  refine ⟨a, t₀, k, hsub.trans hc₀, ?_⟩
  let E : Set Seq := N ∪ {(a : Seq)} ∪ {t | t ∈ T ∧ g t = a}
  have hE : E.Countable :=
    (hN.union (countable_singleton _)).union (countable_level hC₀ hu₀ hi₀ a)
  have h1 (q : Split) (hq : q ∈ cylinder (t₀ : Seq) k) (hqE : proj q ∉ E) :
      proj (u q) = proj q + a := by
    have hqN : proj q ∉ N := fun h ↦ hqE (.inl (.inl h))
    have hqT : proj q ∈ T := mem_T (hsub hq) hqN
    have h2 : g (proj q) = proj (u q) := by
      refine (induced_eq hqT.2).trans ?_
      rcases eq_pt q with h | h
      · rw [← h]
      · rw [proj_eq hqN hqT.2, ← h]
    rcases hWZ _ hqT (hk _ hq) with h | h | h
    · exact (hqE (.inl (.inr h))).elim
    · exact (hqE (.inr ⟨hqT, h⟩)).elim
    · rw [← h, h2, add_add_cancel]
  intro q hq
  have hqC : C ∈ 𝓝 q := hC.isOpen.mem_nhds (hc₀ (hsub hq))
  refine tendsto_nhds_unique_of_frequently_eq (l := 𝓝 q)
    (continuous_proj.continuousAt.comp (hu.continuousAt hqC))
    (continuous_proj.add continuous_const).continuousAt ?_
  refine frequently_iff.2 fun {O} hO ↦ ?_
  obtain ⟨c, m, hc⟩ := exists_cylinder
    (inter_mem hO ((isClopen_cylinder (t₀ : Seq) k).isOpen.mem_nhds hq))
  obtain ⟨t, -, htE, ht⟩ := exists_mem_cylinder c m hE
  have h3 := hc (show pt t 0 ∈ cylinder c m from ht)
  exact ⟨pt t 0, h3.1, h1 _ h3.2 htE⟩

end TopologyByExample.RigidSplit
