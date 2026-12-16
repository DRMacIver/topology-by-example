/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology

/-!
# `TopologyByExample.Theorems.DiscreteCompactExtensionHeightPreservation`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionComponents
section _Consolidated_001

/-!
# Discrete tail families in a compact-open extension

The compactified sequences are a discrete family of open-and-closed components.
Consequently, arbitrary unions of selected tails are clopen. These unions define
the additional separation sets at a successor block of the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι))

/-- Different compactified components are disjoint. -/
theorem component_index_unique {i j : ι} {z : D.Model}
    (hi : z ∈ range (D.component i)) (hj : z ∈ range (D.component j)) : i = j := by
  obtain ⟨a, rfl⟩ := hi
  obtain ⟨b, he⟩ := hj
  exact (congrArg Sigma.fst (Sum.inr.inj he)).symm

/-- The compactified components form a discrete family throughout the extension. -/
theorem discrete_components : IsDiscreteFamily (fun j ↦ range (D.component j)) := by
  rintro (x | ⟨j, x⟩)
  · refine ⟨range Sum.inl, isOpen_range_inl, mem_range_self x, ?_⟩
    rintro i j ⟨y, ⟨a, rfl⟩, ⟨b, he⟩⟩ _
    simp [component] at he
  · refine ⟨range (D.component j), (D.isOpenEmbedding_component j).isOpen_range,
      mem_range_self x, ?_⟩
    rintro i k ⟨y, hyj, hyi⟩ ⟨z, hzj, hzk⟩
    exact (D.component_index_unique hyj hyi).symm.trans (D.component_index_unique hzj hzk)

/-- Choosing one tail in each sequence still gives a discrete family. -/
theorem discrete_tails (cut : ι → ℕ) : IsDiscreteFamily (fun j ↦ D.tail j (cut j)) :=
  D.discrete_components.mono fun _ ↦ image_subset_range _ _

/-- An arbitrary union of selected sequence tails is clopen. -/
theorem isClopen_biUnion_tails (cut : ι → ℕ) (S : Set ι) :
    IsClopen (⋃ j ∈ S, D.tail j (cut j)) :=
  ⟨(D.discrete_tails cut).isClosed_biUnion (fun j ↦ D.isClosed_tail j (cut j)) S,
    isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ D.isOpen_tail j (cut j)⟩

/-- A tail consists of its new point and the old points in sufficiently late pieces. -/
theorem mem_tail_iff (j : ι) (m : ℕ) (z : D.Model) :
    z ∈ D.tail j m ↔ z = D.added j ∨
      ∃ n, m ≤ n ∧ ∃ x : D.piece (j, n), z = D.old x.val := by
  constructor
  · rintro ⟨y, hy, rfl⟩
    induction y using OnePoint.rec with
    | infty => exact Or.inl rfl
    | coe y =>
      exact Or.inr ⟨y.1, (CompactSequence.coe_mem_tail _ m y).1 hy,
        y.2, (D.old_of_piece j y.1 y.2).symm⟩
  · rintro (rfl | ⟨n, hn, x, rfl⟩)
    · exact D.added_mem_tail j m
    · rw [D.old_of_piece]
      exact mem_image_of_mem _
        ((CompactSequence.coe_mem_tail (fun n ↦ D.piece (j, n)) m ⟨n, x⟩).2 hn)

/-- The old trace of a tail is exactly the union of the corresponding old pieces. -/
theorem old_mem_tail_iff (j : ι) (m : ℕ) (x : X) :
    D.old x ∈ D.tail j m ↔ ∃ n, m ≤ n ∧ x ∈ D.piece (j, n) := by
  rw [D.mem_tail_iff]
  constructor
  · rintro (h | ⟨n, hn, y, he⟩)
    · exact (D.old_ne_added x j h).elim
    · exact ⟨n, hn, D.isOpenEmbedding_old.injective he ▸ y.property⟩
  · rintro ⟨n, hn, hx⟩
    exact Or.inr ⟨n, hn, ⟨x, hx⟩, rfl⟩

