/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.EscapingCompactOpens
public import TopologyByExample.Theorems.DiscreteCoversCompactSets
public import TopologyByExample.Theorems.DenseSets
public import Mathlib.Data.List.Infix
public import Mathlib.Basic.Real.Basic

/-!
# An extension by trees over escaping sequences

For each sequence of compact opens escaping every compact set, attach a
tree of finite words over the reals. Neighbourhoods of a word contain
its ancestors, a tail of the sequence and one shared isolated point.
The extension preserves first countability, compact open bases,
local countability, σ-discreteness and the T₀ axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample

/-- Attach a tree to each escaping sequence and a single shared point. -/
inductive EscapeExtension (X : Type*) [TopologicalSpace X]
  | old (x : X)
  | shared
  | vertex (E : CompactEscape X) (w : List ℝ)

namespace EscapeExtension

variable {X : Type*} [TopologicalSpace X]

instance : Nontrivial (EscapeExtension X) := ⟨shared, vertex default [], by simp⟩

/-- The basic neighbourhood of a word at stage n. -/
def block (E : CompactEscape X) (w : List ℝ) (n : ℕ) : Set (EscapeExtension X) :=
  {p | match p with
    | old x => ∃ k ≥ n, x ∈ E.part k
    | shared => True
    | vertex D v => D = E ∧ v <:+ w}

theorem mem_block (E : CompactEscape X) (w : List ℝ) (n : ℕ) :
    vertex E w ∈ block E w n := ⟨rfl, List.suffix_rfl⟩

theorem block_antitone (E : CompactEscape X) (w : List ℝ) : Antitone (block E w) := by
  intro m n h x hx
  cases x with
  | old x =>
    obtain ⟨k, hk, hm⟩ : ∃ k ≥ n, x ∈ E.part k := hx
    exact ⟨k, h.trans hk, hm⟩
  | shared | vertex => exact hx

