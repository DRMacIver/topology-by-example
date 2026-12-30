/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.ClopenPartition
public import Mathlib.Topology.ExtremallyDisconnected

/-!
# Finite traces on clopen partitions away from a point

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.ExtremalFan

noncomputable section

variable {X : Type*} [TopologicalSpace X] [ExtremallyDisconnected X]

variable [T2Space X] {x : X} {V : ℕ → Set X} {F G : Set X}

/-- Countable witnesses admit disjoint clopen pieces avoiding a given
point. No countability at any other point is required. -/
theorem cover {B : Set X} (hb : B.Countable) (hne : B.Nonempty) (hx : x ∉ B) :
    ∃ V : ℕ → Set X, (∀ n, IsClopen (V n)) ∧ Pairwise (Function.onFun Disjoint V) ∧
      B ⊆ ⋃ n, V n ∧ x ∉ ⋃ n, V n := by
  obtain ⟨b, rfl⟩ := hb.exists_eq_range hne
  choose U W hu hw hb hw' hd using fun n ↦
    t2_separation (show b n ≠ x from fun he ↦ hx ⟨n, he⟩)
  let A (n : ℕ) := closure (U n)
  have ha (n) : IsClopen (A n) :=
    ⟨isClosed_closure, ExtremallyDisconnected.open_closure _ (hu n)⟩
  refine ⟨disjointed A, ConnectedCuts.disjointed_clopen ha, disjoint_disjointed A, ?_⟩
  rw [iUnion_disjointed]
  refine ⟨?_, fun he ↦ ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact mem_iUnion.mpr ⟨i, subset_closure (hb i)⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp he
    exact disjoint_left.mp ((hd i).closure_left (hw i)) hi (hw' i)

/-- Disjoint sets covered by the partition and meeting each piece
finitely have disjoint closures. -/
theorem separate (ho : ∀ n, IsClopen (V n)) (hd : Pairwise (Function.onFun Disjoint V))
    (hF : F ⊆ ⋃ n, V n) (hG : G ⊆ ⋃ n, V n)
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
  have sub (C : Set X) (hC : C ⊆ ⋃ n, V n) (W : ℕ → Set X) (hs : ∀ n, C ∩ V n ⊆ W n) :
      C ⊆ ⋃ n, W n ∩ V n := by
    intro y hy
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hC hy)
    exact mem_iUnion.mpr ⟨i, hs i ⟨hy, hi⟩, hi⟩
  exact (ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd'
    (isOpen_iUnion fun i ↦ (ha i).inter (ho i).isOpen)
    (isOpen_iUnion fun i ↦ (hb i).inter (ho i).isOpen)).mono
      (closure_mono (sub F hF A hfa)) (closure_mono (sub G hG B hgb))

end

end TopologyByExample.ExtremalFan
