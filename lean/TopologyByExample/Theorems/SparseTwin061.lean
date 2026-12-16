/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Homeomorph.Lemmas
public import TopologyByExample.Theorems.SparseTwin062

/-!
# `TopologyByExample.Theorems.SparseTwin061`

Sparse DAG bundle of 3 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CompactSequence
section _Consolidated_001

/-!
# A convergent sequence of compact open pieces

The one-point compactification of a countable topological sum of compact spaces
has a neighbourhood basis at infinity obtained by discarding finitely many initial
summands. These neighbourhoods are compact and clopen.
This is the local extension used at each Nyikos successor block.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.CompactSequence

variable (X : ℕ → Type*) [∀ n, TopologicalSpace (X n)]

/-- The union of the first finitely many summands. -/
def head (m : ℕ) : Set (Σ n, X n) := {x | x.1 < m}

/-- Each finite initial union is compact. -/
theorem isCompact_head [∀ n, CompactSpace (X n)] (m : ℕ) : IsCompact (head X m) := by
  have he : head X m = (Iio m).sigma (fun n ↦ (univ : Set (X n))) := by
    ext x
    simp [head]
  rw [he]
  exact Set.isCompact_sigma (Set.toFinite (Iio m)) (fun _ _ ↦ isCompact_univ)

/-- Finite initial unions of summands are clopen. -/
theorem isClopen_head (m : ℕ) : IsClopen (head X m) := by
  constructor
  · apply isClosed_sigma_iff.2
    intro n
    by_cases hn : n < m <;> simp [head, hn]
  · apply isOpen_sigma_iff.2
    intro n
    by_cases hn : n < m <;> simp [head, hn]

/-- A tail neighbourhood including the new point at infinity. -/
def tail (m : ℕ) : Set (OnePoint (Σ n, X n)) :=
  ((↑) '' head X m)ᶜ

omit [∀ n, TopologicalSpace (X n)] in
/-- Every tail contains infinity. -/
theorem infty_mem_tail (m : ℕ) : (∞ : OnePoint (Σ n, X n)) ∈ tail X m :=
  OnePoint.infty_notMem_image_coe

omit [∀ n, TopologicalSpace (X n)] in
/-- A point of an old summand belongs to the tail exactly when its index is large enough. -/
theorem coe_mem_tail (m : ℕ) (x : Σ n, X n) :
    (x : OnePoint (Σ n, X n)) ∈ tail X m ↔ m ≤ x.1 := by
  simp [tail, head]

/-- Every tail is clopen. -/
theorem isClopen_tail [∀ n, CompactSpace (X n)] (m : ℕ) : IsClopen (tail X m) :=
  ⟨(OnePoint.isOpen_image_coe.2 (isClopen_head X m).isOpen).isClosed_compl,
    OnePoint.isOpen_compl_image_coe.2 ⟨(isClopen_head X m).isClosed, isCompact_head X m⟩⟩

/-- Every tail is compact. -/
theorem isCompact_tail [∀ n, CompactSpace (X n)] (m : ℕ) : IsCompact (tail X m) :=
  (isClopen_tail X m).isClosed.isCompact

/-- Compact subsets of the sum lie in a finite initial union of summands. -/
theorem exists_head_superset {K : Set (Σ n, X n)} (hK : IsCompact K) :
    ∃ m, K ⊆ head X m := by
  obtain ⟨s, t, hs, _, he⟩ := hK.sigma_exists_finite_sigma_eq K
  obtain ⟨m, hm⟩ := hs.bddAbove
  refine ⟨m + 1, ?_⟩
  rintro x hx
  rw [← he] at hx
  exact Nat.lt_succ_of_le (hm hx.1)

/-- The compact-open tails form a countable neighbourhood basis at infinity. -/
theorem hasBasis_nhds_infty [∀ n, CompactSpace (X n)] :
    (𝓝 (∞ : OnePoint (Σ n, X n))).HasBasis (fun _ : ℕ ↦ True) (tail X) := by
  apply OnePoint.hasBasis_nhds_infty.to_hasBasis
  · intro K hK
    obtain ⟨m, hm⟩ := exists_head_superset X hK.2
    refine ⟨m, trivial, ?_⟩
    rw [← OnePoint.compl_image_coe]
    exact compl_subset_compl.2 (image_mono hm)
  · intro m _
    refine ⟨head X m, ⟨(isClopen_head X m).isClosed, isCompact_head X m⟩, ?_⟩
    rw [← OnePoint.compl_image_coe]
    exact Subset.rfl

