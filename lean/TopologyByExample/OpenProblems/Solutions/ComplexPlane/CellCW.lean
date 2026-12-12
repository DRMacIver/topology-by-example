/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Theorems.CWCompactTheorems
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Extending a finite CW structure across one cell

A characteristic disk with embedded interior extends any finite CW structure
on the complement whose cells have strictly smaller dimension. In particular
this gives a three-cell structure when a four-cell is attached to a two-sphere.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Topology Metric Function

namespace TopologyByExample.ComplexPlane

open CWComplexes
variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z]
  {S : Set Y} {d n : ℕ}

private def intoAmbient [Nonempty Z] {f : Z → Y} (h : IsEmbedding f)
    (p : PartialEquiv (Fin n → ℝ) Z) : PartialEquiv (Fin n → ℝ) Y where
  toFun := f ∘ p
  invFun := p.symm ∘ invFun f
  source := p.source
  target := f '' p.target
  map_source' x hx := mem_image_of_mem f (p.map_source hx)
  map_target' := by
    rintro _ ⟨z, hz, rfl⟩
    rw [comp_apply, leftInverse_invFun h.injective]
    exact p.map_target hz
  left_inv' x hx := by
    rw [comp_apply, comp_apply, leftInverse_invFun h.injective]
    exact p.left_inv hx
  right_inv' := by
    rintro _ ⟨z, hz, rfl⟩
    rw [comp_apply, comp_apply, leftInverse_invFun h.injective, p.right_inv hz]

private theorem intoAmbient_symm [Nonempty Z] {f : Z → Y} (h : IsEmbedding f)
    {p : PartialEquiv (Fin n → ℝ) Z} (hp : ContinuousOn p.symm p.target) :
    ContinuousOn (intoAmbient h p).symm (intoAmbient h p).target := by
  have hc : ContinuousOn (invFun f) (range f) :=
    h.isInducing.continuousOn_iff.mpr (continuousOn_id.congr fun _ hx ↦ invFun_eq hx)
  apply hp.comp (hc.mono (image_subset_range f p.target))
  rintro _ ⟨z, hz, rfl⟩
  rwa [leftInverse_invFun h.injective]

private def diskMap (a : CellAttach Y S d) (v : Fin d → ℝ) : Y := by
  classical
  exact if h : v ∈ closedBall 0 1 then a.φ ⟨v, h⟩ else a.φ ⟨0, mem_closedBall_self zero_le_one⟩

private theorem diskMap_eq (a : CellAttach Y S d) {v : Fin d → ℝ}
    (h : v ∈ closedBall 0 1) : diskMap a v = a.φ ⟨v, h⟩ := by
  simp [diskMap, h]

private theorem diskMap_open (a : CellAttach Y S d) (v : ball (0 : Fin d → ℝ) 1) :
    diskMap a v.val = (a.eBall v).val :=
  (diskMap_eq a (ball_subset_closedBall v.prop)).trans (a.eBall_eq v).symm

private def topMap (a : CellAttach Y S d) : PartialEquiv (Fin d → ℝ) Y := by
  classical
  exact {
    toFun := diskMap a
    invFun := fun y ↦ if h : y ∈ Sᶜ then (a.eBall.symm ⟨y, h⟩).val else 0
    source := ball 0 1
    target := Sᶜ
    map_source' := fun v hv ↦ by
      rw [diskMap_open a ⟨v, hv⟩]
      exact (a.eBall _).property
    map_target' := fun y hy ↦ by
      rw [dite_eq_left hy]
      exact (a.eBall.symm _).property
    left_inv' := fun v hv ↦ by
      have h := diskMap_open a ⟨v, hv⟩
      simp only [h, dite_eq_left (a.eBall _).property, Subtype.coe_eta, Homeomorph.symm_apply_apply]
    right_inv' := fun y hy ↦ by
      rw [dite_eq_left hy, diskMap_open, Homeomorph.apply_symm_apply]
  }

private theorem topMap_cont (a : CellAttach Y S d) :
    ContinuousOn (topMap a) (closedBall 0 1) := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  have he : (closedBall 0 1).domRestrict (topMap a) = a.φ := funext fun v ↦ diskMap_eq a v.prop
  rw [he]
  exact a.φ.continuous

private theorem topMap_inv_cont (a : CellAttach Y S d) :
    ContinuousOn (topMap a).symm (topMap a).target := by
  apply continuousOn_iff_continuous_domRestrict.mpr
  classical
  have he : (Sᶜ : Set Y).domRestrict (topMap a).symm = Subtype.val ∘ a.eBall.symm := by
    funext y
    change (if h : y.val ∈ Sᶜ then (a.eBall.symm ⟨y.val, h⟩).val else 0) = _
    rw [dite_eq_left y.prop]
    rfl
  exact he.symm ▸ (continuous_subtypeVal.comp a.eBall.symm.continuous)