end TopologyByExample.DiscreteCompactExtension.Data

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionHeight
section _Consolidated_002

/-!
# Height strips and separation sets in compact-open extensions

If the pieces converging to a new point lie at heights no greater than that
point's height, all finite-height initial strips stay open. Unions of the tails
at the lower new points give the separation set used to separate the two arms
left after removing an upper-right rectangle in the Nyikos construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι)) (hx : X → ℕ) (hj : ι → ℕ)

/-- The height function extended to old and new points. -/
def height : D.Model → ℕ := Sum.elim hx hj ∘ D.pointEquiv.symm

/-- Heights of old points are unchanged. -/
@[simp]
theorem height_old (x : X) : D.height hx hj (D.old x) = hx x := by
  change Sum.elim hx hj (D.pointEquiv.symm (D.pointEquiv (.inl x))) = _
  rw [D.pointEquiv.symm_apply_apply]
  rfl

/-- The new points have their designated heights. -/
@[simp]
theorem height_added (j : ι) : D.height hx hj (D.added j) = hj j := by
  change Sum.elim hx hj (D.pointEquiv.symm (D.pointEquiv (.inr j))) = _
  rw [D.pointEquiv.symm_apply_apply]
  rfl

/-- A tail stays at or below the height of its new point. -/
theorem height_le_of_mem_tail
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    {j : ι} {m : ℕ} {z : D.Model} (hz : z ∈ D.tail j m) :
    D.height hx hj z ≤ hj j := by
  rcases (D.mem_tail_iff j m z).1 hz with rfl | ⟨n, _, x, rfl⟩
  · rw [D.height_added]
  · rw [D.height_old]
    exact hpiece j n x.val x.property

/-- Finite-height initial strips remain open. -/
theorem isOpen_height_lt (hopen : ∀ k, IsOpen {x | hx x < k})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j) (k : ℕ) :
    IsOpen {z | D.height hx hj z < k} := by
  rw [isOpen_iff_mem_nhds]
  intro z hz
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · have hxo : IsOpen (D.old '' {y | hx y < k}) :=
      D.isOpenEmbedding_old.isOpenMap _ (hopen k)
    apply mem_of_superset (hxo.mem_nhds (mem_image_of_mem _ ?_))
    · rintro _ ⟨y, hy, rfl⟩
      simpa only [mem_ofPred_eq, D.height_old] using hy
    · simpa only [Sum.elim_inl, mem_ofPred_eq, D.height_old] using hz
  · have hjk : hj j < k := by
      simpa only [Sum.elim_inr, mem_ofPred_eq, D.height_added] using hz
    exact mem_of_superset ((D.isOpen_tail j 0).mem_nhds (D.added_mem_tail j 0))
      (fun _ h ↦ (D.height_le_of_mem_tail hx hj hpiece h).trans_lt hjk)

/-- Removing the new points at and above height `k` leaves an open set. -/
def lowerArms (k : ℕ) : Set D.Model :=
  range D.old ∪ ⋃ j ∈ {j | hj j < k}, range (D.component j)

/-- The deleted-rectangle domain is open. -/
theorem isOpen_lowerArms (k : ℕ) : IsOpen (D.lowerArms hj k) :=
  D.isOpenEmbedding_old.isOpen_range.union
    (isOpen_iUnion fun j ↦ isOpen_iUnion fun _ ↦ (D.isOpenEmbedding_component j).isOpen_range)

/-- An old point always belongs to the deleted-rectangle domain. -/
theorem old_mem_lowerArms (k : ℕ) (x : X) : D.old x ∈ D.lowerArms hj k :=
  Or.inl (mem_range_self x)

