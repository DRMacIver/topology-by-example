/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ThinDeletionFibre

/-!
# Closed sets along a shrinking base

The union of finitely many choices at each step can have no
additional limit points except the centre. It is therefore
an allowed deletion in a crowded Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.ThinDeletion

open Cardinal IdealRefinement

variable {X : Type} [TopologicalSpace X] [T2Space X] {x : X}
  {U : ℕ → Set X} {B : ℕ → Set X} {κ : Cardinal.{0}}

theorem limits (hu : (𝓝 x).HasAntitoneBasis U)
    (hb : ∀ n, IsClosed (B n)) (hs : ∀ n, B n ⊆ U n) :
    closure (⋃ n, B n) ⊆ insert x (⋃ n, B n) := by
  intro y hy
  by_contra hn
  obtain ⟨V, W, hv, hw, hx, hyw, hd⟩ :=
    t2_separation (show x ≠ y from fun h ↦ hn (.inl h.symm))
  obtain ⟨n, hnv⟩ := hu.mem_iff.mp (hv.mem_nhds hx)
  let D := ⋃ i ∈ Iio n, B i
  have hf : IsClosed D := (finite_Iio n).isClosed_biUnion fun i _ ↦ hb i
  have hny : y ∉ D := fun h ↦ hn (.inr (iUnion₂_subset_iUnion _ _ h))
  obtain ⟨z, ⟨hz, hz'⟩, hzb⟩ := mem_closure_iff.mp hy _
    (hw.sdiff hf) ⟨hyw, hny⟩
  obtain ⟨i, hi⟩ := mem_iUnion.mp hzb
  rcases lt_or_ge i n with hi' | hi'
  · exact hz' (mem_iUnion₂.mpr ⟨i, hi', hi⟩)
  exact disjoint_left.mp hd (hnv (hu.antitone hi' (hs i hi))) hz

theorem small_choices [PerfectSpace X] [BaireSpace X]
    (hu : (𝓝 x).HasAntitoneBasis U)
    (hb : ∀ n, (B n).Finite) (hs : ∀ n, B n ⊆ U n) : (⋃ n, B n) ∈ ideal X κ := by
  have hc := countable_iUnion fun n ↦ (hb n).countable
  refine countable_mem ?_ hc
  have h := (hc.insert x).mono (limits hu (fun n ↦ (hb n).isClosed) hs)
  refine eq_empty_of_forall_notMem fun y hy ↦ ?_
  exact CountableDeletion.uncountable_open (X := X)
    (fun ⟨z, hz⟩ ↦ not_isOpen_singleton z hz) _ isOpen_interior ⟨y, hy⟩
    (h.mono interior_subset)

end TopologyByExample.ThinDeletion
