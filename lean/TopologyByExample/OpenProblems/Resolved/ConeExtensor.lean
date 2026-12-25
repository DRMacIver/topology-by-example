/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.UnionExtensor
public import TopologyByExample.OpenProblems.Resolved.PolyhedronFibre
import TopologyByExample.OpenProblems.Resolved.PolyhedronExtensor
import TopologyByExample.OpenProblems.Resolved.PlankExtensor
import TopologyByExample.OpenProblems.Resolved.Thresholds
import TopologyByExample.OpenProblems.Resolved.Decomposition
import TopologyByExample.OpenProblems.Resolved.Basic
import Mathlib.Tactic

/-!
# Two-dimensional complexes with a cone

A complex with a vertex which can be added to each of its simplices is an absolute extensor for all
compact metrizable spaces. If triangles with boundaries in the complex are attached to such a
complex, then the result is an absolute extensor for the spaces of dimension at most two.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.ConeExtensor

open QagtPartQ1 ClosedUnions NbhdExtensor JoinRaise Cocycle Polyhedron Modification

variable {m n : ℕ} {Q : Set (Finset (Fin m))}

/-- The complex is a cone. -/
@[expose] public def IsApex (Q : Set (Finset (Fin m))) (a : Fin m) : Prop :=
  ∀ s ∈ Q, insert a s ∈ Q

/-- The realization of a cone contracts to the apex. -/
public theorem exists_contraction (hQ : IsSimplicialComplex m Q) {a : Fin m} (ha : IsApex Q a) :
    ∃ c : GeomRealization Q × I → GeomRealization Q, Continuous c ∧ (∀ x, c (x, 0) = x) ∧
      ∀ x, c (x, 1) = vert hQ a := by
  let p : GeomRealization Q × I → Fin m → ℝ := fun z i ↦
    (1 - (z.2 : ℝ)) * z.1.val i + z.2 * (vert hQ a).val i
  have hp : ∀ z, p z ∈ GeomRealization Q := by
    rintro ⟨x, t⟩
    obtain ⟨s, hs, hxs⟩ := x.property.2.2
    refine ⟨fun i ↦ add_nonneg (mul_nonneg (sub_nonneg.2 t.property.2) (x.property.1 i))
      (mul_nonneg t.property.1 ((vert hQ a).property.1 i)), ?_, insert a s, ha s hs,
      fun i hi ↦ ?_⟩
    · simp only [p, Finset.sum_add_distrib, ← Finset.mul_sum]
      rw [x.property.2.1, (vert hQ a).property.2.1]
      ring
    · by_contra h
      rw [Finset.mem_insert, not_or] at h
      have h1 : x.val i = 0 := not_not.1 fun h' ↦ h.2 (hxs i h')
      exact hi (by simp [p, h1, vert_apply, h.1])
  refine ⟨fun z ↦ ⟨p z, hp z⟩, (continuous_pi fun i ↦ ?_).subtype_mk _,
    fun x ↦ Subtype.ext (funext fun i ↦ by simp [p]),
    fun x ↦ Subtype.ext (funext fun i ↦ by simp [p])⟩
  have := ((continuous_apply i).comp continuous_subtypeVal).comp
    (continuous_fst (X := GeomRealization Q) (Y := I))
  exact ((continuous_const.sub (continuous_subtypeVal.comp continuous_snd)).mul this).add
    ((continuous_subtypeVal.comp continuous_snd).mul continuous_const)

