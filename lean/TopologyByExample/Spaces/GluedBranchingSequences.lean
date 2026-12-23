/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.PairSelection
public import TopologyByExample.Spaces.BranchingSequences
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.MediumCluster4MainClosures
import Mathlib.Analysis.Real.Cardinality

/-!
# Trees with identified ends

We identify the two points of every pair in a countable family of pairs of ends of the compact
tree `Seqs`. The pairs are chosen such that the resulting space is strongly connected and
countably metacompact. The subspaces that contain all sequences with a zero and all pairs are
strongly connected as well.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BranchingSequences

/-- The pairs of ends that are used. -/
theorem exists_pairs : ∃ (I : Type) (_ : Countable I) (P : PointPairs I Seqs), P.pts ⊆ Seqs.ends ∧
    (∀ n, ∀ s ∈ Seqs.level n, ∃ N ∈ 𝓝 s, ∀ t ∈ Seqs.level n ∩ N, ∀ U V : Set Seqs, IsOpen U →
      IsOpen V → s ∈ U → t ∈ V → ∃ i, P.fst i ∈ U ∧ P.snd i ∈ V) ∧
    ∀ W : Set Seqs, IsOpen W → IsGδ (Wᶜ ∪ PointPairs.Glued.cut P W) :=
  PointPairs.exists_pairs Seqs.monotone_level Seqs.isClosed_level
    (fun _ hU hne ↦ Seqs.infinite_inter_ends hU hne) Seqs.disjoint_ends_level

/-- The index set of the pairs. -/
def Index : Type := exists_pairs.choose

/-- There are only countably many pairs. -/
instance : Countable Index := exists_pairs.choose_spec.choose

/-- The pairs. -/
noncomputable def pairs : PointPairs Index Seqs := exists_pairs.choose_spec.choose_spec.choose

/-- The properties of the pairs. -/
theorem pairs_spec : pairs.pts ⊆ Seqs.ends ∧
    (∀ n, ∀ s ∈ Seqs.level n, ∃ N ∈ 𝓝 s, ∀ t ∈ Seqs.level n ∩ N, ∀ U V : Set Seqs, IsOpen U →
      IsOpen V → s ∈ U → t ∈ V → ∃ i, pairs.fst i ∈ U ∧ pairs.snd i ∈ V) ∧
    ∀ W : Set Seqs, IsOpen W → IsGδ (Wᶜ ∪ PointPairs.Glued.cut pairs W) :=
  exists_pairs.choose_spec.choose_spec.choose_spec

