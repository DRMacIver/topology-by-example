/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Polyhedron
public import TopologyByExample.OpenProblems.Resolved.LocalCocycle
import Mathlib.Tactic

/-!
# Local cocycles of polyhedra

A cocycle on the edges of a finite simplicial complex is a function of two vertices which satisfies
the cocycle equation on every simplex with at most three vertices. If every such cocycle is a
coboundary, then the realization of the complex is acyclic for local cocycles.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron

variable {A : Type} [AddCommGroup A] {m : ℕ} {K : Set (Finset (Fin m))}

/-- A cocycle on the edges of a complex. -/
def EdgeCocycle (K : Set (Finset (Fin m))) (g : Fin m → Fin m → A) : Prop :=
  ∀ u v w, {u, v, w} ∈ K → g u v + g v w = g u w

/-- A coboundary on the edges of a complex. -/
def EdgeCoboundary (K : Set (Finset (Fin m))) (g : Fin m → Fin m → A) : Prop :=
  ∃ b : Fin m → A, ∀ u v, {u, v} ∈ K → g u v = b v - b u

variable (A K) in
/-- Every edge cocycle with values in `A` is a coboundary. -/
def EdgeAcyclic : Prop := ∀ g : Fin m → Fin m → A, EdgeCocycle K g → EdgeCoboundary K g

/-- The closed simplex spanned by a set of vertices. -/
def face (s : Finset (Fin m)) : Set (Fin m → ℝ) :=
  {x | (∀ i, 0 ≤ x i) ∧ ∑ i, x i = 1 ∧ ∀ i, x i ≠ 0 → i ∈ s}

theorem face_subset {s : Finset (Fin m)} (hs : s ∈ K) : face s ⊆ GeomRealization K :=
  fun _ hx ↦ ⟨hx.1, hx.2.1, s, hs, hx.2.2⟩

theorem convex_face (s : Finset (Fin m)) : Convex ℝ (face s) := by
  intro x hx y hy a b ha hb hab
  refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i)), ?_, fun i hi ↦ ?_⟩
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hx.2.1, hy.2.1, mul_one,
      mul_one, hab]
  · by_contra h
    have h1 : x i = 0 := not_not.1 fun h' ↦ h (hx.2.2 i h')
    have h2 : y i = 0 := not_not.1 fun h' ↦ h (hy.2.2 i h')
    exact hi (by simp [h1, h2])

theorem isClosed_face (s : Finset (Fin m)) : IsClosed (face s) := by
  have : face s = {x | ∀ i, 0 ≤ x i} ∩ ({x | ∑ i, x i = 1} ∩ {x | ∀ i ∉ s, x i = 0}) := by
    ext x
    refine ⟨fun h ↦ ⟨h.1, h.2.1, fun i hi ↦ not_not.1 fun h' ↦ hi (h.2.2 i h')⟩,
      fun h ↦ ⟨h.1, h.2.1, fun i hi ↦ not_not.1 fun h' ↦ hi (h.2.2 i h')⟩⟩
  rw [this]
  refine IsClosed.inter ?_ (IsClosed.inter (isClosed_eq (by fun_prop) continuous_const) ?_)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_le continuous_const (continuous_apply i)
  · simp only [ofPred_forall]
    exact isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦
      isClosed_eq (continuous_apply i) continuous_const

theorem isCompact_face (s : Finset (Fin m)) : IsCompact (face s) := by
  refine (isCompact_univ_pi fun _ : Fin m ↦
    isCompact_Icc (a := (0 : ℝ)) (b := 1)).of_isClosed_subset
    (isClosed_face s) fun x hx i _ ↦ ⟨hx.1 i, ?_⟩
  rw [← hx.2.1]
  exact Finset.single_le_sum (fun j _ ↦ hx.1 j) (Finset.mem_univ i)

/-- The vertices with nonzero coordinate. -/
noncomputable def supp (x : Fin m → ℝ) : Finset (Fin m) := Finset.univ.filter fun i ↦ x i ≠ 0

@[simp] theorem mem_supp {x : Fin m → ℝ} {i : Fin m} : i ∈ supp x ↔ x i ≠ 0 := by simp [supp]

