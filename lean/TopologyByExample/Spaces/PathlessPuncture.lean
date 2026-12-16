/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NetworkPorcupine
public import TopologyByExample.Spaces.PathlessConstruction
public import TopologyByExample.Theorems.CountableChainCondition

/-!
# Punctured products of pathless continua

A full copy of the cube survives the deletion and prevents complete normality.
The other factor controls whether the space has the countable chain condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Porcupine

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {o : Y}

instance [CompactSpace X] [CompactSpace Y] : CompactSpace (Space X o) := by
  constructor
  simpa using compact_box (X := X) isCompact_univ isCompact_univ (mem_univ o)

instance [T2Space X] [T2Space Y] : T2Space (Space X o) := by
  classical
  constructor
  rintro ⟨x, y⟩ ⟨i, z⟩ h
  by_cases he : x = i
  · subst i
    let f : Space X o → Y := fun p ↦ if p.base = x then p.pos else o
    have hf : Continuous f := by
      apply continuous_def.mpr
      intro U hu
      refine op.mpr ⟨fun i ↦ ?_, fun i hi ↦ ?_⟩
      · rw [← preimage_comp]
        apply hu.preimage
        by_cases he : i = x
        · simp only [he, Function.comp_def, arm, ↓reduceIte, f]
          exact continuous_id
        simpa [Function.comp_def, f, arm, he] using (continuous_const (y := o) (X := Y))
      · have ho : o ∈ U := by simpa [spine, f, arm] using hi
        by_cases he : i = x
        · subst i
          exact Filter.Eventually.of_forall fun j hj w ↦ by simp [f, arm, hj, ho]
        filter_upwards [isOpen_compl_singleton.mem_nhds he] with j hj _ w
        simp [f, arm, show j ≠ x from hj, ho]
    obtain ⟨U, V, hu, hv, hy, hz, hd⟩ := t2_separation
      (show y ≠ z from fun e ↦ h (by rw [e]))
    exact ⟨_, _, hu.preimage hf, hv.preimage hf, by simpa [f] using hy,
      by simpa [f] using hz, hd.preimage f⟩
  obtain ⟨U, V, hu, hv, hx, hi, hd⟩ := t2_separation he
  exact ⟨_, _, hu.preimage cb, hv.preimage cb, hx, hi, hd.preimage _⟩

end TopologyByExample.Porcupine

namespace TopologyByExample.Pathless

private theorem connected_puncture {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    [Nontrivial X] [Nontrivial Y] [PreconnectedSpace X] [PreconnectedSpace Y] (p : X × Y) :
    IsPreconnected ({p}ᶜ : Set (X × Y)) := by
  obtain ⟨x, hx⟩ := exists_ne p.1
  obtain ⟨y, hy⟩ := exists_ne p.2
  let A : Set (X × Y) := {p}ᶜ
  have row (i : X) (hi : i ≠ p.1) (z : Y) :
      (i, z) ∈ connectedComponentIn A (i, y) :=
    (isPreconnected_range (continuous_const.prodMk continuous_id)).subset_connectedComponentIn
      (mem_range_self y) (range_subset_iff.mpr fun _ h ↦ hi (congrArg Prod.fst h))
      (mem_range_self z)
  have col (j : Y) (hj : j ≠ p.2) (w : X) :
      (w, j) ∈ connectedComponentIn A (x, j) :=
    (isPreconnected_range (continuous_id.prodMk continuous_const)).subset_connectedComponentIn
      (mem_range_self x) (range_subset_iff.mpr fun _ h ↦ hj (congrArg Prod.snd h))
      (mem_range_self w)
  suffices A = connectedComponentIn A (x, y) by
    change IsPreconnected A
    exact this.symm ▸ isPreconnected_connectedComponentIn
  refine Subset.antisymm ?_ (connectedComponentIn_subset _ _)
  rintro ⟨i, j⟩ hij
  by_cases hi : i = p.1
  · have hj : j ≠ p.2 := fun e ↦ hij (Prod.ext hi e)
    rw [connectedComponentIn_eq (row x hx j)]
    exact col j hj i
  rw [connectedComponentIn_eq (col y hy i)]
  exact row i hi j

variable (X : Type) [TopologicalSpace X] [Nontrivial X]

/-- Remove one point from the product with the pathless cube. -/
def deleted : Set (X × Cube) := {Classical.arbitrary (X × Cube)}ᶜ

instance : Nontrivial (deleted X) := by
  obtain ⟨x, hx⟩ := exists_ne (Classical.arbitrary (X × Cube)).1
  exact Function.Injective.nontrivial (f := fun y : Cube ↦
    (⟨(x, y), fun h ↦ hx (congrArg Prod.fst h)⟩ : deleted X))
    fun _ _ he ↦ congrArg Prod.snd (congrArg Subtype.val he)

instance [PreconnectedSpace X] : PreconnectedSpace (deleted X) :=
  isPreconnected_iff_preconnectedSpace.mp (connected_puncture _)

instance [TotallyPathDisconnectedSpace X] : TotallyPathDisconnectedSpace (deleted X) := by
  have : TotallyPathDisconnectedSpace (X × Cube) := by
    have := pathless_cube
    constructor
    intro a b h
    exact Prod.ext (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_fst))
      (TotallyPathDisconnectedSpace.eq_of_joined _ _ (h.map continuous_snd))
  exact TotallyPathDisconnectedSpace.of_injective Subtype.val_injective continuous_subtypeVal