/-- Compact first-countable summands give a first-countable compactified sequence. -/
theorem firstCountableTopology [∀ n, CompactSpace (X n)]
    [∀ n, FirstCountableTopology (X n)] : FirstCountableTopology (OnePoint (Σ n, X n)) := by
  constructor
  intro z
  induction z using OnePoint.rec with
  | infty => exact (hasBasis_nhds_infty X).isCountablyGenerated
  | coe z =>
    rw [OnePoint.nhds_coe_eq, Sigma.nhds_mk]
    infer_instance

end TopologyByExample.CompactSequence

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.DiscreteCompactExtension
section _Consolidated_002

/-!
# Adjoining limits to a discrete family of compact open sets

Partition a discrete family of compact open subsets into countable sequences.
Replacing each sequence by its one-point compactification adjoins one limit point
per sequence. The original space embeds as an open subspace. The new points have
compact clopen tail neighbourhoods. The construction leaves the complement of the
original pieces unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped OnePoint

namespace TopologyByExample.DiscreteCompactExtension

variable {X : Type*} [TopologicalSpace X] {ι : Type*}

/-- A discrete collection of compact clopen pieces, grouped into sequences. -/
structure Data where
  /-- Compact clopen pieces, indexed by sequence and position. -/
  piece : ι × ℕ → Set X
  /-- The pieces form a discrete family throughout the old space. -/
  discrete : IsDiscreteFamily piece
  /-- Every piece is clopen. -/
  clopen : ∀ i, IsClopen (piece i)
  /-- Every piece is compact. -/
  compact : ∀ i, IsCompact (piece i)

namespace Data

variable (D : Data (X := X) (ι := ι))

/-- The untouched part of the old space. -/
def remainder : Set X := (⋃ i, D.piece i)ᶜ

/-- The untouched part is clopen. -/
theorem isClopen_remainder : IsClopen D.remainder :=
  ⟨(isOpen_iUnion fun i ↦ (D.clopen i).isOpen).isClosed_compl,
    D.discrete.isOpen_compl_iUnion D.clopen⟩

/-- The old space expressed as the sum of its open pieces. -/
abbrev Pieces := D.remainder ⊕ Σ j, Σ n, D.piece (j, n)

/-- The projection from the decomposition to the original space. -/
def projection : D.Pieces → X := Sum.elim Subtype.val (fun x ↦ x.2.2.val)

/-- The open-piece projection is bijective. -/
theorem bijective_projection : Function.Bijective D.projection := by
  classical
  constructor
  · rintro (x | ⟨j, n, x⟩) (y | ⟨k, m, y⟩) h
    · exact congrArg Sum.inl (Subtype.ext h)
    · change x.val = y.val at h
      exact False.elim (x.property (mem_iUnion.2 ⟨(k, m), h ▸ y.property⟩))
    · change x.val = y.val at h
      exact False.elim (y.property (mem_iUnion.2 ⟨(j, n), h ▸ x.property⟩))
    · change x.val = y.val at h
      have hi : (j, n) = (k, m) := by
        by_contra hi
        exact disjoint_left.1 (D.discrete.pairwiseDisjoint hi) x.property (h ▸ y.property)
      obtain ⟨rfl, rfl⟩ := Prod.mk.inj hi
      have hxy : x = y := Subtype.ext h
      subst y
      rfl
  · intro x
    by_cases hx : ∃ i, x ∈ D.piece i
    · obtain ⟨⟨j, n⟩, hx⟩ := hx
      exact ⟨.inr ⟨j, n, x, hx⟩, rfl⟩
    · exact ⟨.inl ⟨x, fun h ↦ hx (mem_iUnion.1 h)⟩, rfl⟩

/-- The old topology is exactly the sum of the indicated pieces. -/
def oldHomeomorph : D.Pieces ≃ₜ X :=
  (Equiv.ofBijective D.projection D.bijective_projection).toHomeomorphOfContinuousOpen
    (continuous_subtypeVal.sumElim
      (continuous_sigma fun _ ↦ continuous_sigma fun _ ↦ continuous_subtypeVal))
    (D.isClopen_remainder.isOpen.isOpenMap_subtypeVal.sumElim
      (isOpenMap_sigma.2 fun j ↦ isOpenMap_sigma.2 fun n ↦
        (D.clopen (j, n)).isOpen.isOpenMap_subtypeVal))

/-- The extension in its sum-space representation. -/
abbrev Model := D.remainder ⊕ Σ j, OnePoint (Σ n, D.piece (j, n))