instance : TopologicalSpace (EscapeExtension X) where
  IsOpen U := IsOpen (old ⁻¹' U) ∧ ∀ E w, vertex E w ∈ U → ∃ n, block E w n ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter _ _ ha hb := by
    refine ⟨ha.1.inter hb.1, ?_⟩
    intro E w hx
    obtain ⟨m, hm⟩ := ha.2 E w hx.1
    obtain ⟨n, hn⟩ := hb.2 E w hx.2
    exact ⟨max m n, subset_inter ((block_antitone E w (le_max_left m n)).trans hm)
      ((block_antitone E w (le_max_right m n)).trans hn)⟩
  isOpen_sUnion S h := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (h U hu).1
    intro E w hx
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨n, hn⟩ := (h U hu).2 E w hx
    exact ⟨n, hn.trans (subset_sUnion_of_mem hu)⟩

theorem isOpen_block (E : CompactEscape X) (w : List ℝ) (n : ℕ) :
    IsOpen (block E w n) := by
  refine ⟨?_, ?_⟩
  · rw [show old ⁻¹' block E w n = ⋃ k ∈ Ici n, E.part k by
      ext x
      rw [mem_iUnion₂, exists_congr (fun _ ↦ exists_prop)]
      rfl]
    exact isOpen_biUnion fun k _ ↦ E.isOpen k
  intro D v hx
  obtain ⟨rfl, hv⟩ : D = E ∧ v <:+ w := hx
  refine ⟨n, ?_⟩
  rintro (x | _ | ⟨B, u⟩) h
  · exact h
  · exact trivial
  exact ⟨h.1, h.2.trans hv⟩

theorem isOpen_shared : IsOpen ({shared} : Set (EscapeExtension X)) := by
  refine ⟨?_, fun _ _ h ↦ by cases h⟩
  rw [show old ⁻¹' ({shared} : Set (EscapeExtension X)) = ∅ by ext; simp]
  exact isOpen_empty

theorem isOpenEmbedding_old : IsOpenEmbedding (old : X → EscapeExtension X) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1)
    (fun _ _ h ↦ old.inj h) ?_
  intro U hu
  refine ⟨?_, ?_⟩
  · rwa [preimage_image_eq _ (show Injective (old : X → EscapeExtension X) from
      fun _ _ h ↦ old.inj h)]
  rintro _ _ ⟨_, _, h⟩
  cases h

instance [T0Space X] : T0Space (EscapeExtension X) := by
  refine (t0Space_iff_inseparable _).mpr ?_
  rintro (x | _ | ⟨E, w⟩) y h
  · obtain ⟨z, rfl⟩ := h.specializes'.mem_open isOpenEmbedding_old.isOpen_range
      (mem_range_self _)
    exact congrArg old (isOpenEmbedding_old.toIsInducing.inseparable_iff.mp h).eq
  · exact (show y = shared from h.specializes'.mem_open isOpen_shared rfl).symm
  cases y with
  | old x =>
    obtain ⟨_, he⟩ := h.specializes.mem_open isOpenEmbedding_old.isOpen_range (mem_range_self x)
    cases he
  | shared => exact (show vertex E w = shared from h.specializes.mem_open isOpen_shared rfl)
  | vertex D v =>
    have hs : D = E ∧ v <:+ w :=
      h.specializes'.mem_open (isOpen_block E w 0) (mem_block E w 0)
    have ht : E = D ∧ w <:+ v :=
      h.specializes.mem_open (isOpen_block D v 0) (mem_block D v 0)
    rw [hs.1, hs.2.eq_of_length (le_antisymm hs.2.length_le ht.2.length_le)]

theorem hasBasis_vertex (E : CompactEscape X) (w : List ℝ) :
    (𝓝 (vertex E w)).HasBasis (fun _ : ℕ ↦ True) (block E w) := by
  refine (nhds_basis_opens _).to_hasBasis' ?_ fun n _ ↦
    (isOpen_block E w n).mem_nhds (mem_block E w n)
  rintro U ⟨hx, ho⟩
  obtain ⟨n, hs⟩ := ho.2 E w hx
  exact ⟨n, trivial, hs⟩

instance [FirstCountableTopology X] : FirstCountableTopology (EscapeExtension X) where
  nhds_generated_countable z := by
    cases z with
    | old x =>
      rw [← isOpenEmbedding_old.map_nhds_eq x]
      infer_instance
    | shared =>
      rw [(isOpen_singleton_iff_nhds_eq_pure _).mp isOpen_shared]
      infer_instance
    | vertex E w => exact (hasBasis_vertex E w).isCountablyGenerated

instance [LocallyCountableSpace X] : LocallyCountableSpace (EscapeExtension X) where
  out z := by
    cases z with
    | old x =>
      obtain ⟨U, hu, hc⟩ := LocallyCountableSpace.out x
      exact ⟨_, isOpenEmbedding_old.image_mem_nhds.mpr hu, hc.image _⟩
    | shared => exact ⟨_, isOpen_shared.mem_nhds rfl, countable_singleton _⟩
    | vertex E w =>
      have hc := countable_iUnion fun k ↦
        CompactSetsCountable.of_locallyCountable (E.part k) (E.isCompact k)
      have hf := (w.tails.finite_toSet.image (vertex E)).countable
      refine ⟨_, (isOpen_block E w 0).mem_nhds (mem_block E w 0),
        (((hc.image old).union hf).insert shared).mono ?_⟩
      rintro (x | _ | ⟨D, v⟩) h
      · obtain ⟨k, _, hx⟩ : ∃ k ≥ 0, x ∈ E.part k := h
        exact Or.inr (Or.inl (mem_image_of_mem _ (mem_iUnion.mpr ⟨k, hx⟩)))
      · exact Or.inl rfl
      obtain ⟨rfl, hv⟩ : D = E ∧ v <:+ w := h
      exact Or.inr (Or.inr ⟨v, (List.mem_tails _ _).mpr hv, rfl⟩)

/-- A cover member at the centre leaves only finitely many compact sets to cover. -/
theorem isCompact_block (E : CompactEscape X) (w : List ℝ) (n : ℕ) :
    IsCompact (block E w n) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (mem_block E w n))
  obtain ⟨m, hm⟩ := (ho i).2 E w hi
  have hk : IsCompact (old '' (⋃ k ∈ Ico n m, E.part k)) :=
    ((finite_Ico _ _).isCompact_biUnion fun k _ ↦ E.isCompact k).image
      isOpenEmbedding_old.continuous
  obtain ⟨s, hs⟩ := hk.elim_finite_subcover U ho (by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨k, hk, hx⟩ := mem_iUnion₂.mp hx
    exact hc ⟨k, hk.1, hx⟩)
  refine ⟨insert i s, ?_⟩
  rintro z hz
  by_cases hu : z ∈ block E w m
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hm hu⟩
  cases z with
  | shared | vertex => exact (hu hz).elim
  | old x =>
    obtain ⟨k, hk, hx⟩ : ∃ k ≥ n, x ∈ E.part k := hz
    have hkm : k < m := lt_of_not_ge fun h ↦ hu ⟨k, h, hx⟩
    obtain ⟨j, hj, hv⟩ := mem_iUnion₂.mp (hs ⟨x, mem_iUnion₂.mpr ⟨k, ⟨hk, hkm⟩, hx⟩, rfl⟩)
    exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hv⟩

instance [PrespectralSpace X] : PrespectralSpace (EscapeExtension X) where
  isTopologicalBasis := by
    refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) ?_
    rintro (x | _ | ⟨E, w⟩) U hx ho
    · obtain ⟨V, ⟨hv, hk⟩, hm, hs⟩ :=
        PrespectralSpace.isTopologicalBasis.exists_subset_of_mem_open
          (show x ∈ old ⁻¹' U from hx) ho.1
      exact ⟨old '' V, ⟨isOpenEmbedding_old.isOpenMap _ hv,
        hk.image isOpenEmbedding_old.continuous⟩, mem_image_of_mem _ hm, image_subset_iff.mpr hs⟩
    · exact ⟨_, ⟨isOpen_shared, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hx⟩
    obtain ⟨n, hn⟩ := ho.2 E w hx
    exact ⟨_, ⟨isOpen_block E w n, isCompact_block E w n⟩, mem_block E w n, hn⟩

/-- The vertices of a fixed depth across all trees. -/
def layer (X : Type*) [TopologicalSpace X] (m : ℕ) : Set (EscapeExtension X) :=
  {z | ∃ (E : CompactEscape X) (w : List ℝ), w.length = m ∧ z = vertex E w}

theorem isDiscrete_layer (m : ℕ) : IsDiscrete (layer X m) := by
  apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
  rintro _ ⟨E, w, hw, rfl⟩
  refine ⟨_, isOpen_block E w 0, Subset.antisymm ?_
    (singleton_subset_iff.mpr ⟨mem_block E w 0, E, w, hw, rfl⟩)⟩
  rintro _ ⟨hx, D, v, hv, rfl⟩
  obtain ⟨rfl, hs⟩ : D = E ∧ v <:+ w := hx
  exact congrArg (vertex D) (hs.eq_of_length (hv.trans hw.symm))

instance [SigmaDiscreteSpace X] : SigmaDiscreteSpace (EscapeExtension X) := by
  obtain ⟨D, he, hd⟩ := SigmaDiscreteSpace.out (X := X)
  let B : ℕ ⊕ ℕ → Set (EscapeExtension X)
    | .inl n => old '' D n
    | .inr 0 => {shared}
    | .inr (n + 1) => layer X n
  obtain ⟨e, he'⟩ := (countable_univ : (univ : Set (ℕ ⊕ ℕ)).Countable).exists_eq_range
    univ_nonempty
  refine ⟨fun n ↦ B (e n), eq_univ_of_forall ?_, ?_⟩
  · suffices ∀ x, ∃ j, x ∈ B j from fun x ↦ by
      obtain ⟨j, hj⟩ := this x
      obtain ⟨n, rfl⟩ := show j ∈ range e from he' ▸ mem_univ _
      exact mem_iUnion.mpr ⟨n, hj⟩
    rintro (x | _ | ⟨E, w⟩)
    · obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm ▸ mem_univ x : x ∈ ⋃ i, D i)
      exact ⟨.inl n, mem_image_of_mem _ hn⟩
    · exact ⟨.inr 0, rfl⟩
    exact ⟨.inr (w.length + 1), E, w, rfl, rfl⟩
  suffices ∀ j, IsDiscrete (B j) from fun n ↦ this _
  rintro (n | (_ | n))
  · exact (hd n).image isOpenEmbedding_old.toIsInducing
  · exact subsingleton_singleton.isDiscrete
  exact isDiscrete_layer _

