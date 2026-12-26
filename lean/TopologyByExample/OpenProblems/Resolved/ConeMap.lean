/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.EdgeCone
import TopologyByExample.OpenProblems.Resolved.PathSquares
import Mathlib.Tactic

/-!
# Extending a map over the cone over the edges

Let `Q` be a map from the product of the realization of a complex and the unit interval which is
constant on the ends, on the product with each vertex, and on the product with each edge at a given
vertex. If the relations given by the triangles force each family of elements of a commutative
group to be trivial, then `Q` extends over the product of the complex with the additional cone.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ConeMap

open QagtPartQ1 Cocycle Polyhedron EdgeCone

variable {m : ℕ} {K : Set (Finset (Fin m))} {M : Type} [TopologicalSpace M]

/-- The relations given by the triangles are only satisfied by the trivial family. -/
@[expose] public def Rigid (K : Set (Finset (Fin m))) (o : Fin m) : Prop :=
  ∀ (Γ : Type) [CommGroup Γ] (g : Fin m → Fin m → Γ),
    (∀ i j k, {i, j, k} ∈ K → g i j * g j k = g i k) → (∀ j, g o j = 1) →
      ∀ i j, {i, j} ∈ K → g i j = 1

/-- Straight paths over the edges, and some paths between the other vertices. -/
theorem exists_paths (hK : IsSimplicialComplex m K) {o : Fin m} (ho : ∀ i, {o, i} ∈ K) :
    ∃ γ : ∀ i j, Path (vert hK i) (vert hK j), ∀ i j, {i, j} ∈ K → ∀ (s : I) k,
      (γ i j s).val k = (1 - (s : ℝ)) * (vert hK i).val k + s * (vert hK j).val k := by
  have h : ∀ i j, ∃ γ : Path (vert hK i) (vert hK j), {i, j} ∈ K → ∀ (s : I) k,
      (γ s).val k = (1 - (s : ℝ)) * (vert hK i).val k + s * (vert hK j).val k := fun i j ↦ by
    by_cases hij : {i, j} ∈ K
    · have hi := vert_mem_face hK (v := i) (s := {i, j}) (by simp)
      have hj := vert_mem_face hK (v := j) (s := {i, j}) (by simp)
      have hp : ∀ s : I, (fun k ↦ (1 - (s : ℝ)) * (vert hK i).val k + s * (vert hK j).val k) ∈
          GeomRealization K := fun s ↦ face_subset hij (convex_face _ hi hj
        (sub_nonneg.2 s.property.2) s.property.1 (by ring))
      refine ⟨⟨⟨fun s ↦ ⟨_, hp s⟩, ?_⟩, ?_, ?_⟩, fun _ _ _ ↦ rfl⟩
      · exact (continuous_pi fun k ↦ by fun_prop).subtype_mk _
      · exact Subtype.ext (funext fun k ↦ by simp)
      · exact Subtype.ext (funext fun k ↦ by simp)
    · obtain ⟨γ₁, -⟩ := exists_segment hK (ho i)
      obtain ⟨γ₂, -⟩ := exists_segment hK (ho j)
      exact ⟨γ₁.symm.trans γ₂, fun h ↦ (hij h).elim⟩
  choose γ hγ using h
  exact ⟨γ, hγ⟩

/-- Paths in one simplex with the same end points are homotopic. -/
theorem homotopic_of_face {s : Finset (Fin m)} (hs : s ∈ K)
    {a b : GeomRealization K} (p q : Path a b) (hp : ∀ t, (p t).val ∈ face s)
    (hq : ∀ t, (q t).val ∈ face s) : p.Homotopic q := by
  have h : ∀ z : I × I, (fun k ↦ (1 - (z.1 : ℝ)) * (p z.2).val k + z.1 * (q z.2).val k) ∈
      GeomRealization K := fun z ↦ face_subset hs (convex_face _ (hp z.2) (hq z.2)
    (sub_nonneg.2 z.1.property.2) z.1.property.1 (by ring))
  refine ⟨⟨⟨⟨fun z ↦ ⟨_, h z⟩, ?_⟩, fun t ↦ ?_, fun t ↦ ?_⟩, fun r t ht ↦ ?_⟩⟩
  · refine (continuous_pi fun k ↦ ?_).subtype_mk _
    have h1 : Continuous fun z : I × I ↦ (p z.2).val k :=
      (continuous_apply k).comp (continuous_subtypeVal.comp (p.continuous.comp continuous_snd))
    have h2 : Continuous fun z : I × I ↦ (q z.2).val k :=
      (continuous_apply k).comp (continuous_subtypeVal.comp (q.continuous.comp continuous_snd))
    have h3 : Continuous fun z : I × I ↦ (z.1 : ℝ) := continuous_subtypeVal.comp continuous_fst
    exact ((continuous_const.sub h3).mul h1).add (h3.mul h2)
  · exact Subtype.ext (funext fun k ↦ by simp)
  · exact Subtype.ext (funext fun k ↦ by simp)
  · refine Subtype.ext (funext fun k ↦ ?_)
    change (1 - (r : ℝ)) * (p t).val k + r * (q t).val k = (p t).val k
    have : q t = p t := by
      rcases ht with rfl | rfl
      · rw [p.source, q.source]
      · rw [p.target, q.target]
    rw [this]
    ring

