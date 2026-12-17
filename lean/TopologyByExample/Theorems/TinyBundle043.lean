/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableClopenSeparation
public import Mathlib.Topology.Baire.Lemmas
public import TopologyByExample.Theorems.DiscreteCompactExtensionTopology
public import TopologyByExample.Theorems.SmallClasses
public import TopologyByExample.Theorems.StoneFiniteCode
public import TopologyByExample.Theorems.TinyBundle008
public import TopologyByExample.Theorems.TinyBundle037
public import TopologyByExample.Theorems.TinyBundle040
public import TopologyByExample.Theorems.TotallySeparatedInversion

/-!
# `TopologyByExample.Theorems.TinyBundle043`

Antichain bundle of 6 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableClopenEnvelopes
section _Consolidated_001

/-!
# Countable clopen envelopes and normality

A countable closed set contained in a countable clopen subspace can be separated
from any disjoint closed set in a locally compact zero-dimensional Hausdorff
space. If disjoint closed sets cannot both be uncountable, this proves normality.
A further clopen decomposition shows that deleting a countable closed set
preserves normality under the same envelope hypothesis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every countable closed set lies in a countable clopen set. -/
def HasCountableClopenEnvelopes (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ F : Set X, IsClosed F → F.Countable → ∃ Z, IsClopen Z ∧ Z.Countable ∧ F ⊆ Z

/-- Countable clopen envelopes yield clopen separation of countable closed sets. -/
theorem HasCountableClopenEnvelopes.exists_clopen_separator
    [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X]
    (h : HasCountableClopenEnvelopes X) {A B : Set X}
    (hA : IsClosed A) (hB : IsClosed B) (hc : A.Countable) (hd : Disjoint A B) :
    ∃ C, IsClopen C ∧ A ⊆ C ∧ Disjoint C B := by
  obtain ⟨Z, hZ, hcZ, hAZ⟩ := h A hA hc
  let : Countable Z := hcZ.to_subtype
  let : LocallyCompactSpace Z := hZ.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  obtain ⟨C, hC, hAC, hCB⟩ := exists_clopen_separator_of_countable_locallyCompact
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Z))))
    (hB.isOpen_compl.preimage continuous_subtypeVal)
    (fun x hx ↦ disjoint_left.1 hd hx)
  refine ⟨Subtype.val '' C, ⟨?_, ?_⟩, ?_, ?_⟩
  · exact hZ.isClosed.isClosedMap_subtypeVal C hC.isClosed
  · exact hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap C hC.isOpen
  · exact fun x hx ↦ ⟨⟨x, hAZ hx⟩, hAC hx, rfl⟩
  · apply disjoint_left.2
    rintro _ ⟨x, hx, rfl⟩ hxB
    exact hCB hx hxB

/-- If disjoint closed sets have a countable member, countable clopen envelopes
    imply normality. -/
theorem normalSpace_of_countable_clopen_envelopes
    [T2Space X] [WeaklyLocallyCompactSpace X] [ZeroDimensionalSpace X]
    (h : HasCountableClopenEnvelopes X)
    (hc : ∀ A B : Set X, IsClosed A → IsClosed B → Disjoint A B →
      A.Countable ∨ B.Countable) : NormalSpace X := by
  have sep {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
      (hAc : A.Countable) (hd : Disjoint A B) : SeparatedNhds A B := by
    obtain ⟨C, hC, hAC, hCB⟩ := h.exists_clopen_separator hA hB hAc hd
    exact ⟨C, Cᶜ, hC.isOpen, hC.compl.isOpen, hAC,
      fun _ hb hc ↦ disjoint_left.1 hCB hc hb, disjoint_compl_right⟩
  constructor
  intro A B hA hB hd
  rcases hc A B hA hB hd with hAc | hBc
  · exact sep hA hB hAc hd
  · exact (sep hB hA hBc hd.symm).symm

/-- Normality is preserved by a decomposition into two clopen subspaces. -/
theorem normalSpace_of_isClopen {Z : Set X} (hZ : IsClopen Z)
    [NormalSpace Z] [NormalSpace (Zᶜ : Set X)] : NormalSpace X := by
  constructor
  intro A B hA hB hd
  obtain ⟨U, V, hU, hV, hAU, hBV, hUV⟩ := normal_separation
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Z))))
    (hB.preimage continuous_subtypeVal) (hd.preimage Subtype.val)
  obtain ⟨U', V', hU', hV', hAU', hBV', hUV'⟩ := normal_separation
    (hA.preimage (continuous_subtypeVal (p := (· ∈ Zᶜ))))
    (hB.preimage continuous_subtypeVal) (hd.preimage Subtype.val)
  refine ⟨Subtype.val '' U ∪ Subtype.val '' U', Subtype.val '' V ∪ Subtype.val '' V',
    (hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U hU).union
      (hZ.compl.isOpen.isOpenEmbedding_subtypeVal.isOpenMap U' hU'),
    (hZ.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V hV).union
      (hZ.compl.isOpen.isOpenEmbedding_subtypeVal.isOpenMap V' hV'), ?_, ?_, ?_⟩
  · intro x hx
    by_cases hxZ : x ∈ Z
    · exact Or.inl ⟨⟨x, hxZ⟩, hAU hx, rfl⟩
    · exact Or.inr ⟨⟨x, hxZ⟩, hAU' hx, rfl⟩
  · intro x hx
    by_cases hxZ : x ∈ Z
    · exact Or.inl ⟨⟨x, hxZ⟩, hBV hx, rfl⟩
    · exact Or.inr ⟨⟨x, hxZ⟩, hBV' hx, rfl⟩
  · apply disjoint_left.2
    intro x hx hy
    rcases hx with ⟨u, hu, rfl⟩ | ⟨u, hu, rfl⟩ <;>
      rcases hy with ⟨v, hv, he⟩ | ⟨v, hv, he⟩
    · exact disjoint_left.1 hUV hu (Subtype.ext he ▸ hv)
    · exact v.property (he.symm ▸ u.property)
    · exact u.property (he ▸ v.property)
    · exact disjoint_left.1 hUV' hu (Subtype.ext he ▸ hv)