/-- Inclusion of the old pieces in the sum-space extension. -/
def includePieces : D.Pieces → D.Model :=
  Sum.map id (Sigma.map id (fun _ x ↦ OnePoint.some x))

/-- The old pieces form an open subspace of the extension. -/
theorem isOpenEmbedding_includePieces : IsOpenEmbedding D.includePieces := by
  have hσ : IsOpenEmbedding (Sigma.map id (fun _ x ↦ OnePoint.some x) :
      (Σ j, Σ n, D.piece (j, n)) → Σ j, OnePoint (Σ n, D.piece (j, n))) := by
    rw [Topology.isOpenEmbedding_sigmaMap Function.injective_id]
    intro j
    exact OnePoint.isOpenEmbedding_coe
  exact .of_continuous_injective_isOpenMap
    (continuous_id.sumMap hσ.continuous)
    (Function.injective_id.sumMap hσ.injective) (IsOpenMap.id.sumMap hσ.isOpenMap)

/-- The old point corresponding to a point of the original space. -/
def old (x : X) : D.Model := D.includePieces (D.oldHomeomorph.symm x)

/-- The original space is an open subspace of the extension. -/
theorem isOpenEmbedding_old : IsOpenEmbedding D.old :=
  D.isOpenEmbedding_includePieces.comp D.oldHomeomorph.symm.isOpenEmbedding

/-- The old-point map agrees with the inclusion on each piece. -/
@[simp]
theorem old_projection (x : D.Pieces) : D.old (D.projection x) = D.includePieces x := by
  change D.includePieces (D.oldHomeomorph.symm (D.oldHomeomorph x)) = _
  rw [D.oldHomeomorph.symm_apply_apply]

/-- On the untouched complement, the old-point map is the left inclusion. -/
@[simp]
theorem old_of_remainder (x : D.remainder) : D.old x.val = Sum.inl x :=
  D.old_projection (.inl x)

/-- On a compact piece, the old-point map is the corresponding summand inclusion. -/
@[simp]
theorem old_of_piece (j : ι) (n : ℕ) (x : D.piece (j, n)) :
    D.old x.val = Sum.inr ⟨j, OnePoint.some ⟨n, x⟩⟩ :=
  D.old_projection (.inr ⟨j, n, x⟩)

/-- The new point at the end of a sequence of pieces. -/
def added (j : ι) : D.Model := .inr ⟨j, ∞⟩

/-- No old point is one of the added points. -/
theorem old_ne_added (x : X) (j : ι) : D.old x ≠ D.added j := by
  obtain ⟨z, rfl⟩ := D.bijective_projection.surjective x
  rw [D.old_projection]
  rcases z with x | ⟨k, n, x⟩
  · simp [includePieces, added]
  · change Sum.inr ⟨k, OnePoint.some ⟨n, x⟩⟩ ≠
      (Sum.inr ⟨j, ∞⟩ : D.Model)
    intro h
    have hkj := congrArg Sigma.fst (Sum.inr.inj h)
    change k = j at hkj
    subst j
    simp at h

/-- The extension has precisely the original points and one point per sequence. -/
theorem bijective_pointMap : Function.Bijective (Sum.elim D.old D.added) := by
  constructor
  · rintro (x | j) (y | k) h
    · exact congrArg Sum.inl (D.isOpenEmbedding_old.injective h)
    · exact False.elim (D.old_ne_added x k h)
    · exact False.elim (D.old_ne_added y j h.symm)
    · exact congrArg Sum.inr (congrArg Sigma.fst (Sum.inr.inj h))
  · rintro (x | ⟨j, x⟩)
    · exact ⟨Sum.inl x.val, D.old_of_remainder x⟩
    · induction x using OnePoint.rec with
      | infty => exact ⟨Sum.inr j, rfl⟩
      | coe x => exact ⟨Sum.inl x.2.val, D.old_of_piece j x.1 x.2⟩

/-- The exact underlying-set identification, before transporting the topology. -/
def pointEquiv : X ⊕ ι ≃ D.Model :=
  Equiv.ofBijective (Sum.elim D.old D.added) D.bijective_pointMap

/-- Inclusion of one compactified sequence into the extension. -/
def component (j : ι) : OnePoint (Σ n, D.piece (j, n)) → D.Model :=
  fun x ↦ .inr ⟨j, x⟩

/-- Every compactified sequence is an open subspace. -/
theorem isOpenEmbedding_component (j : ι) : IsOpenEmbedding (D.component j) :=
  IsOpenEmbedding.inr.comp IsOpenEmbedding.sigmaMk