/-- The maps over the triangles at the new vertex. -/
public theorem exists_fillings (hK : IsSimplicialComplex m K) {o : Fin m} (ho : ∀ i, {o, i} ∈ K)
    (hr : Rigid K o) {Q : GeomRealization K × I → M} (hQ : Continuous Q) {x₀ : M}
    (h0 : ∀ l, Q (l, 0) = x₀) (h1 : ∀ l, Q (l, 1) = x₀)
    (he : ∀ (x : GeomRealization K) j, x.val ∈ face {o, j} → ∀ t, Q (x, t) = x₀) (i j : Fin m) :
    ∃ N : I × I × I → M, {i, j} ∈ K → Continuous N ∧
      (∀ (s t : I) (x : GeomRealization K), (∀ k, x.val k =
        (1 - (s : ℝ)) * (vert hK i).val k + s * (vert hK j).val k) → N (s, t, 0) = Q (x, t)) ∧
      (∀ s t, N (s, t, 1) = x₀) ∧ (∀ t r, N (0, t, r) = x₀ ∧ N (1, t, r) = x₀) ∧
      ∀ s r, N (s, 0, r) = x₀ ∧ N (s, 1, r) = x₀ := by
  by_cases hij : {i, j} ∈ K
  swap
  · exact ⟨fun _ ↦ x₀, fun h ↦ (hij h).elim⟩
  obtain ⟨γ, hγ⟩ := exists_paths hK ho
  have hγf : ∀ i j, {i, j} ∈ K → ∀ s, (γ i j s).val ∈ face {i, j} := fun i j hij s ↦ by
    have := convex_face _ (vert_mem_face hK (v := i) (s := {i, j}) (by simp))
      (vert_mem_face hK (v := j) (s := {i, j}) (by simp)) (sub_nonneg.2 s.property.2)
      s.property.1 (by ring)
    convert this using 1
    exact funext fun k ↦ hγ i j hij s k
  have hmono : ∀ {s t : Finset (Fin m)}, s ⊆ t → face s ⊆ face t := fun h x hx ↦
    ⟨hx.1, hx.2.1, fun k hk ↦ h (hx.2.2 k hk)⟩
  obtain ⟨N, hN, hN0, hN1, hN2, hN3⟩ := PathSquares.exists_nullhomotopy hQ h0 h1
    (v := vert hK) (o := o) (R := fun i j k ↦ {i, j, k} ∈ K)
    (fun i ↦ he _ i (vert_mem_face hK (by simp))) γ (fun i j k hijk ↦ by
      have h1 : ({i, j} : Finset (Fin m)) ⊆ {i, j, k} := by
        intro x
        simp only [Finset.mem_insert, Finset.mem_singleton]
        tauto
      have h2 : ({j, k} : Finset (Fin m)) ⊆ {i, j, k} := by
        intro x
        simp only [Finset.mem_insert, Finset.mem_singleton]
        tauto
      have h3 : ({i, k} : Finset (Fin m)) ⊆ {i, j, k} := by
        intro x
        simp only [Finset.mem_insert, Finset.mem_singleton]
        tauto
      refine homotopic_of_face hijk _ _ (fun t ↦ ?_)
        fun t ↦ hmono h3 (hγf i k (hK.2.2 _ hijk _ h3) t)
      rw [Path.trans_apply]
      split_ifs
      · exact hmono h1 (hγf i j (hK.2.2 _ hijk _ h1) _)
      · exact hmono h2 (hγf j k (hK.2.2 _ hijk _ h2) _))
    (fun j s t ↦ he _ j (hγf o j (ho j) s) t) (i := i) (j := j)
    fun Γ _ g h1 h2 ↦ hr Γ g h1 h2 i j hij
  refine ⟨N, fun _ ↦ ⟨hN, fun s t x hx ↦ ?_, hN1, hN2, hN3⟩⟩
  rw [hN0]
  exact congrArg (fun y ↦ Q (y, t)) (Subtype.ext (funext fun k ↦ (hγ i j hij s k).trans
    (hx k).symm))

end TopologyByExample.OpenProblems.Resolved.ConeMap
