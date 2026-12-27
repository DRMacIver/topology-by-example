/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.Polyhedron
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Topology.PartitionOfUnity
import Mathlib.Topology.Connected.PathConnected
import Mathlib.Topology.LocallyFinite

/-!
# Connected polyhedra as absolute extensors for one-dimensional spaces

If the vertices of a finite simplicial complex can be joined by paths in its realization, then the
realization is an absolute extensor for every normal space of covering dimension at most one.

Extend the given map to a neighbourhood, and take a cover of order two whose members near the closed
set are mapped into open stars of vertices. A partition of unity and paths between the vertices
define a map of the whole space, which near the closed set stays in the carrier of the given map.
The two maps are then joined by a linear interpolation.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.Polyhedron

open QagtPartQ1

variable {m : ℕ} {K : Set (Finset (Fin m))} {X : Type} [TopologicalSpace X]

/-- The map given by functions of which at most two are nonzero at each point, and paths. -/
theorem exists_graph_map {L : Type} [TopologicalSpace L] {n : ℕ} {l : Fin (n + 2) → X → ℝ}
    (hl : ∀ i, Continuous (l i)) (h1 : ∀ x, ∑ i, l i x = 1)
    (h2 : ∀ x, {i | l i x ≠ 0}.ncard ≤ 2) {p : Fin (n + 2) → L}
    {q : Fin (n + 2) → Fin (n + 2) → ℝ → L} (hq : ∀ i j, Continuous (q i j))
    (hq0 : ∀ i j, q i j 0 = p i) (hq1 : ∀ i j, q i j 1 = p j) :
    ∃ H : X → L, Continuous H ∧ ∀ x, ∃ i j, i ≠ j ∧ (∀ k, k ≠ i → k ≠ j → l k x = 0) ∧
      H x = q i j (l j x) := by
  classical
  let C : {e : Fin (n + 2) × Fin (n + 2) // e.1 < e.2} → Set X := fun e ↦
    {x | ∀ k, k ≠ e.val.1 → k ≠ e.val.2 → l k x = 0}
  have hC : ∀ e, IsClosed (C e) := fun e ↦ by
    simp only [C, ofPred_forall]
    exact isClosed_iInter fun k ↦ isClosed_iInter fun _ ↦ isClosed_iInter fun _ ↦
      isClosed_eq (hl k) continuous_const
  have hcov : ∀ x, ∃ e, x ∈ C e := by
    intro x
    obtain ⟨T, hT, hT2⟩ := Finset.exists_superset_card_eq (s := {i | l i x ≠ 0}.toFinset) (n := 2)
      (by rw [← ncard_eq_toFinset_card']; exact h2 x) (by simp)
    obtain ⟨a, b, hab, rfl⟩ := Finset.card_eq_two.1 hT2
    have h : ∀ k, k ≠ a → k ≠ b → l k x = 0 := fun k ha hb ↦ by
      by_contra hk
      have := hT (by simpa using hk : k ∈ {i | l i x ≠ 0}.toFinset)
      simp [ha, hb] at this
    rcases lt_or_gt_of_ne hab with hab | hab
    · exact ⟨⟨(a, b), hab⟩, h⟩
    · exact ⟨⟨(b, a), hab⟩, fun k hb ha ↦ h k ha hb⟩
  choose e he using hcov
  -- the values agree on the intersections
  have hsum : ∀ x (e : {e : Fin (n + 2) × Fin (n + 2) // e.1 < e.2}), x ∈ C e →
      l e.val.1 x + l e.val.2 x = 1 := by
    intro x e hx
    rw [← h1 x, ← Finset.sum_subset (Finset.subset_univ {e.val.1, e.val.2}) fun k _ hk ↦ ?_,
      Finset.sum_pair e.property.ne]
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    exact hx k hk.1 hk.2
  have hval : ∀ x e, x ∈ C e → (∃ i, l i x = 1 ∧ (∀ k ≠ i, l k x = 0) ∧
      q e.val.1 e.val.2 (l e.val.2 x) = p i) ∨ (l e.val.1 x ≠ 0 ∧ l e.val.2 x ≠ 0) := by
    intro x e hx
    have hs := hsum x e hx
    by_cases h1 : l e.val.1 x = 0
    · rw [h1, zero_add] at hs
      refine Or.inl ⟨e.val.2, hs, fun k hk ↦ ?_, by rw [hs, hq1]⟩
      by_cases h : k = e.val.1
      · rwa [h]
      · exact hx k h hk
    by_cases h2 : l e.val.2 x = 0
    · rw [h2, add_zero] at hs
      refine Or.inl ⟨e.val.1, hs, fun k hk ↦ ?_, by rw [h2, hq0]⟩
      by_cases h : k = e.val.2
      · rwa [h]
      · exact hx k hk h
    exact Or.inr ⟨h1, h2⟩
  have hagree : ∀ x e e', x ∈ C e → x ∈ C e' →
      q e.val.1 e.val.2 (l e.val.2 x) = q e'.val.1 e'.val.2 (l e'.val.2 x) := by
    intro x e e' hx hx'
    rcases hval x e hx with ⟨i, hi, hi', hqi⟩ | h
    · rcases hval x e' hx' with ⟨j, hj, hj', hqj⟩ | h'
      · have : i = j := by
          by_contra hij
          rw [hj' i hij] at hi
          exact zero_ne_one hi
        rw [hqi, hqj, this]
      · have ha : e'.val.1 = i := by_contra fun h ↦ h'.1 (hi' _ h)
        have hb : e'.val.2 = i := by_contra fun h ↦ h'.2 (hi' _ h)
        exact (e'.property.ne (ha.trans hb.symm)).elim
    · have ha : e.val.1 = e'.val.1 ∨ e.val.1 = e'.val.2 := by
        by_contra! hcon
        exact h.1 (hx' _ hcon.1 hcon.2)
      have hb : e.val.2 = e'.val.1 ∨ e.val.2 = e'.val.2 := by
        by_contra! hcon
        exact h.2 (hx' _ hcon.1 hcon.2)
      have h3 := e.property
      have h4 := e'.property
      have : e = e' := by
        rcases ha with ha | ha <;> rcases hb with hb | hb
        · rw [ha, hb] at h3
          exact (lt_irrefl _ h3).elim
        · exact Subtype.ext (Prod.ext ha hb)
        · rw [ha, hb] at h3
          exact (lt_asymm h3 h4).elim
        · rw [ha, hb] at h3
          exact (lt_irrefl _ h3).elim
      rw [this]
  refine ⟨fun x ↦ q (e x).val.1 (e x).val.2 (l (e x).val.2 x), ?_, fun x ↦
    ⟨_, _, (e x).property.ne, he x, rfl⟩⟩
  refine (locallyFinite_of_finite C).continuous (eq_univ_of_forall fun x ↦
    mem_iUnion.2 ⟨e x, he x⟩) hC fun e' ↦ ?_
  exact ((hq _ _).comp (hl _)).continuousOn.congr fun x hx ↦ hagree x _ _ (he x) hx

/-- Paths between the vertices, which follow the edges of the complex. -/
theorem exists_paths (hK : IsSimplicialComplex m K)
    (hj : ∀ v w, Joined (vert hK v) (vert hK w)) :
    ∃ q : Fin m → Fin m → ℝ → GeomRealization K, (∀ v w, Continuous (q v w)) ∧
      (∀ v w, q v w 0 = vert hK v) ∧ (∀ v w, q v w 1 = vert hK w) ∧
      ∀ v w, {v, w} ∈ K → ∀ t l, (q v w t).val l ≠ 0 → l = v ∨ l = w := by
  have h : ∀ v w, ∃ γ : Path (vert hK v) (vert hK w),
      {v, w} ∈ K → ∀ t l, (γ t).val l ≠ 0 → l = v ∨ l = w := by
    intro v w
    by_cases h : {v, w} ∈ K
    · obtain ⟨γ, hγ⟩ := exists_segment hK h
      exact ⟨γ, fun _ ↦ hγ⟩
    · exact ⟨(hj v w).somePath, fun h' ↦ (h h').elim⟩
  choose γ hγ using h
  refine ⟨fun v w ↦ (γ v w).extend, fun v w ↦ (γ v w).continuous_extend,
    fun v w ↦ (γ v w).extend_zero, fun v w ↦ (γ v w).extend_one, fun v w hvw t l hl ↦ ?_⟩
  exact hγ v w hvw _ l hl

/-- If the vertices of a complex can be joined by paths in the realization, then the realization is
an absolute extensor for normal spaces of covering dimension at most one. -/
theorem isAbsExtensor_of_joined [NormalSpace X] (hK : IsSimplicialComplex m K)
    (hj : ∀ v w, Joined (vert hK v) (vert hK w)) (hX : TopologyByExample.CoveringDimLe X 1) :
    IsAbsExtensor X (GeomRealization K) := by
  classical
  intro F hF f hf
  obtain ⟨φ, O, hφ, hO, hFO, hφK, hφf⟩ := exists_nhds_extension hK hF hf
  obtain ⟨V, hV, hFV, hVO⟩ := normal_exists_closure_subset hF hO hFO
  have hφv : ∀ v, Continuous fun x ↦ φ x v := fun v ↦ (continuous_apply v).comp hφ
  obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by have := hK.1; omega⟩
  -- a cover of order two
  obtain ⟨W, hW, hWU, hWc, hW2⟩ := hX (n + 2)
    (Fin.cons (closure V)ᶜ fun v ↦ {x | x ∈ O ∧ 0 < φ x v}) (fun i ↦ by
      refine Fin.cases ?_ (fun v ↦ ?_) i
      · exact isClosed_closure.isOpen_compl
      · exact hO.inter (isOpen_lt continuous_const (hφv v))) (by
      refine eq_univ_of_forall fun x ↦ mem_iUnion.2 ?_
      by_cases hx : x ∈ closure V
      · obtain ⟨h0, h1, -⟩ := hφK x (hVO hx)
        obtain ⟨v, -, hv⟩ := Finset.exists_ne_zero_of_sum_ne_zero (h1.trans_ne one_ne_zero)
        exact ⟨v.succ, hVO hx, lt_of_le_of_ne (h0 v) hv.symm⟩
      · exact ⟨0, hx⟩)
  obtain ⟨l, hl⟩ := PartitionOfUnity.exists_isSubordinate_of_locallyFinite isClosed_univ W hW
    (locallyFinite_of_finite W) hWc.ge
  have hlW : ∀ i x, l i x ≠ 0 → x ∈ W i := fun i x h ↦ hl i (subset_closure h)
  have hl0 : ∀ x ∈ V, l 0 x = 0 := fun x hx ↦ by_contra fun h ↦
    hWU 0 (hlW 0 x h) (subset_closure hx)
  have hls : ∀ x v, l (Fin.succ v) x ≠ 0 → φ x v ≠ 0 := fun x v h ↦ (hWU _ (hlW _ x h)).2.ne'
  obtain ⟨q, hq, hq0, hq1, hqK⟩ := exists_paths hK hj
  let c : Fin (n + 2) → Fin (n + 1) := Fin.cons 0 id
  obtain ⟨H, hH, hHq⟩ := exists_graph_map (l := fun i x ↦ l i x) (fun i ↦ (l i).continuous)
    (fun x ↦ by rw [← finsum_eq_sum_of_fintype]; exact l.sum_eq_one (mem_univ x))
    (fun x ↦ (ncard_le_ncard (fun i hi ↦ hlW i x hi) (toFinite _)).trans (hW2 x))
    (p := fun i ↦ vert hK (c i)) (q := fun i j ↦ q (c i) (c j)) (fun _ _ ↦ hq _ _)
    (fun _ _ ↦ hq0 _ _) fun _ _ ↦ hq1 _ _
  -- near `F` the new map stays in the carrier of the given map
  have hsupp : ∀ x ∈ V, ∀ v, (H x).val v ≠ 0 → φ x v ≠ 0 := by
    intro x hx
    have hsum : ∑ i, l i x = 1 := by
      rw [← finsum_eq_sum_of_fintype]
      exact l.sum_eq_one (mem_univ x)
    obtain ⟨i, j, hij, h, hHx⟩ := hHq x
    rw [← Finset.sum_subset (Finset.subset_univ {i, j}) fun k _ hk ↦ by
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
      exact h k hk.1 hk.2, Finset.sum_pair hij] at hsum
    have hkey : ∀ i, l i x ≠ 0 → φ x (c i) ≠ 0 := by
      intro i
      refine Fin.cases (fun h ↦ (h (hl0 x hx)).elim) (fun v h ↦ hls x v h) i
    have hvert : ∀ i, l i x ≠ 0 → ∀ v, (vert hK (c i)).val v ≠ 0 → φ x v ≠ 0 := by
      intro i hi v hv
      rw [vert_apply] at hv
      have : v = c i := by_contra fun h ↦ hv (by simp [h])
      rw [this]
      exact hkey i hi
    intro v
    rw [hHx]
    by_cases hj0 : l j x = 0
    · rw [hj0, hq0]
      exact hvert i (by rw [hj0, add_zero] at hsum; rw [hsum]; exact one_ne_zero) v
    by_cases hi0 : l i x = 0
    · rw [hi0, zero_add] at hsum
      rw [hsum, hq1]
      exact hvert j hj0 v
    intro hv
    obtain ⟨-, -, s, hs, hxs⟩ := hφK x (hVO (subset_closure hx))
    have he : {c i, c j} ∈ K := hK.2.2 s hs _ (by
      intro v hv
      rcases Finset.mem_insert.1 hv with rfl | hv
      · exact hxs _ (hkey i hi0)
      · rw [Finset.mem_singleton.1 hv]
        exact hxs _ (hkey j hj0))
    rcases hqK _ _ he _ _ hv with rfl | rfl
    · exact hkey i hi0
    · exact hkey j hj0
  -- interpolation
  obtain ⟨u, hu0, hu1, hu⟩ := exists_continuous_zero_one_of_isClosed hV.isClosed_compl hF
    (disjoint_left.2 fun x hx hx' ↦ hx (hFV hx'))
  let G : X → Fin (n + 1) → ℝ := fun x v ↦ u x * φ x v + (1 - u x) * (H x).val v
  have hG : ∀ x, G x ∈ GeomRealization K := by
    intro x
    by_cases hx : x ∈ V
    · have hx' := hφK x (hVO (subset_closure hx))
      refine mem_of_support hx' (fun v ↦ add_nonneg (mul_nonneg (hu x).1 (hx'.1 v))
        (mul_nonneg (sub_nonneg.2 (hu x).2) ((H x).property.1 v))) ?_ fun v hv h ↦ ?_
      · simp only [G, Finset.sum_add_distrib, ← Finset.mul_sum]
        rw [hx'.2.1, (H x).property.2.1]
        ring
      · have h' : (H x).val v = 0 := not_not.1 fun h' ↦ hsupp x hx v h' h
        exact hv (by simp only [G, h, h', mul_zero, add_zero])
    · have : G x = (H x).val := funext fun v ↦ by
        have : u x = 0 := hu0 hx
        simp only [G, this, zero_mul, zero_add, sub_zero, one_mul]
      rw [this]
      exact (H x).property
  refine ⟨fun x ↦ ⟨G x, hG x⟩, (continuous_pi fun v ↦ ?_).subtype_mk _, fun x ↦
    Subtype.ext (funext fun v ↦ ?_)⟩
  · exact (u.continuous.mul (hφv v)).add ((continuous_const.sub u.continuous).mul
      ((continuous_apply v).comp (continuous_subtypeVal.comp hH)))
  · have : u x = 1 := hu1 x.property
    simp only [G, this, hφf, one_mul, sub_self, zero_mul, add_zero]

end TopologyByExample.OpenProblems.Resolved.Polyhedron