/-- Add the shared point to a dense subset of the original space. -/
theorem dense {D : Set X} (hd : Dense D) : Dense (insert shared (old '' D)) := by
  apply dense_iff_inter_open.mpr
  rintro U ho ⟨x, hx⟩
  cases x with
  | old x =>
    obtain ⟨y, hy, hm⟩ := hd.inter_open_nonempty _ ho.1 ⟨x, hx⟩
    exact ⟨_, hy, Or.inr (mem_image_of_mem _ hm)⟩
  | shared => exact ⟨_, hx, Or.inl rfl⟩
  | vertex E w =>
    obtain ⟨n, hn⟩ := ho.2 E w hx
    exact ⟨shared, hn trivial, Or.inl rfl⟩

instance [SeparableSpace X] : SeparableSpace (EscapeExtension X) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense X
  exact ⟨⟨_, (hc.image old).insert _, dense hd⟩⟩

theorem denseIsolated (h : DenseIsolatedPoints X) : DenseIsolatedPoints (EscapeExtension X) := by
  refine (dense h).mono ?_
  rintro _ (rfl | ⟨x, hx, rfl⟩)
  · exact isOpen_shared
  simpa using isOpenEmbedding_old.isOpenMap {x} hx

end EscapeExtension

end TopologyByExample