/-- Attach a higher-dimensional disk to a finite CW structure through a closed embedding
whose image is the complement of the open cell. -/
theorem extend_cw {Y Z : Type} [TopologicalSpace Y] [T2Space Y] [TopologicalSpace Z]
    [Nonempty Z] [CWComplex (univ : Set Z)] {S : Set Y} {d : ℕ} (a : CellAttach Y S d)
    {f : Z → Y} (hf : IsEmbedding f) (hs : range f = S)
    (hfin : ∀ n, Finite (RelCWComplex.cell (univ : Set Z) n))
    (hbound : ∀ n, RelCWComplex.cell (univ : Set Z) n → n < d) : CWComplexSpace Y := by
  classical
  let C := (univ : Set Z)
  let I (n : ℕ) := RelCWComplex.cell C n ⊕ PLift (n = d)
  let M (n : ℕ) : I n → PartialEquiv (Fin n → ℝ) Y
    | .inl i => intoAmbient hf (RelCWComplex.map n i)
    | .inr j => j.down.symm ▸ topMap a
  have hcov (y : Y) (hy : y ∈ S) :
      ∃ n < d, ∃ i : I n, y ∈ M n i '' closedBall 0 1 := by
    rw [← hs] at hy
    obtain ⟨z, rfl⟩ := hy
    have hz : z ∈ ⋃ n, ⋃ j, RelCWComplex.closedCell (C := C) n j := by
      rw [CWComplex.union]
      exact mem_univ _
    obtain ⟨n, i, x, hx, rfl⟩ := mem_iUnion₂.mp hz
    exact ⟨n, hbound n i, .inl i, x, hx, rfl⟩
  have hd (n : ℕ) (i : RelCWComplex.cell C n) :
      Disjoint (M n (.inl i) '' ball 0 1) (topMap a '' ball 0 1) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, _, rfl⟩ ⟨y, hy, he⟩
    have ht := (topMap a).map_source hy
    rw [he] at ht
    apply ht
    rw [← hs]
    exact ⟨_, rfl⟩
  refine ⟨inferInstance, ⟨CWComplex.mkFinite univ I M ?_ ?_ ?_ ?_ ?_ ?_ ?_ ?_⟩⟩
  · filter_upwards [Filter.eventually_gt_atTop d] with n hn
    constructor
    rintro (i | ⟨⟨he⟩⟩)
    · exact (not_lt.mpr hn.le) (hbound n i)
    · exact hn.ne he.symm
  · intro n
    have : Finite (RelCWComplex.cell C n) := hfin n
    exact inferInstanceAs (Finite (RelCWComplex.cell C n ⊕ PLift (n = d)))
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact RelCWComplex.source_eq n i
    · subst n
      rfl
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact hf.continuous.comp_continuousOn (RelCWComplex.continuousOn n i)
    · subst n
      exact topMap_cont a
  · rintro n (i | ⟨⟨he⟩⟩)
    · exact intoAmbient_symm hf (RelCWComplex.continuousOn_symm n i)
    · subst n
      exact topMap_inv_cont a
  · rintro ⟨n, i | ⟨⟨he⟩⟩⟩ _ ⟨m, j | ⟨⟨he'⟩⟩⟩ _ hne
    · have hne' : (⟨n, i⟩ : Σ n, RelCWComplex.cell C n) ≠ ⟨m, j⟩ := by
        intro he
        cases he
        exact hne rfl
      change Disjoint ((f ∘ RelCWComplex.map n i) '' ball 0 1)
        ((f ∘ RelCWComplex.map m j) '' ball 0 1)
      rw [image_comp, image_comp]
      exact disjoint_image_of_injective hf.injective
        (CWComplex.pairwiseDisjoint (C := C) (D := ∅) (mem_univ _) (mem_univ _) hne')
    · subst m
      exact hd n i
    · subst n
      exact (hd m j).symm
    · subst n m
      exact (hne rfl).elim
  · rintro n (i | ⟨⟨he⟩⟩) v hv
    · obtain ⟨J, hJ⟩ := CWComplex.mapsTo n i
      obtain ⟨m, hm, hw⟩ := mem_iUnion₂.mp (hJ hv)
      obtain ⟨j, _, x, hx, heq⟩ := mem_iUnion₂.mp hw
      exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨.inl j, x, hx, congrArg f heq⟩⟩
    · subst n
      have ht : topMap a v ∈ S := by
        change diskMap a v ∈ S
        rw [diskMap_eq a (sphere_subset_closedBall hv)]
        exact a.sphere_subset _ hv
      obtain ⟨m, hm, j, hj⟩ := hcov _ ht
      exact mem_iUnion₂.mpr ⟨m, hm, mem_iUnion.mpr ⟨j, hj⟩⟩
  · apply eq_univ_of_forall
    intro y
    by_cases hy : y ∈ S
    · obtain ⟨n, _, i, hi⟩ := hcov _ hy
      exact mem_iUnion₂.mpr ⟨n, i, hi⟩
    · have ht : y ∈ (topMap a).target := hy
      exact mem_iUnion₂.mpr ⟨d, .inr ⟨rfl⟩, (topMap a).symm y,
        ball_subset_closedBall ((topMap a).map_target ht), (topMap a).right_inv ht⟩

/-- The two-sphere with one four-cell attached admits a finite CW structure. -/
theorem sphere_attach_cw {Y : Type} [TopologicalSpace Y] [T2Space Y] {S : Set Y}
    (e : S ≃ₜ EuclSphere 2) (a : CellAttach Y S 4) : CWComplexSpace Y := by
  let : CWComplex (univ : Set (EuclSphere 2)) := CWManifolds.euclSphereCWComplex 2 (by decide)
  let f : EuclSphere 2 → Y := Subtype.val ∘ e.symm
  have hf : IsEmbedding f := IsEmbedding.subtypeVal.comp e.symm.isEmbedding
  have hs : range f = S := by
    rw [show f = Subtype.val ∘ e.symm from rfl, range_comp, e.symm.surjective.range_eq,
      image_univ, Subtype.range_val]
  have : Nonempty (EuclSphere 2) := ⟨CWManifolds.euclSphereSouthPole 2⟩
  apply extend_cw a hf hs
  · intro n
    exact inferInstanceAs (Finite (PLift (n = 0 ∨ n = 2)))
  · intro n i
    have hi : n = 0 ∨ n = 2 := (show PLift (n = 0 ∨ n = 2) from i).down
    omega

end TopologyByExample.ComplexPlane
