/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotFan
public import TopologyByExample.Theorems.UnknotLabels

/-!
# Marking the deleted cubes by compact fans

For each point of the prescribed dense sequence take several different
families of deleted cubes converging to segments ending at that point.
The joining fans may be taken in disjoint neighbourhoods shrinking to
one further omitted point. Deleting all these fans leaves an open subset
of the remainder.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.VanMillCubes

open TopologyByExample.Unknot

/-- There will be `n+2` traces at the `n`th endpoint. -/
abbrev Label := (n : ℕ) × Fin (n + 2)

/-- A choice of disjoint fans with prescribed traces. -/
structure Marking where
  /-- Initial blocks for the fans. -/
  index : Label → Index
  /-- The fans, including their further blocks. -/
  fan : ∀ a, Fan (index a)
  /-- Distinct fans meet disjoint families of blocks. -/
  blocks : Pairwise (Disjoint on fun a ↦ (fan a).indices)
  /-- Their cores are also disjoint. -/
  cores : Pairwise (Disjoint on fun a ↦ (fan a).core)
  /-- The only additional limit point needed for the cores is an omitted point. -/
  compact : IsCompact (insert (root (0, 0)) (⋃ a, (fan a).core))
  /-- Each enlarged piece accumulates on its prescribed segment. -/
  trace : ∀ a, closure (fan a).piece =
    (fan a).piece ∪ range (line (root (index a)) (endpoint a.1))

private theorem choose_initial (c : Label × ℕ → ℕ) (hc : Injective c) :
    ∃ f : Label → Index, (∀ a, (f a).2 ≠ 0 ∧ code (f a) = c (a, 0)) ∧
      Tendsto (root ∘ f) cofinite (𝓝 (root (0, 0))) := by
  let g (a : Label) := c (a, 0)
  have hg : Injective g := fun _ _ h ↦ (Prod.mk.inj (hc h)).1
  have ht : Tendsto g cofinite atTop := by
    rw [← Nat.cofinite_eq_atTop]
    exact hg.tendsto_cofinite
  let F := ContinuousMap.const Cube (root (0, 0))
  choose f hf hf' h using fun a ↦
    choose_block (g a) F (Finset.range (g a)) (gauge_pos (g a))
  refine ⟨f, fun a ↦ ⟨hf a, hf' a⟩, ?_⟩
  apply tendsto_def.mpr
  intro V hv
  obtain ⟨D, ε, hε, hd⟩ := exists_box hv
  filter_upwards [ht.eventually (close_eventually D hε)] with a ha
  exact hd _ (ha _ _ (h a (fun _ ↦ 0)))

/-- The fans can be simultaneously chosen with the required traces. -/
theorem exists_marking : Nonempty Marking := by
  obtain ⟨c, hc⟩ := exists_injective_nat (Label × ℕ)
  obtain ⟨f, hf, ht⟩ := choose_initial c hc
  have hfi : Injective f := by
    intro a b he
    have he' := (hf a).2.symm.trans ((congrArg code he).trans (hf b).2)
    exact (Prod.mk.inj (hc he')).1
  have hne (a) : (root ∘ f) a ≠ root (0, 0) := by
    intro he
    exact (hf a).1 (congrArg Prod.snd (root_injective he))
  obtain ⟨V, hv, hd, -, hlim⟩ := shrinking_neighbourhoods (root_injective.comp hfi) hne ht
  choose F hs hn he using fun a ↦
    Fan.exists_fan (f a) (endpoint a.1) (fun n ↦ c (a, n + 1)) (hv a)
  have hcode (a) (j) (hj : j ∈ (F a).indices) : ∃ n, code j = c (a, n) := by
    rcases hj with rfl | ⟨n, rfl⟩
    · exact ⟨0, (hf a).2⟩
    · exact ⟨n + 1, (hn a n).2⟩
  refine ⟨⟨f, F, ?_, fun a b hab ↦ (hd hab).mono (hs a) (hs b), ?_, he⟩⟩
  · intro a b hab
    apply Set.disjoint_left.mpr
    intro j hj hj'
    obtain ⟨n, hn⟩ := hcode a j hj
    obtain ⟨m, hm⟩ := hcode b j hj'
    exact hab (Prod.mk.inj (hc (hn.symm.trans hm))).1
  · rw [← singleton_union]
    refine compact_union_limit isCompact_singleton (fun a ↦ (F a).compact) ?_
    intro U ho hu
    filter_upwards [hlim U (ho.mem_nhds (hu (mem_singleton _)))] with a ha
    exact (hs a).trans ha

namespace Marking

variable (M : Marking)

/-- The compact set of connecting paths, including their common limit point. -/
def closedSet : Set Cube := insert (root (0, 0)) (⋃ a, (M.fan a).core)

/-- The portion of the remainder left after the deletion. -/
def remaining : Set Cube := remainder \ M.closedSet

/-- This is open relative to the original remainder. -/
theorem isOpen_remaining : IsOpen ((Subtype.val : Space → Cube) ⁻¹' M.remaining) := by
  have he : (Subtype.val : Space → Cube) ⁻¹' M.remaining =
      (Subtype.val : Space → Cube) ⁻¹' M.closedSetᶜ := by
    ext x
    exact ⟨fun h ↦ h.2, fun h ↦ ⟨x.property, h⟩⟩
  rw [he]
  exact M.compact.isClosed.isOpen_compl.preimage continuous_subtypeVal

theorem positive_remaining : positive ⊆ M.remaining := by
  intro x hx
  refine ⟨positive_subset hx, ?_⟩
  rintro (rfl | h)
  · exact block_missing (mem_block (0, 0)) (positive_subset hx)
  obtain ⟨a, ha⟩ := mem_iUnion.mp h
  exact (M.fan a).outside _ ha hx

theorem index_injective : Injective M.index := by
  intro a b he
  by_contra hn
  exact Set.disjoint_left.mp (M.blocks hn) (mem_insert _ _)
    (show M.index a ∈ (M.fan b).indices by rw [he]; exact mem_insert _ _)

end Marking

end TopologyByExample.VanMillCubes