/-- A co-countable open subspace remains normal when countable closed sets have
    countable clopen envelopes. -/
theorem normalSpace_of_open_countable_compl
    [T2Space X] [WeaklyLocallyCompactSpace X] [NormalSpace X]
    (h : HasCountableClopenEnvelopes X) {U : Set X}
    (hU : IsOpen U) (hc : Uᶜ.Countable) : NormalSpace U := by
  obtain ⟨Z, hZ, hcZ, hUZ⟩ := h Uᶜ hU.isClosed_compl hc
  let V : Set U := Subtype.val ⁻¹' Z
  have hV : IsClopen V := hZ.preimage continuous_subtypeVal
  let : Countable Z := hcZ.to_subtype
  let : Countable V := by
    have hf : Function.Injective (fun x : V ↦ (⟨x.val.val, x.property⟩ : Z)) := by
      intro x y he
      exact Subtype.ext (Subtype.ext (congrArg (fun z : Z ↦ z.val) he))
    exact hf.countable
  let : LocallyCompactSpace U := hU.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : LocallyCompactSpace V := hV.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : SigmaCompactSpace V := sigmaCompactSpace_of_countable
  let : NormalSpace V := inferInstance
  let f : (Vᶜ : Set U) → X := fun x ↦ x.val.val
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal
  have hr : Set.range f = Zᶜ := by
    ext x
    constructor
    · rintro ⟨y, rfl⟩
      exact y.property
    · intro hx
      have hxU : x ∈ U := by by_contra hn; exact hx (hUZ hn)
      exact ⟨⟨⟨x, hxU⟩, hx⟩, rfl⟩
  let : NormalSpace (Vᶜ : Set U) := (show IsClosedEmbedding f from
    ⟨hf, by rw [hr]; exact hZ.compl.isClosed⟩).normalSpace
  exact normalSpace_of_isClopen hV

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiscreteCompactExtensionHeightPreservation
section _Consolidated_002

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

end _Consolidated_002

-- Source: TopologyByExample.Theorems.SparseTwin067
section _Consolidated_003

/-!
# `TopologyByExample.Theorems.SparseTwin067`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.HereditaryUnicoherence
section _Consolidated_001

/-!
# Restricting inverse systems and hereditary unicoherence

Compatible coordinate subsets give a genuine restricted inverse system.
Its inclusion identifies the limit with the coordinate conditions. In
particular, intersections of compact subsets are represented using the
intersections of all their coordinate images.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set

namespace TopologyByExample

/-- Intersections of compact connected subsets are connected. -/
def HereditarilyUnicoherentSpace (X : Type*) [TopologicalSpace X] : Prop :=
  ∀ A B : Set X, IsCompact A → IsPreconnected A → IsCompact B → IsPreconnected B →
    IsPreconnected (A ∩ B)

namespace SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))
variable (S : ∀ n, Set (X n)) (hS : ∀ n, MapsTo (f n) (S (n + 1)) (S n))

/-- Restrict the bonding maps to compatible coordinate subsets. -/
def restrictBonding (n : ℕ) : C(S (n + 1), S n) where
  toFun x := ⟨f n x, hS n x.property⟩
  continuous_toFun := ((f n).continuous.comp continuous_subtypeVal).subtype_mk _

/-- Include the restricted inverse limit into the original one. -/
def restrictInclusion : C(Limit (X := fun n ↦ S n) (restrictBonding f S hS), Limit f) where
  toFun x := ⟨fun n ↦ (x.val n).val, fun n ↦ congrArg Subtype.val (x.property n)⟩
  continuous_toFun := (continuous_pi fun n ↦ continuous_subtypeVal.comp
    ((projection (X := fun n ↦ S n) (restrictBonding f S hS) n).continuous)).subtype_mk _

/-- The inclusion of a restricted system is injective. -/
theorem injective_restrictInclusion : Function.Injective (restrictInclusion f S hS) := by
  intro x y he
  apply Subtype.ext
  funext n
  exact Subtype.ext (congrArg (fun z : Limit f ↦ z.val n) he)