/-- Cones are absolute extensors. -/
public theorem isAbsExtensor_of_apex (hQ : IsSimplicialComplex m Q) {a : Fin m} (ha : IsApex Q a)
    {X : Type} [TopologicalSpace X] [CompactSpace X] [MetrizableSpace X] :
    IsAbsExtensor X (GeomRealization Q) := by
  classical
  obtain ⟨c, hc, hc0, hc1⟩ := exists_contraction hQ ha
  intro F hF f hf
  let φ : X → GeomRealization Q := fun x ↦ if hx : x ∈ F then f ⟨x, hx⟩ else vert hQ a
  have hφ : ∀ x : F, φ x = f x := fun x ↦ dite_eq_left x.property
  have hφF : ContinuousOn φ F := by
    rw [continuousOn_iff_continuous_domRestrict]
    convert hf using 1
    exact funext hφ
  obtain ⟨g, hg, hgf⟩ := exists_extension_of_homotopy (nbhdExt_geomRealization hQ) hF
    (H := fun z ↦ c (φ z.1, z.2)) (hc.comp_continuousOn
      ((hφF.comp continuousOn_fst fun (z : X × I) (hz : z ∈ F ×ˢ univ) ↦ hz.1).prodMk
        continuousOn_snd))
    (G := fun _ ↦ vert hQ a) continuous_const fun x _ ↦ hc1 _
  exact ⟨g, hg, fun x ↦ (hgf x x.property).trans ((hc0 _).trans (hφ x))⟩

public theorem nbhdExt_congr {A B : Type} [TopologicalSpace A] [TopologicalSpace B] (e : A ≃ₜ B)
    (h : NbhdExt A) : NbhdExt B := by
  intro Z _ _ F f hF hf
  obtain ⟨U, g, hU, hFU, hg, hgf⟩ := h Z F (e.symm ∘ f) hF (e.symm.continuous.comp_continuousOn hf)
  exact ⟨U, e ∘ g, hU, hFU, e.continuous.comp_continuousOn hg, fun x hx ↦ by
    rw [Function.comp_apply, hgf hx, Function.comp_apply, e.apply_symm_apply]⟩

/-- Realizations do not depend on the numbering of the vertices. -/
theorem nonempty_homeomorph {R : Set (Finset (Fin n))} (e : Fin n ↪ Fin m) {P : Set (Fin m → ℝ)}
    (hP : ∀ x, x ∈ P ↔ (∀ k, k ∉ range e → x k = 0) ∧ (x ∘ e) ∈ GeomRealization R) :
    Nonempty (GeomRealization R ≃ₜ P) := by
  have h1 : ∀ y : Fin n → ℝ, Function.extend e y (0 : Fin m → ℝ) ∘ e = y := fun y ↦
    funext fun i ↦ e.injective.extend_apply y (0 : Fin m → ℝ) i
  have h2 : ∀ (y : Fin n → ℝ) (k), k ∉ range e → Function.extend e y (0 : Fin m → ℝ) k = 0 :=
    fun y k hk ↦ Function.extend_apply' y (0 : Fin m → ℝ) k hk
  exact ⟨{
    toFun := fun y ↦ ⟨Function.extend e y.val (0 : Fin m → ℝ),
      (hP _).2 ⟨h2 y.val, (h1 y.val).symm ▸ y.property⟩⟩
    invFun := fun x ↦ ⟨x.val ∘ e, ((hP _).1 x.property).2⟩
    left_inv := fun y ↦ Subtype.ext (h1 y.val)
    right_inv := fun x ↦ Subtype.ext (funext fun k ↦ by
      by_cases hk : k ∈ range e
      · obtain ⟨i, rfl⟩ := hk
        exact congrFun (h1 _) i
      · exact (h2 _ k hk).trans (((hP _).1 x.property).1 k hk).symm)
    continuous_toFun := by
      refine (continuous_pi fun k ↦ ?_).subtype_mk _
      by_cases hk : k ∈ range e
      · obtain ⟨i, rfl⟩ := hk
        simp only [e.injective.extend_apply]
        exact (continuous_apply i).comp continuous_subtypeVal
      · simp only [h2 _ k hk]
        exact continuous_const
    continuous_invFun := by
      refine (continuous_pi fun i ↦ ?_).subtype_mk _
      exact (continuous_apply (e i)).comp continuous_subtypeVal }⟩