/-- The puncture leaves a whole copy of the cube. -/
theorem not_hn {X : Type} [TopologicalSpace X] [Nontrivial X] :
    ¬CompletelyNormalSpace (deleted X) := by
  intro h
  obtain ⟨x, hx⟩ := exists_ne (Classical.arbitrary (X × Cube)).1
  let f : Cube → deleted X := fun y ↦ ⟨(x, y), fun e ↦ hx (congrArg Prod.fst e)⟩
  have hf : Continuous f := (continuous_const.prodMk continuous_id).subtype_mk _
  have he : IsEmbedding f := IsEmbedding.of_comp hf
    (continuous_snd.comp continuous_subtypeVal) IsEmbedding.id
  exact cube_not_hn he.isInducing.completelyNormalSpace

variable [T2Space X]

private theorem op : IsOpen (deleted X) := isOpen_compl_singleton

instance [LocallyConnectedSpace X] : LocallyConnectedSpace (deleted X) :=
  (op X).locallyConnectedSpace

instance [CompactSpace X] : LocallyCompactSpace (deleted X) :=
  (op X).locallyCompactSpace

instance [SeparableSpace X] : SeparableSpace (deleted X) :=
  (op X).isOpenEmbedding_subtypeVal.separableSpace

instance [CompactSpace X] [FirstCountableTopology X] : SigmaCompactSpace (deleted X) := by
  apply isSigmaCompact_iff_sigmaCompactSpace.mp
  unfold deleted
  obtain ⟨S, hs, hc, he⟩ := IsGδ.singleton (Classical.arbitrary (X × Cube))
  rw [he, compl_sInter, sUnion_image]
  exact isSigmaCompact_biUnion hc fun s h ↦ (hs s h).isClosed_compl.isCompact.isSigmaCompact

/-- The puncture is a proper open subspace that cannot be closed. -/
theorem not_compact {X : Type} [TopologicalSpace X] [Nontrivial X] [T2Space X]
    [PreconnectedSpace X] : ¬CompactSpace (deleted X) := by
  intro h
  have hc : IsCompact (deleted X) := isCompact_iff_compactSpace.mpr h
  have he := IsClopen.eq_univ ⟨hc.isClosed, op X⟩ (nonempty_coe_sort.mp inferInstance)
  exact (show Classical.arbitrary (X × Cube) ∈ deleted X by rw [he]; trivial) rfl


/-- The compact porcupine with pathless spine and arms. -/
abbrev Spiny := Porcupine.Space continuum (Classical.arbitrary continuum)

/-- The fourth power with one point removed. -/
abbrev Punctured := ↥(deleted continuum)

/-- Replacing the first factor by the compact porcupine. -/
abbrev PuncturedSpiny := ↥(deleted Spiny)

/-- Projection still reaches the whole non-ccc factor. -/
theorem spiny_not_ccc :
    ¬∀ S : Set (Set PuncturedSpiny), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  have : Uncountable continuum := by
    constructor
    intro hc
    have he := Cardinal.mk_le_aleph0_iff.mpr hc
    rw [Stage.card] at he
    exact Cardinal.aleph0_lt_continuum.not_ge he
  apply Porcupine.not_ccc (X := continuum) (o := Classical.arbitrary continuum)
  refine ccc_of_continuous_surjective (continuous_fst.comp continuous_subtypeVal) ?_ h
  intro x
  obtain ⟨y, hy⟩ := exists_ne (Classical.arbitrary (Spiny × Cube)).2
  exact ⟨⟨(x, y), fun he ↦ hy (congrArg Prod.snd he)⟩, rfl⟩

end TopologyByExample.Pathless