/-- A point is in the restricted limit exactly when all its coordinates are in the restrictions. -/
theorem range_restrictInclusion :
    range (restrictInclusion f S hS) = {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩ n
    exact (y.val n).property
  · intro hx
    refine ⟨⟨fun n ↦ ⟨x.val n, hx n⟩, fun n ↦ ?_⟩, rfl⟩
    exact Subtype.ext (x.property n)

include hS in
/-- Compact connected coordinate restrictions give a connected restricted part of the limit. -/
theorem isPreconnected_coordinate_conditions [∀ n, T2Space (X n)]
    (hc : ∀ n, IsCompact (S n)) (hconn : ∀ n, IsPreconnected (S n)) :
    IsPreconnected {x : Limit f | ∀ n, projection f n x ∈ S n} := by
  classical
  by_cases hempty : ∃ n, S n = ∅
  · obtain ⟨n, hn⟩ := hempty
    have he : {x : Limit f | ∀ n, projection f n x ∈ S n} = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      simpa only [hn, mem_empty_iff_false] using hx n
    rw [he]
    exact isPreconnected_empty
  · have hne : ∀ n, (S n).Nonempty := by
      intro n
      exact Set.ne_empty_iff_nonempty.mp (fun hn ↦ hempty ⟨n, hn⟩)
    let : ∀ n, CompactSpace (S n) := fun n ↦ isCompact_iff_compactSpace.mp (hc n)
    let : ∀ n, ConnectedSpace (S n) := fun n ↦
      isConnected_iff_connectedSpace.mp ⟨hne n, hconn n⟩
    rw [← range_restrictInclusion f S hS]
    exact isPreconnected_range (restrictInclusion f S hS).continuous

variable [∀ n, T2Space (X n)]

/-- Intersections of compact subsets are determined by intersections of their coordinate images. -/
theorem inter_eq_coordinate_conditions {A B : Set (Limit f)} (hA : IsCompact A)
    (hB : IsCompact B) :
    A ∩ B = {x : Limit f | ∀ n, projection f n x ∈ projection f n '' A ∩ projection f n '' B} := by
  ext x
  simp only [mem_inter_iff, mem_ofPred_eq, mem_compact_iff_projections f hA x,
    mem_compact_iff_projections f hB x, forall_and]

omit [∀ n, T2Space (X n)] in
/-- Intersections of coordinate images are compatible with the bonding maps. -/
theorem mapsTo_inter_projection_images (A B : Set (Limit f)) (n : ℕ) :
    MapsTo (f n) (projection f (n + 1) '' A ∩ projection f (n + 1) '' B)
      (projection f n '' A ∩ projection f n '' B) := by
  rintro z ⟨⟨a, ha, rfl⟩, b, hb, he⟩
  exact ⟨⟨a, ha, (bonding_projection f n a).symm⟩,
    ⟨b, hb, (bonding_projection f n b).symm.trans (congrArg (f n) he)⟩⟩

/-- Hereditary unicoherence is preserved by inverse limits, without onto bonding maps. -/
theorem hereditarilyUnicoherentSpace
    (hX : ∀ n, HereditarilyUnicoherentSpace (X n)) : HereditarilyUnicoherentSpace (Limit f) := by
  intro A B hAc hA hBc hB
  rw [inter_eq_coordinate_conditions f hAc hBc]
  apply isPreconnected_coordinate_conditions f
    (fun n ↦ projection f n '' A ∩ projection f n '' B)
    (mapsTo_inter_projection_images f A B)
  · intro n
    exact (hAc.image (projection f n).continuous).inter
      (hBc.image (projection f n).continuous)
  · intro n
    exact hX n _ _ (hAc.image (projection f n).continuous)
      (hA.image _ (projection f n).continuous.continuousOn)
      (hBc.image (projection f n).continuous)
      (hB.image _ (projection f n).continuous.continuousOn)

end SequentialInverseLimit
end TopologyByExample

end
end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.SplitInverseSequences
section _Consolidated_002

/-!
# Retained stages in split inverse sequences

Continuous right inverses retain every stage in the actual inverse limit.
Projection images preserve nondegeneracy at later stages.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.SequentialInverseLimit

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n)) (s : ∀ n, C(X n, X (n + 1)))

/-- Compose retained inclusions forward through a finite part of the system. -/
def forward (m n : ℕ) (hmn : m ≤ n) : C(X m, X n) :=
  Nat.leRecOn hmn (fun {k} g ↦ (s k).comp g) (ContinuousMap.id (X m))

/-- Forward inclusion into the same stage is the identity. -/
theorem forward_self (n : ℕ) : forward s n n le_rfl = ContinuousMap.id (X n) :=
  Nat.leRecOn_self _

/-- A forward inclusion to the next stage composes the last retained inclusion. -/
theorem forward_succ (m n : ℕ) (hmn : m ≤ n) :
    forward s m (n + 1) (Nat.le_succ_of_le hmn) = (s n).comp (forward s m n hmn) :=
  Nat.leRecOn_succ hmn _

variable [∀ n, Nonempty (X n)]

/-- The prescribed forward tail, before its earlier coordinates are filled backwards. -/
def forwardTail (m : ℕ) : C(X m, ∀ n, X n) where
  toFun x n := if h : m ≤ n then forward s m n h x else Classical.choice inferInstance
  continuous_toFun := continuous_pi fun n ↦ by
    by_cases h : m ≤ n
    · simpa only [dite_eq_left h] using (forward s m n h).continuous
    · simp only [dite_eq_right h]
      exact continuous_const

variable (hfs : ∀ n x, f n (s n x) = x)

include hfs in
/-- Fill the earlier coordinates to obtain a genuine compatible point. -/
theorem fill_forwardTail_mem (m : ℕ) (x : X m) : fill f m (forwardTail s m x) ∈ carrier f := by
  intro n
  by_cases hn : n < m
  · exact fill_mem_prefix f m _ n hn
  · have hmn : m ≤ n := by omega
    rw [fill_eq_above f m _ (n + 1) (by omega), fill_eq_above f m _ n hmn]
    change f n (if h : m ≤ n + 1 then forward s m (n + 1) h x else _) =
      (if h : m ≤ n then forward s m n h x else _)
    rw [dite_eq_left (Nat.le_succ_of_le hmn), dite_eq_left hmn, forward_succ s m n hmn]
    exact hfs n _