/-- A new point belongs to that domain exactly when it lies below the cut. -/
theorem added_mem_lowerArms_iff (k : ℕ) (j : ι) :
    D.added j ∈ D.lowerArms hj k ↔ hj j < k := by
  constructor
  · rintro (h | h)
    · obtain ⟨x, he⟩ := h
      exact (D.old_ne_added x j he).elim
    · obtain ⟨i, hi, hz⟩ := mem_iUnion₂.1 h
      have hij : i = j := D.component_index_unique hz (mem_range_self OnePoint.infty)
      exact hij ▸ hi
  · intro h
    exact Or.inr (mem_iUnion₂.2 ⟨j, h, mem_range_self OnePoint.infty⟩)

/-- The separation set left after removing the selected tails of the lower new points. -/
def separator (k : ℕ) : Set D.Model :=
  D.lowerArms hj k \ ⋃ j ∈ {j | hj j < k}, D.tail j k

/-- The separation set is open in the full extension. -/
theorem isOpen_separator (k : ℕ) : IsOpen (D.separator hj k) :=
  (D.isOpen_lowerArms hj k).sdiff
    (D.isClopen_biUnion_tails (fun _ ↦ k) {j | hj j < k}).isClosed

/-- The separation set contains only old points. -/
theorem separator_subset_old (k : ℕ) : D.separator hj k ⊆ range D.old := by
  intro z hz
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · exact mem_range_self x
  · exact False.elim (hz.2 (mem_iUnion₂.2 ⟨j,
      (D.added_mem_lowerArms_iff hj k j).1 hz.1, D.added_mem_tail j k⟩))

/-- Every old point above the height cut belongs to the separation set. -/
theorem old_mem_separator_of_le
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (k : ℕ) {x : X} (hkx : k ≤ hx x) : D.old x ∈ D.separator hj k := by
  refine ⟨D.old_mem_lowerArms hj k x, ?_⟩
  intro h
  obtain ⟨j, hjk, hxt⟩ := mem_iUnion₂.1 h
  have h := D.height_le_of_mem_tail hx hj hpiece hxt
  rw [D.height_old] at h
  exact (not_lt_of_ge hkx) (h.trans_lt hjk)

/-- Within a finite-height strip the separation set is the complement of the selected tails. -/
theorem separator_trace (k : ℕ) :
    {z : {z | D.height hx hj z < k} | z.val ∈ D.separator hj k} =
      ((Subtype.val : {z | D.height hx hj z < k} → D.Model) ⁻¹'
        (⋃ j ∈ {j | hj j < k}, D.tail j k))ᶜ := by
  ext z
  change (z.val ∈ D.lowerArms hj k ∧
    z.val ∉ (⋃ j ∈ {j | hj j < k}, D.tail j k)) ↔
    z.val ∉ (⋃ j ∈ {j | hj j < k}, D.tail j k)
  have hzA : z.val ∈ D.lowerArms hj k := by
    obtain ⟨w, hw⟩ := D.bijective_pointMap.surjective z.val
    rcases w with x | j
    · rw [← hw]
      exact D.old_mem_lowerArms hj k x
    · rw [← hw, Sum.elim_inr, D.added_mem_lowerArms_iff]
      simpa only [← hw, Sum.elim_inr, mem_ofPred_eq, D.height_added] using z.property
  exact and_iff_right hzA

/-- The separation set has clopen trace in every finite-height strip. -/
theorem isClopen_separator_trace (k : ℕ) :
    IsClopen {z : {z | D.height hx hj z < k} | z.val ∈ D.separator hj k} := by
  rw [D.separator_trace hx hj]
  exact ((D.isClopen_biUnion_tails (fun _ ↦ k) {j | hj j < k}).preimage
    continuous_subtypeVal).compl

end TopologyByExample.DiscreteCompactExtension.Data

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionHeightPreservation
section _Consolidated_003

/-!
# Preserving clopen traces in finite-height strips

