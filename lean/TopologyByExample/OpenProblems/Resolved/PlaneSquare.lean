/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.Polish
import TopologyByExample.OpenProblems.Resolved.FrontierMinedNamedGHI
import TopologyByExample.Spaces.IrrationalCoordinateProperties
import TopologyByExample.OpenProblems.Resolved.CircleLifts

/-!
# The square of the plane without its rational points

Let `P` be the plane with all points of `ℚ × ℚ` removed. It is a path connected and locally path
connected Polish space in which any two points can be interchanged, and `P × P` inherits all of
this. We show that `P × P` is not countable dense homogeneous.

Two points of `P × P` with the same first coordinate are linked: small circles around rational
points near this coordinate give maps to the circle that cannot be distributed. If the first real
coordinates of the two entries are different, then a vertical line at an irrational height splits
them, and the points are not linked. There is a countable dense set of the second kind, and adding
two points with a common coordinate to it gives a countable dense set of the first kind.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.
-/

open Set Topology TopologicalSpace unitInterval

namespace TopologyByExample.OpenProblems.Resolved.PlaneSquare

open CircleLifts

local notation "P" => IrrationalCoordinatePlane

private instance : PathConnectedSpace P := ⟨inferInstance, PathPreconnectedSpace.joined⟩

/-- The circle around a rational point whose squared radius is irrational. -/
private theorem circle_mem (a b : ℚ) {r : ℝ} (hr : Irrational (r ^ 2)) (t : ℝ) :
    (a + r * Real.cos t, b + r * Real.sin t) ∈ irrationalCoordinateSet := by
  by_contra h
  have h1 : ¬ (Irrational (a + r * Real.cos t) ∨ Irrational (b + r * Real.sin t)) := h
  simp only [Irrational, not_or, not_not] at h1
  obtain ⟨⟨c, hc⟩, ⟨d, hd⟩⟩ := h1
  refine hr ⟨(c - a) ^ 2 + (d - b) ^ 2, ?_⟩
  push_cast
  rw [hc, hd]
  linear_combination r ^ 2 * Real.sin_sq_add_cos_sq t

/-- The vector from a rational point to a point of the plane. -/
private noncomputable def vec (a b : ℚ) (u : P) : ℂ := ⟨u.val.1 - a, u.val.2 - b⟩

private theorem vec_ne (a b : ℚ) (u : P) : vec a b u ≠ 0 := by
  intro h
  have h1 : u.val.1 - a = 0 := congrArg Complex.re h
  have h2 : u.val.2 - b = 0 := congrArg Complex.im h
  rcases u.property with h' | h'
  · exact h' ⟨a, by linarith⟩
  · exact h' ⟨b, by linarith⟩

private theorem continuous_vec (a b : ℚ) : Continuous (vec a b) := by
  have : vec a b = fun u : P ↦ ((u.val.1 - a : ℝ) : ℂ) + ((u.val.2 - b : ℝ) : ℂ) * Complex.I := by
    ext u; exact Complex.mk_eq_add_mul_I _ _
  rw [this]
  fun_prop

/-- The direction of a point of the plane as seen from a rational point. -/
private noncomputable def dir (a b : ℚ) : C(P, Circle) where
  toFun u := ⟨vec a b u / ‖vec a b u‖, mem_sphere_zero_iff_norm.2 (by
    have := norm_ne_zero_iff.2 (vec_ne a b u)
    simp [this])⟩
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    exact (continuous_vec a b).div (Complex.continuous_ofReal.comp (continuous_vec a b).norm)
      fun u ↦ by simpa using vec_ne a b u