theorem sum_comp (e : Fin n ↪ Fin m) {x : Fin m → ℝ} (hx : ∀ k, k ∉ range e → x k = 0) :
    ∑ i, (x ∘ e) i = ∑ k, x k := by
  refine (Finset.sum_map Finset.univ e x).symm.trans ?_
  refine Finset.sum_subset (Finset.subset_univ _) fun k _ hk ↦ hx k fun ⟨i, hi⟩ ↦ hk ?_
  exact Finset.mem_map.2 ⟨i, Finset.mem_univ i, hi⟩

/-- The points of a triangle with support in a given family. -/
theorem nonempty_homeomorph_triangle {t : Finset (Fin m)} (ht : t.card = 3)
    {R : Set (Finset (Fin 3))} {P : Set (Fin m → ℝ)} (hP : ∀ x, x ∈ P ↔ x ∈ face t ∧
      ∃ s ∈ R, ∀ i, x (t.orderEmbOfFin ht i) ≠ 0 → i ∈ s) :
    Nonempty (GeomRealization R ≃ₜ P) := by
  have hr : range (t.orderEmbOfFin ht) = t := Finset.range_orderEmbOfFin t ht
  refine nonempty_homeomorph (t.orderEmbOfFin ht).toEmbedding fun x ↦ (hP x).trans ⟨?_, ?_⟩
  · rintro ⟨h, h'⟩
    have h1 : ∀ k, k ∉ range (t.orderEmbOfFin ht).toEmbedding → x k = 0 := fun k hk ↦
      not_not.1 fun hx ↦ hk (hr.symm ▸ h.2.2 k hx)
    exact ⟨h1, fun i ↦ h.1 _, (sum_comp _ h1).trans h.2.1, h'⟩
  · rintro ⟨h1, h2, h3, h4⟩
    have hx : ∀ k, x k ≠ 0 → k ∈ t := fun k hk ↦ by
      have : k ∈ range (t.orderEmbOfFin ht) := not_not.1 fun h ↦ hk (h1 k h)
      rwa [hr] at this
    refine ⟨⟨fun k ↦ ?_, (sum_comp _ h1).symm.trans h3, hx⟩, h4⟩
    by_cases hk : k ∈ range (t.orderEmbOfFin ht).toEmbedding
    · obtain ⟨i, rfl⟩ := hk
      exact h2 i
    · exact (h1 k hk).ge

/-- The complex of the proper faces of a triangle. -/
def tri : Set (Finset (Fin 3)) := {s | s ≠ Finset.univ}

theorem isSimplicialComplex_tri : IsSimplicialComplex 3 tri :=
  ⟨by norm_num, fun i ↦ by
    change ({i} : Finset (Fin 3)) ≠ _
    revert i
    decide, fun s hs t hts ht ↦ hs (Finset.univ_subset_iff.1 (ht ▸ hts))⟩

theorem ext_tri : Ext 2 (GeomRealization tri) := by
  intro X _ _ _ hX
  refine isAbsExtensor_of_joined isSimplicialComplex_tri (fun v w ↦ ?_)
    (DimBasic.coveringDimLe_iff.1 (Decomposition.coveringDimLe_iff_small.2
      (cut_univ_iff_small.1 hX)))
  obtain ⟨γ, -⟩ := exists_segment isSimplicialComplex_tri (v := v) (w := w) (by
    change ({v, w} : Finset (Fin 3)) ≠ _
    revert v w
    decide)
  exact ⟨γ⟩

