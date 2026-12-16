/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialComplex.Basic
public import Mathlib.Analysis.Convex.StdSimplex
public import Mathlib.Topology.Homotopy.Equiv
public import TopologyByExample.Slices.FiniteT0.BundlePart03

/-!
# Elementary collapses of finite simplicial complexes

A nonempty face with just one proper coface may be removed together with that coface.
The retained subcomplex is a strong deformation retract of the barycentric realization.
The homotopy moves the minimum weight on the free face from each of its vertices to
the extra vertex of the coface. This transfer vanishes outside the removed faces.

An elementary collapse is described in J. A. Barmak and E. G. Minian,
*Simple homotopy types and finite spaces*, Adv. Math. 218 (2008), 87–104, §4.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open scoped unitInterval
open Finset Set ContinuousMap

namespace PreAbstractSimplicialComplex

variable {ι : Type*} [Fintype ι]

/-- The vertices of positive weight in a barycentric coordinate vector. -/
@[expose] def barycentricSupport (w : ι → ℝ) : Finset ι :=
  Finset.univ.filter fun a ↦ 0 < w a

@[simp]
theorem mem_barycentricSupport {w : ι → ℝ} {a : ι} :
    a ∈ barycentricSupport w ↔ 0 < w a := by
  simp [barycentricSupport]

