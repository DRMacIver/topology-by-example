/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.SparseTwin037

/-!
# `TopologyByExample.Spaces.SparseTwin036`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.IncidenceExtension
section _Consolidated_001

/-!
# Adding finitely many common limit points to an incidence space

Retain the original space as an open subspace. A neighbourhood of any new
point must contain all but finitely many points of each compact subset of
the original space. Thus every original homeomorphism extends, with any
permutation of the new points.

The new points are exactly those in the closure of every infinite compact
set of the extension. In particular, the old and new points cannot be
interchanged. Each block is infinite and carries the cofinite topology.
It remains connected on adjoining the new points. These enlarged blocks
cover the space and have the new points in common.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- The extension by points indexed by I. -/
def Z := M.Y ⊕ I

/-- Inclusion of the original space. -/
def core (x : M.Y) : M.Z I := (Sum.inl x : M.Y ⊕ I)

/-- Inclusion of the added points. -/
def extra (i : I) : M.Z I := (Sum.inr i : M.Y ⊕ I)

/-- The original points are distinct. -/
theorem core_inj : Function.Injective (M.core I) := fun _ _ h ↦ Sum.inl.inj h

/-- The added points are distinct. -/
theorem extra_inj : Function.Injective (M.extra I) := fun _ _ h ↦ Sum.inr.inj h

/-- The original and added points are distinct. -/
theorem core_ne_extra (x : M.Y) (i : I) : M.core I x ≠ M.extra I i :=
  by intro h; change (Sum.inl x : M.Y ⊕ I) = Sum.inr i at h; cases h

/-- Every point is either old or new. -/
theorem casesZ (z : M.Z I) : (∃ y, z = M.core I y) ∨ (∃ i, z = M.extra I i) := by
  change M.Y ⊕ I at z
  cases z with
  | inl y => exact Or.inl ⟨y, rfl⟩
  | inr i => exact Or.inr ⟨i, rfl⟩