/-- A triangle, and its boundary. -/
theorem triangle_ext {t : Finset (Fin m)} (ht : t.card = 3) {P : Set (Fin m → ℝ)}
    (hP : ∀ x, x ∈ P ↔ x ∈ face t ∧ ∃ s, s ⊂ t ∧ ∀ i, x i ≠ 0 → i ∈ s) :
    Ext 3 (face t) ∧ Ext 2 P ∧ NbhdExt P := by
  have hr : ∀ k, k ∈ t ↔ ∃ i, t.orderEmbOfFin ht i = k := fun k ↦ by
    rw [← Finset.mem_coe, ← Finset.range_orderEmbOfFin t ht]
    rfl
  obtain ⟨e₁⟩ := nonempty_homeomorph_triangle ht (R := univ) (P := face t) fun x ↦
    ⟨fun h ↦ ⟨h, Finset.univ, mem_univ _, fun i _ ↦ Finset.mem_univ i⟩, fun h ↦ h.1⟩
  obtain ⟨e₂⟩ := nonempty_homeomorph_triangle ht (R := tri) (P := P) fun x ↦ by
    rw [hP]
    refine and_congr_right fun hx ↦ ⟨fun ⟨s, hs, h⟩ ↦ ?_, fun ⟨s, hs, h⟩ ↦ ?_⟩
    · refine ⟨Finset.univ.filter fun i ↦ t.orderEmbOfFin ht i ∈ s, fun h' ↦ hs.2 fun k hk ↦ ?_,
        fun i hi ↦ Finset.mem_filter.2 ⟨Finset.mem_univ i, h _ hi⟩⟩
      obtain ⟨i, rfl⟩ := (hr k).1 hk
      have := Finset.mem_univ i
      rw [← h'] at this
      exact (Finset.mem_filter.1 this).2
    · obtain ⟨i, hi⟩ : ∃ i, i ∉ s := by
        by_contra! h'
        exact hs (Finset.eq_univ_of_forall h')
      refine ⟨t.erase (t.orderEmbOfFin ht i), Finset.erase_ssubset ((hr _).2 ⟨i, rfl⟩),
        fun k hk ↦ Finset.mem_erase.2 ⟨?_, hx.2.2 k hk⟩⟩
      rintro rfl
      exact hi (h i hk)
  have hu : IsSimplicialComplex 3 univ :=
    ⟨by norm_num, fun _ ↦ mem_univ _, fun _ _ _ _ ↦ mem_univ _⟩
  refine ⟨fun X _ _ _ _ F hF f hf ↦ ?_, fun X _ _ _ hX F hF f hf ↦ ?_,
    nbhdExt_congr e₂ (nbhdExt_geomRealization isSimplicialComplex_tri)⟩
  · obtain ⟨g, hg, hgf⟩ := isAbsExtensor_of_apex hu (a := 0) (fun _ _ ↦ mem_univ _) F hF
      (e₁.symm ∘ f) (e₁.symm.continuous.comp hf)
    exact ⟨e₁ ∘ g, e₁.continuous.comp hg, fun x ↦
      (congrArg e₁ (hgf x)).trans (e₁.apply_symm_apply _)⟩
  · obtain ⟨g, hg, hgf⟩ := ext_tri X hX F hF
      (e₂.symm ∘ f) (e₂.symm.continuous.comp hf)
    exact ⟨e₂ ∘ g, e₂.continuous.comp hg, fun x ↦
      (congrArg e₂ (hgf x)).trans (e₂.apply_symm_apply _)⟩

/-- The complex with additional triangles. -/
@[expose] public def attach (Q : Set (Finset (Fin m))) (T : Finset (Finset (Fin m))) :
    Set (Finset (Fin m)) := {s | s ∈ Q ∨ ∃ t ∈ T, s ⊆ t}

/-- Cones with attached triangles are absolute extensors for spaces of dimension at most two. -/
public theorem ext_attach (hQ : IsSimplicialComplex m Q) {a : Fin m} (ha : IsApex Q a)
    (T : Finset (Finset (Fin m))) (hT : ∀ t ∈ T, t.card = 3 ∧ (∀ s, s ⊂ t → s ∈ Q) ∧ t ∉ Q) :
    Ext 3 (GeomRealization (attach Q T)) := by
  classical
  induction T using Finset.induction_on with
  | empty =>
    have h : attach Q ∅ = Q := by
      ext s
      simp [attach]
    rw [h]
    exact fun X _ _ _ _ ↦ isAbsExtensor_of_apex hQ ha
  | insert t T htT ih =>
    obtain ⟨h3, hs, htQ⟩ := hT t (Finset.mem_insert_self t T)
    have h1 : GeomRealization (attach Q (insert t T)) = GeomRealization (attach Q T) ∪ face t := by
      ext x
      constructor
      · rintro ⟨h0, h1, s, hs | ⟨t', ht', hst⟩, hx⟩
        · exact Or.inl ⟨h0, h1, s, Or.inl hs, hx⟩
        · rcases Finset.mem_insert.1 ht' with rfl | ht'
          · exact Or.inr ⟨h0, h1, fun i hi ↦ hst (hx i hi)⟩
          · exact Or.inl ⟨h0, h1, s, Or.inr ⟨t', ht', hst⟩, hx⟩
      · rintro (⟨h0, h1, s, hs | ⟨t', ht', hst⟩, hx⟩ | ⟨h0, h1, hx⟩)
        · exact ⟨h0, h1, s, Or.inl hs, hx⟩
        · exact ⟨h0, h1, s, Or.inr ⟨t', Finset.mem_insert_of_mem ht', hst⟩, hx⟩
        · exact ⟨h0, h1, t, Or.inr ⟨t, Finset.mem_insert_self t T, Subset.rfl⟩, hx⟩
    have h2 : ∀ x, x ∈ GeomRealization (attach Q T) ∩ face t ↔
        x ∈ face t ∧ ∃ s, s ⊂ t ∧ ∀ i, x i ≠ 0 → i ∈ s := by
      refine fun x ↦ ⟨?_, fun ⟨hx, s, hst, h⟩ ↦ ⟨⟨hx.1, hx.2.1, s, Or.inl (hs s hst), h⟩, hx⟩⟩
      rintro ⟨⟨h0, h1, s, hsQ, hx⟩, hxt⟩
      refine ⟨hxt, s ∩ t, ⟨Finset.inter_subset_right, fun h ↦ ?_⟩, fun i hi ↦
        Finset.mem_inter.2 ⟨hx i hi, hxt.2.2 i hi⟩⟩
      have hts : t ⊆ s := fun i hi ↦ (Finset.mem_inter.1 (h hi)).1
      rcases hsQ with hsQ | ⟨t', ht', hst⟩
      · exact htQ (hQ.2.2 s hsQ t hts)
      · have h4 := Finset.eq_of_subset_of_card_le (hts.trans hst)
          (by rw [h3, (hT t' (Finset.mem_insert_of_mem ht')).1])
        exact htT (h4 ▸ ht')
    obtain ⟨e₁, e₂, e₃⟩ := triangle_ext h3 h2
    obtain ⟨v, hv⟩ : t.Nonempty := Finset.card_pos.1 (by omega)
    have hne : (GeomRealization (attach Q T) ∩ face t).Nonempty := by
      refine ⟨(vert hQ v).val, (h2 _).2 ⟨vert_mem_face hQ hv, {v}, ⟨?_, fun h ↦ ?_⟩, fun i hi ↦ ?_⟩⟩
      · exact Finset.singleton_subset_iff.2 hv
      · have := Finset.card_le_card h
        rw [h3, Finset.card_singleton] at this
        omega
      · rw [vert_apply] at hi
        by_contra h
        exact hi (ite_eq_right fun h' ↦ h (Finset.mem_singleton.2 h'))
    rw [h1]
    exact UnionExtensor.ext_union isCompact_geomRealization.isClosed (isClosed_face t) hne
      (ih fun t' ht' ↦ hT t' (Finset.mem_insert_of_mem ht')) e₁ e₂ e₃

end TopologyByExample.OpenProblems.Resolved.ConeExtensor