/-- The barycentric realization of an abstract complex on a finite vertex set. -/
@[expose] def BarycentricRealization (K : PreAbstractSimplicialComplex ι) :=
  {w : ι → ℝ // (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧ barycentricSupport w ∈ K}

instance (K : PreAbstractSimplicialComplex ι) : TopologicalSpace K.BarycentricRealization :=
  inferInstanceAs (TopologicalSpace {w : ι → ℝ //
    (∀ a, 0 ≤ w a) ∧ (∑ a, w a) = 1 ∧ barycentricSupport w ∈ K})

variable [DecidableEq ι]

/-- A free face together with its unique strict coface, obtained by adjoining one vertex. -/
structure FreeFace (K : PreAbstractSimplicialComplex ι) (s : Finset ι) (v : ι) : Prop where
  face_mem : s ∈ K
  apex_not_mem : v ∉ s
  coface_mem : insert v s ∈ K
  eq_coface : ∀ ⦃t⦄, t ∈ K → s ⊆ t → t ≠ s → t = insert v s

omit [Fintype ι] in
/-- It suffices to check uniqueness among the faces obtained by adjoining one vertex.
This is the criterion used by a simplicial collapse search. -/
theorem freeFace_of_unique_insert {K : PreAbstractSimplicialComplex ι} {s : Finset ι} {v : ι}
    (hs : s ∈ K) (hv : v ∉ s) (hvs : insert v s ∈ K)
    (unique : ∀ a ∉ s, insert a s ∈ K → a = v) : FreeFace K s v := by
  refine ⟨hs, hv, hvs, ?_⟩
  intro t ht hst hne
  have hts : ¬ t ⊆ s := fun h ↦ hne (Finset.Subset.antisymm h hst)
  rcases Finset.not_subset.mp hts with ⟨a, hat, has⟩
  have eq_v (b : ι) (hbt : b ∈ t) (hbs : b ∉ s) : b = v :=
    unique b hbs ((K.isRelLowerSet_faces ht).2 (Finset.insert_subset hbt hst)
      (Finset.insert_nonempty _ _))
  apply Finset.Subset.antisymm
  · intro b hb
    by_cases hbs : b ∈ s
    · exact Finset.mem_insert_of_mem hbs
    · simp [eq_v b hb hbs]
  · exact Finset.insert_subset (eq_v a hat has ▸ hat) hst

/-- Remove every face containing `s`. For a free face these are exactly the free face and its
unique coface. -/
def deleteStar (K : PreAbstractSimplicialComplex ι) (s : Finset ι) :
    PreAbstractSimplicialComplex ι where
  faces := {t | t ∈ K ∧ ¬ s ⊆ t}
  isRelLowerSet_faces := fun {_} h ↦ ⟨(K.isRelLowerSet_faces h.1).1, fun {_} hsub hne ↦
    ⟨(K.isRelLowerSet_faces h.1).2 hsub hne, fun hs ↦ h.2 (hs.trans hsub)⟩⟩

omit [Fintype ι] [DecidableEq ι] in
@[simp]
theorem mem_deleteStar {K : PreAbstractSimplicialComplex ι} {s t : Finset ι} :
    t ∈ K.deleteStar s ↔ t ∈ K ∧ ¬ s ⊆ t :=
  Iff.rfl

omit [Fintype ι] in
theorem FreeFace.mem_deleteStar_iff {K : PreAbstractSimplicialComplex ι}
    {s t : Finset ι} {v : ι} (h : FreeFace K s v) :
    t ∈ K.deleteStar s ↔ t ∈ K ∧ t ≠ s ∧ t ≠ insert v s := by
  rw [mem_deleteStar]
  exact and_congr_right fun ht ↦ ⟨fun hn ↦ ⟨fun e ↦ hn e.ge,
    fun e ↦ hn (e ▸ Finset.subset_insert _ _)⟩,
    fun ⟨hne, hne'⟩ hs ↦ hne' (h.eq_coface ht hs hne)⟩

namespace FreeFace

variable {K : PreAbstractSimplicialComplex ι} {s : Finset ι} {v : ι}
variable (h : K.FreeFace s v)

private def minWeight (w : ι → ℝ) : ℝ :=
  s.inf' (K.isRelLowerSet_faces h.face_mem).1 w

private theorem minWeight_nonneg (w : K.BarycentricRealization) : 0 ≤ h.minWeight w.val :=
  Finset.le_inf' _ _ fun a _ ↦ w.property.1 a

omit [Fintype ι] in
private theorem minWeight_le (w : ι → ℝ) {a : ι} (ha : a ∈ s) :
    h.minWeight w ≤ w a :=
  Finset.inf'_le w ha

private theorem minWeight_eq_zero (w : K.BarycentricRealization)
    (hs : ¬ s ⊆ barycentricSupport w.val) : h.minWeight w.val = 0 := by
  rcases Finset.not_subset.mp hs with ⟨a, ha, haw⟩
  rw [mem_barycentricSupport, not_lt] at haw
  exact le_antisymm ((h.minWeight_le _ ha).trans haw) (h.minWeight_nonneg w)

private def shift (t : I) (w : ι → ℝ) (a : ι) : ℝ :=
  w a + (if a = v then (s.card : ℝ) * (t * h.minWeight w) else 0) -
    (if a ∈ s then t * h.minWeight w else 0)

private theorem shift_eq_self (t : I) {w : K.BarycentricRealization}
    (hs : ¬ s ⊆ barycentricSupport w.val) : h.shift t w.val = w.val := by
  funext a
  simp [shift, h.minWeight_eq_zero w hs]

private theorem shift_nonneg (t : I) (w : K.BarycentricRealization) (a : ι) :
    0 ≤ h.shift t w.val a := by
  have hp : 0 ≤ (t : ℝ) * h.minWeight w.val := mul_nonneg t.property.1 (h.minWeight_nonneg w)
  by_cases ha : a ∈ s
  · have hav : a ≠ v := fun e ↦ h.apex_not_mem (e ▸ ha)
    simp only [shift, hav, ite_false, add_zero, ha, ite_true, sub_nonneg]
    exact (mul_le_of_le_one_left (h.minWeight_nonneg w) t.property.2).trans
      (h.minWeight_le _ ha)
  · simp only [shift, ha, ite_false, sub_zero]
    split_ifs
    · exact add_nonneg (w.property.1 a) (mul_nonneg (Nat.cast_nonneg _) hp)
    · simpa using w.property.1 a

private theorem shift_sum (t : I) (w : K.BarycentricRealization) :
    (∑ a, h.shift t w.val a) = 1 := by
  have hw : (∑ a, w.val a) = 1 := w.property.2.1
  simp only [shift, Finset.sum_sub_distrib, Finset.sum_add_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true, Finset.sum_ite_mem, Finset.univ_inter, Finset.sum_const,
    nsmul_eq_mul, add_sub_cancel_right, hw]

private theorem shift_support_mem (t : I) (w : K.BarycentricRealization) :
    barycentricSupport (h.shift t w.val) ∈ K := by
  classical
  by_cases hs : s ⊆ barycentricSupport w.val
  · have hsub : barycentricSupport w.val ⊆ insert v s := by
      by_cases he : barycentricSupport w.val = s
      · rw [he]
        exact Finset.subset_insert _ _
      · rw [h.eq_coface w.property.2.2 hs he]
    have hs' : barycentricSupport (h.shift t w.val) ⊆ insert v s := by
      intro a ha
      by_contra hnot
      simp only [Finset.mem_insert, not_or] at hnot
      rw [mem_barycentricSupport, shift, ite_eq_right hnot.1, ite_eq_right hnot.2,
        add_zero, sub_zero, ← mem_barycentricSupport] at ha
      exact hnot.1 ((Finset.mem_insert.mp (hsub ha)).resolve_right hnot.2)
    have hne : (barycentricSupport (h.shift t w.val)).Nonempty := by
      by_contra! he
      have hz (a : ι) : h.shift t w.val a = 0 := by
        have han : a ∉ barycentricSupport (h.shift t w.val) := by
          simp [he]
        exact le_antisymm (not_lt.mp (fun hh ↦ han (mem_barycentricSupport.mpr hh)))
          (h.shift_nonneg t w a)
      have := h.shift_sum t w
      simp [hz] at this
    exact (K.isRelLowerSet_faces h.coface_mem).2 hs' hne
  · rw [h.shift_eq_self t hs]
    exact w.property.2.2

private theorem shift_one_support (w : K.BarycentricRealization) :
    ¬ s ⊆ barycentricSupport (h.shift 1 w.val) := by
  obtain ⟨a, ha, hw⟩ := Finset.exists_mem_eq_inf' (K.isRelLowerSet_faces h.face_mem).1 w.val
  have hav : a ≠ v := fun e ↦ h.apex_not_mem (e ▸ ha)
  intro hs
  have he : h.minWeight w.val = w.val a := hw
  simpa [shift, ha, hav, he] using mem_barycentricSupport.mp (hs ha)

/-- The barycentric homotopy performs the collapse and fixes the retained subcomplex at each
time. -/
def deformation : C(I × K.BarycentricRealization, K.BarycentricRealization) where
  toFun p := ⟨h.shift p.1 p.2.val, h.shift_nonneg p.1 p.2, h.shift_sum p.1 p.2,
    h.shift_support_mem p.1 p.2⟩
  continuous_toFun := by
    refine continuous_induced_rng.2 (continuous_pi fun a ↦ ?_)
    have hc (b : ι) : Continuous (fun p : I × K.BarycentricRealization ↦ p.2.val b) :=
      (continuous_apply b).comp (continuous_subtypeVal.comp continuous_snd)
    have hm : Continuous (fun p : I × K.BarycentricRealization ↦ h.minWeight p.2.val) :=
      Continuous.finset_inf'_apply (K.isRelLowerSet_faces h.face_mem).1 fun b _ ↦ hc b
    change Continuous (fun p : I × K.BarycentricRealization ↦ h.shift p.1 p.2.val a)
    unfold shift
    split_ifs <;> fun_prop

/-- The inclusion of the retained subcomplex into the starting complex. -/
def inclusion : C((K.deleteStar s).BarycentricRealization, K.BarycentricRealization) where
  toFun w := ⟨w.val, w.property.1, w.property.2.1, (mem_deleteStar.mp w.property.2.2).1⟩
  continuous_toFun := continuous_induced_rng.2 continuous_subtypeVal

/-- The retraction of the starting complex onto the retained subcomplex. -/
def retraction : C(K.BarycentricRealization, (K.deleteStar s).BarycentricRealization) where
  toFun w := ⟨(h.deformation (1, w)).val, (h.deformation (1, w)).property.1,
    (h.deformation (1, w)).property.2.1,
    mem_deleteStar.mpr ⟨(h.deformation (1, w)).property.2.2, h.shift_one_support w⟩⟩
  continuous_toFun := by
    apply continuous_induced_rng.2
    change Continuous (fun w : K.BarycentricRealization ↦ (h.deformation (1, w)).val)
    exact continuous_subtypeVal.comp (h.deformation.continuous.comp
      (continuous_const.prodMk continuous_id))

/-- The deformation fixes every point of the retained subcomplex throughout. -/
theorem deformation_inclusion (t : I) (w : (K.deleteStar s).BarycentricRealization) :
    h.deformation (t, inclusion w) = inclusion w :=
  Subtype.ext (h.shift_eq_self t (mem_deleteStar.mp w.property.2.2).2)

/-- The retained subcomplex, included in the full realization, is a strong deformation retract. -/
def homotopyEquiv : K.BarycentricRealization ≃ₕ (K.deleteStar s).BarycentricRealization where
  toFun := h.retraction
  invFun := inclusion
  left_inv := ⟨ContinuousMap.Homotopy.symm {
    toContinuousMap := h.deformation
    map_zero_left := fun w ↦ Subtype.ext (show h.shift 0 w.val = w.val from by
      funext a
      simp [shift])
    map_one_left := fun _ ↦ rfl }⟩
  right_inv := by
    have eq_id : (h.retraction.comp inclusion) = ContinuousMap.id _ := by
      ext w
      apply Subtype.ext
      exact congrArg (fun z : K.BarycentricRealization ↦ z.val)
        (h.deformation_inclusion 1 w)
    rw [eq_id]

end FreeFace

/-- The elementary collapse relation on complexes on a fixed finite vertex set. -/
@[expose] def ElementaryCollapse (K L : PreAbstractSimplicialComplex ι) : Prop :=
  ∃ s v, K.FreeFace s v ∧ L = K.deleteStar s

/-- Any sequence of elementary collapses preserves the homotopy type of the realization. -/
theorem homotopyEquiv_of_collapses {K L : PreAbstractSimplicialComplex ι}
    (h : Relation.ReflTransGen ElementaryCollapse K L) :
    Nonempty (K.BarycentricRealization ≃ₕ L.BarycentricRealization) := by
  induction h with
  | refl => exact ⟨ContinuousMap.HomotopyEquiv.refl _⟩
  | tail _ step ih =>
    rcases ih with ⟨e⟩
    rcases step with ⟨s, v, free, rfl⟩
    exact ⟨e.trans free.homotopyEquiv⟩

end PreAbstractSimplicialComplex

namespace TopologyByExample.McCord

variable {α : Type*} [PartialOrder α] [Fintype α]

/-- The nonempty chains, viewed as an abstract simplicial complex. -/
@[expose] def orderComplex (α : Type*) [PartialOrder α] : PreAbstractSimplicialComplex α where
  faces := {s | s.Nonempty ∧ ∀ a ∈ s, ∀ b ∈ s, a ≤ b ∨ b ≤ a}
  isRelLowerSet_faces := fun {_} hs ↦
    ⟨hs.1, fun {_} hsub hne ↦ ⟨hne, fun a ha b hb ↦ hs.2 a (hsub ha) b (hsub hb)⟩⟩

omit [Fintype α] in
@[simp]
theorem mem_orderComplex {s : Finset α} :
    s ∈ orderComplex α ↔ s.Nonempty ∧ ∀ a ∈ s, ∀ b ∈ s, a ≤ b ∨ b ≤ a :=
  Iff.rfl

/-- The abstract-complex realization of the chain complex agrees with McCord's realization. -/
def orderComplexHomeomorph : Realization α ≃ₜ (orderComplex α).BarycentricRealization where
  toFun w := ⟨w.val, w.weight_nonneg, w.sum_weight, mem_orderComplex.mpr ⟨by
    obtain ⟨a, ha⟩ := w.exists_pos_weight
    exact ⟨a, PreAbstractSimplicialComplex.mem_barycentricSupport.mpr ha⟩,
    fun _ ha _ hb ↦ w.weight_comparable
      (PreAbstractSimplicialComplex.mem_barycentricSupport.mp ha)
      (PreAbstractSimplicialComplex.mem_barycentricSupport.mp hb)⟩⟩
  invFun z := ⟨z.val, z.property.1, z.property.2.1,
    fun {a b} ha hb ↦ (mem_orderComplex.mp z.property.2.2).2 a
      (PreAbstractSimplicialComplex.mem_barycentricSupport.mpr ha) b
      (PreAbstractSimplicialComplex.mem_barycentricSupport.mpr hb)⟩
  left_inv := fun _ ↦ Subtype.ext rfl
  right_inv := fun _ ↦ Subtype.ext rfl
  continuous_toFun := continuous_induced_rng.2 continuous_subtypeVal
  continuous_invFun := continuous_induced_rng.2 continuous_subtypeVal

end TopologyByExample.McCord

assert_standard_axioms PreAbstractSimplicialComplex.homotopyEquiv_of_collapses
