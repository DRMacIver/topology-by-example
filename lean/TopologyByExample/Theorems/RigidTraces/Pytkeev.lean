/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.IdealPointBlocks
public import TopologyByExample.Theorems.ReznichenkoConversePytkeev
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.PiBases
public import Mathlib.Tactic.TFAE
import TopologyByExample.Theorems.CompactHausdorffClasses

/-!
# Testing the Pytkeev property in nodec spaces

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.RigidTraces

variable {X : Type*} [TopologicalSpace X] [T1Space X]

/-- The nonisolated part of a closed set contributes the needed
infinite pieces whenever its interior is dense near the point. -/
private theorem infinite_piece {A U : Set X} (ho : IsOpen U) (hn : U.Nonempty)
    (hs : U ⊆ closure A) (hi : ∀ x ∈ U, ¬ IsOpen ({x} : Set X)) :
    (U ∩ A).Infinite := by
  intro hf
  have hh : U ⊆ U ∩ A := fun _ hx ↦ hf.isClosed.closure_subset (ho.inter_closure ⟨hx, hs hx⟩)
  obtain ⟨x, hx⟩ := hn
  have he : U \ (U \ {x}) = {x} := by grind
  exact hi x hx (he ▸ ho.sdiff (((hf.subset hh).sdiff (t := {x})).isClosed))

