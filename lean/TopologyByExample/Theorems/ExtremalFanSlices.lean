/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RegularGDeltaSequences
public import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Finite traces on clopen partitions of punctured spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

/-- A countable clopen partition of the complement of a point. -/
theorem pieces (hp : CountableClosedPseudocharacter X) (x : X) :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ Pairwise (Function.onFun Disjoint V) ∧
      ⋃ n, V n = {x}ᶜ := by
  obtain ⟨U, -, ho, he⟩ := hp.exists_antitone x
  let W (n : ℕ) := (closure (U n))ᶜ
  have hw (n) : IsClopen (W n) :=
    ⟨(ExtremallyDisconnected.open_closure _ (ho n).1).isClosed_compl, isClosed_closure.isOpen_compl⟩
  refine ⟨disjointed W, ConnectedCuts.disjointed_clopen hw, disjoint_disjointed W, ?_⟩
  rw [iUnion_disjointed]
  unfold W
  rw [← compl_iInter, he]

variable [T2Space X] {x : X} {V : ℕ → Set X} {F G : Set X}

/-- Two disjoint sets meeting each piece finitely cannot both adhere to
the missing point. -/
theorem separate (ho : ∀ n, IsClopen (V n)) (hd : Pairwise (Function.onFun Disjoint V))
    (hc : ⋃ n, V n = {x}ᶜ) (hF : x ∉ F) (hG : x ∉ G)
    (hf : ∀ n, (F ∩ V n).Finite) (hg : ∀ n, (G ∩ V n).Finite) (h : Disjoint F G) :
    Disjoint (closure F) (closure G) := by
  choose A B ha hb hfa hgb hab using fun n ↦
    SeparatedNhds.of_isCompact_isCompact (hf n).isCompact (hg n).isCompact
      (h.mono inter_subset_left inter_subset_left)
  have hd' : Disjoint (⋃ n, A n ∩ V n) (⋃ n, B n ∩ V n) := by
    refine disjoint_iUnion_left.mpr fun i ↦ disjoint_iUnion_right.mpr fun j ↦ ?_
    by_cases e : i = j
    · subst j
      exact (hab i).mono inter_subset_left inter_subset_left
    exact (hd e).mono inter_subset_right inter_subset_right
  have sub (C : Set X) (hC : x ∉ C) (W : ℕ → Set X) (hs : ∀ n, C ∩ V n ⊆ W n) :
      C ⊆ ⋃ n, W n ∩ V n := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ n, V n by
      rw [hc]
      exact fun he ↦ hC ((show y = x from he) ▸ hy))
    exact mem_iUnion.mpr ⟨i, hs i ⟨hy, hi⟩, hi⟩
  exact (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd'
    (isOpen_iUnion fun i ↦ (ha i).inter (ho i).isOpen)
    (isOpen_iUnion fun i ↦ (hb i).inter (ho i).isOpen)).mono
      (closure_mono (sub F hF A hfa)) (closure_mono (sub G hG B hgb))

end

end TopologyByExample.ExtremalFan
