/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RightAttachment
public import TopologyByExample.Theorems.ExtensionTransfers

/-!
# Size, separation and convergence in right attachments

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RightAttachment

variable {X : Type*}

/-- The extra shadow points are indexed by the rationals. -/
theorem countable [Countable X] : Countable (RightAttachment X) := by
  let f : RightAttachment X → Option (ℚ ⊕ ℚ × X)
    | tip => none
    | shadow q => some (.inl q)
    | plain z => some (.inr z)
  apply Function.Injective.countable (f := f)
  rintro (_ | _ | _) (_ | _ | _) h <;> simp_all [f]

variable [TopologicalSpace X]

private theorem shadow_le {q r : ℚ}
    (h : Inseparable (shadow (X := X) q) (shadow r)) : q ≤ r :=
  (shadow_mem.mp ((h.mem_open_iff (open_shadow q (q+1) (lt_add_one q))).mp
    (shadow_mem.mpr ⟨le_rfl, lt_add_one _⟩))).1

/-- The wedges distinguish the shadows in their rational order. -/
theorem t0 [T0Space X] : T0Space (RightAttachment X) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (_ | q | x) (_ | r | y) h
  · rfl
  · exact ((h.mem_open_iff open_tip).mp rfl : shadow r = tip).symm
  · exact ((h.mem_open_iff open_tip).mp rfl : plain y = tip).symm
  · exact (h.mem_open_iff open_tip).mpr rfl
  · exact congrArg shadow (le_antisymm (shadow_le h) (shadow_le h.symm))
  · obtain ⟨_, he⟩ := (h.mem_open_iff isOpenEmbedding_plain.isOpen_range).mpr (mem_range_self _)
    cases he
  · exact (h.mem_open_iff open_tip).mpr rfl
  · obtain ⟨_, he⟩ := (h.mem_open_iff isOpenEmbedding_plain.isOpen_range).mp (mem_range_self _)
    cases he
  exact congrArg plain (isOpenEmbedding_plain.isEmbedding.inseparable_iff.mp h).eq

/-- Wedges with rational right endpoints give countable local bases at the shadows. -/
theorem firstCountable [FirstCountableTopology X] :
    FirstCountableTopology (RightAttachment X) := by
  constructor
  rintro (_ | q | z)
  · rw [(isOpen_singleton_iff_nhds_eq_pure _).mp open_tip]
    infer_instance
  · suffices (𝓝 (shadow (X := X) q)).HasBasis (fun r : ℚ ↦ q < r) (wedge q) from
      this.isCountablyGenerated
    refine ⟨fun U ↦ ⟨fun h ↦ ?_, ?_⟩⟩
    · obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
      obtain ⟨ht, r, hr, hs, hp⟩ := ho.2 _ hx
      refine ⟨r, hr, Subset.trans ?_ hv⟩
      rintro _ ((rfl | ⟨t, ht', rfl⟩) | ⟨z, hz, rfl⟩)
      · exact ht
      · exact hs t ht'
      exact hp z hz
    rintro ⟨r, hr, hs⟩
    exact mem_of_superset ((open_shadow q r hr).mem_nhds (shadow_mem.mpr ⟨le_rfl, hr⟩)) hs
  rw [← isOpenEmbedding_plain.map_nhds_eq]
  infer_instance

/-- Sequentiality passes to the open product and its quotient by projection. -/
theorem sequential_of_attachment [SequentialSpace (RightAttachment X)] : SequentialSpace X := by
  have : SequentialSpace (ℚ × X) := PointExtension.sequential_open isOpenEmbedding_plain
  exact isQuotientMap_snd.sequentialSpace (X := ℚ × X)

/-- A rational slice is a copy of the original space. -/
theorem frechetUrysohn_of_attachment [FrechetUrysohnSpace (RightAttachment X)] :
    FrechetUrysohnSpace X :=
  (isOpenEmbedding_plain.isInducing.comp (isInducing_prodMkRight (0 : ℚ))).frechetUrysohnSpace

instance : HasIsolatedPoint (RightAttachment X) := ⟨_, open_tip⟩

/-- The tip and the open product witness failure of hyperconnectedness. -/
theorem not_hyperconnected [Nonempty X] : ¬ PreirreducibleSpace (RightAttachment X) := by
  intro _
  obtain ⟨_, rfl, x, hx⟩ := nonempty_preirreducible_inter (open_tip (X := X))
    isOpenEmbedding_plain.isOpen_range (singleton_nonempty _) (range_nonempty _)
  cases hx

end TopologyByExample.RightAttachment