Earlier separation sets need not stay closed in the whole extension. It suffices
to preserve their closed traces below a height cut. Only sequences whose new
points lie below that cut require eventual avoidance of the old separation set.
This is the invariant used for the Nyikos sets `W` and `G`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.DiscreteCompactExtension.Data

variable {X : Type*} [TopologicalSpace X] {ι : Type*}
variable (D : Data (X := X) (ι := ι)) (hx : X → ℕ) (hj : ι → ℕ)

/-- The complement of an old separation set remains open below the cut if all
    new points below that cut have tails avoiding it. -/
theorem isOpen_height_sdiff_old_image {F : Set X} {k : ℕ}
    (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsOpen {z | D.height hx hj z < k ∧ z ∉ D.old '' F} := by
  rw [isOpen_iff_mem_nhds]
  rintro z ⟨hz, hzF⟩
  obtain ⟨w, rfl⟩ := D.bijective_pointMap.surjective z
  rcases w with x | j
  · have hxk : hx x < k := by
      simpa only [Sum.elim_inl, D.height_old] using hz
    have hxF : x ∉ F := fun h ↦ hzF (mem_image_of_mem D.old h)
    have hV := D.isOpenEmbedding_old.isOpenMap _ hcompl
    refine mem_of_superset (hV.mem_nhds (mem_image_of_mem _ ⟨hxk, hxF⟩)) ?_
    rintro _ ⟨y, ⟨hyk, hyF⟩, rfl⟩
    exact ⟨by simpa only [D.height_old] using hyk,
      fun h ↦ hyF ((D.old_mem_image F y).1 h)⟩
  · have hjk : hj j < k := by
      simpa only [Sum.elim_inr, D.height_added] using hz
    obtain ⟨m, hm⟩ := havoid j hjk
    refine mem_of_superset ((D.isOpen_tail j m).mem_nhds (D.added_mem_tail j m)) ?_
    intro z hz
    refine ⟨(D.height_le_of_mem_tail hx hj hpiece hz).trans_lt hjk, ?_⟩
    rintro ⟨x, hxF, rfl⟩
    obtain ⟨n, hn, hxK⟩ := (D.old_mem_tail_iff j m x).1 hz
    exact disjoint_left.1 (hm n hn) hxF hxK

/-- Closed traces below a cut are preserved by eventual avoidance at the lower new points. -/
theorem isClosed_old_trace_of_eventually_disjoint {F : Set X} {k : ℕ}
    (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClosed {z : {z | D.height hx hj z < k} | z.val ∈ D.old '' F} := by
  rw [← isOpen_compl_iff]
  have h := (D.isOpen_height_sdiff_old_image hx hj hcompl hpiece havoid).preimage
    (continuous_subtypeVal : Continuous (Subtype.val : {z | D.height hx hj z < k} → D.Model))
  convert h using 1
  ext z
  simp only [mem_compl_iff, mem_ofPred_eq, mem_preimage]
  exact (and_iff_right z.property).symm

/-- Open separation sets retain clopen finite-height traces under the same condition. -/
theorem isClopen_old_trace_of_eventually_disjoint {F : Set X} {k : ℕ}
    (hFo : IsOpen F) (hcompl : IsOpen {x | hx x < k ∧ x ∉ F})
    (hpiece : ∀ j n x, x ∈ D.piece (j, n) → hx x ≤ hj j)
    (havoid : ∀ j, hj j < k → ∃ m, ∀ n, m ≤ n → Disjoint F (D.piece (j, n))) :
    IsClopen {z : {z | D.height hx hj z < k} | z.val ∈ D.old '' F} :=
  ⟨D.isClosed_old_trace_of_eventually_disjoint hx hj hcompl hpiece havoid,
    (D.isOpenEmbedding_old.isOpenMap _ hFo).preimage continuous_subtypeVal⟩

end TopologyByExample.DiscreteCompactExtension.Data

end
end _Consolidated_003
