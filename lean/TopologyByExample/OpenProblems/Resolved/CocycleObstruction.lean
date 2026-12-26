/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.PolyhedronCocycle
import TopologyByExample.OpenProblems.Resolved.CocycleDescent
import Mathlib.Tactic

/-!
# An obstruction to the extension of simplicial maps

A map of vertices which respects the simplices of two complexes induces a map of the polyhedra. Let
an acyclic space be mapped onto a polyhedron by a closed map with connected fibres. If an edge
cocycle of a second complex pulls back to a nontrivial cocycle on a subcomplex of the first, then
the induced map of the polyhedron of this subcomplex does not extend to the acyclic space.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.Cocycle

open TopologyByExample.OpenProblems.QagtPartQ1 Polyhedron

variable {A : Type} [AddCommGroup A] {k m : ℕ} {P D : Set (Finset (Fin k))}
  {Q : Set (Finset (Fin m))}

/-- The linear map induced by a map of the vertices. -/
def push (θ : Fin k → Fin m) (y : Fin k → ℝ) (j : Fin m) : ℝ :=
  ∑ i, if θ i = j then y i else 0

theorem push_nonneg (θ : Fin k → Fin m) {y : Fin k → ℝ} (hy : ∀ i, 0 ≤ y i) (j : Fin m) :
    0 ≤ push θ y j :=
  Finset.sum_nonneg fun i _ ↦ by split_ifs <;> simp [hy i]

theorem sum_push (θ : Fin k → Fin m) (y : Fin k → ℝ) : ∑ j, push θ y j = ∑ i, y i := by
  simp only [push]
  rw [Finset.sum_comm]
  simp

theorem exists_of_push_ne_zero {θ : Fin k → Fin m} {y : Fin k → ℝ} {j : Fin m}
    (h : push θ y j ≠ 0) : ∃ i, θ i = j ∧ y i ≠ 0 := by
  by_contra! h'
  exact h (Finset.sum_eq_zero fun i _ ↦ by
    split_ifs with hi
    · exact h' i hi
    · rfl)

theorem continuous_push (θ : Fin k → Fin m) : Continuous (push θ) := by
  refine continuous_pi fun j ↦ continuous_finsetSum _ fun i _ ↦ ?_
  split_ifs
  · exact continuous_apply i
  · exact continuous_const

theorem push_mem {θ : Fin k → Fin m} (hθ : ∀ s ∈ P, s.image θ ∈ Q) {y : Fin k → ℝ}
    (hy : y ∈ GeomRealization P) : push θ y ∈ GeomRealization Q := by
  obtain ⟨h0, h1, s, hs, h⟩ := hy
  refine ⟨push_nonneg θ h0, (sum_push θ y).trans h1, s.image θ, hθ s hs, fun j hj ↦ ?_⟩
  obtain ⟨i, rfl, hi⟩ := exists_of_push_ne_zero hj
  exact Finset.mem_image_of_mem θ (h i hi)

/-- A vertex with largest coordinate. -/
noncomputable def top (hQ : IsSimplicialComplex m Q) (x : Fin m → ℝ) : Fin m :=
  (haveI : Nonempty (Fin m) := ⟨⟨0, hQ.1⟩⟩; Finite.exists_max x).choose

theorem le_top (hQ : IsSimplicialComplex m Q) (x : Fin m → ℝ) (i : Fin m) :
    x i ≤ x (top hQ x) :=
  (haveI : Nonempty (Fin m) := ⟨⟨0, hQ.1⟩⟩; Finite.exists_max x).choose_spec i

theorem top_pos (hQ : IsSimplicialComplex m Q) (x : GeomRealization Q) :
    0 < x.val (top hQ x.val) := by
  obtain ⟨i, hi⟩ := supp_nonempty x
  exact ((x.property.1 i).lt_of_ne (mem_supp.1 hi).symm).trans_le (le_top hQ _ i)

theorem top_mem_supp (hQ : IsSimplicialComplex m Q) (x : GeomRealization Q) :
    top hQ x.val ∈ supp x.val := mem_supp.2 (top_pos hQ x).ne'

theorem eventually_top_mem_supp (hQ : IsSimplicialComplex m Q) (x : GeomRealization Q) :
    ∀ᶠ y : GeomRealization Q in 𝓝 x, top hQ y.val ∈ supp x.val := by
  have hc : ∀ i, Continuous fun y : GeomRealization Q ↦ y.val i := fun i ↦
    (continuous_apply i).comp continuous_subtypeVal
  have hp := top_pos hQ x
  have h1 : ∀ᶠ y : GeomRealization Q in 𝓝 x, ∀ i, x.val i = 0 →
      y.val i < y.val (top hQ x.val) := by
    rw [Filter.eventually_all]
    intro i
    by_cases hi : x.val i = 0
    · filter_upwards [(hc i).continuousAt.eventually_lt (hc (top hQ x.val)).continuousAt
        (by rw [hi]; exact hp)] with y hy _ using hy
    · exact Eventually.of_forall fun y h ↦ (hi h).elim
  filter_upwards [h1] with y hy
  rw [mem_supp]
  exact fun h ↦ (hy _ h).not_ge (le_top hQ _ _)