/-- The actual continuous retained-stage embedding into the inverse limit. -/
def retainedStage (m : ℕ) : C(X m, Limit f) :=
  ⟨fun x ↦ ⟨fill f m (forwardTail s m x), fill_forwardTail_mem f s hfs m x⟩,
    ((continuous_fill f m).comp (forwardTail s m).continuous).subtype_mk _⟩

/-- Later coordinates of the retained stage are the prescribed forward inclusions. -/
theorem projection_retainedStage (m n : ℕ) (hmn : m ≤ n) (x : X m) :
    projection f n (retainedStage f s hfs m x) = forward s m n hmn x := by
  change fill f m (forwardTail s m x) n = _
  rw [fill_eq_above f m _ n hmn]
  exact dite_eq_left hmn

/-- Projection back to a retained stage is exactly the identity. -/
theorem projection_retainedStage_self (m : ℕ) (x : X m) :
    projection f m (retainedStage f s hfs m x) = x := by
  rw [projection_retainedStage f s hfs m m le_rfl, forward_self]
  rfl

/-- Every retained-stage map is injective. -/
theorem injective_retainedStage (m : ℕ) : Function.Injective (retainedStage f s hfs m) := by
  intro x y he
  have h := congrArg (projection f m) he
  simpa only [projection_retainedStage_self] using h

/-- Retaining a point after one inclusion gives the same point of the inverse limit. -/
theorem retainedStage_inclusion (m : ℕ) (x : X m) :
    retainedStage f s hfs (m + 1) (s m x) = retainedStage f s hfs m x := by
  have hforward (n : ℕ) (hmn : m + 1 ≤ n) :
      forward s (m + 1) n hmn (s m x) = forward s m n (by omega) x := by
    induction n, hmn using Nat.le_induction with
    | base =>
      rw [forward_self, forward_succ s m m le_rfl, forward_self]
      rfl
    | succ n hn ih =>
      rw [forward_succ s (m + 1) n hn, forward_succ s m n (by omega)]
      exact congrArg (s n) ih
  have hlater (n : ℕ) (hmn : m + 1 ≤ n) :
      projection f n (retainedStage f s hfs (m + 1) (s m x)) =
        projection f n (retainedStage f s hfs m x) := by
    rw [projection_retainedStage f s hfs (m + 1) n hmn,
      projection_retainedStage f s hfs m n (by omega)]
    exact hforward n hmn
  apply Subtype.ext
  funext n
  rcases le_total n (m + 1) with hn | hn
  · exact projection_eq_of_le f hn (hlater (m + 1) le_rfl)
  · exact hlater n hn

variable {X : ℕ → Type*} [∀ n, TopologicalSpace (X n)]
variable (f : ∀ n, C(X (n + 1), X n))

/-- A nondegenerate coordinate image stays nondegenerate in all later coordinates. -/
theorem not_subsingleton_projection_image_of_le {C : Set (Limit f)} {n m : ℕ}
    (hnm : n ≤ m) (hC : ¬(projection f n '' C).Subsingleton) :
    ¬(projection f m '' C).Subsingleton := by
  intro hm
  apply hC
  rintro x ⟨u, hu, rfl⟩ y ⟨v, hv, rfl⟩
  exact projection_eq_of_le f hnm (hm (mem_image_of_mem _ hu) (mem_image_of_mem _ hv))

/-- Applying one bond to a coordinate image gives exactly the preceding image. -/
theorem bonding_projection_image (C : Set (Limit f)) (n : ℕ) :
    f n '' (projection f (n + 1) '' C) = projection f n '' C := by
  rw [image_image]
  congr 1
  funext z
  exact bonding_projection f n z

/-- Every nondegenerate subset has a nondegenerate coordinate image. -/
theorem exists_not_subsingleton_projection_image {C : Set (Limit f)} (hC : ¬C.Subsingleton) :
    ∃ n, ¬(projection f n '' C).Subsingleton := by
  by_contra h
  push Not at h
  apply hC
  intro x hx y hy
  apply Subtype.ext
  funext n
  exact h n (mem_image_of_mem _ hx) (mem_image_of_mem _ hy)

end TopologyByExample.SequentialInverseLimit

end
end
end _Consolidated_002

end _Consolidated_003

-- Source: TopologyByExample.Theorems.IndecomposableContinua
section _Consolidated_004

/-!
# Proper subcontinua of indecomposable continua

Closed covers with connected intersection yield the complement criterion.
Consequently proper subcontinua of an indecomposable continuum are nowhere
dense, and a nondegenerate indecomposable continuum is not locally connected.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A Hausdorff continuous image of a compact locally connected space is locally connected. -/
theorem locallyConnectedSpace_of_compact_surjective
    {D : Type*} [TopologicalSpace D] [CompactSpace D] [LocallyConnectedSpace D] [T2Space X]
    {f : D → X} (hf : Continuous f) (hs : Function.Surjective f) : LocallyConnectedSpace X :=
  (Topology.IsQuotientMap.of_surjective_continuous hs hf).isCoinducing.locallyConnectedSpace

