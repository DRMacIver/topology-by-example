/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.NoncompactIncidence
import all TopologyByExample.Spaces.IncidenceTopology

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
