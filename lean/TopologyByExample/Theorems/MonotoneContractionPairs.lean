/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MonotoneContractionBasic
import Mathlib.Order.Zorn

/-!
# Pairs of tests for a move

One point tests an operator neighbourhood of the initial position.
The other tests a twice-shrunk neighbourhood of the final position.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.MonotoneContraction

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A partial open cover in a ccc space has a countable subfamily whose
union is dense in the union of the given family. -/
theorem countable_dense {ι : Type*} {W : ι → Set Y}
    (hc : ∀ S : Set (Set Y), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable)
    (hw : ∀ i, IsOpen (W i)) :
    ∃ S : Set ι, S.Countable ∧ ∀ i, W i ⊆ closure (⋃ j ∈ S, W j) := by
  let G := {V : Set Y | IsOpen V ∧ V.Nonempty ∧ ∃ i, V ⊆ W i}
  obtain ⟨D, hD⟩ := zorn_subset {D : Set (Set Y) | D ⊆ G ∧ D.PairwiseDisjoint id}
    fun c h hchain ↦ ⟨⋃₀ c, ⟨sUnion_subset fun _ hh ↦ (h hh).1,
      (pairwiseDisjoint_sUnion hchain.directedOn).mpr fun _ hh ↦ (h hh).2⟩,
      fun _ hh ↦ subset_sUnion_of_mem hh⟩
  have : Countable D := (hc D
    (fun _ hd ↦ ⟨(hD.prop.1 hd).1, (hD.prop.1 hd).2.1⟩) hD.prop.2).to_subtype
  choose f hf using fun d : D ↦ (hD.prop.1 d.property).2.2
  refine ⟨range f, countable_range _, fun i x hx ↦ mem_closure_iff.mpr fun V ho hv ↦ ?_⟩
  by_contra h
  have hd : ∀ d ∈ D, Disjoint (V ∩ W i) d := by
    intro d hmem
    exact disjoint_left.mpr fun y hy hyd ↦ h ⟨y, hy.1, mem_iUnion₂.mpr
      ⟨f ⟨d, hmem⟩, mem_range_self _, hf ⟨d, hmem⟩ hyd⟩⟩
  have hg : V ∩ W i ∈ G := ⟨ho.inter (hw i), ⟨x, hv, hx⟩, i, inter_subset_right⟩
  have hi : insert (V ∩ W i) D ⊆ G ∧ (insert (V ∩ W i) D).PairwiseDisjoint id :=
    ⟨insert_subset hg hD.prop.1, hD.prop.2.insert fun d h _ ↦ hd d h⟩
  have hm := hD.2 hi (subset_insert _ _) (mem_insert (V ∩ W i) D)
  exact hg.2.1.ne_empty (disjoint_self.mp (hd _ hm))

/-- Two tests, using disjoint neighbourhoods of the two positions. -/
def Tests (m : Operator X) (a b u v : X) : Prop :=
  ∃ P Q, IsOpen P ∧ a ∈ P ∧ IsOpen Q ∧ b ∈ Q ∧ Disjoint P Q ∧
    u ∈ m.act a P ∧ v ∈ m.act b (m.act b Q)

/-- Three crossings force one of the tested positions into the original open set. -/
theorem Tests.hit {m : Operator X} {a b u v r s : X} {U : Set X}
    (h : Tests m a b u v) (ho : IsOpen U) (hr : r ∈ U) (hs : s ∈ U)
    (hm : s ∈ m.act r U) (hu : u ∈ m.act r U) (hv : v ∈ m.act s U) :
    a ∈ U ∨ b ∈ U := by
  obtain ⟨P, Q, hpo, hp, hqo, hq, hd, hup, hvq⟩ := h
  by_contra! hn
  have h₁ : r ∈ P := (m.cross _ _ ho hr _ _ hpo hp ⟨u, hu, hup⟩).resolve_right hn.1
  obtain ⟨hoq, hq'⟩ := m.tend _ _ hqo hq
  have h₂ : s ∈ m.act b Q :=
    (m.cross _ _ ho hs _ _ hoq hq' ⟨v, hv, hvq⟩).resolve_right hn.2
  have h₃ : r ∈ Q := (m.cross _ _ ho hr _ _ hqo hq ⟨s, hm, h₂⟩).resolve_right hn.2
  exact disjoint_left.mp hd h₁ h₃

/-- The positions of nearby points give tests for a nontrivial move. -/
theorem test_open [T2Space X] (m : Operator X) {e f : Y → X}
    (he : Continuous e) (hf : Continuous f) {x : Y} (hne : e x ≠ f x) :
    ∃ R : Set Y, IsOpen R ∧ x ∈ R ∧ ∀ z ∈ R, Tests m (e x) (f x) (e z) (f z) := by
  obtain ⟨P, Q, hpo, hqo, hp, hq, hd⟩ := t2_separation hne
  obtain ⟨hoa, ha⟩ := m.tend _ _ hpo hp
  obtain ⟨hoq, hq'⟩ := m.tend _ _ hqo hq
  obtain ⟨hob, hb⟩ := m.tend _ _ hoq hq'
  exact ⟨_, (hoa.preimage he).inter (hob.preimage hf), ⟨ha, hb⟩,
    fun _ h ↦ ⟨P, Q, hpo, hp, hqo, hq, hd, h.1, h.2⟩⟩

end TopologyByExample.MonotoneContraction