/-- A two-set closed cover of a connected space with connected intersection has connected pieces. -/
theorem isPreconnected_left_of_closed_cover [PreconnectedSpace X] {M N : Set X}
    (hM : IsClosed M) (hN : IsClosed N) (hcover : M ∪ N = univ)
    (hMN : IsPreconnected (M ∩ N)) : IsPreconnected M := by
  apply (isPreconnected_iff_subset_of_fully_disjoint_closed hM).mpr
  intro A B hA hB hcov hdis
  have hinter := (isPreconnected_iff_subset_of_fully_disjoint_closed (hM.inter hN)).mp
    hMN A B hA hB (inter_subset_left.trans hcov) hdis
  suffices aux : ∀ A B : Set X, IsClosed A → IsClosed B → M ⊆ A ∪ B →
      Disjoint A B → M ∩ N ⊆ A → M ⊆ A ∨ M ⊆ B by
    rcases hinter with h | h
    · exact aux A B hA hB hcov hdis h
    · exact (aux B A hB hA (by simpa only [union_comm] using hcov) hdis.symm h).symm
  intro A B hA hB hcov hdis hsub
  have hcover' : (univ : Set X) ⊆ (M ∩ B) ∪ (N ∪ A) := by
    intro x _
    have hx : x ∈ M ∪ N := hcover ▸ mem_univ x
    rcases hx with hx | hx
    · rcases hcov hx with ha | hb
      · exact Or.inr (Or.inr ha)
      · exact Or.inl ⟨hx, hb⟩
    · exact Or.inr (Or.inl hx)
  have hdis' : Disjoint (M ∩ B) (N ∪ A) := by
    rw [Set.disjoint_left]
    rintro x ⟨hxM, hxB⟩ (hxN | hxA)
    · exact hdis.notMem_of_mem_left (hsub ⟨hxM, hxN⟩) hxB
    · exact hdis.notMem_of_mem_left hxA hxB
  rcases (isPreconnected_iff_subset_of_fully_disjoint_closed isClosed_univ).mp
      isPreconnected_univ _ _ (hM.inter hB) (hN.union hA) hcover' hdis' with h | h
  · exact Or.inr fun x _ ↦ (h (mem_univ x)).2
  · left
    intro x hx
    rcases h (mem_univ x) with hxN | hxA
    · exact hsub ⟨hx, hxN⟩
    · exact hxA

namespace IndecomposableSpace

variable [CompactSpace X] [PreconnectedSpace X]

/-- The complement of a closed connected subset of an indecomposable continuum is connected. -/
theorem isPreconnected_compl (h : IndecomposableSpace X) {C : Set X}
    (hCc : IsClosed C) (hC : IsPreconnected C) : IsPreconnected Cᶜ := by
  apply isPreconnected_iff_subset_of_disjoint.mpr
  intro U V hU hV hcover hdis
  let M := C ∪ Uᶜ
  let N := C ∪ Vᶜ
  have hMc : IsClosed M := hCc.union hU.isClosed_compl
  have hNc : IsClosed N := hCc.union hV.isClosed_compl
  have hcov : M ∪ N = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ C
    · exact Or.inl (Or.inl hx)
    by_cases hxU : x ∈ U
    · refine Or.inr (Or.inr ?_)
      intro hxV
      have hbad : x ∈ Cᶜ ∩ (U ∩ V) := ⟨hx, hxU, hxV⟩
      simp only [hdis, mem_empty_iff_false] at hbad
    · exact Or.inl (Or.inr hxU)
  have hinter : M ∩ N = C := by
    ext x
    constructor
    · intro hx
      by_contra hxC
      exact (hcover hxC).elim (hx.1.resolve_left hxC) (hx.2.resolve_left hxC)
    · intro hx
      exact ⟨Or.inl hx, Or.inl hx⟩
  have hMN : IsPreconnected (M ∩ N) := hinter ▸ hC
  have hM := isPreconnected_left_of_closed_cover hMc hNc hcov hMN
  have hN := isPreconnected_left_of_closed_cover hNc hMc
    (by simpa only [union_comm] using hcov) (by simpa only [inter_comm] using hMN)
  rcases h M N hMc.isCompact hM hNc.isCompact hN hcov with hfull | hfull
  · right
    intro x hx
    have hxM : x ∈ M := hfull ▸ mem_univ x
    exact (hcover hx).resolve_left (hxM.resolve_left hx)
  · left
    intro x hx
    have hxN : x ∈ N := hfull ▸ mem_univ x
    exact (hcover hx).resolve_right (hxN.resolve_left hx)

variable [T2Space X]

/-- Every proper subcontinuum of an indecomposable continuum has empty interior. -/
theorem interior_eq_empty (h : IndecomposableSpace X) {C : Set X} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hproper : C ≠ univ) : interior C = ∅ := by
  have hcompl := (h.isPreconnected_compl hCc.isClosed hC).closure
  have hcover : C ∪ closure Cᶜ = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ C
    · exact Or.inl hx
    · exact Or.inr (subset_closure hx)
  have hcfull := (h C (closure Cᶜ) hCc hC isClosed_closure.isCompact hcompl hcover).resolve_left
    hproper
  apply eq_empty_iff_forall_notMem.mpr
  intro x hx
  have hc : x ∈ closure Cᶜ := hcfull ▸ mem_univ x
  rw [closure_compl] at hc
  exact hc hx

/-- Proper subcontinua of an indecomposable continuum are nowhere dense. -/
theorem isNowhereDense (h : IndecomposableSpace X) {C : Set X} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hproper : C ≠ univ) : IsNowhereDense C := by
  rw [IsNowhereDense, hCc.isClosed.closure_eq]
  exact h.interior_eq_empty hCc hC hproper

