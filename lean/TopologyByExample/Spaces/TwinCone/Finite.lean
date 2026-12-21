/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TwinCone.Disk
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.LeafBundle003

/-!
# Finite covering dimension of the split disk

Each finite open cover needs only finitely many direction coordinates.
For a fixed projection all but at most one of those directions are forced,
so their sum records all the remaining information in one complex number.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.TwinCone

open FilippovDiskConstructions

private theorem continuous_direction (p : centres) :
    Continuous (fun x : Disk ↦ x.val.2 p) :=
  (continuous_apply p).comp (continuous_snd.comp continuous_subtypeVal)

private noncomputable def record (F : Finset centres) (x : Disk) : ℂ × ℂ :=
  ((proj x).val, ∑ p ∈ F, (x.val.2 p).val)

private theorem continuous_record (F : Finset centres) : Continuous (record F) :=
  (continuous_subtypeVal.comp continuous_proj).prodMk
    (continuous_finsetSum F fun p _ ↦ continuous_subtypeVal.comp (continuous_direction p))

private theorem direction_eq {x y : Disk} {p : centres}
    (h : (proj x).val = (proj y).val) (hp : (proj x).val ≠ p.val) :
    x.val.2 p = y.val.2 p := by
  have hp' : (proj y).val ≠ p.val := h ▸ hp
  rw [coord_eq_unitDir x p hp, coord_eq_unitDir y p hp']
  exact Subtype.ext (by simp only [unitDir, show x.val.1.val = y.val.1.val from h])

private theorem direction_eq_of_record_eq {F : Finset centres} {x y : Disk}
    (h : record F x = record F y) {p : centres} (hp : p ∈ F) :
    x.val.2 p = y.val.2 p := by
  classical
  have hxy : (proj x).val = (proj y).val := congrArg Prod.fst h
  by_cases hxp : (proj x).val = p.val
  · have he : ∑ q ∈ F.erase p, (x.val.2 q).val = ∑ q ∈ F.erase p, (y.val.2 q).val := by
      refine Finset.sum_congr rfl fun q hq ↦ congrArg Subtype.val (direction_eq hxy ?_)
      exact fun hq' ↦ (Finset.mem_erase.mp hq).1 (Subtype.ext (hq'.symm.trans hxp))
    have hs : ∑ q ∈ F, (x.val.2 q).val = ∑ q ∈ F, (y.val.2 q).val := congrArg Prod.snd h
    rw [← Finset.add_sum_erase _ _ hp, ← Finset.add_sum_erase _ _ hp, he] at hs
    exact Subtype.ext (add_right_cancel hs)
  exact direction_eq hxy hxp

/-- A tuple of points with common projection missing the respective cover members
must have two entries differing at one of finitely many centres. -/
private theorem finite_directions {m : ℕ} (U : Fin m → Set Disk)
    (ho : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ F : Finset centres, ∀ t : Fin m → Disk, (∀ i, t i ∉ U i) →
      (∀ i j, proj (t i) = proj (t j)) →
      ∃ p ∈ F, ∃ i j, (t i).val.2 p ≠ (t j).val.2 p := by
  let A : Set (Fin m → Disk) := (⋂ i, {t | t i ∉ U i}) ∩
    (⋂ i, ⋂ j, {t | proj (t i) = proj (t j)})
  have hA : IsClosed A := by
    refine IsClosed.inter (isClosed_iInter fun i ↦ ?_)
      (isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ ?_)
    · change IsClosed ((fun t : Fin m → Disk ↦ t i) ⁻¹' (U i)ᶜ)
      exact (ho i).isClosed_compl.preimage (continuous_apply i)
    · exact isClosed_eq (continuous_proj.comp (continuous_apply i))
        (continuous_proj.comp (continuous_apply j))
  let V (p : centres) : Set (Fin m → Disk) := ⋃ i, ⋃ j, {t | (t i).val.2 p ≠ (t j).val.2 p}
  have hV (p : centres) : IsOpen (V p) := by
    refine isOpen_iUnion fun i ↦ isOpen_iUnion fun j ↦ ?_
    exact (isClosed_eq ((continuous_direction p).comp (continuous_apply i))
      ((continuous_direction p).comp (continuous_apply j))).isOpen_compl
  have hcov : A ⊆ ⋃ p, V p := by
    intro t ht
    obtain ⟨j, _⟩ := mem_iUnion.mp (show origin ∈ ⋃ i, U i by rw [hc]; trivial)
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show t j ∈ ⋃ i, U i by rw [hc]; trivial)
    by_contra h
    have he : t i = t j := by
      refine Subtype.ext (Prod.ext (mem_iInter₂.mp ht.2 i j) (funext fun p ↦ ?_))
      exact by_contra fun hp ↦ h (mem_iUnion.mpr ⟨p, mem_iUnion₂.mpr ⟨i, j, hp⟩⟩)
    exact mem_iInter.mp ht.1 i (he.symm ▸ hi)
  obtain ⟨F, hF⟩ := hA.isCompact.elim_finite_subcover V hV hcov
  refine ⟨F, fun t ht he ↦ ?_⟩
  obtain ⟨p, hp, h⟩ := mem_iUnion₂.mp (hF (show t ∈ A from
    ⟨mem_iInter.mpr ht, mem_iInter₂.mpr he⟩))
  exact ⟨p, hp, mem_iUnion₂.mp h⟩

/-- The disk split at every nonzero interior point has finite covering dimension. -/
theorem diskFinite : FiniteDimensionalSpace Disk := by
  have h : EuclideanEmbeddable ℂ :=
    .of_embedding Complex.equivRealProdCLM.toHomeomorph.isEmbedding (.prod .real .real)
  have : EuclideanEmbeddable (ℂ × ℂ) := h.prod h
  obtain ⟨n, hn⟩ := (EuclideanEmbeddable.finite_dimensional (X := ℂ × ℂ)).out
  refine ⟨n, ?_⟩
  intro m U ho hc
  obtain ⟨F, hF⟩ := finite_directions U ho hc
  let W (i : Fin m) := (record F '' (U i)ᶜ)ᶜ
  have hw (i) : IsOpen (W i) :=
    ((ho i).isClosed_compl.isCompact.image (continuous_record F)).isClosed.isOpen_compl
  have hwc : (⋃ i, W i) = univ := by
    refine eq_univ_of_forall fun z ↦ ?_
    by_contra hz
    have hmiss (i) : z ∈ record F '' (U i)ᶜ :=
      by_contra fun hi ↦ hz (mem_iUnion.mpr ⟨i, hi⟩)
    choose t ht he using hmiss
    have heq (i j) : record F (t i) = record F (t j) := (he i).trans (he j).symm
    obtain ⟨p, hp, i, j, hij⟩ := hF t ht (fun i j ↦ Subtype.ext (congrArg Prod.fst (heq i j)))
    exact hij (direction_eq_of_record_eq (heq i j) hp)
  obtain ⟨V, hv, hvw, hvc, hmul⟩ := hn m W hw hwc
  refine ⟨fun i ↦ record F ⁻¹' V i, fun i ↦ (hv i).preimage (continuous_record F),
    fun i x hx ↦ ?_, ?_, fun x ↦ hmul (record F x)⟩
  · exact by_contra fun hxu ↦ hvw i hx ⟨x, hxu, rfl⟩
  · rw [← preimage_iUnion, hvc, preimage_univ]

end TopologyByExample.TwinCone
