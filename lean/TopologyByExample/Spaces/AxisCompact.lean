/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.BlockData

/-!
# The compact topology of a translation-invariant block system

As in the incidence topology, each nonempty open set has complement covered
by finitely many blocks. Its trace on a block is empty or cofinite. Every point
belongs to some block, so allowing a finite number of exceptional points in
the covering condition gives the same topology.

Every subset is compact. On an uncountable group the blocks are exactly the
infinite proper irreducible closed subsets. Hence every homeomorphism preserves
the blocks and therefore acts by a translation. Any countably infinite family
of distinct blocks has countable dense union.

This file adapts David R. MacIver’s IncidenceTopology. It was written by
Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.AxisCompact

variable {G : Type} [Group G]

/-- The points of the compact incidence topology. -/
def Point (_D : BlockData G) := G

variable (D : BlockData G)

/-- The point indexed by a group element. -/
abbrev pt (x : G) : Point D := x

/-- The group element indexing a point. -/
abbrev val (x : Point D) : G := x

instance [Uncountable G] : Uncountable (Point D) := inferInstanceAs (Uncountable G)

/-- A distinguished set in the new space. -/
abbrev block (i : D.blocks) : Set (Point D) := i.val

private theorem cover (x : Point D) : ∃ i, x ∈ block D i := by
  obtain ⟨B, hB⟩ := D.nonempty
  obtain ⟨b, hb⟩ := (D.inf B hB).nonempty
  exact ⟨⟨_, D.left (val D x * b⁻¹) B hB⟩, b, hb, inv_mul_cancel_right _ _⟩

private theorem block_inf (i : D.blocks) : (block D i).Infinite := D.inf _ i.property

private theorem block_inter {i j : D.blocks} (h : i ≠ j) :
    (block D i ∩ block D j).Finite :=
  D.inter _ i.property _ j.property fun he ↦ h (Subtype.ext he)

/-- Sets covered by finitely many blocks. -/
def Small (A : Set (Point D)) : Prop :=
  ∃ I : Set D.blocks, I.Finite ∧ A ⊆ ⋃ i ∈ I, block D i

private theorem small_block (i : D.blocks) : Small D (block D i) :=
  ⟨{i}, finite_singleton i, fun _ hx ↦ mem_iUnion₂.mpr ⟨i, rfl, hx⟩⟩

private theorem small_subset {A B : Set (Point D)} (h : Small D A) (hs : B ⊆ A) :
    Small D B := by
  obtain ⟨I, hi, hsub⟩ := h
  exact ⟨I, hi, hs.trans hsub⟩