/-- A nondegenerate indecomposable continuum is not locally connected. -/
theorem not_locallyConnectedSpace [Nontrivial X] (h : IndecomposableSpace X) :
    ¬LocallyConnectedSpace X := by
  intro hloc
  obtain ⟨x, y, hxy⟩ := exists_pair_ne X
  obtain ⟨U, hUx, hUc, hUy⟩ := exists_mem_nhds_isClosed_subset
    (isClosed_singleton.isOpen_compl.mem_nhds (show x ∈ ({y} : Set X)ᶜ from hxy))
  obtain ⟨V, hVU, hVo, hxV, hVc⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp hloc x U hUx
  have hyC : y ∉ closure V := fun hy ↦ hUy (closure_minimal hVU hUc hy) rfl
  have hi := h.interior_eq_empty isClosed_closure.isCompact hVc.isPreconnected.closure
    (show closure V ≠ univ from fun he ↦ hyC (he ▸ mem_univ y))
  have hx := hVo.subset_interior_closure hxV
  simp only [hi, mem_empty_iff_false] at hx

/-- A compact locally connected domain cannot map onto a nondegenerate indecomposable continuum. -/
theorem not_surjective_of_locallyConnected [Nontrivial X] (h : IndecomposableSpace X)
    {D : Type*} [TopologicalSpace D] [CompactSpace D] [LocallyConnectedSpace D]
    {f : D → X} (hf : Continuous f) : ¬Function.Surjective f := by
  intro hs
  let : LocallyConnectedSpace X := locallyConnectedSpace_of_compact_surjective hf hs
  exact h.not_locallyConnectedSpace inferInstance

end IndecomposableSpace
end TopologyByExample
end

end _Consolidated_004

-- Source: TopologyByExample.Theorems.StonePower
section _Consolidated_005

/-!
# `TopologyByExample.Theorems.StonePower`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.StoneCodeLimits
section _Consolidated_001

/-!
# Coherent limits of finite coordinate codes

The assigned values of an increasing sequence of finite codes agree wherever
both are defined. A finite set of coordinates meets their union in an initial
support of the sequence. These facts permit the two distinguished default
values in Stone's separation argument to be compared inside finite cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- Functions for which only one distinguished value may have a repeated fibre. -/
def exceptional (k : ℕ) : Set (ι → ℕ) :=
  {x | ∀ i j, x i = x j → x i ≠ k → i = j}

/-- A finite injective code with constant default lies in its exceptional-fibre set. -/
theorem Code.point_mem_exceptional (p : Code ι) (k : ℕ) : p.point k ∈ exceptional k := by
  intro i j hij hik
  have hi : i ∈ p.support := by
    by_contra hn
    exact hik (p.point_of_notMem k hn)
  have hj : j ∈ p.support := by
    by_contra hn
    exact hik (hij.trans (p.point_of_notMem k hn))
  rw [p.point_of_mem k hi, p.point_of_mem k hj] at hij
  exact p.injective hi hj hij

namespace Code

/-- Use the coherent assigned value when present, and a default elsewhere. -/
def limit (c : ℕ → Code ι) (k : ℕ) : ι → ℕ := by
  classical
  exact fun i ↦ if h : ∃ n, i ∈ (c n).support then (c h.choose).value i else k

/-- The limit agrees with every earlier assignment. -/
theorem limit_of_mem (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ)
    {n : ℕ} {i : ι} (hi : i ∈ (c n).support) : limit c k i = (c n).value i := by
  classical
  have hex : ∃ m, i ∈ (c m).support := ⟨n, hi⟩
  simp only [limit, dite_eq_left hex]
  have h₁ := hc (le_max_left n hex.choose)
  have h₂ := hc (le_max_right n hex.choose)
  exact (h₂.2 i hex.choose_spec).symm.trans (h₁.2 i hi)

/-- The limit takes its default at unassigned coordinates. -/
theorem limit_of_notMem (c : ℕ → Code ι) (k : ℕ) {i : ι}
    (hi : ¬∃ n, i ∈ (c n).support) : limit c k i = k := by
  simp [limit, hi]

/-- The limit retains injectivity away from its distinguished default value. -/
theorem limit_mem_exceptional (c : ℕ → Code ι) (hc : Monotone c) (k : ℕ) :
    limit c k ∈ exceptional k := by
  intro i j hij hik
  have hi : ∃ n, i ∈ (c n).support := by
    by_contra hn
    exact hik (limit_of_notMem c k hn)
  have hj : ∃ n, j ∈ (c n).support := by
    by_contra hn
    exact hik (hij.trans (limit_of_notMem c k hn))
  obtain ⟨n, hn⟩ := hi
  obtain ⟨m, hm⟩ := hj
  have hi' := (hc (le_max_left n m)).1 hn
  have hj' := (hc (le_max_right n m)).1 hm
  rw [limit_of_mem c hc k hi', limit_of_mem c hc k hj'] at hij
  exact (c (max n m)).injective hi' hj' hij

/-- A finite set meets the union of increasing supports already in one support. -/
theorem exists_support_bound (c : ℕ → Code ι) (hc : Monotone c) (G : Finset ι) :
    ∃ n, ∀ i ∈ G, (∃ m, i ∈ (c m).support) → i ∈ (c n).support := by
  classical
  let N (i : ι) := if h : ∃ m, i ∈ (c m).support then h.choose else 0
  refine ⟨G.sup N, ?_⟩
  intro i hi hex
  have hmem : i ∈ (c (N i)).support := by
    simpa only [N, dite_eq_left hex] using hex.choose_spec
  exact (hc (Finset.le_sup (f := N) hi)).1 hmem

