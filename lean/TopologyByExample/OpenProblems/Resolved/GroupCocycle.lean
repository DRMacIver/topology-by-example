/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ1
import TopologyByExample.OpenProblems.Resolved.CocycleObstruction
import TopologyByExample.OpenProblems.Resolved.Circle
import Mathlib.Tactic

/-!
# Edge cocycles with values in a group

Let `g` be a function on the pairs of vertices of a finite simplicial complex with values in a
group, which need not be commutative, such that `g u v * g v w = g u w` for the vertices of each
simplex. If the product of the values along a closed path of three edges is not trivial, then the
realization of the complex is not an absolute extensor for the square.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.GroupCocycle

open QagtPartQ1 Polyhedron Cocycle

variable {Γ : Type} [Group Γ] {X : Type}

/-- Near the point `x` the function `c` is the quotient of the values of `b`. -/
def TrivialAt [TopologicalSpace X] (b : X → Γ) (c : X → X → Γ) (x : X) : Prop :=
  ∀ᶠ y in 𝓝 x, c x y = (b x)⁻¹ * b y

/-- On a compact convex set each local cocycle is trivial. -/
theorem exists_trivial {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] {K : Set E}
    (hK : IsCompact K) (hc : Convex ℝ K) {c : K → K → Γ}
    (hcc : ∀ x, ∃ U ∈ 𝓝 x, ∀ y ∈ U, ∀ z ∈ U, ∀ w ∈ U, c y z * c z w = c y w) :
    ∃ b : K → Γ, ∀ x, TrivialAt b c x := by
  have : CompactSpace K := isCompact_iff_compactSpace.1 hK
  rcases isEmpty_or_nonempty K with h | ⟨⟨x₀⟩⟩
  · exact ⟨fun _ ↦ 1, fun x ↦ isEmptyElim x⟩
  choose U hU hUc using hcc
  obtain ⟨ε, hε, hball⟩ := lebesgue_number_lemma_of_metric (s := (univ : Set K))
    (c := fun x ↦ interior (U x)) isCompact_univ (fun _ ↦ isOpen_interior)
    fun x _ ↦ mem_iUnion.2 ⟨x, mem_interior_iff_mem_nhds.2 (hU x)⟩
  have key : ∀ x y z : K, dist x y < ε → dist x z < ε → c x y * c y z = c x z := by
    intro x y z hy hz
    obtain ⟨i, hi⟩ := hball x (mem_univ x)
    have h := hi.trans interior_subset
    exact hUc i _ (h (Metric.mem_ball_self hε)) _ (h (by rwa [Metric.mem_ball, dist_comm]))
      _ (h (by rwa [Metric.mem_ball, dist_comm]))
  obtain ⟨M, hM⟩ := hK.isBounded.exists_norm_le
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM x₀ x₀.property)
  obtain ⟨N, hN⟩ := exists_nat_gt (2 * M / (ε / 2))
  have hN0 : (0 : ℝ) < N := lt_of_le_of_lt (by positivity) hN
  have hN' : 2 * M / N < ε / 2 := by
    rw [div_lt_iff₀ hN0]
    rw [div_lt_iff₀ (by positivity)] at hN
    linarith
  let t : ℕ → ℝ := fun k ↦ min (k / N) 1
  have ht0 : ∀ k, 0 ≤ t k := fun k ↦ le_min (by positivity) zero_le_one
  have ht1 : ∀ k, t k ≤ 1 := fun k ↦ min_le_right _ _
  have htt : ∀ k, |t (k + 1) - t k| ≤ 1 / N := fun k ↦ by
    refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
    rw [sub_self, abs_zero, Nat.cast_add_one, add_div, add_sub_cancel_left,
      abs_of_pos (by positivity)]
    exact max_le le_rfl (by positivity)
  let p : ℕ → K → K := fun k y ↦ ⟨(1 - t k) • x₀ + t k • y.val,
    hc x₀.property y.property (by linarith [ht1 k]) (ht0 k) (by ring)⟩
  have hp1 : ∀ k y, dist (p k y) (p (k + 1) y) < ε / 2 := fun k y ↦ by
    refine lt_of_le_of_lt ?_ hN'
    rw [Subtype.dist_eq, dist_eq_norm]
    have h : (p k y).val - (p (k + 1) y).val = (t (k + 1) - t k) • (x₀ - y.val) := by
      simp only [p]
      module
    rw [h, norm_smul, Real.norm_eq_abs]
    calc _ ≤ 1 / N * (M + M) := mul_le_mul (htt k)
          ((norm_sub_le _ _).trans (add_le_add (hM _ x₀.property) (hM _ y.property)))
          (norm_nonneg _) (by positivity)
      _ = 2 * M / N := by ring
  have hp2 : ∀ k y z, dist (p k y) (p k z) ≤ dist y z := fun k y z ↦ by
    rw [Subtype.dist_eq, Subtype.dist_eq, dist_eq_norm, dist_eq_norm]
    have h : (p k y).val - (p k z).val = t k • (y.val - z.val) := by
      simp only [p]
      module
    rw [h, norm_smul, Real.norm_eq_abs, abs_of_nonneg (ht0 k)]
    exact mul_le_of_le_one_left (norm_nonneg _) (ht1 k)
  have hp0 : ∀ y z, p 0 y = p 0 z := fun y z ↦ Subtype.ext (by simp [p, t])
  have hpN : ∀ y, p N y = y := fun y ↦ Subtype.ext (by simp [p, t, hN0.ne'])
  have hself : ∀ x, c x x = 1 := fun x ↦ by
    simpa using key x x x (by simpa using hε) (by simpa using hε)
  let B : ℕ → K → Γ := fun k y ↦ Nat.rec 1 (fun j b ↦ b * c (p j y) (p (j + 1) y)) k
  have hB : ∀ k y, B (k + 1) y = B k y * c (p k y) (p (k + 1) y) := fun _ _ ↦ rfl
  refine ⟨B N, fun x ↦ ?_⟩
  filter_upwards [Metric.ball_mem_nhds x (half_pos hε)] with z hz
  have hxz : dist x z < ε / 2 := by rwa [dist_comm]
  have hind : ∀ k, c (p k x) (p k z) = (B k x)⁻¹ * B k z := by
    intro k
    induction k with
    | zero =>
      rw [hp0 x z, hself]
      exact (inv_mul_cancel (1 : Γ)).symm
    | succ k ih =>
      have h1 := hp1 k x
      have h2 := hp1 k z
      have h3 := hp2 k x z
      have h4 := dist_triangle (p k x) (p k z) (p (k + 1) z)
      have h5 := key (p k x) (p (k + 1) x) (p (k + 1) z) (by linarith) (by linarith)
      have h6 := key (p k x) (p k z) (p (k + 1) z) (by linarith) (by linarith)
      rw [hB, hB, mul_inv_rev, eq_inv_mul_of_mul_eq h5, ← h6, ih]
      group
  simpa only [hpN] using hind N

/-- The product of the values of a cocycle along a path in a triangle which extends over the
triangle is trivial. -/
theorem prod_eq_one {m : ℕ} {Q : Set (Finset (Fin m))} (hQ : IsSimplicialComplex m Q)
    {g : Fin m → Fin m → Γ} (hg : ∀ u v w, {u, v, w} ∈ Q → g u v * g v w = g u w)
    {D : Set (Finset (Fin 3))} (hD : IsSimplicialComplex 3 D) (hD' : ∀ s, s ∈ D)
    {θ : Fin 3 → Fin m} (hθ : ∀ u v, {θ u, θ v} ∈ Q) {G : GeomRealization D → GeomRealization Q}
    (hG : Continuous G)
    (hGθ : ∀ x : GeomRealization D, (∃ i, x.val i = 0) → (G x).val = push θ x.val) :
    g (θ 0) (θ 1) * g (θ 1) (θ 2) * g (θ 2) (θ 0) = 1 := by
  have hconv : Convex ℝ (GeomRealization D) := by
    intro x hx y hy a b ha hb hab
    refine ⟨fun i ↦ add_nonneg (mul_nonneg ha (hx.1 i)) (mul_nonneg hb (hy.1 i)), ?_,
      Finset.univ, hD' _, fun i _ ↦ Finset.mem_univ i⟩
    change ∑ i, (a * x i + b * y i) = 1
    rw [Finset.sum_add_distrib, ← Finset.mul_sum, ← Finset.mul_sum, hx.2.1, hy.2.1, mul_one,
      mul_one, hab]
  have hcomp : IsCompact (GeomRealization D) := by
    have h1 : GeomRealization D = face Finset.univ :=
      Subset.antisymm (fun x hx ↦ ⟨hx.1, hx.2.1, fun i _ ↦ Finset.mem_univ i⟩)
        (face_subset (hD' _))
    rw [h1]
    exact isCompact_face _
  let c : GeomRealization Q → GeomRealization Q → Γ := fun x y ↦ g (top hQ x.val) (top hQ y.val)
  obtain ⟨b, hb⟩ := exists_trivial (c := fun x y ↦ c (G x) (G y)) hcomp hconv fun x ↦
    ⟨_, hG.continuousAt (eventually_top_mem_supp hQ (G x)), fun _ hy _ hz _ hw ↦
      hg _ _ _ (triple_mem hQ (supp_mem hQ (G x)) hy hz hw)⟩
  have hself : ∀ v, g v v = 1 := fun v ↦ by
    simpa using hg v v v (by simpa using hQ.2.1 v)
  have hedge : ∀ v w : Fin 3, g (θ v) (θ w) = (b (vert hD v))⁻¹ * b (vert hD w) := by
    intro v w
    have hzero : ∀ x : GeomRealization D, x.val ∈ face {v, w} → (G x).val = push θ x.val :=
      fun x hx ↦ hGθ x (by
        by_contra! hcon
        have h1 : ∀ i, i ∈ ({v, w} : Finset (Fin 3)) := fun i ↦ hx.2.2 i (hcon i)
        have h2 := (Finset.card_le_card (fun i _ ↦ h1 i : Finset.univ ⊆ {v, w})).trans
          (Finset.card_le_two)
        simp at h2)
    have hmem : ∀ x : GeomRealization D, x.val ∈ face {v, w} →
        top hQ (G x).val = θ v ∨ top hQ (G x).val = θ w := fun x hx ↦ by
      have h1 := mem_supp.1 (top_mem_supp hQ (G x))
      rw [hzero x hx] at h1 ⊢
      obtain ⟨i, hi, hi'⟩ := exists_of_push_ne_zero h1
      rw [← hi]
      have := hx.2.2 i hi'
      simp only [Finset.mem_insert, Finset.mem_singleton] at this
      rcases this with rfl | rfl <;> simp
    have hvert : ∀ u ∈ ({v, w} : Finset (Fin 3)), top hQ (G (vert hD u)).val = θ u := by
      intro u hu
      have h1 := mem_supp.1 (top_mem_supp hQ (G (vert hD u)))
      rw [hzero _ (vert_mem_face hD hu)] at h1 ⊢
      obtain ⟨i, hi, hi'⟩ := exists_of_push_ne_zero h1
      rw [vert_apply] at hi'
      have h2 : i = u := by
        by_contra h
        simp [h] at hi'
      rw [← hi, h2]
    have hconn : IsPreconnected ((↑) ⁻¹' face {v, w} : Set (GeomRealization D)) := by
      refine Topology.IsInducing.subtypeVal.isPreconnected_image.1 ?_
      rw [Subtype.image_preimage_coe, inter_eq_self_of_subset_right (face_subset (hD' _))]
      exact (convex_face _).isPreconnected
    have hmem' : ∀ x y : GeomRealization D, x.val ∈ face {v, w} → y.val ∈ face {v, w} →
        g (θ v) (top hQ (G x).val) * c (G x) (G y) = g (θ v) (top hQ (G y).val) :=
      fun x y hx hy ↦ by
        refine hg _ _ _ (triple_mem hQ (hθ v w) (by simp) ?_ ?_) <;>
        simp only [Finset.mem_insert, Finset.mem_singleton]
        exacts [hmem x hx, hmem y hy]
    have h := eq_of_locally hconn (f := fun x ↦ g (θ v) (top hQ (G x).val) * (b x)⁻¹)
      (fun x hx ↦ ?_) (vert_mem_face hD (v := v) (by simp)) (vert_mem_face hD (v := w) (by simp))
    · beta_reduce at h
      rw [hvert v (by simp), hvert w (by simp), hself, one_mul] at h
      rw [h, inv_mul_cancel_right]
    · filter_upwards [nhdsWithin_le_nhds (hb x), self_mem_nhdsWithin] with y hy hy'
      have := hmem' x y hx hy'
      rw [show c (G x) (G y) = _ from hy] at this
      rw [← this]
      group
  rw [hedge, hedge, hedge]
  group

/-- A polyhedron with a nontrivial edge cocycle is not an absolute extensor for the square. -/
public theorem not_isAbsExtensor_square {m : ℕ} {Q : Set (Finset (Fin m))}
    (hQ : IsSimplicialComplex m Q) {g : Fin m → Fin m → Γ}
    (hg : ∀ u v w, {u, v, w} ∈ Q → g u v * g v w = g u w) {θ : Fin 3 → Fin m}
    (hθ : ∀ u v, {θ u, θ v} ∈ Q) (hne : g (θ 0) (θ 1) * g (θ 1) (θ 2) * g (θ 2) (θ 0) ≠ 1) :
    ¬ IsAbsExtensor (Fin 2 → unitInterval) (GeomRealization Q) := by
  classical
  intro h
  let D : Set (Finset (Fin 3)) := univ
  have hD : IsSimplicialComplex 3 D := ⟨by norm_num, fun _ ↦ mem_univ _, fun _ _ _ _ ↦ mem_univ _⟩
  have : CompactSpace (GeomRealization D) := isCompact_iff_compactSpace.1 (by
    have h1 : GeomRealization D = face Finset.univ :=
      Subset.antisymm (fun x hx ↦ ⟨hx.1, hx.2.1, fun i _ ↦ Finset.mem_univ i⟩)
        (face_subset (mem_univ _))
    rw [h1]
    exact isCompact_face _)
  have hI : ∀ (x : GeomRealization D) i, x.val i ∈ unitInterval := fun x i ↦
    ⟨x.property.1 i, x.property.2.1 ▸ Finset.single_le_sum (fun j _ ↦ x.property.1 j)
      (Finset.mem_univ i)⟩
  have hDe : IsAbsExtensor (GeomRealization D) (GeomRealization Q) := by
    refine CircleExtensor.isAbsExtensor_of_isClosedEmbedding (Continuous.isClosedEmbedding
      (f := fun (x : GeomRealization D) (i : Fin 2) ↦
        (⟨x.val i.castSucc, hI x _⟩ : unitInterval)) ?_ fun x y hxy ↦ ?_) h
    · exact continuous_pi fun i ↦
        ((continuous_apply i.castSucc).comp continuous_subtypeVal).subtype_mk _
    · have h0 : x.val 0 = y.val 0 := congrArg Subtype.val (congrFun hxy 0)
      have h1 : x.val 1 = y.val 1 := congrArg Subtype.val (congrFun hxy 1)
      have h2 := x.property.2.1
      have h3 := y.property.2.1
      rw [Fin.sum_univ_three] at h2 h3
      refine Subtype.ext (funext fun i ↦ ?_)
      fin_cases i
      exacts [h0, h1, by change x.val 2 = y.val 2; linarith]
  let F : Set (GeomRealization D) := {x | ∃ i, x.val i = 0}
  have hF : IsClosed F := by
    have h1 : F = ⋃ i, {x : GeomRealization D | x.val i = 0} := by
      ext x
      simp [F]
    rw [h1]
    exact isClosed_iUnion_of_finite fun i ↦
      isClosed_eq ((continuous_apply i).comp continuous_subtypeVal) continuous_const
  have hpF : ∀ x : F, push θ x.val.val ∈ GeomRealization Q := by
    rintro ⟨x, i, hi⟩
    refine ⟨push_nonneg θ x.property.1, (sum_push θ _).trans x.property.2.1,
      {θ (i + 1), θ (i + 2)}, hθ _ _, fun j hj ↦ ?_⟩
    obtain ⟨k, rfl, hk⟩ := exists_of_push_ne_zero hj
    have h1 : k ≠ i := fun h ↦ hk (h ▸ hi)
    have h2 : k = i + 1 ∨ k = i + 2 := by
      revert h1
      clear * -
      revert k i
      decide
    rcases h2 with rfl | rfl <;> simp
  obtain ⟨G, hG, hGF⟩ := hDe F hF (fun x ↦ ⟨push θ x.val.val, hpF x⟩)
    (((continuous_push θ).comp (continuous_subtypeVal.comp continuous_subtypeVal)).subtype_mk _)
  exact hne (prod_eq_one hQ hg hD (fun _ ↦ mem_univ _) hθ hG fun x hx ↦
    congrArg Subtype.val (hGF ⟨x, hx⟩))

end TopologyByExample.OpenProblems.Resolved.GroupCocycle