/-- The sequences with a zero, the sequences that belong to pairs, and the elements of `B`. -/
def Part (B : Set Seqs) : Type :=
  {t : Seqs // t ∈ (⋃ n, Seqs.level n) ∪ pairs.pts ∪ B}

variable (B : Set Seqs)

/-- The subspace topology. -/
instance : TopologicalSpace (Part B) := inferInstanceAs (TopologicalSpace (Subtype _))

/-- The inclusion is an embedding. -/
theorem isEmbedding_part : IsEmbedding fun t : Part B ↦ t.val := .subtypeVal

/-- The subspace is metrizable. -/
instance : MetrizableSpace (Part B) := (isEmbedding_part B).metrizableSpace
/-- The subspace is second countable. -/
instance : SecondCountableTopology (Part B) := (isEmbedding_part B).secondCountableTopology
/-- The subspace has a countable dispersion set, since the tree has one. -/
instance : HasCountableDispersionSet (Part B) := by
  obtain ⟨D, hD, h⟩ := HasCountableDispersionSet.exists_set (X := Seqs)
  refine ⟨_, hD.preimage_of_injOn (isEmbedding_part B).injective.injOn, fun S hS hSc ↦ ?_⟩
  refine subsingleton_of_image (isEmbedding_part B).injective _
    (h _ ?_ (hSc.image _ (isEmbedding_part B).continuous.continuousOn))
  rintro _ ⟨t, ht, rfl⟩
  exact hS ht

/-- The pairs as pairs of points of the subspace. -/
noncomputable def partPairs : PointPairs Index (Part B) where
  fst i := ⟨pairs.fst i, .inl (.inr (.inl ⟨i, rfl⟩))⟩
  snd i := ⟨pairs.snd i, .inl (.inr (.inr ⟨i, rfl⟩))⟩
  injective := by
    rintro (i | i) (j | j) h
    · exact congrArg _ (pairs.fst_injective (congrArg Subtype.val h))
    · exact (pairs.fst_ne_snd i j (congrArg Subtype.val h)).elim
    · exact (pairs.fst_ne_snd j i (congrArg Subtype.val h).symm).elim
    · exact congrArg _ (pairs.snd_injective (congrArg Subtype.val h))

variable {B}

/-- A point has a partner in the subspace if and only if it has one in the tree. -/
theorem mem_pts {t : Part B} : t ∈ (partPairs B).pts ↔ t.val ∈ pairs.pts := by
  constructor
  · rintro (⟨i, rfl⟩ | ⟨i, rfl⟩)
    exacts [.inl ⟨i, rfl⟩, .inr ⟨i, rfl⟩]
  · rintro (⟨i, h⟩ | ⟨i, h⟩)
    exacts [.inl ⟨i, Subtype.ext h⟩, .inr ⟨i, Subtype.ext h⟩]

variable (B)

/-- The sequences of the subspace that vanish after the index `n`. -/
def partLevel (n : ℕ) : Set (Part B) := {t | t.val ∈ Seqs.level n}

/-- The subspace contains the sets `level n`. -/
theorem image_partLevel (n : ℕ) :
    (fun t : Part B ↦ t.val) '' partLevel B n = Seqs.level n :=
  Subset.antisymm (by rintro _ ⟨t, ht, rfl⟩; exact ht)
    fun t ht ↦ ⟨⟨t, .inl (.inl (mem_iUnion.2 ⟨n, ht⟩))⟩, ht, rfl⟩

/-- The sequences with a zero have no partner. -/
theorem partLevel_subset (n : ℕ) : partLevel B n ⊆ (partPairs B).ptsᶜ := fun _ ht h ↦
  Set.disjoint_left.1 (Seqs.disjoint_ends_level n) (pairs_spec.1 (mem_pts.1 h)) ht

/-- The sequences with a zero are dense in the subspace. -/
theorem dense_iUnion_partLevel : Dense (⋃ n, partLevel B n) := by
  refine dense_iff_inter_open.2 fun U hU ⟨t, ht⟩ ↦ ?_
  obtain ⟨V, hV, rfl⟩ := hU
  obtain ⟨s, hsV, hs⟩ := Seqs.dense_iUnion_level.inter_open_nonempty V hV ⟨_, ht⟩
  obtain ⟨n, hn⟩ := mem_iUnion.1 hs
  exact ⟨⟨s, .inl (.inl hs)⟩, hsV, mem_iUnion.2 ⟨n, hn⟩⟩

/-- The points without a partner are dense in the subspace. -/
theorem dense_compl_pts : Dense (partPairs B).ptsᶜ :=
  (dense_iUnion_partLevel B).mono (iUnion_subset (partLevel_subset B))

/-- The tree with identified ends. The set `B` contains the additional ends of the tree that belong
to the space. -/
abbrev GluedTree : Type := (partPairs B).Glued

namespace GluedTree

/-- The space is semiregular. -/
theorem semiregularSpace : SemiregularSpace (GluedTree B) :=
  PointPairs.Glued.semiregularSpace (dense_compl_pts B)

/-- Every continuous real function on the space is constant. -/
theorem stronglyConnectedSpace : StronglyConnectedSpace (GluedTree B) := by
  refine PointPairs.Glued.stronglyConnectedSpace (K := partLevel B) (fun n ↦ ?_)
    (fun m n h t ht ↦ Seqs.monotone_level h ht) (partLevel_subset B) (dense_iUnion_partLevel B)
    fun n s hs ↦ ?_
  · rw [← (isEmbedding_part B).isInducing.isPreconnected_image, image_partLevel]
    exact Seqs.isPreconnected_level n
  · obtain ⟨N, hN, h⟩ := pairs_spec.2.1 n s.val hs
    refine ⟨_, (isEmbedding_part B).continuous.continuousAt.preimage_mem_nhds hN, ?_⟩
    rintro t ⟨ht, htN⟩ _ _ ⟨U, hU, rfl⟩ ⟨V, hV, rfl⟩ hsU htV
    exact h t.val ⟨ht, htN⟩ U V hU hV hsU htV

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet (GluedTree B) :=
  PointPairs.Glued.hasCountableDispersionSet

/-- The centre of a basic neighbourhood. -/
noncomputable def centre (t : Seqs) (n : ℕ) : Part B :=
  ⟨t.cutOff n, .inl (.inl (mem_iUnion.2 ⟨n, t.cutOff_mem_level n⟩))⟩

/-- The centres have no partner. -/
theorem centre_notMem (t : Seqs) (n : ℕ) : centre B t n ∉ (partPairs B).pts :=
  partLevel_subset B n (t.cutOff_mem_level n)

/-- All points of a basic neighbourhood are joined to its centre. -/
theorem star (t : Seqs) (n : ℕ) (ε η : ℝ) :
    PointPairs.Glued.Star (partPairs B) {s | s.val ∈ t.nbhd n ε η} (centre B t n) := by
  intro s hs
  obtain ⟨γ, hγ⟩ := Seqs.exists_path hs
  have hmem : ∀ u, γ u ∈ (⋃ n, Seqs.level n) ∪ pairs.pts ∪ B := by
    intro u
    by_cases hu : u = 0
    · rw [hu, γ.source]
      exact s.property
    · refine .inl (.inl ?_)
      exact Seqs.compl_ends.subset ((hγ u).2.1 hu)
  refine ⟨⟨⟨fun u ↦ ⟨γ u, hmem u⟩, ?_⟩, Subtype.ext γ.source, Subtype.ext γ.target⟩, fun u ↦
    ⟨(hγ u).1, fun hu h ↦ (hγ u).2.1 hu (pairs_spec.1 (mem_pts.1 h))⟩⟩
  exact (isEmbedding_part B).isInducing.continuous_iff.2 γ.continuous

/-- The space is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace (GluedTree B) := by
  refine PointPairs.Glued.pathConnectedSpace (centre_notMem B Seqs.zero 0) ?_
  have := star B Seqs.zero 0 2 2
  rwa [Seqs.nbhd_zero] at this

/-- The space is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace (GluedTree B) := by
  refine PointPairs.Glued.locallyPathConnectedSpace fun a U hU ↦ ?_
  rw [(isEmbedding_part B).isInducing.nhds_eq_comap] at hU
  obtain ⟨V, hV, hVU⟩ := hU
  obtain ⟨n, ε, η, hε, -, hη, hn, h⟩ := Seqs.exists_nbhd_subset hV
  exact ⟨{s | s.val ∈ a.val.nbhd n ε η},
    (Seqs.isOpen_nbhd hn).preimage (isEmbedding_part B).continuous, Seqs.mem_nbhd hε hη,
    fun s hs ↦ hVU (h hs), centre B a.val n, centre_notMem B a.val n, star B _ _ _ _⟩

/-- The space without additional ends is `σ`-compact. -/
theorem sigmaCompactSpace : SigmaCompactSpace (GluedTree ∅) := by
  refine PointPairs.Glued.sigmaCompactSpace (K := partLevel ∅) (fun n ↦ ?_) ?_
  · rw [(isEmbedding_part ∅).isCompact_iff, image_partLevel]
    exact (Seqs.isClosed_level n).isCompact
  · refine Subset.antisymm (iUnion_subset (partLevel_subset ∅)) fun t ht ↦ ?_
    rcases t.property with (h | h) | h
    · obtain ⟨n, hn⟩ := mem_iUnion.1 h
      exact mem_iUnion.2 ⟨n, hn⟩
    · exact (ht (mem_pts.2 h)).elim
    · exact h.elim

/-- The homeomorphism between the whole tree and the subspace given by all ends. -/
def homeomorph : Part univ ≃ₜ Seqs where
  toFun t := t.val
  invFun t := ⟨t, .inr (mem_univ t)⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := (isEmbedding_part univ).continuous
  continuous_invFun := (isEmbedding_part univ).isInducing.continuous_iff.2 continuous_id

/-- The space with all ends is of second category. -/
theorem not_isMeagre_univ : ¬IsMeagre (univ : Set (GluedTree univ)) := by
  have hb (A : Set Seqs) (hA : IsMeagre A) : IsMeagre ((fun t : Part univ ↦ t.val) ⁻¹' A) :=
    hA.preimage_of_isOpenMap homeomorph.continuous homeomorph.isOpenMap
  refine PointPairs.Glued.not_isMeagre_univ (dense_compl_pts univ) (fun h ↦ ?_) ?_
  · refine Seqs.not_isMeagre_univ ?_
    exact h.preimage_of_isOpenMap homeomorph.symm.continuous homeomorph.symm.isOpenMap
  · refine (hb _ (Seqs.isMeagre_of_countable pairs.countable_pts pairs_spec.1)).mono ?_
    exact fun t ht ↦ mem_pts.1 ht

/-- The space with all ends is countably metacompact. -/
theorem countablyMetacompactSpace : CountablyMetacompactSpace (GluedTree univ) := by
  refine countablyMetacompactSpace_of_closed_gdelta fun A hA ↦
    PointPairs.Glued.isGδ_of_isClosed (fun W hW ↦ ?_) hA
  have h := pairs_spec.2.2 _ (hW.preimage homeomorph.symm.continuous)
  have h' := h.preimage homeomorph.continuous
  convert h' using 1
  ext t
  simp only [mem_union, mem_compl_iff, mem_preimage, homeomorph.symm_apply_apply]
  refine or_congr Iff.rfl ?_
  constructor
  · rintro ⟨i, ⟨rfl, h⟩ | ⟨rfl, h⟩⟩
    exacts [⟨i, .inl ⟨rfl, h⟩⟩, ⟨i, .inr ⟨rfl, h⟩⟩]
  · rintro ⟨i, ⟨h1, h⟩ | ⟨h1, h⟩⟩
    exacts [⟨i, .inl ⟨Subtype.ext h1, h⟩⟩, ⟨i, .inr ⟨Subtype.ext h1, h⟩⟩]

/-- The point given by the sequence with the first value `u` that is zero afterwards. -/
noncomputable def base (u : Icc (0 : ℝ) 1) : GluedTree B :=
  PointPairs.Glued.mk ⟨Seqs.single u.val u.property,
      .inl (.inl (mem_iUnion.2 ⟨0, Seqs.single_mem_level u.property⟩))⟩
    (partLevel_subset B 0 (Seqs.single_mem_level u.property))

/-- Different values give different points. -/
theorem base_injective : Function.Injective (base B) := by
  intro u v h
  have h1 := congrArg (fun z : GluedTree B ↦ z.val.val.val 0) h
  exact Subtype.ext (((Seqs.single_val_zero u.property).symm.trans h1).trans
    (Seqs.single_val_zero v.property))

/-- The space has at least two points. -/
instance : Nontrivial (GluedTree B) := (base_injective B).nontrivial

/-- The space has the cardinality of the continuum. -/
theorem mk_eq : Cardinal.mk (GluedTree B) = Cardinal.continuum := by
  refine le_antisymm ?_ ?_
  · have h : Function.Injective fun z : GluedTree B ↦ z.val.val.val := fun _ _ h ↦
      Subtype.ext (Subtype.ext (Subtype.ext h))
    refine (Cardinal.mk_le_of_injective h).trans_eq ?_
    simp [Cardinal.mk_real, Cardinal.continuum_power_aleph0]
  · refine le_of_eq_of_le ?_ (Cardinal.mk_le_of_injective (base_injective B))
    exact (Cardinal.mk_Icc_real zero_lt_one).symm

end GluedTree

end TopologyByExample.BranchingSequences
