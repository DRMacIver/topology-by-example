/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinPatchCoherence

/-!
# Compact projections of the recursive patches

Each projected descendant block is compact by induction. A cylinder
about the central code covers all the late blocks.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TwinPatches

open Set PiNat Filter Topology

theorem compact_union {a : Code} {K : ℕ → Set Code} (hk : ∀ n, IsCompact (K n))
    (hs : ∀ U ∈ 𝓝 a, ∀ᶠ n in atTop, K n ⊆ U) : IsCompact (insert a (⋃ n, K n)) := by
  refine IsClosed.isCompact (isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr ?_))
  intro y hy
  have ha : a ∈ ({y} : Set Code)ᶜ := fun e ↦ hy (Or.inl (Eq.symm e))
  obtain ⟨k, hl⟩ := cyl_mem (isClosed_singleton.isOpen_compl.mem_nhds ha)
  obtain ⟨N, hn⟩ := eventually_atTop.1
    (hs _ ((cyl_clopen a k).2.mem_nhds (self_mem_cylinder a k)))
  have hU : IsClosed (cylinder a k ∪ ⋃ i ∈ Iio N, K i) :=
    (cyl_clopen _ _).1.union ((finite_Iio _).isClosed_biUnion (fun i _ ↦ (hk i).isClosed))
  refine mem_of_superset (hU.isOpen_compl.mem_nhds ?_) (compl_subset_compl.mpr ?_)
  · rintro (h | h)
    · exact hl h rfl
    obtain ⟨n, -, h⟩ := mem_iUnion₂.mp h
    exact hy (Or.inr (mem_iUnion.mpr ⟨n, h⟩))
  rintro z (rfl | hz)
  · exact Or.inl (self_mem_cylinder _ _)
  obtain ⟨n, hn'⟩ := mem_iUnion.mp hz
  rcases le_or_gt N n with h | h
  · exact Or.inl (hn n h hn')
  exact Or.inr (mem_iUnion₂.mpr ⟨n, h, hn'⟩)

namespace Forest

variable (T : Forest)

theorem countable (x : Point) : (T.patch x).Countable := by
  induction x using T.wf.induction with
  | h x ih =>
    cases h : T.branch x.1 with
    | none => rw [T.singleton h]; exact countable_singleton _
    | some q =>
      rw [T.decompose h]
      exact (countable_iUnion fun n ↦
        (ih (q.child (x.2, n)) ⟨q, h, n, rfl⟩).mono inter_subset_left).insert _

theorem compact (x : Point) : IsCompact (Prod.fst '' T.patch x) := by
  induction x using T.wf.induction with
  | h x ih =>
    cases h : T.branch x.1 with
    | none => rw [T.singleton h, image_singleton]; exact isCompact_singleton
    | some q =>
      rw [T.decompose h, image_insert_eq, image_iUnion]
      simp only [image_inter_preimage]
      exact compact_union
        (fun n ↦ (ih (q.child (x.2, n)) ⟨q, h, n, rfl⟩).inter_right (q.clopen _).1)
        (fun U hu ↦ ((T.valid h).shrink x.2 U hu).mono fun _ hn ↦
          inter_subset_right.trans hn)

/-- The coherent system determined by the branches. -/
def system : System :=
  ⟨T.patch, T.mem, T.injective, T.compact, T.countable, T.apart, T.agree⟩

end Forest

end TopologyByExample.TwinPatches
