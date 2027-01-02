/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ScottGames.WAnchors.Earlier

/-!
# The four compactness and Baire profiles in the study

All four possibilities occur with the W-space game in place of
first countability. Adding a least point makes the space compact.
Adding an isolated greatest point makes the space Baire.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.WAnchors

namespace Profiles

open PacketScott

variable {B : Type} [TopologicalSpace B]

section
-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

theorem noncompact : ¬CompactSpace Space := by
  intro hc
  let U (s : ℚ) := {x : Space | s < x.ht}
  have hU : univ ⊆ ⋃ s, U s := by
    intro x _
    obtain ⟨s, hs⟩ := exists_lt x.ht
    exact mem_iUnion.mpr ⟨s, hs⟩
  have hd : Directed (· ⊆ ·) U :=
    fun i j ↦ ⟨min i j, fun _ h ↦ (min_le_left i j).trans_lt h,
      fun _ h ↦ (min_le_right i j).trans_lt h⟩
  obtain ⟨s, hs⟩ := isCompact_univ.elim_directed_cover U (fun t ↦ open_height t) hU hd
  exact lt_irrefl s (hs (mem_univ (peak grid s)))

end

/-- Insert a new least point below the entire space. -/
abbrev WithLeast (B : Type) := Add (fun _ : Unit ↦ (univ : Set B))

theorem least_embedding : IsOpenEmbedding (Add.old : B → WithLeast B) :=
  IsOpenEmbedding.of_continuous_injective_isOpenMap Add.continuous_old
    (fun _ _ h ↦ Add.old.inj h) (fun _ h ↦ Add.open_old h)

theorem most_embedding : IsClosedEmbedding (Cap.old : B → Cap B) := by
  apply IsClosedEmbedding.of_continuous_injective_isClosedMap Cap.continuous_old
    (fun _ _ h ↦ Cap.old.inj h)
  intro F hf
  apply isOpen_compl_iff.mp
  have h : (Cap.old '' F)ᶜ = insert Cap.peak (Cap.old '' Fᶜ) := by
    ext x
    cases x <;> simp
  rw [h]
  exact Cap.open_old hf.isOpen_compl

theorem most_compact : CompactSpace (Cap B) ↔ CompactSpace B := by
  constructor
  · intro h
    refine ⟨most_embedding.toIsEmbedding.isCompact_iff.mpr ?_⟩
    exact (most_embedding.isClosedMap _ isClosed_univ).isCompact
  intro h
  have he : (univ : Set (Cap B)) = insert Cap.peak (Cap.old '' univ) := by
    ext z
    cases z <;> simp
  exact ⟨he.symm ▸ (isCompact_univ.image Cap.continuous_old).insert _⟩

theorem most_baire : BaireSpace (Cap B) := by
  have : Nonempty (Cap B) := ⟨Cap.peak⟩
  constructor
  intro U hu hd
  refine dense_iff_inter_open.mpr fun V hv hn ↦ ⟨Cap.peak, hv.2 _ hn.some_mem, ?_⟩
  exact mem_iInter.mpr fun n ↦ (hu n).2 _ (hd n).nonempty.some_mem

theorem most_nonsober [T0Space B] (hn : ¬SoberSpace B) : ¬SoberSpace (Cap B) := by
  intro h
  have : QuasiSober B := most_embedding.quasiSober
  exact hn ⟨⟩

theorem least_compact : CompactSpace (WithLeast B) := by
  have he : (univ : Set (WithLeast B)) =
      saturation {Add.atom (Q := fun _ : Unit ↦ (univ : Set B)) ()} := by
    symm
    apply eq_univ_of_forall
    rintro (x | i)
    · exact mem_saturation_iff.mpr ⟨_, mem_singleton _,
        Add.atom_old.mpr ⟨x, mem_univ _, specLE_refl _⟩⟩
    exact subset_saturation _ (mem_singleton _)
  exact ⟨by rw [he]; exact IsCompact.saturation isCompact_singleton⟩

theorem least_nonsober [T0Space B] (hn : ¬SoberSpace B) : ¬SoberSpace (WithLeast B) := by
  intro h
  have : QuasiSober B := least_embedding.quasiSober
  exact hn ⟨⟩

theorem least_nonbaire (hn : ¬BaireSpace B) : ¬BaireSpace (WithLeast B) :=
  fun _ ↦ hn least_embedding.baireSpace

/-- The common part of all four profiles. -/
def ExampleAt (B : Type) [TopologicalSpace B] (compact baire : Prop) :=
  DSpace B ∧ ScottTopologySpace B ∧ LocallyCompactSpace B ∧ WSpace B ∧
    FrechetUrysohnSpace B ∧ SequentialSpace B ∧ ¬SoberSpace B ∧
    (CompactSpace B ↔ compact) ∧ (BaireSpace B ↔ baire)

theorem cap {c b : Prop} (h : ExampleAt B c b) : ExampleAt (Cap B) c True := by
  obtain ⟨hs, ht, hl, hb, hf, _, hn, hc, _⟩ := h
  have : T0Space B := DSpace.t0
  exact ⟨inferInstance, inferInstance, inferInstance, Cap.win hb, inferInstance,
    inferInstance, most_nonsober hn, most_compact.trans hc, iff_true_intro most_baire⟩

-- This class expresses a set-theoretic hypothesis. The positive
-- theorem under MA(ℵ₁) precludes an unconditional instance.
set_option linter.concreteInstances false

variable [Resources]

theorem base : ExampleAt Space False False :=
  ⟨inferInstance, inferInstance, inferInstance, w_space, inferInstance,
    inferInstance, not_sober grid, iff_false_intro noncompact, iff_false_intro (not_baire grid)⟩

theorem compact_base : ExampleAt (WithLeast Space) True False :=
  ⟨inferInstance, inferInstance, Add.lc_open fun _ ↦ isOpen_univ,
    Add.win_open w_space fun _ ↦ isOpen_univ, inferInstance,
    inferInstance, least_nonsober (not_sober grid), iff_true_intro least_compact,
    iff_false_intro (least_nonbaire (not_baire grid))⟩

theorem four :
    ExampleAt Space False False ∧ ExampleAt (Cap Space) False True ∧
      ExampleAt (WithLeast Space) True False ∧ ExampleAt (Cap (WithLeast Space)) True True := by
  exact ⟨base, cap base, compact_base, cap compact_base⟩

end Profiles

end TopologyByExample.WAnchors