end Code
end TopologyByExample.StoneProduct

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.StonePower
section _Consolidated_002

/-!
# Stone's nonnormality theorem for arbitrary uncountable powers

The functions with repeated fibres allowed only at zero and those with repeated
fibres allowed only at one are disjoint closed sets. A recursive finite-code
construction shows that any open neighbourhoods of these sets intersect.
No lower bound beyond uncountability is imposed on the index set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.StoneProduct

variable {ι : Type*}

/-- The repeated-fibre restriction defines a closed set. -/
theorem isClosed_exceptional (k : ℕ) : IsClosed (exceptional (ι := ι) k) := by
  classical
  apply isOpen_compl_iff.1
  apply isOpen_iff_mem_nhds.2
  intro x hx
  change ¬∀ i j, x i = x j → x i ≠ k → i = j at hx
  push Not at hx
  obtain ⟨i, j, hij, hik, hne⟩ := hx
  apply Filter.mem_of_superset
    ((DiscreteNaturalsPower.isOpen_cylinder x {i, j}).mem_nhds
      (DiscreteNaturalsPower.mem_cylinder x {i, j}))
  intro y hy hyA
  rw [DiscreteNaturalsPower.mem_cylinder_iff] at hy
  have hiy := hy i (by simp)
  have hjy := hy j (by simp)
  exact hne (hyA i j (hiy.trans (hij.trans hjy.symm)) (hiy ▸ hik))

/-- On an uncountable index set the two exceptional-fibre sets are disjoint. -/
theorem disjoint_exceptional (hι : ¬Countable ι) :
    Disjoint (exceptional (ι := ι) 0) (exceptional 1) := by
  apply disjoint_left.2
  intro x hx hy
  have hinj : Function.Injective x := by
    intro i j hij
    by_cases hi : x i = 0
    · exact hy i j hij (by omega)
    · exact hx i j hij hi
  exact hι (Function.Injective.countable hinj)

/-- Every two open neighbourhoods of the exceptional-fibre sets intersect. -/
theorem exceptional_neighbourhoods_intersect {U V : Set (ι → ℕ)}
    (hU : IsOpen U) (hV : IsOpen V) (hAU : exceptional 0 ⊆ U)
    (hAV : exceptional 1 ⊆ V) : (U ∩ V).Nonempty := by
  classical
  have hex (p : Code ι) := DiscreteNaturalsPower.exists_cylinder hU
    (hAU (p.point_mem_exceptional 0))
  choose F hF using hex
  let next (p : Code ι) := (p.exists_extension (F p)).choose
  have hnext (p : Code ι) : p ≤ next p ∧ F p ⊆ (next p).support :=
    (p.exists_extension (F p)).choose_spec
  let c : ℕ → Code ι := Nat.rec Code.empty (fun _ p ↦ next p)
  have hc : Monotone c := monotone_nat_of_le_succ fun n ↦ (hnext (c n)).1
  have hFc (n : ℕ) : F (c n) ⊆ (c (n + 1)).support := (hnext (c n)).2
  let y := Code.limit c 1
  have hyV : y ∈ V := hAV (Code.limit_mem_exceptional c hc 1)
  obtain ⟨G, hG⟩ := DiscreteNaturalsPower.exists_cylinder hV hyV
  obtain ⟨n, hn⟩ := Code.exists_support_bound c hc G
  let z : ι → ℕ := fun i ↦ if i ∈ F (c n) then (c n).point 0 i else y i
  refine ⟨z, hF (c n) ?_, hG ?_⟩
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    simp only [z, ite_eq_left hi]
  · rw [DiscreteNaturalsPower.mem_cylinder_iff]
    intro i hi
    by_cases hiF : i ∈ F (c n)
    · have hic : i ∈ (c n).support := hn i hi ⟨n + 1, hFc n hiF⟩
      simp only [z, ite_eq_left hiF, Code.point_of_mem _ _ hic]
      exact (Code.limit_of_mem c hc 1 hic).symm
    · simp only [z, ite_eq_right hiF]

/-- **Stone's theorem:** every uncountable power of the discrete naturals is nonnormal. -/
theorem not_normalSpace (hι : ¬Countable ι) : ¬NormalSpace (ι → ℕ) := by
  intro h
  let := h
  obtain ⟨U, V, hU, hV, hAU, hAV, hUV⟩ := normal_separation
    (isClosed_exceptional (ι := ι) 0) (isClosed_exceptional 1) (disjoint_exceptional hι)
  obtain ⟨x, hxU, hxV⟩ := exceptional_neighbourhoods_intersect hU hV hAU hAV
  exact disjoint_left.1 hUV hxU hxV

end TopologyByExample.StoneProduct

end
end _Consolidated_002

end _Consolidated_005

-- Source: TopologyByExample.Theorems.AnticompactHomeoGroups
section _Consolidated_006

/-!
# Homeomorphism groups of anticompact spaces

Two general facts about homeomorphism groups.

* `TopologyByExample.HomeoGroups.exists_homeomorph_swap`: if `U` and `W` are disjoint clopen
  sets and `f`, `g` are mutually inverse continuous maps between them, then the map equal to `f`
  on `U`, to `g` on `W` and to the identity elsewhere is a homeomorphism of the whole space.