instance : TopologicalSpace (M.Z I) where
  IsOpen U := IsOpen (M.core I ⁻¹' U) ∧
    ∀ i, M.extra I i ∈ U → ∀ K : Set M.Y, IsCompact K → (K \ M.core I ⁻¹' U).Finite
  isOpen_univ := by simp
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, ?_⟩
    rintro i ⟨hi, hj⟩ K hk
    rw [preimage_inter, sdiff_inter]
    exact (hu.2 i hi K hk).union (hv.2 i hj K hk)
  isOpen_sUnion S hs := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hs U hu).1
    rintro i ⟨U, hu, hi⟩ K hk
    exact ((hs U hu).2 i hi K hk).subset
      (sdiff_subset_sdiff_right (preimage_mono (subset_sUnion_of_mem hu)))

private theorem openZ {U : Set (M.Z I)} : IsOpen U ↔ IsOpen (M.core I ⁻¹' U) ∧
    ∀ i, M.extra I i ∈ U → ∀ K : Set M.Y, IsCompact K → (K \ M.core I ⁻¹' U).Finite :=
  Iff.rfl

instance : T1Space (M.Z I) where
  t1 z := by
    have hf := (finite_singleton z).preimage (M.core_inj I).injOn
    rw [← isOpen_compl_iff, M.openZ, preimage_compl]
    refine ⟨hf.isClosed.isOpen_compl, fun _ _ _ _ ↦ ?_⟩
    rw [sdiff_compl]
    exact hf.subset inter_subset_right

/-- The original space is an open subspace. -/
theorem core_open : IsOpenEmbedding (M.core I) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap
    (continuous_def.mpr fun _ h ↦ ((M.openZ I).mp h).1) (M.core_inj I) ?_
  intro U hu
  rw [M.openZ, preimage_image_eq _ (M.core_inj I)]
  exact ⟨hu, fun i ⟨x, _, hx⟩ ↦ (M.core_ne_extra I x i hx).elim⟩

/-- The original infinite cofinite block still prevents Hausdorff separation. -/
theorem notT2Z : ¬T2Space (M.Z I) := fun _ ↦ M.notT2Y (M.core_open I).toIsEmbedding.t2Space

private theorem finite_outside {U : Set (M.Z I)} (ho : IsOpen U) {i : I}
    (hi : M.extra I i ∈ U) (g : M.G) : (M.B g \ M.core I ⁻¹' U).Finite :=
  ((M.openZ I).mp ho).2 i hi _ (M.compact_iff.mpr (block_small _))

/-- The extra points do not form an open set. -/
theorem not_open_extra [Nonempty I] : ¬ IsOpen (range (M.extra I)) := by
  intro h
  obtain ⟨i⟩ := ‹Nonempty I›
  apply (show (M.B 1).Infinite from block_inf M.labels 1)
  refine (M.finite_outside I h (mem_range_self i) 1).subset fun x hx ↦ ⟨hx, ?_⟩
  rintro ⟨j, hj⟩
  exact M.core_ne_extra I x j hj.symm

private theorem clopen_full {U : Set (M.Z I)} (hu : IsClopen U)
    {i : I} (hi : M.extra I i ∈ U) : U = univ := by
  apply eq_univ_of_forall
  intro z
  by_contra hz
  have empty (g : M.G) (hf : (M.B g \ M.core I ⁻¹' Uᶜ).Finite) : False := by
    apply (show (M.B g).Infinite from block_inf M.labels g)
    refine ((M.finite_outside I hu.isOpen hi g).union hf).subset fun x hx ↦ ?_
    by_cases hx' : M.core I x ∈ U
    · exact Or.inr ⟨hx, fun hn ↦ hn hx'⟩
    exact Or.inl ⟨hx, hx'⟩
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨j, rfl⟩
  · obtain ⟨d, hd⟩ := M.labels.infinite.nonempty
    apply empty ((M.old y).val * d⁻¹)
    apply (M.open_iff.mp (((M.openZ I).mp hu.compl.isOpen).1)) _ y hz
    change ((M.old y).val * d⁻¹)⁻¹ * (M.old y).val ∈ M.S
    simpa [mul_assoc] using hd
  exact empty 1 (M.finite_outside I hu.compl.isOpen (i := j) hz 1)

/-- All enlarged blocks have a common point. -/
theorem preconnectedZ [Nonempty I] : PreconnectedSpace (M.Z I) := by
  obtain ⟨i⟩ := ‹Nonempty I›
  apply preconnectedSpace_iff_clopen.mpr
  intro U hu
  by_cases hi : M.extra I i ∈ U
  · exact Or.inr (M.clopen_full I hu hi)
  left
  have h := M.clopen_full I hu.compl (i := i) hi
  exact eq_empty_of_forall_notMem fun z ↦ (show z ∈ Uᶜ by rw [h]; trivial)

/-- The closed discrete transversal remains closed and discrete in the extension. -/
theorem noncompactZ : ¬ CompactSpace (M.Z I) := by
  intro h
  obtain ⟨T, ht, _, _, hi⟩ := exists_blockTransversal M.labels M.fc
  let E : Set M.Y := T
  have hc : IsClosed (M.core I '' E) := by
    rw [← isOpen_compl_iff, M.openZ, preimage_compl, preimage_image_eq _ (M.core_inj I)]
    refine ⟨(M.closed (T := E) ht).isOpen_compl, fun _ _ K hk ↦ ?_⟩
    rw [sdiff_compl]
    exact M.finite_trace hk ht
  have hk : IsCompact E := (M.core_open I).toIsEmbedding.isCompact_iff.mpr hc.isCompact
  have hf := M.finite_trace hk (T := E) ht
  exact hi (hf.subset fun _ hx ↦ ⟨hx, hx⟩)

/-- Acting separately on old and new points gives a continuous map. -/
theorem cont_sum (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) :
    Continuous (X := M.Z I) (Y := M.Z I) (Equiv.sumCongr f.toEquiv σ) := by
  apply continuous_def.mpr
  intro U hu
  have ho := (M.openZ I).mp hu
  refine (M.openZ I).mpr ⟨ho.1.preimage f.continuous, ?_⟩
  intro i hi K hk
  have hf := ho.2 (σ i) hi _ (hk.image f.continuous)
  exact (hf.preimage f.injective.injOn).subset fun x hx ↦ ⟨mem_image_of_mem f hx.1, hx.2⟩

/-- Extend an original homeomorphism by any permutation of the added points. -/
def lift (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) : M.Z I ≃ₜ M.Z I where
  toEquiv := Equiv.sumCongr f.toEquiv σ
  continuous_toFun := M.cont_sum I f σ
  continuous_invFun := M.cont_sum I f.symm σ.symm

/-- Restriction to the original points. -/
@[simp] theorem lift_core (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (y : M.Y) :
    M.lift I f σ (M.core I y) = M.core I (f y) := rfl

/-- Restriction to the new points. -/
@[simp] theorem lift_extra (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (i : I) :
    M.lift I f σ (M.extra I i) = M.extra I (σ i) := rfl

private theorem adheres [Finite I] {K U : Set (M.Z I)} (hk : IsCompact K)
    (hi : K.Infinite) (hu : IsOpen U) {i : I} (hp : M.extra I i ∈ U) :
    (K ∩ U).Nonempty := by
  by_contra hn
  let V := U ∪ range (M.extra I)
  have hv : IsOpen V := by
    have ho := (M.openZ I).mp hu
    have he : M.core I ⁻¹' V = M.core I ⁻¹' U := by
      ext x
      exact ⟨fun h ↦ h.resolve_right fun ⟨j, hj⟩ ↦ M.core_ne_extra I x j hj.symm, Or.inl⟩
    rw [M.openZ, he]
    exact ⟨ho.1, fun _ _ ↦ ho.2 i hp⟩
  let A := K ∩ Vᶜ
  have ha : A ⊆ range (M.core I) := by
    intro z hz
    rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨j, rfl⟩
    · exact mem_range_self y
    exact (hz.2 (Or.inr (mem_range_self j))).elim
  have hkk : IsCompact (M.core I ⁻¹' A) := by
    rw [(M.core_open I).toIsEmbedding.isCompact_iff, image_preimage_eq_of_subset ha]
    exact hk.inter_right hv.isClosed_compl
  have hf : (M.core I ⁻¹' A).Finite := by
    refine (((M.openZ I).mp hu).2 i hp _ hkk).subset fun x hx ↦ ⟨hx, fun h ↦ ?_⟩
    exact hx.2 (Or.inl h)
  have hf' : A.Finite := image_preimage_eq_of_subset ha ▸ hf.image _
  apply hi
  refine (hf'.union (finite_range (M.extra I))).subset fun z hz ↦ or_iff_not_imp_right.mpr ?_
  exact fun h ↦ ⟨hz, fun h' ↦ h'.elim (fun hu ↦ hn ⟨z, hz, hu⟩) h⟩

private theorem preserves_core [Finite I] (e : M.Z I ≃ₜ M.Z I)
    (y : M.Y) : ∃ z, e (M.core I y) = M.core I z := by
  rcases M.casesZ I (e (M.core I y)) with hi | ⟨i, hi⟩
  · exact hi
  exfalso
  have hk : IsCompact (M.B 1) := M.compact_iff.mpr (block_small _)
  have hn : ¬ (univ : Set M.Y) ⊆ M.B 1 := by
    intro h
    exact M.noncompactY ⟨(eq_univ_of_forall fun x ↦ h (mem_univ x)) ▸ hk⟩
  obtain ⟨z, _, hz⟩ := not_subset.mp hn
  obtain ⟨f, hf, _⟩ := M.sharpY.out y z
  have ho : IsOpen (M.B 1)ᶜ :=
    ((M.original_open.mp (block_closed M.labels M.fc 1).isOpen_compl).1)
  let g := e ∘ M.core I ∘ f.symm
  have hg : IsOpenEmbedding g :=
    e.isOpenEmbedding.comp ((M.core_open I).comp f.symm.isOpenEmbedding)
  have hi' : M.extra I i ∈ g '' (M.B 1)ᶜ :=
    ⟨z, hz, by simp [g, ← hf, hi]⟩
  obtain ⟨_, ⟨a, ha, rfl⟩, b, hb, he⟩ := M.adheres I (hk.image hg.continuous)
    ((show (M.B 1).Infinite from block_inf M.labels 1).image hg.injective.injOn)
    (hg.isOpenMap _ ho) hi'
  exact hb (hg.injective he ▸ ha)

private theorem preserves_extra [Finite I] (e : M.Z I ≃ₜ M.Z I)
    (i : I) : ∃ j, e (M.extra I i) = M.extra I j := by
  rcases M.casesZ I (e (M.extra I i)) with ⟨y, hy⟩ | hj
  · obtain ⟨z, hz⟩ := M.preserves_core I e.symm y
    exact (M.core_ne_extra I z i (hz.symm.trans (e.symm_apply_eq.mpr hy.symm))).elim
  exact hj

/-- Every homeomorphism acts separately on the original and added points. -/
theorem exists_lift [Finite I] (e : M.Z I ≃ₜ M.Z I) : ∃ f σ, e = M.lift I f σ := by
  choose f hf using M.preserves_core I e
  choose g hg using M.preserves_core I e.symm
  choose σ hσ using M.preserves_extra I e
  choose τ hτ using M.preserves_extra I e.symm
  have hc {f : M.Y → M.Y} {e : M.Z I ≃ₜ M.Z I}
      (hf : ∀ y, e (M.core I y) = M.core I (f y)) : Continuous f := by
    rw [(M.core_open I).toIsEmbedding.continuous_iff]
    exact (show M.core I ∘ f = e ∘ M.core I from (funext hf).symm) ▸
      e.continuous.comp (M.core_open I).continuous
  let F : M.Y ≃ₜ M.Y :=
    { toFun := f
      invFun := g
      left_inv y := M.core_inj I (by rw [← hg, ← hf, e.symm_apply_apply])
      right_inv y := M.core_inj I (by rw [← hf, ← hg, e.apply_symm_apply])
      continuous_toFun := hc hf
      continuous_invFun := hc hg }
  let s : Equiv.Perm I :=
    { toFun := σ
      invFun := τ
      left_inv i := M.extra_inj I (by rw [← hτ, ← hσ, e.symm_apply_apply])
      right_inv i := M.extra_inj I (by rw [← hσ, ← hτ, e.apply_symm_apply]) }
  refine ⟨F, s, Homeomorph.ext fun z ↦ ?_⟩
  rcases M.casesZ I z with ⟨y, rfl⟩ | ⟨i, rfl⟩
  · exact hf y
  exact hσ i

end TopologyByExample.Spaces.Incidence.Model

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.UltrafilterIncidence
section _Consolidated_002

/-!
# A hyperconnected incidence space with finite compact sets

Choose a free ultrafilter on the label set S. Give each block aS the
translated ultrafilter. Adjoin a set I of optional extra points to every
block. A nonempty open set must belong to the ultrafilter of each block
it meets, and to all but finitely many block ultrafilters.

A set avoided by every ultrafilter is closed and discrete. Every infinite
set contains an infinite such subset. Indeed, if a block ultrafilter sees
the set, split its intersection with the block into two infinite parts.
One part is avoided by this ultrafilter and both parts are avoided by all
the others, since translates of S are almost disjoint.

Each enlarged block is closed and irreducible. Conversely any infinite
closed irreducible set contains a block, since otherwise the set would be
avoided by every ultrafilter. Hence every homeomorphism permutes the blocks.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.Model

variable (M : Model) (I : Type)

/-- Points of the ultrafilter incidence space. -/
def W := M.Y ⊕ I

/-- The original group points. -/
def coreW (x : M.Y) : M.W I := (Sum.inl x : M.Y ⊕ I)

/-- The points common to all enlarged blocks. -/
def extraW (i : I) : M.W I := (Sum.inr i : M.Y ⊕ I)

/-- A block enlarged by the common points. -/
def blockW (a : M.G) := M.coreW I '' M.B a ∪ range (M.extraW I)

/-- The group points are distinct. -/
theorem coreW_inj : Function.Injective (M.coreW I) := fun _ _ h ↦ Sum.inl.inj h

/-- The extra points are distinct. -/
theorem extraW_inj : Function.Injective (M.extraW I) := fun _ _ h ↦ Sum.inr.inj h

/-- Group points and extra points are distinct. -/
theorem coreW_ne_extraW (x : M.Y) (i : I) : M.coreW I x ≠ M.extraW I i := by
  intro h
  change (Sum.inl x : M.Y ⊕ I) = Sum.inr i at h
  cases h

/-- Every point is a group point or an extra point. -/
theorem casesW (z : M.W I) : (∃ y, z = M.coreW I y) ∨ (∃ i, z = M.extraW I i) := by
  change M.Y ⊕ I at z
  cases z with
  | inl y => exact Or.inl ⟨y, rfl⟩
  | inr i => exact Or.inr ⟨i, rfl⟩

/-- On group points the old block membership test applies. -/
@[simp] theorem coreW_mem (x : M.Y) (a : M.G) :
    M.coreW I x ∈ M.blockW I a ↔ x ∈ M.B a := by
  refine ⟨?_, fun h ↦ Or.inl (mem_image_of_mem _ h)⟩
  rintro (⟨y, hy, he⟩ | ⟨i, hi⟩)
  · exact M.coreW_inj I he ▸ hy
  exact (M.coreW_ne_extraW I x i hi.symm).elim

/-- All extra points belong to every block. -/
theorem extraW_mem (i : I) (a : M.G) : M.extraW I i ∈ M.blockW I a :=
  Or.inr (mem_range_self i)

instance : Infinite (M.W I) :=
  have : Infinite M.Y := inferInstanceAs (Infinite M.X)
  Infinite.of_injective _ (M.coreW_inj I)

/-- A free ultrafilter on the labels. -/
def freeW : Ultrafilter M.S :=
  have : Infinite M.S := M.labels.infinite.to_subtype
  Ultrafilter.of cofinite

/-- Trace a set on the translate of S by a. -/
def traceW (a : M.G) (U : Set (M.W I)) : Set M.S :=
  {s | M.coreW I (M.pt (a * s.val)) ∈ U}

instance : TopologicalSpace (M.W I) where
  IsOpen U := (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW
  isOpen_univ := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ univ_mem, fun _ _ _ _ ↦ univ_mem⟩
  isOpen_inter U V hu hv := by
    constructor
    · rintro ⟨x, hx, hy⟩
      filter_upwards [hu.1 ⟨x, hx⟩, hv.1 ⟨x, hy⟩] with a ha hb
      exact inter_mem ha hb
    rintro a x ⟨hx, hy⟩ hm
    exact inter_mem (hu.2 a x hx hm) (hv.2 a x hy hm)
  isOpen_sUnion S hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      filter_upwards [(hs U hu).1 ⟨x, hx⟩] with a ha
      exact mem_of_superset ha fun _ hy ↦ subset_sUnion_of_mem hu hy
    rintro a x ⟨U, hu, hx⟩ hm
    exact mem_of_superset ((hs U hu).2 a x hx hm) fun _ hy ↦ subset_sUnion_of_mem hu hy

private theorem openW {U : Set (M.W I)} : IsOpen U ↔
    (U.Nonempty → ∀ᶠ a in cofinite, M.traceW I a U ∈ M.freeW) ∧
    ∀ a, ∀ x ∈ U, x ∈ M.blockW I a → M.traceW I a U ∈ M.freeW := Iff.rfl

private theorem sparse {A : Set (M.W I)} (h : ∀ a, M.traceW I a Aᶜ ∈ M.freeW) :
    IsClosed A ∧ IsDiscrete A := by
  have ho {U : Set (M.W I)} (hu : U ⊆ A) : IsOpen Uᶜ := by
    have hal (a : M.G) : M.traceW I a Uᶜ ∈ M.freeW :=
      mem_of_superset (h a) fun _ hs ↦ compl_subset_compl.mpr hu hs
    exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall hal, fun a _ _ _ ↦ hal a⟩
  refine ⟨isOpen_compl_iff.mp (ho Subset.rfl), isDiscrete_iff_forall_mem_exists_isOpen.mpr ?_⟩
  intro x hx
  refine ⟨(A \ {x})ᶜ, ho sdiff_subset, ?_⟩
  ext y
  exact ⟨fun hy ↦ by_contra fun hn ↦ hy.1 ⟨hy.2, hn⟩, by
    rintro rfl
    exact ⟨fun h ↦ h.2 rfl, hx⟩⟩

private theorem avoid_finite {A : Set (M.W I)} (a : M.G)
    (h : (M.traceW I a A).Finite) : M.traceW I a Aᶜ ∈ M.freeW := by
  have : Infinite M.S := M.labels.infinite.to_subtype
  exact Ultrafilter.of_le cofinite (show (M.traceW I a A)ᶜ ∈ cofinite by simpa)

private theorem coord_inj (a : M.G) :
    Function.Injective fun s : M.S ↦ M.coreW I (M.pt (a * s.val)) := by
  intro x y h
  exact Subtype.ext (mul_left_cancel (congrArg (fun z ↦ (M.old z).val) (M.coreW_inj I h)))

instance : T1Space (M.W I) where
  t1 z := (M.sparse I (A := {z}) fun a ↦ M.avoid_finite I a
    ((finite_singleton z).preimage (M.coord_inj I a).injOn)).1

private theorem memW (a : M.G) (s : M.S) :
    M.coreW I (M.pt (a * s.val)) ∈ M.blockW I a := by
  rw [M.coreW_mem]
  change a⁻¹ * (a * s.val) ∈ M.S
  simp

private theorem outsideW {a b : M.G} (hne : a ≠ b) :
    M.traceW I a (M.blockW I b)ᶜ ∈ M.freeW := by
  apply M.avoid_finite
  have hf : (M.B a ∩ M.B b).Finite := block_inter M.labels M.fc hne
  have hinj : Function.Injective fun s : M.S ↦ M.pt (a * s.val) :=
    fun _ _ h ↦ M.coord_inj I a (congrArg (M.coreW I) h)
  exact (hf.preimage hinj.injOn).subset fun s hs ↦
    ⟨(M.coreW_mem I _ a).mp (M.memW I a s), (M.coreW_mem I _ b).mp hs⟩

private theorem meetW {U V : Set (M.W I)} (a : M.G)
    (hu : M.traceW I a U ∈ M.freeW) (hv : M.traceW I a V ∈ M.freeW) :
    (M.blockW I a ∩ (U ∩ V)).Nonempty := by
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (inter_mem hu hv)
  exact ⟨_, M.memW I a s, hs⟩

/-- Two nonempty open sets share a large trace on some block. -/
theorem hyperconnectedW : PreirreducibleSpace (M.W I) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩
    obtain ⟨a, ha, hb⟩ := ((((M.openW I).mp hu).1 ⟨x, hx⟩).and
      (((M.openW I).mp hv).1 ⟨y, hy⟩)).exists
    obtain ⟨z, _, hz⟩ := M.meetW I a ha hb
    exact ⟨z, trivial, hz⟩

/-- The original group points form an open set. -/
theorem coreW_open : IsOpen (range (M.coreW I)) := by
  have ht (a : M.G) : M.traceW I a (range (M.coreW I)) ∈ M.freeW :=
    mem_of_superset univ_mem fun _ _ ↦ mem_range_self _
  exact (M.openW I).mpr ⟨fun _ ↦ Eventually.of_forall ht, fun a _ _ _ ↦ ht a⟩

/-- Any nonempty set of all extra points fails to be open. -/
theorem not_open_extraW [Nonempty I] : ¬ IsOpen (range (M.extraW I)) := by
  intro ho
  obtain ⟨i⟩ := ‹Nonempty I›
  have h := ((M.openW I).mp ho).2 1 _ (mem_range_self i) (M.extraW_mem I i 1)
  obtain ⟨s, j, h'⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) h
  exact M.coreW_ne_extraW I _ _ h'.symm

/-- Hyperconnected spaces are connected when nonempty. -/
theorem preconnectedW : PreconnectedSpace (M.W I) :=
  have := M.hyperconnectedW I
  inferInstance

/-- Distinct points cannot be separated. -/
theorem notT2W : ¬ T2Space (M.W I) := by
  intro h
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (M.W I)
  obtain ⟨U, V, hu, hv, hx, hy, hd⟩ := t2_separation hxy
  obtain ⟨z, _, hz, hw⟩ := (M.hyperconnectedW I).isPreirreducible_univ
    U V hu hv ⟨x, trivial, hx⟩ ⟨y, trivial, hy⟩
  exact disjoint_left.mp hd hz hw

private theorem split {K : Set (M.W I)} (hi : K.Infinite) :
    ∃ A ⊆ K, A.Infinite ∧ ∀ a, M.traceW I a Aᶜ ∈ M.freeW := by
  by_cases h : ∀ a, M.traceW I a Kᶜ ∈ M.freeW
  · exact ⟨K, Subset.rfl, hi, h⟩
  obtain ⟨a, ha⟩ := not_forall.mp h
  have hinf : (M.traceW I a K).Infinite := fun hf ↦ ha (M.avoid_finite I a hf)
  let v := hinf.natEmbedding _
  let f (n : ℕ) := M.coreW I (M.pt (a * (v n).val.val))
  have hf : Function.Injective f := fun _ _ h ↦ v.injective
    (Subtype.ext (M.coord_inj I a h))
  have hm (n : ℕ) : f n ∈ K := (v n).property
  have hex : ∃ g : ℕ → ℕ, Function.Injective g ∧
      M.traceW I a (range (f ∘ g))ᶜ ∈ M.freeW := by
    let A := range (fun n ↦ f (2 * n))
    rcases M.freeW.mem_or_compl_mem (M.traceW I a A) with ht | ht
    · refine ⟨fun n ↦ 2 * n + 1, by intro i j h; dsimp at h; omega, mem_of_superset ht ?_⟩
      rintro s ⟨n, hn⟩ ⟨m, hm⟩
      have : 2 * m + 1 = 2 * n := hf (hm.trans hn.symm)
      omega
    exact ⟨fun n ↦ 2 * n, by intro i j h; dsimp at h; omega, ht⟩
  obtain ⟨g, hg, ht⟩ := hex
  refine ⟨range (f ∘ g), range_subset_iff.mpr fun _ ↦ hm _,
    infinite_range_of_injective (hf.comp hg), ?_⟩
  intro b
  by_cases hab : b = a
  · rwa [hab]
  refine mem_of_superset (M.outsideW I hab) ?_
  rintro s hs ⟨n, hn⟩
  exact hs (hn ▸ M.memW I a (v (g n)).val)

/-- Every infinite subset contains an infinite closed discrete set. -/
theorem compactW {K : Set (M.W I)} (hk : IsCompact K) : K.Finite := by
  by_contra hi
  obtain ⟨A, ha, hinf, ht⟩ := M.split I hi
  obtain ⟨hc, hd⟩ := M.sparse I ht
  exact hinf ((show IsCompact A from (inter_eq_self_of_subset_right ha) ▸
    hk.inter_right hc).finite hd)

/-- The space is infinite and has only finite compact subsets. -/
theorem noncompactW : ¬ CompactSpace (M.W I) :=
  fun _ ↦ infinite_univ (M.compactW I isCompact_univ)

private theorem blockW_closed (a : M.G) : IsClosed (M.blockW I a) := by
  rw [← isOpen_compl_iff, M.openW]
  refine ⟨fun _ ↦ (eventually_cofinite_ne a).mono fun _ h ↦ M.outsideW I h, ?_⟩
  intro b x hx hb
  exact M.outsideW I (by rintro rfl; exact hx hb)

private theorem blockW_inf (a : M.G) : (M.blockW I a).Infinite :=
  Set.Infinite.mono subset_union_left
    ((show (M.B a).Infinite from block_inf M.labels a).image (M.coreW_inj I).injOn)

private theorem blockW_irred (a : M.G) : IsPreirreducible (M.blockW I a) := by
  rintro U V hu hv ⟨x, hx, hxu⟩ ⟨y, hy, hyv⟩
  exact M.meetW I a (((M.openW I).mp hu).2 a x hxu hx) (((M.openW I).mp hv).2 a y hyv hy)

private theorem blockW_antichain {a b : M.G} (h : M.blockW I a ⊆ M.blockW I b) : a = b := by
  by_contra hn
  obtain ⟨s, hs⟩ := Filter.nonempty_of_mem (f := (M.freeW : Filter M.S)) (M.outsideW I hn)
  exact hs (h (M.memW I a s))

private theorem contains_blockW {A : Set (M.W I)} (hi : A.Infinite)
    (hc : IsClosed A) (hr : IsPreirreducible A) : ∃ a, M.blockW I a ⊆ A := by
  by_contra! h
  have ht (a : M.G) : M.traceW I a Aᶜ ∈ M.freeW := by
    obtain ⟨x, hx, hx'⟩ := not_subset.mp (h a)
    exact ((M.openW I).mp hc.isOpen_compl).2 a x hx' hx
  obtain ⟨x, hx, y, hy, hn⟩ := hi.nontrivial
  have hd := (M.sparse I ht).2
  obtain ⟨U, hu, hU⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd x hx
  obtain ⟨V, hv, hV⟩ := isDiscrete_iff_forall_mem_exists_isOpen.mp hd y hy
  have hxu : x ∈ U ∩ A := hU.symm ▸ mem_singleton x
  have hyv : y ∈ V ∩ A := hV.symm ▸ mem_singleton y
  obtain ⟨z, hz, hzu, hzv⟩ := hr U V hu hv ⟨x, hx, hxu.1⟩ ⟨y, hy, hyv.1⟩
  have he : z ∈ U ∩ A := ⟨hzu, hz⟩
  have he' : z ∈ V ∩ A := ⟨hzv, hz⟩
  rw [hU] at he
  rw [hV] at he'
  exact hn ((show z = x from he).symm.trans he')

/-- Homeomorphisms permute the enlarged blocks. -/
theorem map_blockW (e : M.W I ≃ₜ M.W I) (a : M.G) :
    ∃ b, e '' M.blockW I a = M.blockW I b := by
  have step (f : M.W I ≃ₜ M.W I) (g : M.G) : ∃ b, M.blockW I b ⊆ f '' M.blockW I g :=
    M.contains_blockW I ((M.blockW_inf I g).image f.injective.injOn)
      (f.isClosedMap _ (M.blockW_closed I g))
      ((M.blockW_irred I g).image _ f.continuous.continuousOn)
  obtain ⟨b, hb⟩ := step e a
  obtain ⟨c, hc⟩ := step e.symm b
  rw [e.image_symm] at hc
  have he := M.blockW_antichain I (a := c) (b := a) (by
    intro z hz
    obtain ⟨w, hw, hwz⟩ := hb (hc hz)
    exact e.injective hwz ▸ hw)
  subst c
  exact ⟨b, Subset.antisymm (image_subset_iff.mpr hc) hb⟩

/-- A translation carries each labelled ultrafilter to the translated block. -/
theorem contW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) :
    Continuous (X := M.W I) (Y := M.W I) (Equiv.sumCongr f.toEquiv σ) := by
  let F : M.W I → M.W I := Equiv.sumCongr f.toEquiv σ
  obtain ⟨g, hg⟩ := M.shiftY f
  have trace (a : M.G) (U : Set (M.W I)) :
      M.traceW I a (F ⁻¹' U) = M.traceW I (g * a) U := by
    ext s
    change M.coreW I (f (M.pt (a * s.val))) ∈ U ↔ M.coreW I (M.pt (g * a * s.val)) ∈ U
    rw [hg]
    change M.coreW I (M.pt (g * (a * s.val))) ∈ U ↔ _
    rw [mul_assoc]
  have maps (a : M.G) : MapsTo F (M.blockW I a) (M.blockW I (g * a)) := by
    intro x hx
    rcases M.casesW I x with ⟨y, rfl⟩ | ⟨i, rfl⟩
    · change M.coreW I (f y) ∈ M.blockW I (g * a)
      rw [M.coreW_mem, hg]
      change (g * a)⁻¹ * (g * (M.old y).val) ∈ M.S
      simpa [mul_assoc] using (show a⁻¹ * (M.old y).val ∈ M.S from (M.coreW_mem I _ _).mp hx)
    exact M.extraW_mem I (σ i) _
  apply continuous_def.mpr
  intro U hu
  change IsOpen (F ⁻¹' U)
  rw [M.openW] at hu ⊢
  constructor
  · rintro ⟨x, hx⟩
    have hinj : Function.Injective fun a ↦ g * a := fun _ _ h ↦ mul_left_cancel h
    filter_upwards [hinj.tendsto_cofinite.eventually (hu.1 ⟨F x, hx⟩)] with a ha
    rwa [trace]
  intro a x hx ha
  rw [trace]
  exact hu.2 _ (F x) hx (maps a ha)

/-- A group translation and any permutation of the extra points act together. -/
def liftW (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) : M.W I ≃ₜ M.W I where
  toEquiv := Equiv.sumCongr f.toEquiv σ
  continuous_toFun := M.contW I f σ
  continuous_invFun := M.contW I f.symm σ.symm

/-- The action on group points is the given translation. -/
@[simp] theorem liftW_core (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (y : M.Y) :
    M.liftW I f σ (M.coreW I y) = M.coreW I (f y) := rfl

/-- The action on extra points is the given permutation. -/
@[simp] theorem liftW_extra (f : M.Y ≃ₜ M.Y) (σ : Equiv.Perm I) (i : I) :
    M.liftW I f σ (M.extraW I i) = M.extraW I (σ i) := rfl

end TopologyByExample.Spaces.Incidence.Model

end
end _Consolidated_002