theorem mem_face_iff {x : GeomRealization K} {s : Finset (Fin m)} :
    x.val ∈ face s ↔ supp x.val ⊆ s :=
  ⟨fun h i hi ↦ h.2.2 i (mem_supp.1 hi),
    fun h ↦ ⟨x.property.1, x.property.2.1, fun _ hi ↦ h (mem_supp.2 hi)⟩⟩

theorem supp_mem (hK : IsSimplicialComplex m K) (x : GeomRealization K) : supp x.val ∈ K := by
  obtain ⟨-, -, s, hs, h⟩ := x.property
  exact hK.2.2 s hs _ fun i hi ↦ h i (mem_supp.1 hi)

theorem supp_nonempty (x : GeomRealization K) : (supp x.val).Nonempty := by
  by_contra h
  have h0 : ∀ i, x.val i = 0 := fun i ↦ not_not.1 fun hi ↦ h ⟨i, mem_supp.2 hi⟩
  have := x.property.2.1
  simp [h0] at this

theorem vert_mem_face (hK : IsSimplicialComplex m K) {v : Fin m} {s : Finset (Fin m)}
    (h : v ∈ s) : (vert hK v).val ∈ face s := by
  refine ⟨(vert hK v).property.1, (vert hK v).property.2.1, fun i hi ↦ ?_⟩
  rw [vert_apply] at hi
  by_cases hiv : i = v
  · exact hiv ▸ h
  · simp [hiv] at hi