* `TopologyByExample.HomeoGroups.not_compactOpenHomeoGroup_of_anticompact_accPt_orbit`: in a
  `T₁`, totally separated space in which every compact set is finite, if some point is an
  accumulation point of its own orbit under the homeomorphism group, then the homeomorphism
  group is not a topological group in the compact-open topology. Compact test sets are finite,
  and transporting by homeomorphisms shows that every neighbourhood of every orbit point meets
  the orbit in infinitely many points, so the orbit escapes every compact test set.

Short standard arguments; not claimed as new.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.HomeoGroups

variable {X : Type*} [TopologicalSpace X]

/-- The map equal to `f` on `U`, to `g` on `W`, and to the identity elsewhere. -/
noncomputable def swapPiecewise (U W : Set X) (f g : X → X) : X → X := by
  classical
  exact fun z ↦ if z ∈ U then f z else if z ∈ W then g z else z

/-- Mutually inverse continuous maps between two disjoint clopen sets extend, by the identity
elsewhere, to a homeomorphism of the whole space that agrees with `f` on `U`. -/
theorem exists_homeomorph_swap {U W : Set X} (hU : IsClopen U) (hW : IsClopen W)
    (hUW : Disjoint U W) {f g : X → X} (hf : ContinuousOn f U) (hg : ContinuousOn g W)
    (hfU : MapsTo f U W) (hgW : MapsTo g W U) (hgf : ∀ z ∈ U, g (f z) = z)
    (hfg : ∀ z ∈ W, f (g z) = z) : ∃ σ : X ≃ₜ X, ∀ z ∈ U, σ z = f z := by
  classical
  let s : X → X := swapPiecewise U W f g
  have hsU : ∀ z ∈ U, s z = f z := fun z hz ↦ by simp [s, swapPiecewise, hz]
  have hsW : ∀ z ∈ W, s z = g z := fun z hz ↦ by
    simp [s, swapPiecewise, hz, disjoint_right.mp hUW hz]
  have hsO : ∀ z, z ∉ U → z ∉ W → s z = z := fun z hzU hzW ↦ by
    simp [s, swapPiecewise, hzU, hzW]
  have hinv : ∀ z, s (s z) = z := by
    intro z
    by_cases hzU : z ∈ U
    · rw [hsU z hzU, hsW _ (hfU hzU), hgf z hzU]
    · by_cases hzW : z ∈ W
      · rw [hsW z hzW, hsU _ (hgW hzW), hfg z hzW]
      · rw [hsO z hzU hzW, hsO z hzU hzW]
  have hcont : Continuous s := by
    refine continuous_iff_continuousAt.mpr fun z ↦ ?_
    by_cases hzU : z ∈ U
    · have hn : U ∈ 𝓝 z := hU.isOpen.mem_nhds hzU
      exact ((hf.continuousAt hn).congr
        (mem_of_superset hn fun w hw ↦ (hsU w hw).symm))
    · by_cases hzW : z ∈ W
      · have hn : W ∈ 𝓝 z := hW.isOpen.mem_nhds hzW
        exact ((hg.continuousAt hn).congr
          (mem_of_superset hn fun w hw ↦ (hsW w hw).symm))
      · have hn : (U ∪ W)ᶜ ∈ 𝓝 z :=
          (hU.isClosed.union hW.isClosed).isOpen_compl.mem_nhds (by simp [hzU, hzW])
        refine (continuous_id.continuousAt).congr (mem_of_superset hn fun w hw ↦ ?_)
        simp only [compl_union, mem_inter_iff, mem_compl_iff] at hw
        exact (hsO w hw.1 hw.2).symm
  let σ : X ≃ₜ X :=
    { toFun := s
      invFun := s
      left_inv := hinv
      right_inv := hinv
      continuous_toFun := hcont
      continuous_invFun := hcont }
  exact ⟨σ, hsU⟩

/-- In a `T₁`, totally separated, anticompact space, a point that is an accumulation point of
its own orbit under the homeomorphism group prevents the homeomorphism group from being a
topological group in the compact-open topology. -/
theorem not_compactOpenHomeoGroup_of_anticompact_accPt_orbit [T1Space X]
    [TotallySeparatedSpace X] [AnticompactSpace X] (x : X)
    (hacc : ∀ V : Set X, IsOpen V → x ∈ V → ∃ y ∈ V, y ≠ x ∧ ∃ e : X ≃ₜ X, e x = y) :
    ¬ CompactOpenHomeoGroup X := by
  apply not_compactOpenHomeoGroup_of_totallySeparated_escaping_orbit x
  rintro z ⟨e₀, rfl⟩ K V hK hV hz
  have hfin : (K \ {e₀ x}).Finite := (AnticompactSpace.finite_of_isCompact K hK).sdiff
  have hO : IsOpen (e₀ ⁻¹' (V ∩ (K \ {e₀ x})ᶜ)) :=
    (hV.inter hfin.isClosed.isOpen_compl).preimage e₀.continuous
  obtain ⟨y, hy, hyx, e, rfl⟩ := hacc _ hO ⟨hz, fun h ↦ h.2 rfl⟩
  refine ⟨e₀ (e x), hy.1, fun hK' ↦ hy.2 ⟨hK', fun h ↦ hyx (e₀.injective h)⟩,
    e.trans e₀, rfl⟩

end TopologyByExample.HomeoGroups
end

end _Consolidated_006
