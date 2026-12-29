/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PL.Realization.Basic
public import TopologyByExample.Theorems.OrderRealizationMap
import Mathlib.Algebra.BigOperators.Ring.Finset

/-!
# The barycentric map of a finite simplicial complex

Distribute the mass carried by a face equally among its vertices. This maps
the realization of the face order to the original complex, linearly on each
flag. The vertices with positive weight in the image form exactly the
greatest face with positive weight in the flag.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PL

open Set

variable {V : Type*} [Fintype V] {K L : PreAbstractSimplicialComplex V}

omit [Fintype V] in
private theorem face_card_pos (s : K.faces) : (0 : ℝ) < s.val.card :=
  Nat.cast_pos.mpr (Finset.card_pos.mpr (face_nonempty s.property))

open Classical in
/-- The barycentre of a face is the uniform probability distribution on its vertices. -/
def barycentre (s : K.faces) : Realization K :=
  ⟨fun i ↦ (if i ∈ s.val then 1 else 0) / s.val.card, by
    refine ⟨fun i ↦ div_nonneg ?_ (face_card_pos s).le, ?_, s.val, s.property, fun i hi ↦ ?_⟩
    · split
      · exact zero_le_one
      · exact le_rfl
    · rw [← Finset.sum_div, Finset.sum_boole, Finset.filter_mem_eq_inter, Finset.univ_inter]
      exact div_self (face_card_pos s).ne'
    · by_contra h
      simp only [ite_eq_right h, zero_div] at hi
      exact lt_irrefl _ hi⟩

open Classical in
theorem barycentre_val (s : K.faces) (i : V) :
    (barycentre s).val i = (if i ∈ s.val then 1 else 0) / s.val.card := rfl

theorem barycentre_pos (s : K.faces) (i : V) :
    0 < (barycentre s).val i ↔ i ∈ s.val := by
  rw [barycentre_val, div_pos_iff_of_pos_right (face_card_pos s)]
  split
  · exact iff_of_true zero_lt_one ‹_›
  · exact iff_of_false (lt_irrefl _) ‹_›

@[simp] theorem support_barycentre (s : K.faces) : (barycentre s).support = s.val :=
  Finset.ext fun i ↦ ((barycentre s).mem_support i).trans (barycentre_pos s i)

/-- The order embedding of the faces of a subcomplex. -/
def faceEmbedding (h : K ≤ L) : K.faces ↪o L.faces where
  toFun s := ⟨s.val, h s.property⟩
  inj' _ _ he := Subtype.ext (congrArg (fun s : L.faces ↦ s.val) he)
  map_rel_iff' := Iff.rfl

@[simp] theorem incl_barycentre (h : K ≤ L) (s : K.faces) :
    incl h (barycentre s) = barycentre (faceEmbedding h s) := rfl

variable [Fintype K.faces]

private theorem barycentric_pos (w : McCord.Realization K.faces) (i : V) :
    0 < ∑ s, w.weight s * (barycentre s).val i ↔ i ∈ w.greatestVertex.val := by
  constructor
  · intro h
    by_contra hn
    apply h.not_ge
    refine Finset.sum_nonpos fun s _ ↦ ?_
    have hz : w.weight s = 0 ∨ (barycentre s).val i = 0 := by
      by_cases hs : 0 < w.weight s
      · refine Or.inr ((barycentre s).notMem_support_iff i |>.mp ?_)
        rw [support_barycentre]
        exact fun h' ↦ hn ((show s.val ⊆ w.greatestVertex.val from w.le_greatestVertex hs) h')
      · exact Or.inl ((le_of_not_gt hs).antisymm (w.weight_nonneg s))
    exact (mul_eq_zero.mpr hz).le
  · intro h
    exact Finset.sum_pos' (fun s _ ↦ mul_nonneg (w.weight_nonneg s) ((barycentre s).nonneg i))
      ⟨_, Finset.mem_univ _, mul_pos w.weight_greatestVertex_pos ((barycentre_pos _ i).mpr h)⟩

/-- Extend the assignment of a barycentre to each face over all flags. -/
def barycentric (K : PreAbstractSimplicialComplex V) [Fintype K.faces] :
    C(McCord.Realization K.faces, Realization K) where
  toFun w := ⟨fun i ↦ ∑ s, w.weight s * (barycentre s).val i, by
    refine ⟨fun i ↦ Finset.sum_nonneg fun s _ ↦
      mul_nonneg (w.weight_nonneg s) ((barycentre s).nonneg i), ?_,
      w.greatestVertex.val, w.greatestVertex.property, fun i ↦ (barycentric_pos w i).mp⟩
    rw [Finset.sum_comm]
    simp only [← Finset.mul_sum, Realization.sum_eq_one, mul_one, McCord.Realization.sum_weight]⟩
  continuous_toFun := by
    refine Continuous.subtype_mk (continuous_pi fun i ↦ continuous_finsetSum _ fun s _ ↦ ?_) _
    exact (McCord.Realization.continuous_weight s).mul continuous_const

theorem barycentric_val (w : McCord.Realization K.faces) (i : V) :
    (barycentric K w).val i = ∑ s, w.weight s * (barycentre s).val i := rfl

@[simp] theorem support_barycentric (w : McCord.Realization K.faces) :
    (barycentric K w).support = w.greatestVertex.val :=
  Finset.ext fun i ↦ ((barycentric K w).mem_support i).trans (barycentric_pos w i)

/-- A vertex of the subdivision maps to the barycentre of the corresponding face. -/
@[simp] theorem barycentric_vertex (s : K.faces) :
    barycentric K (McCord.Realization.vertex s) = barycentre s := by
  classical
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [barycentric_val]
  simp only [McCord.Realization.vertex_weight, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq',
    Finset.mem_univ, ↓reduceIte]

/-- Barycentric interpolation agrees on all subcomplexes. -/
theorem barycentric_incl [Fintype L.faces] (h : K ≤ L) (w : McCord.Realization K.faces) :
    barycentric L (McCord.Realization.map (faceEmbedding h).toOrderHom w) =
      incl h (barycentric K w) := by
  refine Subtype.ext (funext fun i ↦ ?_)
  rw [incl_val, barycentric_val, barycentric_val]
  exact McCord.Realization.sum_map_weight (faceEmbedding h).toOrderHom w
    (fun s ↦ (barycentre s).val i)

end TopologyByExample.PL