instance : TopologicalSpace (Point D) where
  IsOpen U := (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite
  isOpen_univ := by
    refine ⟨fun _ ↦ ⟨∅, finite_empty, by simp⟩, ?_⟩
    simp
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      obtain ⟨I, hi, hI⟩ := hu.1 ⟨x, hx⟩
      obtain ⟨J, hj, hJ⟩ := hv.1 ⟨x, hy⟩
      rw [compl_inter]
      exact ⟨I ∪ J, hi.union hj, union_subset
        (hI.trans (biUnion_mono subset_union_left fun _ _ ↦ Subset.rfl))
        (hJ.trans (biUnion_mono subset_union_right fun _ _ ↦ Subset.rfl))⟩
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (hu.2 i x hx h).union (hv.2 i x hy h)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact small_subset D ((hs U hu).1 ⟨x, hx⟩)
        (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Each block meeting an open set has cofinite trace on it. -/
theorem open_iff {U : Set (Point D)} : IsOpen U ↔ (U.Nonempty → Small D Uᶜ) ∧
    ∀ i, ∀ x ∈ U, x ∈ block D i → (block D i \ U).Finite := Iff.rfl

instance : T1Space (Point D) where
  t1 x := by
    obtain ⟨i, hi⟩ := cover D x
    rw [← isOpen_compl_iff, open_iff, compl_compl]
    refine ⟨fun _ ↦ small_subset D (small_block D i) (singleton_subset_iff.mpr hi), ?_⟩
    intro j y hy hj
    rw [sdiff_compl]
    exact (finite_singleton x).subset inter_subset_right

private theorem compact_of_punctures (A : Set (Point D))
    (h : ∀ x ∈ A, ∀ U : Set (Point D), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_small {A : Set (Point D)} (h : Small D A) : IsCompact A := by
  obtain ⟨I, hi, hs⟩ := h
  rw [← inter_eq_self_of_subset_left hs, inter_iUnion₂]
  refine hi.isCompact_biUnion fun i _ ↦ compact_of_punctures D _ ?_
  rintro x ⟨-, hx⟩ U ho hu
  apply Set.Finite.isCompact
  exact (((open_iff D).mp ho).2 i x hu hx).subset fun _ h ↦ ⟨h.1.2, h.2⟩

instance : NoetherianSpace (Point D) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures D A ?_
  intro x _ U ho hu
  exact compact_small D (small_subset D (((open_iff D).mp ho).1 ⟨x, hu⟩) fun _ h ↦ h.2)

/-- No infinite Noetherian space is Hausdorff. -/
theorem notT2Y : ¬ T2Space (Point D) := by
  intro ht
  obtain ⟨B, hB⟩ := D.nonempty
  have : Finite (Point D) := NoetherianSpace.finite
  exact block_inf D ⟨B, hB⟩ (Set.toFinite _)

private theorem small_closed {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    Small D A := by
  simpa only [compl_compl] using
    ((open_iff D).mp hc.isOpen_compl).1 (nonempty_compl.mpr hn)

/-- Every proper closed set is countable. -/
theorem closed_countable {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ) :
    A.Countable := by
  obtain ⟨I, hi, hs⟩ := small_closed D hc hn
  exact (hi.countable.biUnion (t := fun i _ ↦ block D i)
    (fun i _ ↦ D.count _ i.property)).mono hs

private def translate (a : G) (i : D.blocks) : D.blocks := ⟨_, D.left a i i.property⟩

/-- Continuity of left multiplication. -/
theorem cont (a : G) : Continuous (fun x : Point D ↦ pt D (a * val D x)) := by
  let f (x : Point D) := pt D (a * val D x)
  have hf : Function.Injective f := by
    intro x y h
    change val D x = val D y
    exact mul_left_cancel (show a * val D x = a * val D y from h)
  rw [continuous_def]
  intro U ho
  rw [open_iff] at ho ⊢
  constructor
  · rintro ⟨x, hx⟩
    obtain ⟨I, hi, hs⟩ := ho.1 ⟨f x, hx⟩
    refine ⟨translate D a⁻¹ '' I, hi.image _, fun y hy ↦ ?_⟩
    obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hs (show f y ∈ Uᶜ from hy))
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, a * val D y, hyi,
      inv_mul_cancel_left _ _⟩
  · intro i x hx hx'
    have hz : f x ∈ block D (translate D a i) := ⟨val D x, hx', rfl⟩
    refine ((ho.2 _ _ hx hz).preimage hf.injOn).subset ?_
    intro y hy
    exact ⟨⟨val D y, hy.1, rfl⟩, hy.2⟩

/-- Left multiplication acts by homeomorphisms. -/
def leftY (a : G) : Point D ≃ₜ Point D where
  toFun x := pt D (a * val D x)
  invFun x := pt D (a⁻¹ * val D x)
  left_inv x := inv_mul_cancel_left a (val D x)
  right_inv x := mul_inv_cancel_left a (val D x)
  continuous_toFun := cont D _
  continuous_invFun := cont D _

private theorem block_closed (i : D.blocks) : IsClosed (block D i) := by
  rw [← isOpen_compl_iff, open_iff, compl_compl]
  refine ⟨fun _ ↦ small_block D i, fun j x hx hj ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter D (by rintro rfl; exact hx hj)

private theorem block_irreducible (i : D.blocks) : IsIrreducible (block D i) := by
  refine ⟨(block_inf D i).nonempty, ?_⟩
  rintro U V hu hv ⟨x, hx, hx'⟩ ⟨y, hy, hy'⟩
  by_contra hn
  apply block_inf D i
  refine ((((open_iff D).mp hu).2 i _ hx' hx).union
    (((open_iff D).mp hv).2 i _ hy' hy)).subset ?_
  intro z hz
  by_cases h : z ∈ U
  · exact Or.inr ⟨hz, fun h' ↦ hn ⟨z, hz, h, h'⟩⟩
  exact Or.inl ⟨hz, h⟩

private theorem recognize {A : Set (Point D)} (hc : IsClosed A) (hn : A ≠ univ)
    (hi : A.Infinite) (hr : IsIrreducible A) : ∃ i, A = block D i := by
  classical
  obtain ⟨I, hI, hs⟩ := small_closed D hc hn
  have hf := hI.image (block D)
  obtain ⟨B, hB, hsub⟩ := isIrreducible_iff_sUnion_isClosed.mp hr hf.toFinset
    (by
      intro B hB
      obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
      exact block_closed D i)
    (by rwa [hf.coe_toFinset, sUnion_image])
  obtain ⟨i, _, rfl⟩ := hf.mem_toFinset.mp hB
  refine ⟨i, Subset.antisymm hsub ?_⟩
  intro x hx
  by_contra ha
  have hfin := ((open_iff D).mp hc.isOpen_compl).2 i x ha hx
  rw [sdiff_compl] at hfin
  exact hi (hfin.subset fun _ h ↦ ⟨hsub h, h⟩)

variable [Uncountable G]

instance : PreirreducibleSpace (Point D) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    have hU := closed_countable D hu.isClosed_compl (fun h ↦
      (show x ∈ Uᶜ from h.symm ▸ mem_univ x) hx)
    have hV := closed_countable D hv.isClosed_compl (fun h ↦
      (show y ∈ Vᶜ from h.symm ▸ mem_univ y) hy)
    by_contra hn
    apply not_countable_univ (α := Point D)
    refine (hU.union hV).mono fun z _ ↦ ?_
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

instance : SeparableSpace (Point D) := by
  have hi : Infinite D.blocks := by
    by_contra! hf
    exact not_countable_univ (α := Point D) ((countable_iUnion
      (t := fun i ↦ block D i) (fun i ↦ D.count _ i.property)).mono
        fun x _ ↦ mem_iUnion.mpr (cover D x))
  let f := Infinite.natEmbedding D.blocks
  refine ⟨⋃ n, block D (f n), countable_iUnion (fun n ↦ D.count _ (f n).property),
    dense_iff_inter_open.mpr ?_⟩
  intro U ho hu
  obtain ⟨I, hI, hs⟩ := ((open_iff D).mp ho).1 hu
  obtain ⟨n, hn⟩ := (hI.preimage f.injective.injOn).exists_notMem
  by_contra hh
  apply block_inf D (f n)
  have hfin : (⋃ i ∈ I, block D (f n) ∩ block D i).Finite :=
    hI.biUnion fun i hi ↦ block_inter D (fun he ↦ hn (show f n ∈ I from he.symm ▸ hi))
  apply hfin.subset
  intro x hx
  have hu' : x ∈ Uᶜ := fun h ↦ hh ⟨x, h, mem_iUnion.mpr ⟨n, hx⟩⟩
  obtain ⟨i, hi, hx'⟩ := mem_iUnion₂.mp (hs hu')
  exact mem_iUnion₂.mpr ⟨i, hi, hx, hx'⟩

private theorem image_block (e : Point D ≃ₜ Point D) (B : Set G) (hB : B ∈ D.blocks) :
    (e.toEquiv : Equiv.Perm G) '' B ∈ D.blocks := by
  let i : D.blocks := ⟨B, hB⟩
  have hc : (e '' block D i).Countable :=
    (show (block D i).Countable from D.count _ hB).image e
  obtain ⟨j, hj⟩ := recognize D (e.isClosedMap _ (block_closed D i))
    (fun he ↦ not_countable_univ (he ▸ hc)) ((block_inf D i).image e.injective.injOn)
    ((block_irreducible D i).image e e.continuous.continuousOn)
  have he : (e.toEquiv : Equiv.Perm G) '' B = j.val := hj
  exact he.symm ▸ j.property

/-- Every homeomorphism preserves the block system, so is a left translation. -/
theorem shiftY (e : Point D ≃ₜ Point D) :
    ∃ a : G, ∀ x, e x = pt D (a * val D x) := by
  let f : Equiv.Perm G := e.toEquiv
  apply D.rigid f
  intro B
  refine ⟨image_block D e B, fun h ↦ ?_⟩
  have hh : f.symm '' (f '' B) ∈ D.blocks := image_block D e.symm _ h
  rwa [Equiv.symm_image_image] at hh

/-- There is a unique translation taking any given point to any other. -/
theorem sharpY : UniquelyHomogeneousSpace (Point D) where
  out x y := by
    let a := val D y * (val D x)⁻¹
    have ha : a * val D x = val D y := inv_mul_cancel_right _ _
    refine ⟨leftY D a, ha, fun f hf ↦ ?_⟩
    obtain ⟨b, hb⟩ := shiftY D f
    have he : b * val D x = val D y := (hb x).symm.trans hf
    rw [mul_right_cancel (he.trans ha.symm)] at hb
    exact Homeomorph.ext hb

end TopologyByExample.Spaces.Incidence.AxisCompact