/-- Compactness of each of the old compact pieces as a subtype. -/
instance compactSpace_piece (j : ι) (n : ℕ) : CompactSpace (D.piece (j, n)) :=
  isCompact_iff_compactSpace.1 (D.compact (j, n))

/-- A tail of a compactified sequence, viewed in the whole extension. -/
def tail (j : ι) (m : ℕ) : Set D.Model :=
  D.component j '' CompactSequence.tail (fun n ↦ D.piece (j, n)) m

/-- Every such tail contains its new point. -/
theorem added_mem_tail (j : ι) (m : ℕ) : D.added j ∈ D.tail j m :=
  mem_image_of_mem _ (CompactSequence.infty_mem_tail _ _)

/-- The new point has the expected countable tail neighbourhood basis. -/
theorem hasBasis_nhds_added (j : ι) :
    (𝓝 (D.added j)).HasBasis (fun _ : ℕ ↦ True) (D.tail j) := by
  rw [show D.added j = D.component j ∞ from rfl,
    ← (D.isOpenEmbedding_component j).map_nhds_eq]
  exact (CompactSequence.hasBasis_nhds_infty _).map _

/-- Every tail is open in the extension. -/
theorem isOpen_tail (j : ι) (m : ℕ) : IsOpen (D.tail j m) :=
  (D.isOpenEmbedding_component j).isOpenMap _ (CompactSequence.isClopen_tail _ m).isOpen

/-- Every tail is compact in the extension. -/
theorem isCompact_tail (j : ι) (m : ℕ) : IsCompact (D.tail j m) :=
  (CompactSequence.isCompact_tail _ m).image (D.isOpenEmbedding_component j).continuous

/-- Every tail is closed in the extension. -/
theorem isClosed_tail (j : ι) (m : ℕ) : IsClosed (D.tail j m) :=
  (IsClosedEmbedding.inr.comp IsClosedEmbedding.sigmaMk).isClosedMap _
    (CompactSequence.isClopen_tail (fun n ↦ D.piece (j, n)) m).isClosed

/-- Every tail is clopen in the extension. -/
theorem isClopen_tail (j : ι) (m : ℕ) : IsClopen (D.tail j m) :=
  ⟨D.isClosed_tail j m, D.isOpen_tail j m⟩

end Data

end TopologyByExample.DiscreteCompactExtension

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.DiscreteFiniteGroups
section _Consolidated_003

/-!
# Grouping a discrete compact-open family

Grouping the members of a discrete family preserves discreteness. Finite groups
of compact clopen sets remain compact and clopen. The Nyikos extension groups the
pieces at heights at most the designated height of a new point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {ι : Type*} {κ : ι → Type*}

/-- The unions within separate groups of a discrete family form a discrete family. -/
theorem IsDiscreteFamily.sigma_iUnion {F : (Σ i, κ i) → Set X} (hF : IsDiscreteFamily F) :
    IsDiscreteFamily (fun i ↦ ⋃ j, F ⟨i, j⟩) := by
  intro x
  obtain ⟨U, hUo, hxU, hU⟩ := hF x
  refine ⟨U, hUo, hxU, ?_⟩
  rintro i k ⟨y, hyU, hy⟩ ⟨z, hzU, hz⟩
  obtain ⟨j, hyj⟩ := mem_iUnion.1 hy
  obtain ⟨l, hzl⟩ := mem_iUnion.1 hz
  exact congrArg Sigma.fst (hU ⟨i, j⟩ ⟨k, l⟩ ⟨y, hyU, hyj⟩ ⟨z, hzU, hzl⟩)

/-- Finite groups of compact members remain compact. -/
theorem isCompact_finite_group [∀ i, Finite (κ i)] {F : (Σ i, κ i) → Set X}
    (hF : ∀ s, IsCompact (F s)) (i : ι) : IsCompact (⋃ j, F ⟨i, j⟩) :=
  isCompact_iUnion (fun j ↦ hF ⟨i, j⟩)

/-- Finite groups of clopen members remain clopen. -/
theorem isClopen_finite_group [∀ i, Finite (κ i)] {F : (Σ i, κ i) → Set X}
    (hF : ∀ s, IsClopen (F s)) (i : ι) : IsClopen (⋃ j, F ⟨i, j⟩) :=
  ⟨isClosed_iUnion_of_finite (fun j ↦ (hF ⟨i, j⟩).isClosed),
    isOpen_iUnion (fun j ↦ (hF ⟨i, j⟩).isOpen)⟩

end TopologyByExample

end
end _Consolidated_003