/-- A countable family refining neighbourhoods inside the open part
of each closure gives the Pytkeev property. -/
private theorem criterion (h : NodecSpace X) (hc : IsClosed {x : X | IsOpen ({x} : Set X)})
    (hb : ∀ x : X, ∀ W : Set X, IsOpen W → x ∈ closure W →
      ∃ B : Set (Set X), B.Countable ∧ (∀ b ∈ B, IsOpen b ∧ b.Nonempty ∧ b ⊆ W) ∧
        ∀ U : Set X, IsOpen U → x ∈ U → ∃ b ∈ B, b ⊆ U) : PytkeevSpace X := by
  constructor
  intro A x hx hn
  let W := interior (closure A)
  have hw : x ∈ closure W := by
    have hf : IsNowhereDense (frontier (closure A)) :=
      isClosed_frontier.isNowhereDense_iff.mpr (interior_frontier isClosed_closure)
    have he : A \ W ⊆ frontier (closure A) := fun _ hy ↦
      ⟨subset_closure (subset_closure hy.1), hy.2⟩
    have hc' : IsClosed (A \ W) := h _ (hf.mono he)
    have ha : A ⊆ W ∪ (A \ W) := fun y hy ↦ or_iff_not_imp_left.mpr fun h ↦ ⟨hy, h⟩
    have ht := closure_mono ha hx
    rw [closure_union, hc'.closure_eq] at ht
    exact ht.resolve_right fun h ↦ hn h.1
  let N := {t : X | IsOpen ({t} : Set X)}ᶜ
  have hxN : x ∈ N := by
    intro h
    obtain ⟨z, hz, ha⟩ := mem_closure_iff.mp hx _ h (mem_singleton _)
    exact hn (mem_singleton_iff.mp hz ▸ ha)
  obtain ⟨B, hcB, ho, hr⟩ := hb x (N ∩ W) (hc.isOpen_compl.inter isOpen_interior)
    (hc.isOpen_compl.inter_closure ⟨hxN, hw⟩)
  obtain ⟨b, hb, _⟩ := hr _ isOpen_univ (mem_univ x)
  obtain ⟨f, hf⟩ := hcB.exists_eq_range ⟨b, hb⟩
  refine ⟨fun n ↦ f n ∩ A, fun n ↦ ⟨inter_subset_right, ?_⟩, ?_⟩
  · obtain ⟨h1, h2, h3⟩ := ho (f n) (hf.symm ▸ mem_range_self n)
    exact infinite_piece h1 h2 (h3.trans (inter_subset_right.trans interior_subset))
      fun y hy ↦ (h3 hy).1
  intro U hu hxu
  obtain ⟨b, hb, hs⟩ := hr U hu hxu
  obtain ⟨n, rfl⟩ := (hf ▸ hb : b ∈ range f)
  exact ⟨n, inter_subset_left.trans hs⟩

/-- A countable π-base works for every open part at once. -/
theorem pytkeev_weight [hp : CountablePiWeight X] (h : NodecSpace X)
    (hc : IsClosed {x : X | IsOpen ({x} : Set X)}) : PytkeevSpace X := by
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := hp.out
  apply criterion h hc
  intro x W hw hx
  refine ⟨{b ∈ B | b ⊆ W}, hb.mono (fun _ h ↦ h.1), fun b h ↦
    ⟨(ho _ h.1).1, (ho _ h.1).2, h.2⟩, ?_⟩
  intro U hu hxu
  obtain ⟨b, hb, hs⟩ := hr _ (hu.inter hw) (mem_closure_iff.mp hx _ hu hxu)
  exact ⟨b, ⟨hb, hs.trans inter_subset_right⟩, hs.trans inter_subset_left⟩

/-- Under extremal disconnectedness, countable local π-bases suffice. -/
theorem pytkeev_local [hp : CountablePiCharacter X] [ExtremallyDisconnected X]
    (h : NodecSpace X) (hc : IsClosed {x : X | IsOpen ({x} : Set X)}) : PytkeevSpace X := by
  apply criterion h hc
  intro x W hw hx
  obtain ⟨B, ⟨ho, hr⟩, hb⟩ := hp.out x
  let C := {b ∈ B | b ⊆ closure W}
  have hc' : C.Countable := hb.mono (fun _ h ↦ h.1)
  refine ⟨_, hc'.image (fun b ↦ b ∩ W), ?_, ?_⟩
  · rintro _ ⟨b, hb, rfl⟩
    obtain ⟨h1, t, ht⟩ := ho _ hb.1
    exact ⟨h1.inter hw, mem_closure_iff.mp (hb.2 ht) _ h1 ht, inter_subset_right⟩
  intro U hu hxu
  obtain ⟨b, hb, hs⟩ := hr _ (hu.inter (ExtremallyDisconnected.open_closure W hw)) ⟨hxu, hx⟩
  exact ⟨_, mem_image_of_mem _ (show b ∈ C from ⟨hb, hs.trans inter_subset_right⟩),
    inter_subset_left.trans (hs.trans inter_subset_left)⟩

omit [T1Space X] in
private theorem no_isolates (h : ¬ HasIsolatedPoint X) :
    IsClosed {x : X | IsOpen ({x} : Set X)} := by
  rw [show {x : X | IsOpen ({x} : Set X)} = ∅ from
    eq_empty_of_forall_notMem (fun x hx ↦ h ⟨x, hx⟩)]
  exact isClosed_empty

theorem crowded_weight [CountablePiWeight X] (h : NodecSpace X) (hn : ¬ HasIsolatedPoint X) :
    PytkeevSpace X := pytkeev_weight h (no_isolates hn)

theorem crowded_local [CountablePiCharacter X] [ExtremallyDisconnected X]
    (h : NodecSpace X) (hn : ¬ HasIsolatedPoint X) :
    PytkeevSpace X := pytkeev_local h (no_isolates hn)

/-- The set of isolated points is the only obstruction under the
given hypotheses. -/
theorem pytkeev_tests [CountablePiCharacter X] [ExtremallyDisconnected X] (h : NodecSpace X) :
    List.TFAE [PytkeevSpace X, ReznichenkoSpace X, IsClosed {x : X | IsOpen ({x} : Set X)}] := by
  tfae_have 1 → 2 := fun _ ↦ PytkeevSpace.reznichenko
  tfae_have 2 → 3 := fun hr ↦ by
    have : FSpace X := CompactHausdorff.extremallyDisconnected_fSpace
    exact hr.closed_of_isolated fun _ hy ↦ hy
  tfae_have 3 → 1 := pytkeev_local h
  tfae_finish

end TopologyByExample.RigidTraces