theorem triple_mem {s : Finset (Fin m)} (hQ : IsSimplicialComplex m Q) (hs : s ∈ Q)
    {u v w : Fin m} (hu : u ∈ s) (hv : v ∈ s) (hw : w ∈ s) : {u, v, w} ∈ Q :=
  hQ.2.2 s hs _ (Finset.insert_subset hu
    (Finset.insert_subset hv (Finset.singleton_subset_iff.2 hw)))

/-- An edge cocycle induces a local cocycle of the polyhedron. -/
theorem localCocycle_top (hQ : IsSimplicialComplex m Q) {g : Fin m → Fin m → A}
    (hg : EdgeCocycle Q g) :
    LocalCocycle fun x y : GeomRealization Q ↦ g (top hQ x.val) (top hQ y.val) := fun x ↦
  ⟨_, eventually_top_mem_supp hQ x, fun _ hy _ hz _ hw ↦
    hg _ _ _ (triple_mem hQ (supp_mem hQ x) hy hz hw)⟩

/-- A trivialization of the pulled back local cocycle on a polyhedron gives one of the pulled back
edge cocycle. -/
theorem edgeCoboundary_of_boundsAt (hP : IsSimplicialComplex k P) (hQ : IsSimplicialComplex m Q)
    {θ : Fin k → Fin m} (hθ : ∀ s ∈ P, s.image θ ∈ Q) {g : Fin m → Fin m → A}
    (hg : EdgeCocycle Q g) {b : GeomRealization P → A}
    (hb : ∀ x, BoundsAt b (fun x y ↦ g (top hQ (push θ x.val)) (top hQ (push θ y.val))) x) :
    EdgeCoboundary P fun u v ↦ g (θ u) (θ v) := by
  refine ⟨fun v ↦ b (vert hP v), fun v w hvw ↦ ?_⟩
  have hpm : ∀ x : GeomRealization P, push θ x.val ∈ GeomRealization Q := fun x ↦
    push_mem hθ x.property
  have hself : ∀ v, g v v = 0 := fun v ↦ by
    simpa using hg v v v (by simpa using hQ.2.1 v)
  have htop : ∀ (v : Fin k) (x : GeomRealization P), (∀ i, x.val i ≠ 0 → i = v) →
      top hQ (push θ x.val) = θ v := fun v x hx ↦ by
    obtain ⟨i, hi, hi'⟩ := exists_of_push_ne_zero (mem_supp.1 (top_mem_supp hQ ⟨_, hpm x⟩))
    rw [← hi, hx i hi']
  have hvert : ∀ v, top hQ (push θ (vert hP v).val) = θ v := fun v ↦ htop v _ fun i hi ↦ by
    rw [vert_apply] at hi
    by_contra h
    simp [h] at hi
  have hconn : IsPreconnected ((↑) ⁻¹' face {v, w} : Set (GeomRealization P)) := by
    refine Topology.IsInducing.subtypeVal.isPreconnected_image.1 ?_
    rw [Subtype.image_preimage_coe, inter_eq_self_of_subset_right (face_subset hvw)]
    exact (convex_face _).isPreconnected
  have hmem : ∀ x : GeomRealization P, x.val ∈ face {v, w} →
      top hQ (push θ x.val) = θ v ∨ top hQ (push θ x.val) = θ w := fun x hx ↦ by
    obtain ⟨i, hi, hi'⟩ := exists_of_push_ne_zero (mem_supp.1 (top_mem_supp hQ ⟨_, hpm x⟩))
    rw [← hi]
    have := hx.2.2 i hi'
    simp only [Finset.mem_insert, Finset.mem_singleton] at this
    rcases this with rfl | rfl <;> simp
  have hmem' : ∀ x y : GeomRealization P, x.val ∈ face {v, w} → y.val ∈ face {v, w} →
      g (θ v) (top hQ (push θ x.val)) + g (top hQ (push θ x.val)) (top hQ (push θ y.val)) =
        g (θ v) (top hQ (push θ y.val)) := fun x y hx hy ↦ by
    refine hg _ _ _ (triple_mem hQ (hθ _ hvw) (by simp) ?_ ?_) <;>
    simp only [Finset.mem_image, Finset.mem_insert, Finset.mem_singleton, exists_eq_or_imp,
      exists_eq_left]
    · exact (hmem x hx).imp Eq.symm Eq.symm
    · exact (hmem y hy).imp Eq.symm Eq.symm
  have h := eq_of_locally hconn (f := fun x ↦ b x - g (θ v) (top hQ (push θ x.val)))
    (fun x hx ↦ ?_) (vert_mem_face hP (v := v) (by simp)) (vert_mem_face hP (v := w) (by simp))
  · simp only [hvert, hself, sub_zero] at h
    beta_reduce
    rw [h]
    abel
  · filter_upwards [nhdsWithin_le_nhds (hb x).eventually, self_mem_nhdsWithin] with y hy hy'
    have := hmem' x y hx hy'
    rw [hy] at this
    rw [← this]
    abel

/-- The obstruction to the extension of a simplicial map of a subcomplex. -/
theorem not_exists_extension {X : Type} [TopologicalSpace X]
    (hP : IsSimplicialComplex k P) (hQ : IsSimplicialComplex m Q)
    {θ : Fin k → Fin m} (hθ : ∀ s ∈ P, s.image θ ∈ Q) {g : Fin m → Fin m → A}
    (hg : EdgeCocycle Q g) (hgP : ¬ EdgeCoboundary P fun u v ↦ g (θ u) (θ v))
    (hX : Acyclic A X) {π : X → GeomRealization D} (hcl : IsClosedMap π)
    (hs : Function.Surjective π) (hconn : ∀ x, IsPreconnected (π ⁻¹' {x})) (hPD : P ⊆ D)
    {G : X → GeomRealization Q} (hG : Continuous G)
    (hGπ : ∀ x, (π x).val ∈ GeomRealization P → (G x).val = push θ (π x).val) : False := by
  obtain ⟨b, hb⟩ := hX _ ((localCocycle_top hQ hg).comp hG)
  have hself : ∀ v, g v v = 0 := fun v ↦ by
    simpa using hg v v v (by simpa using hQ.2.1 v)
  let i : GeomRealization P → GeomRealization D := fun x ↦
    ⟨x.val, x.property.1, x.property.2.1, x.property.2.2.imp fun _ h ↦ ⟨hPD h.1, h.2⟩⟩
  have hi : Continuous i := continuous_subtypeVal.subtype_mk _
  choose s hs using hs
  refine hgP (edgeCoboundary_of_boundsAt hP hQ hθ hg (b := fun x ↦ b (s (i x))) fun x ↦ ?_)
  have hloc : LocalCocycle fun x y : GeomRealization P ↦
      g (top hQ (push θ x.val)) (top hQ (push θ y.val)) := by
    refine (localCocycle_top hQ hg).comp (f := fun x : GeomRealization P ↦
      (⟨push θ x.val, push_mem hθ x.property⟩ : GeomRealization Q)) ?_
    exact ((continuous_push θ).comp continuous_subtypeVal).subtype_mk _
  refine hloc.boundsAt ?_
  -- the trivialization is constant on the fibre
  have hfib : ∀ w ∈ π ⁻¹' {i x}, b w = b (s (i x)) := fun w hw ↦ by
    refine eq_of_locally (hconn (i x)) (fun y hy ↦ ?_) hw (hs (i x))
    filter_upwards [nhdsWithin_le_nhds (hb y).eventually, self_mem_nhdsWithin] with z hz hz'
    have h1 : π y = i x := hy
    have h2 : π z = i x := hz'
    have h3 : (G z).val = (G y).val := by
      rw [hGπ z (by rw [h2]; exact x.property), hGπ y (by rw [h1]; exact x.property), h1, h2]
    rw [h3, hself] at hz
    exact (sub_eq_zero.1 hz.symm)
  obtain ⟨O, hO, h⟩ := exists_nhds_preimage_subset hcl
    (isOpen_interior (s := {w | g (top hQ (push θ x.val)) (top hQ (G w).val) =
      b w - b (s (i x))})) fun w hw ↦ by
      rw [mem_interior_iff_mem_nhds]
      have h1 : π w = i x := hw
      have h2 : (G w).val = push θ x.val := by
        rw [hGπ w (by rw [h1]; exact x.property), h1]
      filter_upwards [(hb w).eventually] with y hy
      rw [h2, hfib w hw] at hy
      exact hy
  filter_upwards [hi.continuousAt hO] with y hy
  have h1 := interior_subset (h (show s (i y) ∈ π ⁻¹' O by rwa [mem_preimage, hs]))
  have h2 : (G (s (i y))).val = push θ y.val := by
    rw [hGπ _ (by rw [hs]; exact y.property), hs]
  rw [mem_ofPred_eq, h2] at h1
  exact h1

end TopologyByExample.OpenProblems.Resolved.Cocycle