/-- Local cocycles of a polyhedron are trivial when the edge cocycles of the complex are. -/
theorem acyclic_geomRealization (hK : IsSimplicialComplex m K) (hA : EdgeAcyclic A K) :
    Acyclic A (GeomRealization K) := by
  classical
  intro c hc
  -- trivializations on the simplices
  have hface : ∀ s, ∃ b : GeomRealization K → A, s ∈ K → ∀ x : GeomRealization K,
      x.val ∈ face s → ∀ᶠ y : GeomRealization K in 𝓝 x, y.val ∈ face s → c x y = b y - b x := by
    intro s
    by_cases hs : s ∈ K
    swap
    · exact ⟨0, fun h ↦ (hs h).elim⟩
    let j : face s → GeomRealization K := fun x ↦ ⟨x.val, face_subset hs x.property⟩
    have hj : Continuous j := continuous_subtypeVal.subtype_mk _
    obtain ⟨b, hb⟩ := acyclic_of_convex (A := A) (isCompact_face s) (convex_face s) _ (hc.comp hj)
    refine ⟨fun x ↦ if h : x.val ∈ face s then b ⟨x.val, h⟩ else 0, fun _ x hx ↦ ?_⟩
    have h1 := (hb ⟨x.val, hx⟩).eventually
    rw [nhds_subtype_eq_comap, eventually_comap] at h1
    rw [nhds_subtype_eq_comap, eventually_comap]
    filter_upwards [h1] with y hy z hz hzs
    have := hy ⟨z.val, hzs⟩ hz
    simp only [hx, hzs, dite_true]
    exact this
  choose b hb using hface
  have hsub : ∀ s ∈ K, ∀ t ∈ K, ∀ u ∈ s, u ∈ t → ∀ x : GeomRealization K, x.val ∈ face s →
      x.val ∈ face t → b s x - b s (vert hK u) = b t x - b t (vert hK u) := by
    intro s hs t ht u hus hut x hxs hxt
    have hconn : IsPreconnected ((↑) ⁻¹' face (s ∩ t) : Set (GeomRealization K)) := by
      refine Topology.IsInducing.subtypeVal.isPreconnected_image.1 ?_
      rw [Subtype.image_preimage_coe, inter_eq_self_of_subset_right
        (face_subset (hK.2.2 s hs _ Finset.inter_subset_left))]
      exact (convex_face _).isPreconnected
    have h := eq_of_locally hconn (f := fun x ↦ b s x - b t x) (fun y hy ↦ ?_)
      (x := x) (y := vert hK u) (mem_face_iff.2 (Finset.subset_inter (mem_face_iff.1 hxs)
        (mem_face_iff.1 hxt))) (vert_mem_face hK (Finset.mem_inter.2 ⟨hus, hut⟩))
    · rwa [sub_eq_sub_iff_sub_eq_sub] at h
    · have hst := Finset.subset_inter_iff.1 (mem_face_iff.1 hy)
      filter_upwards [nhdsWithin_le_nhds (hb s hs y (mem_face_iff.2 hst.1)),
        nhdsWithin_le_nhds (hb t ht y (mem_face_iff.2 hst.2)), self_mem_nhdsWithin] with z h1 h2 hz
      have hst' := Finset.subset_inter_iff.1 (mem_face_iff.1 hz)
      have h3 := (h1 (mem_face_iff.2 hst'.1)).symm.trans (h2 (mem_face_iff.2 hst'.2))
      rwa [sub_eq_sub_iff_sub_eq_sub] at h3
  let g : Fin m → Fin m → A := fun u v ↦ b {u, v} (vert hK v) - b {u, v} (vert hK u)
  have hg : ∀ s ∈ K, ∀ u ∈ s, ∀ v ∈ s, g u v = b s (vert hK v) - b s (vert hK u) := by
    intro s hs u hu v hv
    exact hsub _ (hK.2.2 s hs _ (Finset.insert_subset hu (Finset.singleton_subset_iff.2 hv)))
      s hs u (by simp) hu _ (vert_mem_face hK (by simp)) (vert_mem_face hK hv)
  obtain ⟨β, hβ⟩ := hA g fun u v w h ↦ by
    rw [hg _ h u (by simp) v (by simp), hg _ h v (by simp) w (by simp),
      hg _ h u (by simp) w (by simp)]
    abel
  choose u hu using supp_nonempty (K := K)
  let B : GeomRealization K → A := fun x ↦
    b (supp x.val) x - b (supp x.val) (vert hK (u x)) + β (u x)
  have hB : ∀ t ∈ K, ∀ v ∈ t, ∀ x : GeomRealization K, x.val ∈ face t →
      B x = b t x - b t (vert hK v) + β v := by
    intro t ht v hv x hx
    have hut := mem_face_iff.1 hx (hu x)
    have h1 := hsub _ (supp_mem hK x) t ht (u x) (hu x) hut x (mem_face_iff.2 Subset.rfl) hx
    have h2 := hβ v (u x) (hK.2.2 t ht _
      (Finset.insert_subset hv (Finset.singleton_subset_iff.2 hut)))
    rw [hg t ht v hv _ hut] at h2
    change b (supp x.val) x - b (supp x.val) (vert hK (u x)) + β (u x) = _
    rw [h1, eq_add_of_sub_eq h2.symm]
    abel
  refine ⟨B, fun x ↦ hc.boundsAt ?_⟩
  have h1 : ∀ᶠ y : GeomRealization K in 𝓝 x, ∀ i ∈ supp x.val, y.val i ≠ 0 := by
    rw [Filter.eventually_all_finset]
    intro i hi
    exact ((continuous_apply i).comp continuous_subtypeVal).continuousAt.eventually_ne
      (mem_supp.1 hi)
  have h2 : ∀ᶠ y : GeomRealization K in 𝓝 x, ∀ s : Finset (Fin m), s ∈ K → x.val ∈ face s →
      y.val ∈ face s → c x y = b s y - b s x := by
    rw [Filter.eventually_all]
    intro s
    by_cases h : s ∈ K ∧ x.val ∈ face s
    · filter_upwards [hb s h.1 x h.2] with y hy _ _ using hy
    · exact Eventually.of_forall fun y h1 h2 ↦ (h ⟨h1, h2⟩).elim
  filter_upwards [h1, h2] with y hy1 hy2
  have hxy : x.val ∈ face (supp y.val) := mem_face_iff.2 fun i hi ↦ mem_supp.2 (hy1 i hi)
  have hyy : y.val ∈ face (supp y.val) := mem_face_iff.2 Subset.rfl
  rw [hy2 _ (supp_mem hK y) hxy hyy, hB _ (supp_mem hK y) _ (hu y) y hyy,
    hB _ (supp_mem hK y) _ (hu y) x hxy]
  abel

end TopologyByExample.OpenProblems.Resolved.Cocycle