private theorem dir_circle (a b : ℚ) {r : ℝ} (h0 : 0 < r) (hr : Irrational (r ^ 2)) (t : ℝ) :
    dir a b ⟨_, circle_mem a b hr t⟩ = Circle.exp t := by
  have h1 : vec a b ⟨_, circle_mem a b hr t⟩ = r * Complex.exp (t * Complex.I) := by
    rw [Complex.exp_mul_I]
    apply Complex.ext
    · simp [vec, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    · simp [vec, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
  ext
  change vec a b _ / ‖vec a b _‖ = _
  rw [h1, Circle.coe_exp, norm_mul, Complex.norm_exp_ofReal_mul_I, mul_one, Complex.norm_real,
    Real.norm_of_nonneg h0.le, mul_div_cancel_left₀ _ (by exact_mod_cast h0.ne')]

/-- Two points of the square with a common first coordinate are linked. -/
private theorem linked (x y y' : P) : Linked (x, y) (x, y') := by
  intro V W hV hp hW hq
  let B : Set P := {u | (u, y) ∈ V ∧ (u, y') ∈ W}
  have hB : IsOpen B := (hV.preimage (by fun_prop : Continuous fun u : P ↦ (u, y))).inter
    (hW.preimage (by fun_prop : Continuous fun u : P ↦ (u, y')))
  obtain ⟨O, hO, hOB⟩ := isOpen_induced_iff.1 hB
  have hxO : x.val ∈ O := by
    change x ∈ Subtype.val ⁻¹' O
    rw [hOB]; exact ⟨hp, hq⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hO _ hxO
  obtain ⟨a, ha, ha'⟩ := exists_rat_btwn (show x.val.1 < x.val.1 + ε / 2 by linarith)
  obtain ⟨b, hb, hb'⟩ := exists_rat_btwn (show x.val.2 < x.val.2 + ε / 2 by linarith)
  obtain ⟨s, hs, hs0, hs1⟩ := exists_irrational_btwn (show 0 < (ε / 2) ^ 2 by positivity)
  have hr : Irrational (√s ^ 2) := by rwa [Real.sq_sqrt hs0.le]
  have hr0 : 0 < √s := Real.sqrt_pos.2 hs0
  have hr1 : √s < ε / 2 := (Real.sqrt_lt' (by linarith)).2 hs1
  let c : C(I, P) := ⟨fun t ↦ ⟨_, circle_mem a b hr (2 * Real.pi * t)⟩, by fun_prop⟩
  have hcB : ∀ t, c t ∈ B := by
    intro t
    rw [← hOB]
    refine hball ?_
    have h1 : |√s * Real.cos (2 * Real.pi * t)| ≤ √s := by
      rw [abs_mul, abs_of_pos hr0]
      exact mul_le_of_le_one_right hr0.le (Real.abs_cos_le_one _)
    have h2 : |√s * Real.sin (2 * Real.pi * t)| ≤ √s := by
      rw [abs_mul, abs_of_pos hr0]
      exact mul_le_of_le_one_right hr0.le (Real.abs_sin_le_one _)
    rw [abs_le] at h1 h2
    rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
    simp only [c, ContinuousMap.coe_mk]
    refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> linarith
  have hc : c 0 = c 1 := by
    apply Subtype.ext
    simp [c]
  have hdir : ∀ t, dir a b (c t) = Circle.exp (2 * Real.pi * t) := fun t ↦ dir_circle a b hr0 hr _
  refine ⟨(dir a b).comp ⟨Prod.fst, continuous_fst⟩, ?_⟩
  rintro f₁ f₂ h12 ⟨θ₁, h1⟩ ⟨θ₂, h2⟩
  obtain ⟨u, hu, hu01⟩ := closed_lift_move f₂ c hc (PathConnectedSpace.somePath y y')
    ⟨⟨fun t ↦ θ₂ ⟨(c t, y'), (hcB t).2⟩, by fun_prop⟩, fun t ↦ h2 _, by simp only [
      ContinuousMap.coe_mk, hc]⟩
  let v : I → ℝ := fun t ↦ θ₁ ⟨(c t, y), (hcB t).1⟩ + u t
  have hv : Continuous v := by fun_prop
  have hv01 : v 0 = v 1 := by simp only [v, hc, hu01]
  have hvexp : ∀ t : I, Circle.exp (v t) = Circle.exp (2 * Real.pi * t) := by
    intro t
    rw [← hdir, Circle.exp_add, h1, hu]
    exact (h12 (c t, y)).symm
  have h3 : v 1 = 2 * Real.pi * ((1 : I) : ℝ) + v 0 := by
    refine lift_eq hv (v := fun t : I ↦ 2 * Real.pi * (t : ℝ) + v 0) (by fun_prop) (fun t ↦ ?_) 0
      (by simp) 1
    rw [hvexp t, Circle.exp_add, hvexp 0]
    simp
  rw [← hv01] at h3
  have := Real.pi_pos
  simp at h3

/-- Points of the plane with different first real coordinates can be split. -/
private theorem split {x x' : P} (h : x.val.1 ≠ x'.val.1) : Split x x' := by
  have hline : ∀ c : ℝ, Irrational c → ∃ L : Set P, (∀ z, z ∈ L ↔ z.val.1 = c) ∧
      SimplyConnectedSpace L ∧ LocallyPathConnectedSpace L := by
    intro c hc
    let e : ℝ ≃ₜ {z : P | z.val.1 = c} :=
      { toFun := fun t ↦ ⟨⟨(c, t), .inl hc⟩, rfl⟩
        invFun := fun z ↦ z.val.val.2
        left_inv := fun _ ↦ rfl
        right_inv := fun z ↦ Subtype.ext (Subtype.ext (Prod.ext z.property.symm rfl))
        continuous_toFun := by fun_prop
        continuous_invFun := by fun_prop }
    have : ContractibleSpace {z : P | z.val.1 = c} := e.symm.contractibleSpace
    exact ⟨_, fun z ↦ Iff.rfl, inferInstance, e.symm.isOpenEmbedding.locallyPathConnectedSpace⟩
  have hside : ∀ {S : Set ℝ} {c : ℝ}, Convex ℝ S → Irrational c → c ∈ S → ∀ T : Set P,
      (∀ z, z ∈ T ↔ z.val.1 ∈ S) → PathConnectedSpace T := by
    intro S c hS hc hcS T hT
    have h1 := IrrationalCoordinatePlane.injectivelyPathConnectedSpace_rectangle hS convex_univ
      hcS (mem_univ c) hc hc
    have h2 : {p : P | p.val.1 ∈ S ∧ p.val.2 ∈ univ} = T := by ext z; simp [hT]
    rw [h2] at h1
    exact ⟨⟨⟨⟨(c, 0), .inl hc⟩, (hT _).2 hcS⟩⟩, PathPreconnectedSpace.joined⟩
  rcases lt_or_gt_of_ne h with h | h
  · obtain ⟨c, hc, h1, h2⟩ := exists_irrational_btwn h
    obtain ⟨L, hL, _, _⟩ := hline c hc
    obtain ⟨d, hd, hd1, -⟩ := exists_irrational_btwn h2
    have := hside (convex_Ioi c) hd hd1
      {z | 0 < z.val.1 - c} (by simp)
    exact split_of_side (u := fun z : P ↦ z.val.1 - c) (by fun_prop) (L := L)
      (fun z ↦ by rw [hL, sub_eq_zero]) (by linarith) (by linarith)
  · obtain ⟨c, hc, h1, h2⟩ := exists_irrational_btwn h
    obtain ⟨L, hL, _, _⟩ := hline c hc
    obtain ⟨d, hd, -, hd1⟩ := exists_irrational_btwn h1
    have := hside (convex_Iio c) hd hd1
      {z | 0 < c - z.val.1} (by simp)
    exact split_of_side (u := fun z : P ↦ c - z.val.1) (by fun_prop) (L := L)
      (fun z ↦ by rw [hL, sub_eq_zero, eq_comm]) (by linarith) (by linarith)

/-- The pairs to be avoided by the sparse dense set. -/
private def Bad (p q : P × P) : Prop := p.1.val.1 = q.1.val.1 ∨ p.2.val.1 = q.2.val.1

private theorem isOpen_good (p : P × P) : IsOpen {q | ¬ Bad p q} := by
  have : {q | ¬ Bad p q} = {q : P × P | p.1.val.1 ≠ q.1.val.1} ∩ {q | p.2.val.1 ≠ q.2.val.1} := by
    ext q; simp [Bad]
  rw [this]
  exact (isOpen_ne_fun (by fun_prop) (by fun_prop)).inter
    (isOpen_ne_fun (by fun_prop) (by fun_prop))

private theorem dense_ne (a : ℝ) : Dense {u : P | a ≠ u.val.1} := by
  intro u
  rw [Metric.mem_closure_iff]
  intro ε hε
  have h1 : u.val.1 < u.val.1 + ε := by linarith
  obtain ⟨t, ht, ht1, ht2⟩ := exists_irrational_btwn h1
  obtain ⟨t', ht', ht1', ht2'⟩ := exists_irrational_btwn ht1
  have key : ∀ s, Irrational s → u.val.1 < s → s < u.val.1 + ε → a ≠ s →
      ∃ b ∈ {u : P | a ≠ u.val.1}, dist u b < ε := by
    intro s hs hs1 hs2 has
    refine ⟨⟨(s, u.val.2), .inl hs⟩, has, ?_⟩
    rw [Subtype.dist_eq, Prod.dist_eq, max_lt_iff, dist_self, Real.dist_eq, abs_lt]
    exact ⟨⟨by linarith, by linarith⟩, hε⟩
  by_cases h : a = t
  · exact key t' ht' ht1' (ht2'.trans ht2) (by rw [h]; exact ht2'.ne')
  · exact key t ht ht1 ht2 h

private theorem dense_good (p : P × P) : Dense {q | ¬ Bad p q} := by
  have : {q | ¬ Bad p q} = {u : P | p.1.val.1 ≠ u.val.1} ×ˢ {u : P | p.2.val.1 ≠ u.val.1} := by
    ext q; simp [Bad]
  rw [this]
  exact (dense_ne _).prod (dense_ne _)

/-- A countable dense set no two points of which form a bad pair. -/
private theorem exists_sparse_dense : ∃ D : Set (P × P), D.Countable ∧ Dense D ∧
    ∀ x ∈ D, ∀ y ∈ D, x ≠ y → ¬ Bad x y := by
  classical
  obtain ⟨B, hBc, hB0, hB⟩ := exists_countable_basis (P × P)
  have hBne : B.Nonempty := by
    obtain ⟨V, hV, _⟩ := hB.exists_subset_of_mem_open
      (mem_univ (Classical.arbitrary (P × P))) isOpen_univ
    exact ⟨V, hV⟩
  obtain ⟨V, rfl⟩ := hBc.exists_eq_range hBne
  have hpick : ∀ (n : ℕ) (F : Finset (P × P)), ∃ z ∈ V n, ∀ x ∈ F, ¬ Bad x z := by
    intro n F
    have hne : (V n).Nonempty := ne_empty_iff_nonempty.1 fun h ↦ hB0 (h ▸ mem_range_self n)
    have hd : Dense (⋂ x ∈ F, {z | ¬ Bad x z}) :=
      dense_biInter_of_isOpen (fun x _ ↦ isOpen_good x) F.countable_toSet fun x _ ↦ dense_good x
    obtain ⟨z, hz, hz'⟩ := hd.inter_open_nonempty _ (hB.isOpen (mem_range_self n)) hne
    exact ⟨z, hz, fun x hx ↦ mem_iInter₂.1 hz' x hx⟩
  choose p hp hp' using hpick
  let F : ℕ → Finset (P × P) := fun n ↦ Nat.rec ∅ (fun n F ↦ insert (p n F) F) n
  have hF : ∀ n, F (n + 1) = insert (p n (F n)) (F n) := fun n ↦ rfl
  have hFm : Monotone F := monotone_nat_of_le_succ fun n ↦ by
    rw [hF]; exact Finset.subset_insert _ _
  let z : ℕ → P × P := fun n ↦ p n (F n)
  have hz : ∀ m n, m < n → ¬ Bad (z m) (z n) := fun m n hmn ↦
    hp' n (F n) _ (hFm (Nat.succ_le_of_lt hmn) (by
      change z m ∈ F (m + 1); rw [hF]; exact Finset.mem_insert_self _ _))
  refine ⟨range z, countable_range z, ?_, ?_⟩
  · refine hB.dense_iff.2 ?_
    rintro _ ⟨n, rfl⟩ _
    exact ⟨z n, hp n (F n), mem_range_self n⟩
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ h
    rcases lt_trichotomy m n with hmn | rfl | hmn
    · exact hz m n hmn
    · exact (h rfl).elim
    · exact fun hb ↦ hz n m hmn (hb.imp Eq.symm Eq.symm)

private theorem not_cdh : ¬ CountableDenseHomogeneousSpace (P × P) := by
  intro h
  obtain ⟨D, hDc, hD, hDr⟩ := exists_sparse_dense
  obtain ⟨y, y', hy⟩ := exists_pair_ne P
  obtain ⟨f, hf⟩ := h.out (D ∪ {(y, y), (y, y')}) D (hDc.union (by simp))
    (hD.mono subset_union_left) hDc hD
  have h1 := hDr _ (hf ▸ mem_image_of_mem f (by simp)) _ (hf ▸ mem_image_of_mem f (by simp))
    (f.injective.ne (show (y, y) ≠ (y, y') from fun h ↦ hy (congrArg Prod.snd h)))
  simp only [Bad, not_or] at h1
  exact not_linked_of_split (split h1.1) (split h1.2) ((linked y y y').map f)

private instance : BihomogeneousSpace (P × P) := by
  have hP := Solutions.IrrationalPlaneSymmetry.bihomogeneous
  refine ⟨fun x y ↦ ?_⟩
  obtain ⟨f, hf, hf'⟩ := hP.out x.1 y.1
  obtain ⟨g, hg, hg'⟩ := hP.out x.2 y.2
  exact ⟨f.prodCongr g, Prod.ext hf hg, Prod.ext hf' hg'⟩

private instance : HomogeneousSpace (P × P) := PolishSpaces.bihomogeneous_homogeneous

private instance : PathPreconnectedSpace (P × P) := ⟨fun x y ↦ PathConnectedSpace.joined x y⟩

/-- **TBE-OP-11600.** There is a locally connected homogeneous Polish space that is not countable
dense homogeneous. -/
public theorem op11600 : FrontierMined.PolishObstructionRowMUA11600 :=
  ⟨P × P, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance, not_cdh⟩

open FrontierMined in
/-- **TBE-OP-5372.** There is a path connected homogeneous Polish space that is not countable
dense homogeneous. -/
public theorem op5372 :
    PolishSpacesRowMUA3x017PathConnectedAndHomogeneousAndNotCountableDenseHomH415EAB :=
  ⟨P × P, inferInstance, inferInstance, not_cdh, inferInstance, inferInstance, inferInstance⟩

open FrontierMined in
/-- **TBE-OP-5442.** There is a path connected Polish space in which any two points can be
interchanged and that is not countable dense homogeneous. -/
public theorem op5442 :
    PolishSpacesRowMUA3x091PathConnectedAndBihomogeneousAndNotCountableDenseHHEA3D55 :=
  ⟨P × P, inferInstance, inferInstance, inferInstance, not_cdh, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.PlaneSquare
